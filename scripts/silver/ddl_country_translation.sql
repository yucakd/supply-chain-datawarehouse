/*
===============================================================================
Reference Table: Country name translation
===============================================================================
Maps Spanish country names to English. Names already in English are not listed,
use COALESCE in silver.
===============================================================================
*/

USE SupplyChainWarehouse;
GO

-- Drop the table if it exists 
IF OBJECT_ID('silver.country_translation', 'U') IS NOT NULL
    DROP TABLE silver.country_translation;
GO

CREATE TABLE silver.country_translation (
    country_original  NVARCHAR(100) NOT NULL PRIMARY KEY,  -- original name 
    country_english   NVARCHAR(100) NOT NULL               -- English name 
);
GO

INSERT INTO silver.country_translation (country_original, country_english)
VALUES
    (N'Afganistán', N'Afghanistan'),
    (N'Alemania', N'Germany'),
    (N'Arabia Saudí', N'Saudi Arabia'),
    (N'Argelia', N'Algeria'),
    (N'Azerbaiyán', N'Azerbaijan'),
    (N'Bangladés', N'Bangladesh'),
    (N'Baréin', N'Bahrain'),
    (N'Bélgica', N'Belgium'),
    (N'Belice', N'Belize'),
    (N'Benín', N'Benin'),
    (N'Bielorrusia', N'Belarus'),
    (N'Bosnia y Herzegovina', N'Bosnia and Herzegovina'),
    (N'Botsuana', N'Botswana'),
    (N'Brasil', N'Brazil'),
    (N'Bután', N'Bhutan'),
    (N'Camboya', N'Cambodia'),
    (N'Camerún', N'Cameroon'),
    (N'Chipre', N'Cyprus'),
    (N'Corea del Sur', N'South Korea'),
    (N'Costa de Marfil', N'Ivory Coast'),
    (N'Croacia', N'Croatia'),
    (N'Dinamarca', N'Denmark'),
    (N'Egipto', N'Egypt'),
    (N'Emiratos Árabes Unidos', N'United Arab Emirates'),
    (N'Eslovaquia', N'Slovakia'),
    (N'Eslovenia', N'Slovenia'),
    (N'España', N'Spain'),
    (N'Estados Unidos', N'United States'),
    (N'Etiopía', N'Ethiopia'),
    (N'Filipinas', N'Philippines'),
    (N'Finlandia', N'Finland'),
    (N'Francia', N'France'),
    (N'Gabón', N'Gabon'),
    (N'Grecia', N'Greece'),
    (N'Guadalupe', N'Guadeloupe'),
    (N'Guayana Francesa', N'French Guiana'),
    (N'Guinea Ecuatorial', N'Equatorial Guinea'),
    (N'Haití', N'Haiti'),
    (N'Hungría', N'Hungary'),
    (N'Irak', N'Iraq'),
    (N'Irán', N'Iran'),
    (N'Irlanda', N'Ireland'),
    (N'Italia', N'Italy'),
    (N'Japón', N'Japan'),
    (N'Jordania', N'Jordan'),
    (N'Kazajistán', N'Kazakhstan'),
    (N'Kenia', N'Kenya'),
    (N'Kirguistán', N'Kyrgyzstan'),
    (N'Lesoto', N'Lesotho'),
    (N'Líbano', N'Lebanon'),
    (N'Libia', N'Libya'),
    (N'Lituania', N'Lithuania'),
    (N'Luxemburgo', N'Luxembourg'),
    (N'Macedonia', N'North Macedonia'),
    (N'Malasia', N'Malaysia'),
    (N'Marruecos', N'Morocco'),
    (N'Martinica', N'Martinique'),
    (N'México', N'Mexico'),
    (N'Moldavia', N'Moldova'),
    (N'Myanmar (Birmania)', N'Myanmar'),
    (N'Níger', N'Niger'),
    (N'Noruega', N'Norway'),
    (N'Nueva Zelanda', N'New Zealand'),
    (N'Omán', N'Oman'),
    (N'Países Bajos', N'Netherlands'),
    (N'Pakistán', N'Pakistan'),
    (N'Panamá', N'Panama'),
    (N'Papúa Nueva Guinea', N'Papua New Guinea'),
    (N'Perú', N'Peru'),
    (N'Polonia', N'Poland'),
    (N'Reino Unido', N'United Kingdom'),
    (N'República Centroafricana', N'Central African Republic'),
    (N'República Checa', N'Czech Republic'),
    (N'República de Gambia', N'Gambia'),
    (N'República del Congo', N'Republic of the Congo'),
    (N'República Democrática del Congo', N'Democratic Republic of the Congo'),
    (N'República Dominicana', N'Dominican Republic'),
    (N'Ruanda', N'Rwanda'),
    (N'Rumania', N'Romania'),
    (N'Rusia', N'Russia'),
    (N'Sáhara Occidental', N'Western Sahara'),
    (N'Sierra Leona', N'Sierra Leone'),
    (N'Singapur', N'Singapore'),
    (N'Siria', N'Syria'),
    (N'Suazilandia', N'Eswatini'),
    (N'SudAfrica', N'South Africa'),
    (N'Sudán', N'Sudan'),
    (N'Sudán del Sur', N'South Sudan'),
    (N'Suecia', N'Sweden'),
    (N'Suiza', N'Switzerland'),
    (N'Surinam', N'Suriname'),
    (N'Tailandia', N'Thailand'),
    (N'Taiwán', N'Taiwan'),
    (N'Tayikistán', N'Tajikistan'),
    (N'Trinidad y Tobago', N'Trinidad and Tobago'),
    (N'Túnez', N'Tunisia'),
    (N'Turkmenistán', N'Turkmenistan'),
    (N'Turquía', N'Turkey'),
    (N'Ucrania', N'Ukraine'),
    (N'Uzbekistán', N'Uzbekistan'),
    (N'Yibuti', N'Djibouti'),
    (N'Zimbabue', N'Zimbabwe');
GO

-- Row count check, expected 102 
SELECT COUNT(*) AS row_count FROM silver.country_translation;
GO