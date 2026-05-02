--CASO N°3

--CREACION DE SINONIMO PRIVADO
CREATE OR REPLACE SYNONYM syn_men FOR medico;
CREATE OR REPLACE SYNONYM syn_cg FOR cargo;
CREATE OR REPLACE SYNONYM syn_bo_co FOR bono_consulta;



--CREACION DE VISTA
CREATE OR REPLACE VIEW VW_AUM_MEDICO_X_CARGO AS 

SELECT 
TO_CHAR(m.rut_med, '99G999G999' ) ||'-' || m.dv_run AS "RUT_MEDICO",
TO_CHAR(c.nombre) AS "CARGO",
TO_CHAR(m.sueldo_base, '99G999G999') AS "SUELDO_ACTUAL",
TO_CHAR(m.sueldo_base + TRUNC(m.sueldo_base * 0.15), '99G999G999') AS "SUELDO_AUMENTADO"

FROM syn_men m
INNER JOIN syn_cg c ON (m.car_id = c.car_id)
LEFT JOIN syn_bo_co bc ON (m.rut_med = bc.rut_med)
WHERE UPPER(c.nombre) LIKE '%ATENCIÓN%'
GROUP BY m.rut_med, m.dv_run, c.nombre, m.sueldo_base
ORDER BY "SUELDO_AUMENTADO" DESC;

--SELECT A LA VISTA MODO FUNCIONAL
SELECT *
FROM VW_AUM_MEDICO_X_CARGO;



--ÍNDICE CON FUNCIÓN (para UPPER)
CREATE INDEX idx_cargo_nombre ON cargo (UPPER(nombre));

--ÍNDICE NORMAL (para búsquedas directas)
CREATE INDEX idx_medico_car_id ON medico(car_id);

CREATE INDEX idx_bono_consulta_rut_med ON bono_consulta(rut_med);

















