/*
SCRIPT DE CREACIÓN — SMARTBIDS DW

Requisito: PostgreSQL 18.

INSTRUCCIONES:
1. En pgAdmin, crear una base de datos vacía llamada smartbids_dw.
2. Abrir Query Tool conectado a esa base.
3. Abrir este archivo y ejecutarlo completo con F5.

El script crea esquemas, tablas, relaciones, restricciones,
índices y vistas materializadas. No incluye datos.

Las vistas materializadas se crean sin poblar;
deben refrescarse después de cargar los datos.
*/

-- A continuación, el script de estructura exportado.



--
-- PostgreSQL database dump
--


-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-12-02 21:29:29

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 6 (class 2615 OID 65907)
-- Name: dw; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA dw;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 65908)
-- Name: dim_comprador; Type: TABLE; Schema: dw; Owner: -
--

CREATE TABLE dw.dim_comprador (
    comprador_key integer NOT NULL,
    comprador_organismo_codigo bigint CONSTRAINT dim_comprador_codigo_organismo_publico_not_null NOT NULL,
    comprador_organismo_nombre character varying(200),
    comprador_sector character varying(100),
    comprador_comuna character varying(100),
    comprador_region character varying(100),
    comprador_org_sigla character varying(50),
    comprador_provincia character varying(100),
    comprador_pais character varying(100)
);


--
-- TOC entry 221 (class 1259 OID 65915)
-- Name: dim_comprador_comprador_key_seq; Type: SEQUENCE; Schema: dw; Owner: -
--

ALTER TABLE dw.dim_comprador ALTER COLUMN comprador_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME dw.dim_comprador_comprador_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 222 (class 1259 OID 65916)
-- Name: dim_fecha; Type: TABLE; Schema: dw; Owner: -
--

CREATE TABLE dw.dim_fecha (
    fecha_key integer NOT NULL,
    fecha date NOT NULL,
    dia smallint,
    dia_semana smallint,
    nombre_dia character varying(10),
    nombre_dia_corto character varying(3),
    mes smallint,
    nombre_mes character varying(10),
    nombre_mes_corto character varying(3),
    trimestre smallint,
    semestre smallint,
    anio smallint,
    anio_mes character varying(7),
    es_fin_semana boolean
);


--
-- TOC entry 223 (class 1259 OID 65921)
-- Name: dim_fecha_fecha_key_seq; Type: SEQUENCE; Schema: dw; Owner: -
--

CREATE SEQUENCE dw.dim_fecha_fecha_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 3528 (class 0 OID 0)
-- Dependencies: 223
-- Name: dim_fecha_fecha_key_seq; Type: SEQUENCE OWNED BY; Schema: dw; Owner: -
--

ALTER SEQUENCE dw.dim_fecha_fecha_key_seq OWNED BY dw.dim_fecha.fecha_key;


--
-- TOC entry 224 (class 1259 OID 65922)
-- Name: dim_fecha_fecha_key_seq1; Type: SEQUENCE; Schema: dw; Owner: -
--

ALTER TABLE dw.dim_fecha ALTER COLUMN fecha_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME dw.dim_fecha_fecha_key_seq1
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 65923)
-- Name: dim_producto; Type: TABLE; Schema: dw; Owner: -
--

CREATE TABLE dw.dim_producto (
    producto_key integer NOT NULL,
    producto_codigo character varying(12) CONSTRAINT dim_producto_codigo_producto_not_null NOT NULL,
    producto_descripcion character varying(300) CONSTRAINT dim_producto_producto_nombre_not_null NOT NULL,
    producto_grupo character varying(100),
    producto_nivel1 character varying(200),
    producto_nivel2 character varying(200),
    producto_nivel3 character varying(200),
    producto_nivel4 character varying(200),
    nombre_unidad_medida character varying(100)
);


--
-- TOC entry 226 (class 1259 OID 65931)
-- Name: dim_producto_producto_key_seq; Type: SEQUENCE; Schema: dw; Owner: -
--

ALTER TABLE dw.dim_producto ALTER COLUMN producto_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME dw.dim_producto_producto_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 227 (class 1259 OID 65932)
-- Name: dim_proveedor; Type: TABLE; Schema: dw; Owner: -
--

CREATE TABLE dw.dim_proveedor (
    proveedor_key integer NOT NULL,
    proveedor_nombre character varying(250),
    proveedor_comuna character varying(100),
    proveedor_region character varying(100),
    proveedor_pais character varying(100),
    proveedor_provincia character varying(100),
    proveedor_actividad_econ character varying(300),
    proveedor_rubro character varying(200),
    proveedor_subrubro character varying(200),
    proveedor_codigo bigint
);


