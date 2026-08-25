USE EvaluacionCartera;

INSERT INTO dbo.Credito (NumeroCredito, Sucursal, EstatusCredito, GarantiaCredito) VALUES
    (3001, '001', 'VIGENTE',   'PRE'),
    (3002, '001', 'VIGENTE',   'QUI'),
    (3003, '001', 'CANCELADO', 'PRE');

INSERT INTO dbo.CuotaCredito (NumeroCredito, NumeroCuota, Sucursal, FechaVencimiento, Capital, Interes, Mora, Pagada) VALUES
    (3001, 1, '001', DATEADD(DAY, -15,  CAST(GETDATE() AS DATE)), 1000.00, 50.00, 5.00,  'NO'), -- banda 1-30
    (3001, 2, '001', DATEADD(DAY, -60,  CAST(GETDATE() AS DATE)), 1500.00, 60.00, 12.00, 'NO'), -- banda 31-90
    (3001, 3, '001', DATEADD(DAY, -120, CAST(GETDATE() AS DATE)), 2000.00, 70.00, 25.00, 'NO'), -- banda 91-180
    (3001, 4, '001', DATEADD(DAY, -200, CAST(GETDATE() AS DATE)), 2500.00, 80.00, 40.00, 'NO'), -- banda 181-360
    (3001, 5, '001', DATEADD(DAY, -400, CAST(GETDATE() AS DATE)), 3000.00, 90.00, 60.00, 'NO'), -- banda >360
    (3001, 6, '001', DATEADD(DAY, -10,  CAST(GETDATE() AS DATE)), 999999.00, 0.00, 0.00, 'SI'), -- ya pagada, NO debe salir
    (3002, 1, '001', DATEADD(DAY, -45, CAST(GETDATE() AS DATE)), 5000.00, 100.00, 20.00, 'NO'),
    (3003, 1, '001', DATEADD(DAY, -50, CAST(GETDATE() AS DATE)), 7000.00, 100.00, 20.00, 'NO');
