CREATE TABLE dbo.Credito (
    NumeroCredito    BIGINT          NOT NULL,
    Sucursal         VARCHAR(10)     NOT NULL,
    EstatusCredito   VARCHAR(10)     NOT NULL,
    GarantiaCredito  VARCHAR(10)     NOT NULL,
    CONSTRAINT PK_Credito PRIMARY KEY (NumeroCredito, Sucursal),
    CONSTRAINT FK_Credito_TipoGarantia FOREIGN KEY (GarantiaCredito)
        REFERENCES dbo.TipoGarantia (TipoGarantia),
    CONSTRAINT CK_Credito_Estatus CHECK (EstatusCredito IN ('VIGENTE', 'CANCELADO'))
);