--
-- TOC entry 228 (class 1259 OID 65938)
-- Name: dim_proveedor_proveedor_key_seq; Type: SEQUENCE; Schema: dw; Owner: -
--

ALTER TABLE dw.dim_proveedor ALTER COLUMN proveedor_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME dw.dim_proveedor_proveedor_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 229 (class 1259 OID 65939)
-- Name: dim_tipo_orden_compra; Type: TABLE; Schema: dw; Owner: -
--

CREATE TABLE dw.dim_tipo_orden_compra (
    tipo_orden_compra_key integer NOT NULL,
    codigo_tipo integer NOT NULL,
    codigo_abreviado_tipo_oc character varying(20),
    descripcion_tipo_oc character varying(250)
);


--
-- TOC entry 230 (class 1259 OID 65944)
-- Name: dim_tipo_orden_compra_tipo_orden_compra_key_seq; Type: SEQUENCE; Schema: dw; Owner: -
--

ALTER TABLE dw.dim_tipo_orden_compra ALTER COLUMN tipo_orden_compra_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME dw.dim_tipo_orden_compra_tipo_orden_compra_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 65945)
-- Name: fact_orden_compra; Type: TABLE; Schema: dw; Owner: -
--

CREATE TABLE dw.fact_orden_compra (
    fecha_key integer CONSTRAINT fact_orden_compra_detalle_fecha_key_not_null NOT NULL,
    proveedor_key integer CONSTRAINT fact_orden_compra_detalle_proveedor_key_not_null NOT NULL,
    comprador_key integer CONSTRAINT fact_orden_compra_detalle_comprador_key_not_null NOT NULL,
    tipo_orden_compra_key integer CONSTRAINT fact_orden_compra_detalle_tipo_orden_compra_key_not_null NOT NULL,
    producto_key integer CONSTRAINT fact_orden_compra_detalle_producto_key_not_null NOT NULL,
    monto_neto numeric,
    impuesto numeric,
    monto_bruto numeric,
    cantidad_productos numeric,
    precio_unitario numeric,
    cantidad_ordenes_compra integer,
    cantidad_items integer,
    costo numeric,
    descuento numeric,
    monto_item_origen numeric,
    monto_item_pesos numeric,
    monto_item_utm numeric,
    total_oc_procesadas bigint,
    monto_total_procesado_clp numeric
);


--
-- TOC entry 235 (class 1259 OID 70453)
-- Name: mv_compradores_periodo; Type: MATERIALIZED VIEW; Schema: dw; Owner: -
--

CREATE MATERIALIZED VIEW dw.mv_compradores_periodo AS
 WITH base AS (
         SELECT d.anio,
            d.mes,
            (((d.mes - 1) / 3) + 1) AS trimestre,
            (((d.mes - 1) / 6) + 1) AS semestre,
            f.comprador_key,
            f.proveedor_key,
            f.monto_bruto,
            f.cantidad_items
           FROM (dw.fact_orden_compra f
             JOIN dw.dim_fecha d USING (fecha_key))
        )
 SELECT
        CASE
            WHEN (GROUPING(anio) = 1) THEN 'historico'::text
            WHEN (GROUPING(mes) = 0) THEN 'mensual'::text
            WHEN (GROUPING(trimestre) = 0) THEN 'trimestral'::text
            WHEN (GROUPING(semestre) = 0) THEN 'semestral'::text
            ELSE 'anual'::text
        END AS gran,
        CASE
            WHEN (GROUPING(anio) = 1) THEN ''::text
            WHEN (GROUPING(mes) = 0) THEN (((anio)::text || '-'::text) || lpad((mes)::text, 2, '0'::text))
            WHEN (GROUPING(trimestre) = 0) THEN (((anio)::text || '-T'::text) || (trimestre)::text)
            WHEN (GROUPING(semestre) = 0) THEN (((anio)::text || '-S'::text) || (semestre)::text)
            ELSE (anio)::text
        END AS periodo,
    comprador_key,
    sum(monto_bruto) AS monto,
    sum(cantidad_items) AS items,
    count(DISTINCT proveedor_key) AS proveedores
   FROM base
  GROUP BY GROUPING SETS ((anio, mes, comprador_key), (anio, trimestre, comprador_key), (anio, semestre, comprador_key), (anio, comprador_key), (comprador_key))
  WITH NO DATA;


