-- ============================================================
-- Script de base de datos para ProyectoPP_2026 (backend)
-- Generado a partir de entidades y repositorios del proyecto.
-- Motor: MySQL 8+
-- ============================================================

-- Ajusta el nombre de la BD si lo necesitas; por defecto coincide
-- con application-dev.yaml: labor_social
CREATE DATABASE IF NOT EXISTS labor_social
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE labor_social;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS validacion_firma;
DROP TABLE IF EXISTS REGISTRO_HORAS;
DROP TABLE IF EXISTS CERTIFICADO;
DROP TABLE IF EXISTS POSTULACION_OFERTA;
DROP TABLE IF EXISTS postulacion_convocatoria;
DROP TABLE IF EXISTS oferta_labor_social;
DROP TABLE IF EXISTS estudiante_habilidad;
DROP TABLE IF EXISTS experiencia;
DROP TABLE IF EXISTS hoja_de_vida;
DROP TABLE IF EXISTS habilidad;
DROP TABLE IF EXISTS notificacion;
DROP TABLE IF EXISTS auditoria;
DROP TABLE IF EXISTS representante_entidad;
DROP TABLE IF EXISTS administrador;
DROP TABLE IF EXISTS estudiante;
DROP TABLE IF EXISTS convocatoria;
DROP TABLE IF EXISTS entidad_receptora;
DROP TABLE IF EXISTS municipio;
DROP TABLE IF EXISTS usuario;

SET FOREIGN_KEY_CHECKS = 1;

