INSERT INTO monitored_sites(name,url,expected_status_codes,timeout_ms) VALUES('Example','https://example.com',ARRAY[200],10000) ON CONFLICT(url) DO NOTHING;
