CREATE TABLE IF NOT EXISTS inventory(sku TEXT PRIMARY KEY,available_quantity INTEGER NOT NULL CHECK(available_quantity>=0),updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW());
CREATE TABLE IF NOT EXISTS orders(id BIGSERIAL PRIMARY KEY,external_order_id TEXT NOT NULL UNIQUE,idempotency_key TEXT NOT NULL UNIQUE,customer JSONB NOT NULL DEFAULT '{}'::jsonb,items JSONB NOT NULL,total NUMERIC(14,2) NOT NULL CHECK(total>=0),currency CHAR(3) NOT NULL,status TEXT NOT NULL,created_at TIMESTAMPTZ NOT NULL DEFAULT NOW());
CREATE OR REPLACE FUNCTION reserve_order(p_order_id TEXT,p_key TEXT,p_customer JSONB,p_items JSONB,p_total NUMERIC,p_currency TEXT) RETURNS JSONB LANGUAGE plpgsql AS $$
DECLARE v_id BIGINT; v_item JSONB; v_sku TEXT; v_qty INTEGER;
BEGIN
 IF EXISTS(SELECT 1 FROM orders WHERE idempotency_key=p_key) THEN SELECT id INTO v_id FROM orders WHERE idempotency_key=p_key; RETURN jsonb_build_object('ok',true,'duplicate',true,'orderId',v_id,'status',(SELECT status FROM orders WHERE id=v_id)); END IF;
 INSERT INTO orders(external_order_id,idempotency_key,customer,items,total,currency,status) VALUES(p_order_id,p_key,p_customer,p_items,p_total,p_currency,'reserving') RETURNING id INTO v_id;
 FOR v_item IN SELECT value FROM jsonb_array_elements(p_items) LOOP v_sku:=v_item->>'sku';v_qty:=(v_item->>'quantity')::INTEGER;
 UPDATE inventory SET available_quantity=available_quantity-v_qty,updated_at=NOW() WHERE sku=v_sku AND available_quantity>=v_qty;
 IF NOT FOUND THEN UPDATE orders SET status='backorder' WHERE id=v_id;RETURN jsonb_build_object('ok',true,'orderId',v_id,'status','backorder','sku',v_sku);END IF;END LOOP;
 UPDATE orders SET status='reserved' WHERE id=v_id;RETURN jsonb_build_object('ok',true,'orderId',v_id,'status','reserved');
END;$$;