--
-- TOC entry 232 (class 1259 OID 70411)
-- Name: mv_kpi_periodo; Type: MATERIALIZED VIEW; Schema: dw; Owner: -
--

CREATE MATERIALIZED VIEW dw.mv_kpi_periodo AS
 WITH base AS (
         SELECT d.anio,
            d.mes,
            (((d.mes - 1) / 3) + 1) AS trimestre,
            (((d.mes - 1) / 6) + 1) AS semestre,
            f.monto_bruto,
            f.cantidad_items,
            f.producto_key,
            f.proveedor_key,
            f.comprador_key,
            f.total_oc_procesadas
           FROM (dw.fact_orden_compra f
             JOIN dw.dim_fecha d USING (fecha_key))
        )
 SELECT
        CASE
            WHEN (GROUPING(anio) = 1) THEN 'historico'::text
            WHEN (GROUPING(mes) = 0) THEN 'mensual'::text
            WHEN (GROUPING(trimestre) = 0) THEN 'trimestral'::text
            WHEN (GROUPING(semestre) = 0) THEN 'semestral'::text
            ELSE 'anual'::text
        END AS gran,
        CASE
            WHEN (GROUPING(anio) = 1) THEN ''::text
            WHEN (GROUPING(mes) = 0) THEN (((anio)::text || '-'::text) || lpad((mes)::text, 2, '0'::text))
            WHEN (GROUPING(trimestre) = 0) THEN (((anio)::text || '-T'::text) || (trimestre)::text)
            WHEN (GROUPING(semestre) = 0) THEN (((anio)::text || '-S'::text) || (semestre)::text)
            ELSE (anio)::text
        END AS periodo,
    COALESCE(sum(monto_bruto), (0)::numeric) AS monto,
    COALESCE(sum(cantidad_items), (0)::bigint) AS items,
    count(DISTINCT producto_key) AS productos,
    count(DISTINCT proveedor_key) AS proveedores,
    count(DISTINCT comprador_key) AS compradores,
        CASE
            WHEN (GROUPING(anio) = 1) THEN COALESCE(max(total_oc_procesadas), (0)::bigint)
            ELSE NULL::bigint
        END AS ordenes
   FROM base
  GROUP BY GROUPING SETS ((anio, mes), (anio, trimestre), (anio, semestre), (anio), ())
  WITH NO DATA;


--
-- TOC entry 233 (class 1259 OID 70425)
-- Name: mv_productos_mes_grupo; Type: MATERIALIZED VIEW; Schema: dw; Owner: -
--

CREATE MATERIALIZED VIEW dw.mv_productos_mes_grupo AS
 SELECT d.anio,
    d.mes,
    p.producto_grupo,
    sum(f.monto_neto) AS monto,
    sum(f.cantidad_items) AS items
   FROM ((dw.fact_orden_compra f
     JOIN dw.dim_fecha d USING (fecha_key))
     JOIN dw.dim_producto p USING (producto_key))
  GROUP BY d.anio, d.mes, p.producto_grupo
  WITH NO DATA;


--
-- TOC entry 234 (class 1259 OID 70439)
-- Name: mv_proveedores_periodo; Type: MATERIALIZED VIEW; Schema: dw; Owner: -
--

CREATE MATERIALIZED VIEW dw.mv_proveedores_periodo AS
 WITH base AS (
         SELECT d.anio,
            d.mes,
            (((d.mes - 1) / 3) + 1) AS trimestre,
            (((d.mes - 1) / 6) + 1) AS semestre,
            f.proveedor_key,
            f.comprador_key,
            f.monto_bruto,
            f.cantidad_items
           FROM (dw.fact_orden_compra f
             JOIN dw.dim_fecha d USING (fecha_key))
        )
 SELECT
        CASE
            WHEN (GROUPING(anio) = 1) THEN 'historico'::text
            WHEN (GROUPING(mes) = 0) THEN 'mensual'::text
            WHEN (GROUPING(trimestre) = 0) THEN 'trimestral'::text
            WHEN (GROUPING(semestre) = 0) THEN 'semestral'::text
            ELSE 'anual'::text
        END AS gran,
        CASE
            WHEN (GROUPING(anio) = 1) THEN ''::text
            WHEN (GROUPING(mes) = 0) THEN (((anio)::text || '-'::text) || lpad((mes)::text, 2, '0'::text))
            WHEN (GROUPING(trimestre) = 0) THEN (((anio)::text || '-T'::text) || (trimestre)::text)
            WHEN (GROUPING(semestre) = 0) THEN (((anio)::text || '-S'::text) || (semestre)::text)
            ELSE (anio)::text
        END AS periodo,
    proveedor_key,
    sum(monto_bruto) AS monto,
    sum(cantidad_items) AS items,
    count(DISTINCT comprador_key) AS organismos
   FROM base
  GROUP BY GROUPING SETS ((anio, mes, proveedor_key), (anio, trimestre, proveedor_key), (anio, semestre, proveedor_key), (anio, proveedor_key), (proveedor_key))
  WITH NO DATA;


