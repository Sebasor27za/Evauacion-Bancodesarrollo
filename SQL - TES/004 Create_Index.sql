CREATE NONCLUSTERED INDEX IX_CuotaCredito_Pendientes
    ON dbo.CuotaCredito (Pagada, FechaVencimiento)
    INCLUDE (NumeroCredito, Sucursal, Capital);

CREATE NONCLUSTERED INDEX IX_Credito_Vigente_Prendaria
    ON dbo.Credito (EstatusCredito, GarantiaCredito)
    INCLUDE (NumeroCredito, Sucursal);
