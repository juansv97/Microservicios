-- Registros tabla TIPO FESTIVO
INSERT INTO TipoFestivo(Id, Tipo) VALUES(1, 'Fijo');
INSERT INTO TipoFestivo(Id, Tipo) VALUES(2, 'Ley Puente Festivo');
INSERT INTO TipoFestivo(Id, Tipo) VALUES(3, 'Basado en Pascua');
INSERT INTO TipoFestivo(Id, Tipo) VALUES(4, 'Basado en Pascua y Ley Puente Festivo');
INSERT INTO TipoFestivo(Id, Tipo) VALUES(5, 'Ley Puente Festivo Viernes');

ALTER SEQUENCE secuencia_tipofestivo RESTART WITH 6;

-- Registros tabla PAIS
INSERT INTO Pais (Id, Nombre) VALUES(1,'COLOMBIA'), (2,'ARGENTINA'), (3,'BOLIVIA'), (4,'BRASIL'), (5,'CANADA'), (6,'COSTA RICA'), (7,'REPUBLICA DOMINICANA'), (8,'CUBA'), (9,'CHILE'), (10,'ECUADOR'), (11,'ESTADOS UNIDOS DE AMÉRICA'), (12,'GUATEMALA'), (13,'HONDURAS'), (14,'MÉXICO'), (15,'NICARAGUA'), (16,'PANAMA'), (17,'PARAGUAY'), (18,'PERU'), (19,'URUGUAY'), (20,'VENEZUELA'), (21,'ESPAÑA');

ALTER SEQUENCE secuencia_pais RESTART WITH 22;

-- Registros tabla FESTIVO
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 1, 1, 'Año nuevo', 1, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 6, 1, 'Santos Reyes', 2, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 19, 3, 'San José', 2, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 0, 0, 'Jueves Santo', 3, -3);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 0, 0, 'Viernes Santo', 3, -2);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 0, 0, 'Domingo de Pascua', 3, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 1, 5, 'Día del Trabajo', 1, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 0, 0, 'Ascensión del Señor', 4, 40);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 0, 0, 'Corpus Christi', 4, 61);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 0, 0, 'Sagrado Corazón de Jesús', 4, 68);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 29, 6, 'San Pedro y San Pablo', 2, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 20, 7, 'Independencia Colombia', 1, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 7, 8, 'Batalla de Boyacá', 1, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 15, 8, 'Asunción de la Virgen', 2, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 12, 10, 'Día de la Raza', 2, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 1, 11, 'Todos los santos', 2, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 11, 11, 'Independencia de Cartagena', 2, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 8, 12, 'Inmaculada Concepción', 1, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(1, 25, 12, 'Navidad', 1, 0);

INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 1, 1, 'Año nuevo', 1, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 0, 0, 'Carnaval 1', 3, -43);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 0, 0, 'Carnaval 2', 3, -42);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 0, 0, 'Viernes Santo', 3, -2);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 1, 5, 'Día del Trabajo', 5, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 24, 5, 'Batalla de Pichincha', 1, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 10, 8, 'Primer Grito de Independencia', 5, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 9, 10, 'Independencia de Guayaquil', 5, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 2, 11, 'Día de los Difuntos', 5, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 3, 11, 'Independencia de Cuenca', 5, 0);
INSERT INTO Festivo (IdPais, Dia, Mes, Nombre, IdTipo, DiasPascua) VALUES(10, 25, 12, 'Navidad', 5, 0);

-- Registros tabla TIPO
INSERT INTO Tipo(Id, Tipo) VALUES(1, 'Día laboral');
INSERT INTO Tipo(Id, Tipo) VALUES(2, 'Fin de Semana');
INSERT INTO Tipo(Id, Tipo) VALUES(3, 'Día festivo');

ALTER SEQUENCE secuencia_tipo RESTART WITH 4;

-- Registros de USUARIO
INSERT INTO Usuario (Usuario, Nombre, Clave) VALUES ('frayosorio', 'Fray León Osorio Rivera', '123');