--
-- TOC entry 3332 (class 2606 OID 65971)
-- Name: dim_comprador dim_comprador_pkey; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_comprador
    ADD CONSTRAINT dim_comprador_pkey PRIMARY KEY (comprador_key);


--
-- TOC entry 3336 (class 2606 OID 65973)
-- Name: dim_fecha dim_fecha_fecha_key; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_fecha
    ADD CONSTRAINT dim_fecha_fecha_key UNIQUE (fecha);


--
-- TOC entry 3338 (class 2606 OID 65975)
-- Name: dim_fecha dim_fecha_pkey; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_fecha
    ADD CONSTRAINT dim_fecha_pkey PRIMARY KEY (fecha_key);


--
-- TOC entry 3340 (class 2606 OID 65977)
-- Name: dim_producto dim_producto_codigo_producto_key; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_producto
    ADD CONSTRAINT dim_producto_codigo_producto_key UNIQUE (producto_codigo);


--
-- TOC entry 3342 (class 2606 OID 65979)
-- Name: dim_producto dim_producto_pkey; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_producto
    ADD CONSTRAINT dim_producto_pkey PRIMARY KEY (producto_key);


--
-- TOC entry 3348 (class 2606 OID 65981)
-- Name: dim_proveedor dim_proveedor_pkey; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_proveedor
    ADD CONSTRAINT dim_proveedor_pkey PRIMARY KEY (proveedor_key);


--
-- TOC entry 3353 (class 2606 OID 65983)
-- Name: dim_tipo_orden_compra dim_tipo_orden_compra_codigo_tipo_key; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_tipo_orden_compra
    ADD CONSTRAINT dim_tipo_orden_compra_codigo_tipo_key UNIQUE (codigo_tipo);


--
-- TOC entry 3355 (class 2606 OID 65985)
-- Name: dim_tipo_orden_compra dim_tipo_orden_compra_pkey; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_tipo_orden_compra
    ADD CONSTRAINT dim_tipo_orden_compra_pkey PRIMARY KEY (tipo_orden_compra_key);


--
-- TOC entry 3357 (class 2606 OID 65987)
-- Name: fact_orden_compra fact_orden_compra_detalle_pkey; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.fact_orden_compra
    ADD CONSTRAINT fact_orden_compra_detalle_pkey PRIMARY KEY (fecha_key, proveedor_key, comprador_key, tipo_orden_compra_key, producto_key);


--
-- TOC entry 3334 (class 2606 OID 65989)
-- Name: dim_comprador uq_dim_comprador_codigo; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_comprador
    ADD CONSTRAINT uq_dim_comprador_codigo UNIQUE (comprador_organismo_codigo);


--
-- TOC entry 3346 (class 2606 OID 65991)
-- Name: dim_producto uq_dim_producto_codigo; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_producto
    ADD CONSTRAINT uq_dim_producto_codigo UNIQUE (producto_codigo);


--
-- TOC entry 3351 (class 2606 OID 65993)
-- Name: dim_proveedor uq_dim_proveedor_codigo; Type: CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.dim_proveedor
    ADD CONSTRAINT uq_dim_proveedor_codigo UNIQUE (proveedor_codigo);


--
-- TOC entry 3358 (class 1259 OID 65994)
-- Name: idx_detalle_comprador; Type: INDEX; Schema: dw; Owner: -
--

CREATE INDEX idx_detalle_comprador ON dw.fact_orden_compra USING btree (comprador_key);


--
-- TOC entry 3359 (class 1259 OID 65995)
-- Name: idx_detalle_fecha; Type: INDEX; Schema: dw; Owner: -
--

CREATE INDEX idx_detalle_fecha ON dw.fact_orden_compra USING btree (fecha_key);


--
-- TOC entry 3360 (class 1259 OID 65996)
-- Name: idx_detalle_proveedor; Type: INDEX; Schema: dw; Owner: -
--

CREATE INDEX idx_detalle_proveedor ON dw.fact_orden_compra USING btree (proveedor_key);


