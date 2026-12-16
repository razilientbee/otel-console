CREATE TABLE IF NOT EXISTS sensor_groups (
  id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  collection_mode VARCHAR(20) NOT NULL DEFAULT 'off'
);

CREATE TABLE IF NOT EXISTS telemetry_logs (
  id SERIAL PRIMARY KEY,
  group_name VARCHAR(50) NOT NULL,
  sensor_id VARCHAR(50) NOT NULL,
  metric_value NUMERIC NOT NULL,
  received_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO sensor_groups (name, collection_mode)
VALUES
  ('hvac-floor-1', 'active'),
  ('cleanroom-a', 'off')
ON CONFLICT (name) DO NOTHING;
