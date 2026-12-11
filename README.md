# Sistema de Solicitudes de Soporte

Aplicación web desarrollada con ASP.NET Core Razor Pages, Entity Framework Core y SQL Server para el registro y administración de solicitudes.

## Requisitos
- .NET SDK (compatible con el proyecto).
- SQL Server (Express o Developer).
- SQL Server Management Studio (SSMS).
- Visual Studio 2022 (opcional).

## Configuración local
1. Clona el repositorio en tu equipo:
   ```bash
   git clone https://github.com/HelennaMendez021/Examen.git
   cd Solicitudes
   ```
2. Abre **SSMS** y ejecuta los scripts de la carpeta `/SQL` para crear la base de datos `Solicitudes`, la tabla `Solicitud` y los datos de prueba.
3. Abre `Solicitudes/appsettings.json` y actualiza `DefaultConnection` con el nombre de tu servidor local:
   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=TU_SERVIDOR_LOCAL;Database=Solicitudes;Trusted_Connection=True;TrustServerCertificate=True;"
   }
   ```

## Pasos para ejecutar
**Desde Visual Studio:**
1. Abre el archivo `.sln`.
2. Presiona **F5** para compilar y abrir la aplicación en el navegador.

**Desde la terminal:**
1. Entra a la carpeta del proyecto web y ejecuta:
   ```bash
   cd Solicitudes
   dotnet restore
   dotnet run
   ```
2. Abre en tu navegador la URL local que muestre la consola.

## Limitaciones conocidas
- **Sin autenticación ni roles:** No cuenta con inicio de sesión; cualquier usuario con acceso a la URL puede entrar a `/Usuario` y `/Administrador`.
- **Sin paginación:** El listado de administrador carga todos los registros a la vez, lo cual puede volverse lento si la tabla crece mucho.
- **Sin envío de correos:** El correo del solicitante se guarda solo como referencia, sin notificaciones automáticas.
- **Uso local:** La configuración actual está pensada para desarrollo local y no incluye despliegue en producción ni logs en archivos externos.
