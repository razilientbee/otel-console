INSERT INTO sensor_groups (name, collection_mode)
VALUES
  ('lab-rack-b', 'active'),
  ('cold-storage-1', 'active')
ON CONFLICT (name) DO NOTHING;

INSERT INTO telemetry_logs (group_name, sensor_id, metric_value, received_at)
SELECT v.group_name, v.sensor_id, v.metric_value, NOW() - v.offset_interval
FROM (
  VALUES
    ('hvac-floor-1', 'temp_c', 22.4, INTERVAL '25 minutes'),
    ('hvac-floor-1', 'humidity_pct', 46.0, INTERVAL '10 minutes'),
    ('cleanroom-a', 'particulate_pm25', 1.2, INTERVAL '20 minutes'),
    ('cleanroom-a', 'pressure_pa', 14.5, INTERVAL '5 minutes'),
    ('lab-rack-b', 'temp_c', 24.8, INTERVAL '15 minutes'),
    ('cold-storage-1', 'temp_c', 3.6, INTERVAL '12 minutes')
) AS v(group_name, sensor_id, metric_value, offset_interval)
WHERE NOT EXISTS (
  SELECT 1
  FROM telemetry_logs t
  WHERE t.group_name = v.group_name AND t.sensor_id = v.sensor_id
);
