CREATE TABLE IF NOT EXISTS empresa (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cif VARCHAR(12) UNIQUE,
  razon_social VARCHAR(120) NOT NULL,
  sector VARCHAR(80)
);
CREATE TABLE IF NOT EXISTS centro_trabajo (
  id INT AUTO_INCREMENT PRIMARY KEY,
  empresa_id INT NOT NULL,
  nombre VARCHAR(120) NOT NULL,
  direccion VARCHAR(200),
  provincia VARCHAR(40),
  FOREIGN KEY (empresa_id) REFERENCES empresa(id)
);
CREATE TABLE IF NOT EXISTS contacto (
  id INT AUTO_INCREMENT PRIMARY KEY,
  empresa_id INT NOT NULL,
  centro_id INT NULL,
  nombre VARCHAR(120) NOT NULL,
  cargo VARCHAR(80),
  email VARCHAR(120),
  telefono VARCHAR(20),
  FOREIGN KEY (empresa_id) REFERENCES empresa(id),
  FOREIGN KEY (centro_id) REFERENCES centro_trabajo(id)
);
CREATE TABLE IF NOT EXISTS formacion (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  tipo VARCHAR(30),
  activa BOOLEAN DEFAULT TRUE
);
CREATE TABLE IF NOT EXISTS idioma (
  id INT AUTO_INCREMENT PRIMARY KEY,
  idioma VARCHAR(40) NOT NULL,
  nivel VARCHAR(10) NOT NULL,
  activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS candidato (
  dni VARCHAR(12) PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL,
  apellido1 VARCHAR(60) NOT NULL,
  apellido2 VARCHAR(60),
  email_personal VARCHAR(120),
  telefono VARCHAR(20),
  provincia VARCHAR(40),
  tiene_coche BOOLEAN DEFAULT FALSE,
  situacion_laboral VARCHAR(30),
  ruta_cv VARCHAR(255),
  consentimiento_rgpd BOOLEAN DEFAULT FALSE,
  fecha_alta DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE IF NOT EXISTS candidato_formacion (
  candidato_dni VARCHAR(12),
  formacion_id INT,
  PRIMARY KEY (candidato_dni, formacion_id),
  FOREIGN KEY (candidato_dni) REFERENCES candidato(dni),
  FOREIGN KEY (formacion_id) REFERENCES formacion(id)
);

CREATE TABLE IF NOT EXISTS candidato_idioma (
  candidato_dni VARCHAR(12),
  idioma_id INT,
  PRIMARY KEY (candidato_dni, idioma_id),
  FOREIGN KEY (candidato_dni) REFERENCES candidato(dni),
  FOREIGN KEY (idioma_id) REFERENCES idioma(id)
);

CREATE TABLE IF NOT EXISTS oferta (
  id INT AUTO_INCREMENT PRIMARY KEY,
  centro_id INT NOT NULL,
  contacto_id INT NULL,
  titulo_puesto VARCHAR(120) NOT NULL,
  descripcion VARCHAR(500),
  requiere_coche BOOLEAN DEFAULT FALSE,
  estado VARCHAR(20) DEFAULT 'ABIERTA',
  fecha_creacion DATE DEFAULT (CURRENT_DATE),
  fecha_cierre DATE NULL,
  FOREIGN KEY (centro_id) REFERENCES centro_trabajo(id),
  FOREIGN KEY (contacto_id) REFERENCES contacto(id)
);

CREATE TABLE IF NOT EXISTS oferta_formacion (
  oferta_id INT,
  formacion_id INT,
  PRIMARY KEY (oferta_id, formacion_id),
  FOREIGN KEY (oferta_id) REFERENCES oferta(id),
  FOREIGN KEY (formacion_id) REFERENCES formacion(id)
);

CREATE TABLE IF NOT EXISTS oferta_idioma (
  oferta_id INT,
  idioma_id INT,
  PRIMARY KEY (oferta_id, idioma_id),
  FOREIGN KEY (oferta_id) REFERENCES oferta(id),
  FOREIGN KEY (idioma_id) REFERENCES idioma(id)
);
