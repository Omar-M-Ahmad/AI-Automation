CREATE TABLE IF NOT EXISTS inventory(sku TEXT PRIMARY KEY,available_quantity INTEGER NOT NULL CHECK(available_quantity>=0),updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW());
CREATE TABLE IF NOT EXISTS orders(id BIGSERIAL PRIMARY KEY,external_order_id TEXT NOT NULL UNIQUE,idempotency_key TEXT NOT NULL UNIQUE,customer JSONB NOT NULL DEFAULT '{}'::jsonb,items JSONB NOT NULL,total NUMERIC(14,2) NOT NULL CHECK(total>=0),currency CHAR(3) NOT NULL,status TEXT NOT NULL,created_at TIMESTAMPTZ NOT NULL DEFAULT NOW());
CREATE OR REPLACE FUNCTION reserve_order(p_order_id TEXT,p_key TEXT,p_customer JSONB,p_items JSONB,p_total NUMERIC,p_currency TEXT) RETURNS JSONB LANGUAGE plpgsql AS $$
DECLARE v_id BIGINT; v_missing TEXT;
BEGIN
 IF p_order_id IS NULL OR btrim(p_order_id)='' OR p_key IS NULL OR btrim(p_key)='' THEN
   RAISE EXCEPTION 'order id and idempotency key are required';
 END IF;
 IF p_items IS NULL OR jsonb_typeof(p_items)<>'array' THEN
   RAISE EXCEPTION 'order items must be a JSON array';
 END IF;
 IF jsonb_array_length(p_items)=0 THEN
   RAISE EXCEPTION 'order items must not be empty';
 END IF;
 IF EXISTS (
   SELECT 1 FROM jsonb_array_elements(p_items) AS items(item)
   WHERE COALESCE(NULLIF(btrim(item->>'sku'),''),'')=''
      OR COALESCE((item->>'quantity')::INTEGER,0)<1
 ) THEN
   RAISE EXCEPTION 'each order item requires a SKU and positive integer quantity';
 END IF;
 IF p_total IS NULL OR p_total<0 OR p_currency IS NULL OR length(p_currency)<>3 THEN
   RAISE EXCEPTION 'invalid order total or currency';
 END IF;
 SELECT id INTO v_id FROM orders WHERE idempotency_key=p_key OR external_order_id=p_order_id LIMIT 1;
 IF v_id IS NOT NULL THEN RETURN jsonb_build_object('ok',true,'duplicate',true,'orderId',v_id,'status',(SELECT status FROM orders WHERE id=v_id)); END IF;
 INSERT INTO orders(external_order_id,idempotency_key,customer,items,total,currency,status) VALUES(p_order_id,p_key,p_customer,p_items,p_total,p_currency,'reserving') ON CONFLICT DO NOTHING RETURNING id INTO v_id;
 IF v_id IS NULL THEN
   SELECT id INTO v_id FROM orders WHERE idempotency_key=p_key OR external_order_id=p_order_id LIMIT 1;
   RETURN jsonb_build_object('ok',true,'duplicate',true,'orderId',v_id,'status',(SELECT status FROM orders WHERE id=v_id));
 END IF;
 PERFORM i.sku FROM inventory i JOIN (SELECT value->>'sku' AS sku,SUM((value->>'quantity')::INTEGER)::INTEGER AS qty FROM jsonb_array_elements(p_items) GROUP BY value->>'sku') q ON q.sku=i.sku ORDER BY i.sku FOR UPDATE OF i;
 SELECT q.sku INTO v_missing FROM (SELECT value->>'sku' AS sku,SUM((value->>'quantity')::INTEGER)::INTEGER AS qty FROM jsonb_array_elements(p_items) GROUP BY value->>'sku') q LEFT JOIN inventory i ON i.sku=q.sku WHERE i.sku IS NULL OR i.available_quantity<q.qty LIMIT 1;
 IF v_missing IS NOT NULL THEN UPDATE orders SET status='backorder' WHERE id=v_id; RETURN jsonb_build_object('ok',true,'duplicate',false,'orderId',v_id,'status','backorder','sku',v_missing); END IF;
 UPDATE inventory i SET available_quantity=i.available_quantity-q.qty,updated_at=NOW() FROM (SELECT value->>'sku' AS sku,SUM((value->>'quantity')::INTEGER)::INTEGER AS qty FROM jsonb_array_elements(p_items) GROUP BY value->>'sku') q WHERE i.sku=q.sku;
 UPDATE orders SET status='reserved' WHERE id=v_id;
 RETURN jsonb_build_object('ok',true,'duplicate',false,'orderId',v_id,'status','reserved');
END; $$;