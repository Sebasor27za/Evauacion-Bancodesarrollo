CREATE TABLE dbo.TipoGarantia (
    TipoGarantia     VARCHAR(10)     NOT NULL,
    NombreGarantia   VARCHAR(50)     NOT NULL,
    CONSTRAINT PK_TipoGarantia PRIMARY KEY (TipoGarantia)
);

INSERT INTO dbo.TipoGarantia (TipoGarantia, NombreGarantia) VALUES
    ('PRE', 'Prendaria'),
    ('QUI', 'Quirografaria');