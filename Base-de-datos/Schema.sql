CREATE TABLE clientes (
  id_cliente INT PRIMARY KEY AUTO_INCREMENT,
  nombre_completo VARCHAR(120) NOT NULL,
  documento VARCHAR(20) NOT NULL UNIQUE,
  correo VARCHAR(120) NOT NULL,
  telefono VARCHAR(25) NOT NULL,
  tipo_cliente ENUM('persona_natural', 'independiente', 'pyme') NOT NULL,
  ingresos_mensuales DECIMAL(12,2) NOT NULL,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE solicitudes_credito (
  id_solicitud INT PRIMARY KEY AUTO_INCREMENT,
  id_cliente INT NOT NULL,
  destino_credito VARCHAR(60) NOT NULL,
  monto_solicitado DECIMAL(12,2) NOT NULL,
  plazo_meses INT NOT NULL,
  observaciones VARCHAR(300),
  estado VARCHAR(30) DEFAULT 'pendiente',
  fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_solicitud_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE evaluaciones_credito (
  id_evaluacion INT PRIMARY KEY AUTO_INCREMENT,
  id_solicitud INT NOT NULL,
  cuota_referencial DECIMAL(12,2) NOT NULL,
  validacion_ok BOOLEAN NOT NULL,
  fecha_evaluacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_eval_solicitud FOREIGN KEY (id_solicitud) REFERENCES solicitudes_credito(id_solicitud)
);
