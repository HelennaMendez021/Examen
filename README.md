# Sistema de Solicitudes de Soporte

Aplicación web hecha con ASP.NET Core Razor Pages, Entity Framework Core y SQL Server para registrar y administrar solicitudes de soporte.

## Requisitos
- .NET SDK (compatible con el proyecto)
- SQL Server (Express o Developer)
- SQL Server Management Studio (SSMS)
- Visual Studio 2022 (opcional)

## Configuración local
1. Clonar el repositorio:
   ```bash
   git clone https://github.com/HelennaMendez021/Examen.git
   cd Examen
   ```
2. Abrir **SSMS** y ejecutar los scripts de la carpeta `/SQL` para crear la base de datos `Solicitudes`, la tabla `Solicitud` y los datos de prueba.
3. Abrir `Solicitudes/appsettings.json` y cambiar `DefaultConnection` por el nombre de tu servidor local:
   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=TU_SERVIDOR_LOCAL;Database=Solicitudes;Trusted_Connection=True;TrustServerCertificate=True;"
   }
   ```

## Pasos para ejecutar

**Desde Visual Studio:**
1. Abrir el archivo `.sln`.
2. Presionar **F5** para compilar y abrir la aplicación en el navegador.

**Desde la terminal:**
1. Entrar a la carpeta del proyecto web y ejecutar:
   ```bash
   cd Solicitudes
   dotnet restore
   dotnet run
   ```
2. Abrir en el navegador la URL local que muestre la consola.

## Limitaciones conocidas
- No tiene inicio de sesión ni control de roles; cualquier persona con la URL puede entrar a `/Usuario` y `/Administrador`.
- El listado de administrador carga todos los registros de golpe (sin paginación), por lo que podría volverse lento si la tabla crece mucho.
- El correo del solicitante se guarda solo como referencia, no envía notificaciones automáticas.
- Está configurado únicamente para entorno local (sin despliegue en producción ni logs en archivos externos).

## Funcionalidades pendientes
- Filtro combinado por estado y prioridad en la vista de administrador.
- Tabla `Responsable` con relación mediante llave foránea.
- Pruebas automatizadas para las validaciones y una bitácora de cambios o errores.

## Problemas encontrados
- Al instalar los paquetes de Entity Framework Core hubo un conflicto de versiones con el SDK de .NET; se corrigió ajustando las versiones compatibles en el proyecto.
- Hubo que ajustar la cadena de conexión en `appsettings.json` y verificar el servicio local de SQL Server para conectar correctamente con la base y sus restricciones (`CHECK` y `DEFAULT`).
- Al principio los registros nuevos no aparecían en la vista de administrador, pero se solucionó reiniciando y depurando directamente con **F5**.