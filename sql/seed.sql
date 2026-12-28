-- Sample data (same as the original Azure demo).
-- The table is created by Hibernate (ddl-auto=update); this creates it first so the seed can run.
CREATE TABLE IF NOT EXISTS servicio (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  precio DECIMAL(10,2) NOT NULL
);
INSERT INTO servicio (nombre, precio) VALUES
  ('Web Hosting', 120.00),
  ('Web Development', 850.00),
  ('Technical Support', 200.00),
  ('BI', 99.99),
  ('AI', 175.00),
  ('AWS', 77.00);