-- ------------------------------------------------------------
-- Tabla: usuario
-- Usada por: UsuariosRepository / UsuariosRepositoryDAOHelper
-- Campos: id, nombres, apellidos, correo, contrasena_hash, rol, fecha_registro, estado
-- ------------------------------------------------------------
CREATE TABLE usuario (
  id INT NOT NULL AUTO_INCREMENT,
  nombres VARCHAR(150) NULL,
  apellidos VARCHAR(150) NULL,
  correo VARCHAR(150) NOT NULL,
  contrasena_hash VARCHAR(255) NULL,
  rol VARCHAR(50) NULL,
  fecha_registro DATE NULL,
  estado VARCHAR(50) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_usuario_correo (correo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: municipio
-- Usada por: MunicipioRepository / MunicipioRepositoryDAOHelper
-- Campos: id, nombre, codigo_dane
-- ------------------------------------------------------------
CREATE TABLE municipio (
  id INT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(150) NULL,
  codigo_dane VARCHAR(20) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_municipio_codigo_dane (codigo_dane)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: entidad_receptora
-- Usada por: EntidadReceptoraRepository / EntidadReceptoraRepositoryDAOHelper
-- Campos: id, nombre, nit, sector, direccion, id_municipio, estado_validacion
-- ------------------------------------------------------------
CREATE TABLE entidad_receptora (
  id INT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(200) NOT NULL,
  nit VARCHAR(50) NOT NULL,
  sector VARCHAR(100) NULL,
  direccion VARCHAR(255) NULL,
  id_municipio INT NULL,
  estado_validacion VARCHAR(50) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_entidad_nit (nit),
  KEY idx_entidad_municipio (id_municipio),
  CONSTRAINT fk_entidad_municipio
    FOREIGN KEY (id_municipio) REFERENCES municipio(id)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: estudiante
-- Usada por: EstudianteRepository / EstudianteRepositoryDAOHelper
-- Campos: id, id_usuario, documento_identidad, id_municipio, universidad
-- ------------------------------------------------------------
CREATE TABLE estudiante (
  id INT NOT NULL AUTO_INCREMENT,
  id_usuario INT NOT NULL,
  documento_identidad VARCHAR(50) NOT NULL,
  id_municipio INT NULL,
  universidad VARCHAR(200) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_estudiante_documento (documento_identidad),
  KEY idx_estudiante_usuario (id_usuario),
  KEY idx_estudiante_municipio (id_municipio),
  CONSTRAINT fk_estudiante_usuario
    FOREIGN KEY (id_usuario) REFERENCES usuario(id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_estudiante_municipio
    FOREIGN KEY (id_municipio) REFERENCES municipio(id)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: administrador
-- Usada por: AdministradorRepository / AdministradorRepositoryDAOHelper
-- Campos: id, id_usuario
-- ------------------------------------------------------------
CREATE TABLE administrador (
  id INT NOT NULL AUTO_INCREMENT,
  id_usuario INT NOT NULL,
  PRIMARY KEY (id),
  KEY idx_admin_usuario (id_usuario),
  CONSTRAINT fk_admin_usuario
    FOREIGN KEY (id_usuario) REFERENCES usuario(id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: representante_entidad
-- Usada por: RepresentanteEntidadRepository / RepresentanteEntidadRepositoryDAOHelper
-- Campos: id, id_usuario, id_entidad, cargo
-- ------------------------------------------------------------
CREATE TABLE representante_entidad (
  id INT NOT NULL AUTO_INCREMENT,
  id_usuario INT NOT NULL,
  id_entidad INT NOT NULL,
  cargo VARCHAR(100) NULL,
  PRIMARY KEY (id),
  KEY idx_representante_usuario (id_usuario),
  KEY idx_representante_entidad (id_entidad),
  CONSTRAINT fk_representante_usuario
    FOREIGN KEY (id_usuario) REFERENCES usuario(id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_representante_entidad
    FOREIGN KEY (id_entidad) REFERENCES entidad_receptora(id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: auditoria
-- Usada por: AuditoriaRepository / AuditoriaRepositoryDAOHelper
-- Campos: id, id_usuario, accion, tabla_afectada, fecha, detalles
-- ------------------------------------------------------------
CREATE TABLE auditoria (
  id INT NOT NULL AUTO_INCREMENT,
  id_usuario INT NOT NULL,
  accion VARCHAR(255) NOT NULL,
  tabla_afectada VARCHAR(100) NULL,
  fecha DATE NULL,
  detalles TEXT NULL,
  PRIMARY KEY (id),
  KEY idx_auditoria_usuario (id_usuario),
  CONSTRAINT fk_auditoria_usuario
    FOREIGN KEY (id_usuario) REFERENCES usuario(id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: notificacion
-- Usada por: NotificacionRepository / NotificacionRepositoryDAOHelper
-- Campos: id, id_usuario, tipo, mensaje, fecha, leido
-- ------------------------------------------------------------
CREATE TABLE notificacion (
  id INT NOT NULL AUTO_INCREMENT,
  id_usuario INT NOT NULL,
  tipo VARCHAR(100) NULL,
  mensaje TEXT NOT NULL,
  fecha DATE NULL,
  leido TINYINT(1) NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY idx_notificacion_usuario (id_usuario),
  CONSTRAINT fk_notificacion_usuario
    FOREIGN KEY (id_usuario) REFERENCES usuario(id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: habilidad
-- Usada por: HabilidadRepository / HabilidadRepositoryDAOHelper
-- Campos: id, nombre, categoria
-- ------------------------------------------------------------
CREATE TABLE habilidad (
  id INT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(150) NOT NULL,
  categoria VARCHAR(100) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_habilidad_nombre (nombre)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: hoja_de_vida
-- Usada por: HojaDeVidaRepository / HojaDeVidaRepositoryDAOHelper
-- Campos: id, id_estudiante, resumen, foto_url, fecha_actualizacion
-- Nota: relación 1:1 con estudiante (uq_hoja_estudiante)
-- ------------------------------------------------------------
CREATE TABLE hoja_de_vida (
  id INT NOT NULL AUTO_INCREMENT,
  id_estudiante INT NOT NULL,
  resumen TEXT NULL,
  foto_url VARCHAR(500) NULL,
  fecha_actualizacion DATE NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_hoja_estudiante (id_estudiante),
  CONSTRAINT fk_hoja_estudiante
    FOREIGN KEY (id_estudiante) REFERENCES estudiante(id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: experiencia
-- Usada por: ExperienciaRepository / ExperienciaRepositoryDAOHelper
-- Campos: id, id_hojadevida, tipo, institucion, cargo_titulo, fecha_inicio, fecha_fin, descripcion
-- Nota: columna FK es id_hojadevida (sin guion bajo) tal como espera el backend.
-- ------------------------------------------------------------
CREATE TABLE experiencia (
  id INT NOT NULL AUTO_INCREMENT,
  id_hojadevida INT NOT NULL,
  tipo VARCHAR(100) NOT NULL,
  institucion VARCHAR(200) NOT NULL,
  cargo_titulo VARCHAR(200) NOT NULL,
  fecha_inicio DATE NOT NULL,
  fecha_fin DATE NULL,
  descripcion TEXT NULL,
  PRIMARY KEY (id),
  KEY idx_experiencia_hoja (id_hojadevida),
  CONSTRAINT fk_experiencia_hoja
    FOREIGN KEY (id_hojadevida) REFERENCES hoja_de_vida(id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT ck_experiencia_fechas CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: estudiante_habilidad (tabla puente N:M)
-- Usada por: EstudianteHabilidadRepository / EstudianteHabilidadRepositoryDAOHelper
-- Campos: id_estudiante, id_habilidad
-- ------------------------------------------------------------
CREATE TABLE estudiante_habilidad (
  id_estudiante INT NOT NULL,
  id_habilidad INT NOT NULL,
  PRIMARY KEY (id_estudiante, id_habilidad),
  KEY idx_eh_habilidad (id_habilidad),
  CONSTRAINT fk_eh_estudiante
    FOREIGN KEY (id_estudiante) REFERENCES estudiante(id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_eh_habilidad
    FOREIGN KEY (id_habilidad) REFERENCES habilidad(id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: convocatoria
-- Usada por: ConvocatoriaRepository / ConvocatoriaRepositoryDAOHelper
-- Campos: id, id_municipio, nombre, fecha_apertura, fecha_cierre, cupos, estado
-- ------------------------------------------------------------
CREATE TABLE convocatoria (
  id INT NOT NULL AUTO_INCREMENT,
  id_municipio INT NOT NULL,
  nombre VARCHAR(200) NOT NULL,
  fecha_apertura DATE NULL,
  fecha_cierre DATE NULL,
  cupos INT NULL,
  estado VARCHAR(50) NULL,
  PRIMARY KEY (id),
  KEY idx_convocatoria_municipio (id_municipio),
  CONSTRAINT fk_convocatoria_municipio
    FOREIGN KEY (id_municipio) REFERENCES municipio(id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: oferta_labor_social
-- Usada por: OfertaRepository / OfertaRepositoryDAOHelper
-- Campos: id, id_entidad, titulo, descripcion, cupos_disponibles, horas_ofrecidas, horario, ubicacion, estado
-- Nota: la entidad Java también tiene fechaInicio/fechaFin pero el repositorio actual no los persiste; se incluyen como columnas opcionales.
-- ------------------------------------------------------------
CREATE TABLE oferta_labor_social (
  id INT NOT NULL AUTO_INCREMENT,
  id_entidad INT NOT NULL,
  titulo VARCHAR(200) NOT NULL,
  descripcion TEXT NULL,
  cupos_disponibles INT NULL,
  horas_ofrecidas INT NULL,
  horario VARCHAR(150) NULL,
  ubicacion VARCHAR(200) NULL,
  fecha_inicio DATE NULL,
  fecha_fin DATE NULL,
  estado VARCHAR(50) NULL,
  PRIMARY KEY (id),
  KEY idx_oferta_entidad (id_entidad),
  CONSTRAINT fk_oferta_entidad
    FOREIGN KEY (id_entidad) REFERENCES entidad_receptora(id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: postulacion_convocatoria
-- Usada por: PostulacionConvocatoriaRepository / PostulacionConvocatoriaRepositoryDAOHelper
-- Campos: id, id_estudiante, id_convocatoria, fecha_postulacion, estado, motivo_rechazo
-- ------------------------------------------------------------
CREATE TABLE postulacion_convocatoria (
  id INT NOT NULL AUTO_INCREMENT,
  id_estudiante INT NOT NULL,
  id_convocatoria INT NOT NULL,
  fecha_postulacion DATE NULL,
  estado VARCHAR(50) NULL,
  motivo_rechazo TEXT NULL,
  PRIMARY KEY (id),
  KEY idx_pc_estudiante (id_estudiante),
  KEY idx_pc_convocatoria (id_convocatoria),
  CONSTRAINT fk_pc_estudiante
    FOREIGN KEY (id_estudiante) REFERENCES estudiante(id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_pc_convocatoria
    FOREIGN KEY (id_convocatoria) REFERENCES convocatoria(id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: POSTULACION_OFERTA
-- Usada por: PostulacionOfertaRepository (SQL directo, nombre en MAYÚSCULAS)
-- Campos: id, id_estudiante, id_oferta, fecha_postulacion, estado
-- ------------------------------------------------------------
CREATE TABLE POSTULACION_OFERTA (
  id BIGINT NOT NULL AUTO_INCREMENT,
  id_estudiante BIGINT NOT NULL,
  id_oferta BIGINT NOT NULL,
  fecha_postulacion DATE NULL,
  estado VARCHAR(50) NULL,
  PRIMARY KEY (id),
  KEY idx_po_estudiante (id_estudiante),
  KEY idx_po_oferta (id_oferta)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: REGISTRO_HORAS
-- Usada por: RegistroHorasRepository (SQL directo)
-- Campos: id, id_postulacion_oferta, fecha, hora_inicio, hora_fin, horas_trabajadas, descripcion_actividad, estado_validacion
-- ------------------------------------------------------------
CREATE TABLE REGISTRO_HORAS (
  id BIGINT NOT NULL AUTO_INCREMENT,
  id_postulacion_oferta BIGINT NOT NULL,
  fecha DATE NULL,
  hora_inicio VARCHAR(20) NULL,
  hora_fin VARCHAR(20) NULL,
  horas_trabajadas DOUBLE NULL,
  descripcion_actividad TEXT NULL,
  estado_validacion VARCHAR(50) NULL,
  PRIMARY KEY (id),
  KEY idx_rh_postulacion_oferta (id_postulacion_oferta),
  CONSTRAINT fk_rh_postulacion_oferta
    FOREIGN KEY (id_postulacion_oferta) REFERENCES POSTULACION_OFERTA(id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: CERTIFICADO
-- Usada por: CertificadoRepository (SQL directo)
-- Campos: id, id_estudiante, fecha_emision, horas_totales, codigo_verificacion
-- ------------------------------------------------------------
CREATE TABLE CERTIFICADO (
  id BIGINT NOT NULL AUTO_INCREMENT,
  id_estudiante BIGINT NOT NULL,
  fecha_emision DATE NULL,
  horas_totales INT NULL,
  codigo_verificacion VARCHAR(100) NULL,
  PRIMARY KEY (id),
  KEY idx_cert_estudiante (id_estudiante)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabla: validacion_firma
-- Usada por: ValidacionFirmaRepository / ValidacionFirmaRepositoryDAOHelper
-- Campos: id, id_registrohoras, id_representante, fecha_validacion, resultado, observaciones
-- Nota: columna FK es id_registrohoras (sin guion bajo) tal como espera el backend.
-- ------------------------------------------------------------
CREATE TABLE validacion_firma (
  id INT NOT NULL AUTO_INCREMENT,
  id_registrohoras BIGINT NOT NULL,
  id_representante INT NOT NULL,
  fecha_validacion DATETIME NULL,
  resultado VARCHAR(20) NOT NULL,
  observaciones TEXT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_validacion_registro (id_registrohoras),
  KEY idx_vf_representante (id_representante),
  CONSTRAINT fk_vf_registro
    FOREIGN KEY (id_registrohoras) REFERENCES REGISTRO_HORAS(id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_vf_representante
    FOREIGN KEY (id_representante) REFERENCES representante_entidad(id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT ck_validacion_resultado CHECK (resultado IN ('APROBADO', 'RECHAZADO'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- Notas de compatibilidad
-- ============================================================
-- 1) Nombres de tabla sensibles a mayúsculas/minúsculas dependen del SO/filesystem de MySQL.
--    Se usan exactamente los nombres que el backend consulta: usuario, municipio, ..., 
--    oferta_labor_social, POSTULACION_OFERTA, REGISTRO_HORAS, CERTIFICADO.
-- 2) POSTULACION_OFERTA/CERTIFICADO usan BIGINT en id/ids según entidades Java; 
--    estudiante/usuario/convocatoria usan INT. No se fuerzan FKs entre tipos distintos
--    para evitar incompatibilidades con el código actual.
-- 3) oferta_labor_social incluye fecha_inicio/fecha_fin porque existen en la entidad,
--    aunque el repositorio actual no las inserta/actualiza.
-- 4) Ajusta tipos/tamaños si tu modelo de negocio lo requiere.