--
-- TOC entry 3361 (class 1259 OID 65997)
-- Name: idx_fact_producto; Type: INDEX; Schema: dw; Owner: -
--

CREATE INDEX idx_fact_producto ON dw.fact_orden_compra USING btree (producto_key);


--
-- TOC entry 3362 (class 1259 OID 65998)
-- Name: idx_fact_tipo_oc; Type: INDEX; Schema: dw; Owner: -
--

CREATE INDEX idx_fact_tipo_oc ON dw.fact_orden_compra USING btree (tipo_orden_compra_key);


--
-- TOC entry 3343 (class 1259 OID 65999)
-- Name: idx_producto_categoria; Type: INDEX; Schema: dw; Owner: -
--

CREATE INDEX idx_producto_categoria ON dw.dim_producto USING btree (producto_grupo);


--
-- TOC entry 3344 (class 1259 OID 66000)
-- Name: idx_producto_rubros; Type: INDEX; Schema: dw; Owner: -
--

CREATE INDEX idx_producto_rubros ON dw.dim_producto USING btree (producto_nivel1, producto_nivel2, producto_nivel3);


--
-- TOC entry 3349 (class 1259 OID 66001)
-- Name: idx_proveedor_nombre; Type: INDEX; Schema: dw; Owner: -
--

CREATE INDEX idx_proveedor_nombre ON dw.dim_proveedor USING btree (proveedor_nombre);


--
-- TOC entry 3366 (class 1259 OID 70460)
-- Name: ux_mv_compradores_periodo; Type: INDEX; Schema: dw; Owner: -
--

CREATE UNIQUE INDEX ux_mv_compradores_periodo ON dw.mv_compradores_periodo USING btree (gran, periodo, comprador_key);


--
-- TOC entry 3363 (class 1259 OID 70418)
-- Name: ux_mv_kpi_periodo; Type: INDEX; Schema: dw; Owner: -
--

CREATE UNIQUE INDEX ux_mv_kpi_periodo ON dw.mv_kpi_periodo USING btree (gran, periodo);


--
-- TOC entry 3364 (class 1259 OID 70432)
-- Name: ux_mv_productos_mes_grupo; Type: INDEX; Schema: dw; Owner: -
--

CREATE UNIQUE INDEX ux_mv_productos_mes_grupo ON dw.mv_productos_mes_grupo USING btree (anio, mes, producto_grupo) NULLS NOT DISTINCT;


--
-- TOC entry 3365 (class 1259 OID 70446)
-- Name: ux_mv_proveedores_periodo; Type: INDEX; Schema: dw; Owner: -
--

CREATE UNIQUE INDEX ux_mv_proveedores_periodo ON dw.mv_proveedores_periodo USING btree (gran, periodo, proveedor_key);


--
-- TOC entry 3367 (class 2606 OID 66002)
-- Name: fact_orden_compra fk_oc_comprador; Type: FK CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.fact_orden_compra
    ADD CONSTRAINT fk_oc_comprador FOREIGN KEY (comprador_key) REFERENCES dw.dim_comprador(comprador_key);


--
-- TOC entry 3368 (class 2606 OID 66007)
-- Name: fact_orden_compra fk_oc_fecha; Type: FK CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.fact_orden_compra
    ADD CONSTRAINT fk_oc_fecha FOREIGN KEY (fecha_key) REFERENCES dw.dim_fecha(fecha_key);


--
-- TOC entry 3369 (class 2606 OID 66012)
-- Name: fact_orden_compra fk_oc_producto; Type: FK CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.fact_orden_compra
    ADD CONSTRAINT fk_oc_producto FOREIGN KEY (producto_key) REFERENCES dw.dim_producto(producto_key);


--
-- TOC entry 3370 (class 2606 OID 66017)
-- Name: fact_orden_compra fk_oc_proveedor; Type: FK CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.fact_orden_compra
    ADD CONSTRAINT fk_oc_proveedor FOREIGN KEY (proveedor_key) REFERENCES dw.dim_proveedor(proveedor_key);


--
-- TOC entry 3371 (class 2606 OID 66022)
-- Name: fact_orden_compra fk_oc_tipo_oc; Type: FK CONSTRAINT; Schema: dw; Owner: -
--

ALTER TABLE ONLY dw.fact_orden_compra
    ADD CONSTRAINT fk_oc_tipo_oc FOREIGN KEY (tipo_orden_compra_key) REFERENCES dw.dim_tipo_orden_compra(tipo_orden_compra_key);


-- Completed on 2026-12-02 21:29:44

--
-- PostgreSQL database dump complete
--



