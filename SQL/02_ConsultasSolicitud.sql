---------- C O N S U L T A S


--1. Solicitud de la más reciente a la más antigua
SELECT * FROM Solicitud ORDER BY fechaCreacion DESC;
Go

--2. Filtrar por estado
-------Si se necesita hacer por separado:
SELECT * FROM Solicitud WHERE estado = 'Nueva';
Go
SELECT * FROM Solicitud WHERE estado = 'En proceso';
Go
SELECT * FROM Solicitud WHERE estado = 'Resuelta';
Go
-------O si se necesita ver todos en una tabla
SELECT estado, COUNT(*) AS Total_Estados
FROM Solicitud
GROUP BY estado;
GO

--3. Contar solicitudes por prioridad
SELECT prioridad, COUNT(*) AS Total_Solicitudes
FROM Solicitud
GROUP BY prioridad;
GO

--4. Buscar títulos que contengan una palabra
SELECT * FROM Solicitud WHERE titulo LIKE '%color%';
Go


/*
  5. Índice recomendado para consultas por estado y fecha:
     Se recomienda un índice compuesto en (estado, fechaCreacion DESC), ya que permitea SQL Server 
	 ubicar primero las solicitudes del estado buscado y devolverlas ya ordenadas
     de la más reciente a la más antigua sin recorrer toda la tabla.
*/