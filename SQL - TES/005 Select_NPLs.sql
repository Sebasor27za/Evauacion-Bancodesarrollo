SET STATISTICS IO ON;
DECLARE @FechaCorte      DATE = CAST(GETDATE() AS DATE);
DECLARE @TipoGarantia    VARCHAR(10) = 'PRE';      
DECLARE @EstatusCredito  VARCHAR(20) = 'VIGENTE';
DECLARE @EstadoPagada    VARCHAR(5)  = 'NO';

SELECT
    d.BandaMorosidad,
    COUNT(*)             AS NumeroCuotas,
    SUM(cc.Capital)       AS CapitalVencido
FROM dbo.CuotaCredito AS cc
INNER JOIN dbo.Credito AS c
    ON  c.NumeroCredito = cc.NumeroCredito
    AND c.Sucursal      = cc.Sucursal
CROSS APPLY (
    SELECT DATEDIFF(DAY, cc.FechaVencimiento, @FechaCorte) AS DiasVencido
) AS x
CROSS APPLY (
    SELECT CASE
        WHEN x.DiasVencido BETWEEN 1   AND 30  THEN '01. 1-30 días'
        WHEN x.DiasVencido BETWEEN 31  AND 90  THEN '02. 31-90 días'
        WHEN x.DiasVencido BETWEEN 91  AND 180 THEN '03. 91-180 días'
        WHEN x.DiasVencido BETWEEN 181 AND 360 THEN '04. 181-360 días'
        WHEN x.DiasVencido > 360               THEN '05. Mayor a 360 días'
    END AS BandaMorosidad
) AS d
WHERE cc.Pagada          = @EstadoPagada
  AND c.GarantiaCredito   = @TipoGarantia
  AND c.EstatusCredito    = @EstatusCredito
  AND cc.FechaVencimiento < @FechaCorte
GROUP BY d.BandaMorosidad
ORDER BY d.BandaMorosidad;
SET STATISTICS IO OFF;