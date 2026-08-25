CREATE TABLE dbo.CuotaCredito (
    NumeroCredito         BIGINT          NOT NULL,
    NumeroCuota           INT             NOT NULL,
    Sucursal              VARCHAR(10)     NOT NULL,
    FechaVencimiento      DATE            NOT NULL,
    Capital               DECIMAL(18,2)   NOT NULL,
    Interes               DECIMAL(18,2)   NOT NULL,
    Mora                  DECIMAL(18,2)   NOT NULL DEFAULT 0,
    Pagada                CHAR(2)         NOT NULL, -- 'SI' / 'NO'
    CONSTRAINT PK_CuotaCredito PRIMARY KEY (NumeroCredito, NumeroCuota, Sucursal),
    CONSTRAINT FK_CuotaCredito_Credito FOREIGN KEY (NumeroCredito, Sucursal)
        REFERENCES dbo.Credito (NumeroCredito, Sucursal),
    CONSTRAINT CK_CuotaCredito_Pagada CHECK (Pagada IN ('SI', 'NO'))
);