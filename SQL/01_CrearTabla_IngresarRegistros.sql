IF DB_ID('Solicitudes') IS NULL
BEGIN
    CREATE DATABASE [Solicitudes];
END
GO

USE [Solicitudes]
GO
/****** Object:  Table [dbo].[Solicitud]    Script Date: 10/12/2026 05:23:01 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Solicitud](
	[id_Solicitud] [int] IDENTITY(1,1) NOT NULL,
	[solicitante] [nvarchar](100) NOT NULL,
	[correo] [nvarchar](150) NOT NULL,
	[titulo] [nvarchar](150) NOT NULL,
	[descripcion] [nvarchar](1000) NOT NULL,
	[prioridad] [nvarchar](20) NOT NULL,
	[estado] [nvarchar](20) NOT NULL,
	[fechaCreacion] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_Solicitud] PRIMARY KEY CLUSTERED 
(
	[id_Solicitud] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Solicitud] ON 
GO
INSERT [dbo].[Solicitud] ([id_Solicitud], [solicitante], [correo], [titulo], [descripcion], [prioridad], [estado], [fechaCreacion]) VALUES (1, N'Ana López', N'ana.lopez@correo.com', N'Error al iniciar sesión', N'Al ingresar credenciales válidas el sistema muestra una pantalla en blanco.', N'Alta', N'Nueva', CAST(N'2026-12-06T09:15:00.0000000' AS DateTime2))
GO
INSERT [dbo].[Solicitud] ([id_Solicitud], [solicitante], [correo], [titulo], [descripcion], [prioridad], [estado], [fechaCreacion]) VALUES (2, N'Carlos Ruiz', N'carlos.ruiz@correo.com', N'Actualizar reporte mensual', N'Agregar la columna de totales acumulados al reporte de cierre.', N'Media', N'En proceso', CAST(N'2026-12-07T14:30:00.0000000' AS DateTime2))
GO
INSERT [dbo].[Solicitud] ([id_Solicitud], [solicitante], [correo], [titulo], [descripcion], [prioridad], [estado], [fechaCreacion]) VALUES (3, N'María Torres', N'maria.torres@correo.com', N'Ajuste de color en botón', N'Mejorar el contraste del botón de guardar en el formulario principal.', N'Baja', N'Resuelta', CAST(N'2026-12-08T11:05:00.0000000' AS DateTime2))
GO
INSERT [dbo].[Solicitud] ([id_Solicitud], [solicitante], [correo], [titulo], [descripcion], [prioridad], [estado], [fechaCreacion]) VALUES (4, N'Jorge Méndez', N'jorge.mendez@correo.com', N'Error al exportar reporte en PDF', N'El archivo descargado aparece vacío cuando se filtran más de 50 registros.', N'Alta', N'En proceso', CAST(N'2026-12-09T16:45:00.0000000' AS DateTime2))
GO
INSERT [dbo].[Solicitud] ([id_Solicitud], [solicitante], [correo], [titulo], [descripcion], [prioridad], [estado], [fechaCreacion]) VALUES (5, N'Sofía Herrera', N'sofia.herrera@correo.com', N'Solicitud de acceso a módulo', N'Habilitar permisos de solo lectura para el área de auditoría.', N'Media', N'Nueva', CAST(N'2026-12-10T08:20:00.0000000' AS DateTime2))
GO
INSERT [dbo].[Solicitud] ([id_Solicitud], [solicitante], [correo], [titulo], [descripcion], [prioridad], [estado], [fechaCreacion]) VALUES (6, N'Laura Gómez', N'laura.gomez@gmail.com', N'Acceso a plataforma', N'La plataforma no me permite el ingreso a mi perfil, creo que hay un problema con mis credenciales ', N'Alta', N'Nueva', CAST(N'2026-12-10T16:10:22.7004935' AS DateTime2))
GO
INSERT [dbo].[Solicitud] ([id_Solicitud], [solicitante], [correo], [titulo], [descripcion], [prioridad], [estado], [fechaCreacion]) VALUES (7, N'Mia Larios', N'mia.larios@gmail.com', N'Corrección de color de fondo', N'El color de fondo del banner debe ser más rojo y no naranja', N'Baja', N'En proceso', CAST(N'2026-12-10T16:13:26.0260823' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[Solicitud] OFF
GO
ALTER TABLE [dbo].[Solicitud] ADD  CONSTRAINT [DF_Solicitud_Estado]  DEFAULT ('Nueva') FOR [estado]
GO
ALTER TABLE [dbo].[Solicitud] ADD  CONSTRAINT [DF_Solicitud_FechaCreacion]  DEFAULT (sysdatetime()) FOR [fechaCreacion]
GO
ALTER TABLE [dbo].[Solicitud]  WITH CHECK ADD  CONSTRAINT [CK_Solicitud_Correo] CHECK  (([correo] like '%_@_%._%'))
GO
ALTER TABLE [dbo].[Solicitud] CHECK CONSTRAINT [CK_Solicitud_Correo]
GO
ALTER TABLE [dbo].[Solicitud]  WITH CHECK ADD  CONSTRAINT [CK_Solicitud_Estado] CHECK  (([estado]='Resuelta' OR [estado]='En proceso' OR [estado]='Nueva'))
GO
ALTER TABLE [dbo].[Solicitud] CHECK CONSTRAINT [CK_Solicitud_Estado]
GO
ALTER TABLE [dbo].[Solicitud]  WITH CHECK ADD  CONSTRAINT [CK_Solicitud_Prioridad] CHECK  (([prioridad]='Alta' OR [prioridad]='Media' OR [prioridad]='Baja'))
GO
ALTER TABLE [dbo].[Solicitud] CHECK CONSTRAINT [CK_Solicitud_Prioridad]
GO
