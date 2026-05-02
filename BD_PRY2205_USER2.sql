  --CASO N°2: USUARIO: PRY2205_USER2
  
  
  --CREACION DE VISTA
  CREATE OR REPLACE VIEW VW_RECALCULO_COSTOS AS
  
  SELECT 
TO_CHAR(P.pac_run, '99G999G999' ) ||'-' || P.dv_run AS "RUT_PACIENTE",
UPPER(TO_CHAR(p.apaterno ||' '|| p.amaterno ||' '|| p.pnombre)) AS "NOMBRE_PACIENTE",
s.descripcion AS "SISTEMA_SALUD",
TO_CHAR(pa.monto_consulta, '99G999G999') AS "COSTO",
bc.hr_consulta AS "HORARIO_ATENCION",
TO_CHAR(bc.fecha_bono, 'MM-YYYY') AS "FECHA_CONSULTA",
CASE 
    WHEN pa.monto_consulta BETWEEN 15000 AND 25000 
        THEN TO_CHAR(ROUND(pa.monto_consulta * 1.15), 'FM99G999G999')
    WHEN pa.monto_consulta > 25000 
        THEN TO_CHAR(ROUND(pa.monto_consulta * 1.20), 'FM99G999G999')
    ELSE 
        TO_CHAR(pa.monto_consulta, 'FM99G999G999')
END AS "REAJUSTE"

FROM syn_pac p
INNER JOIN syn_sal s ON (p.sal_id = s.sal_id)
INNER JOIN syn_bo_co bc ON (p.pac_run = bc.pac_run)
INNER JOIN syn_pg pa ON (bc.id_bono = pa.id_bono)
 WHERE 
EXTRACT(YEAR FROM bc.fecha_bono) = EXTRACT(YEAR FROM SYSDATE) - 1
  AND bc.hr_consulta > '17:15'
  AND s.sal_id IN (
        SELECT sal_id 
        FROM syn_sal 
        WHERE descripcion LIKE 'Tramo%' 
           OR descripcion IN ('Banmedica', 'Consalud', 'Mas Vida', 'Colmena', 'Cruz Blanca')
    )
ORDER BY "RUT_PACIENTE" ASC, "FECHA_CONSULTA" ASC;


--SELECT A LA VISTA MODO FUNCIONAL
SELECT *
FROM VW_RECALCULO_COSTOS;


  