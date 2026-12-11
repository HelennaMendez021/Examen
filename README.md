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
   git clone [https://github.com/HelennaMendez021/Examen.git](https://github.com/HelennaMendez021/Examen.git)
   cd Examen
   ```
2. Abrir **SSMS** y ejecutar el script `SQL/01_CrearTabla_IngresarRegistros.sql` para crear la base de datos `Solicitudes`, la tabla `Solicitud` y los datos de prueba. El archivo `SQL/02_ConsultasSolicitud.sql` incluye las consultas de ejemplo.
3. Abre `Solicitudes/appsettings.json` y actualiza `DefaultConnection` con el nombre de tu servidor local:
   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=TU_SERVIDOR_LOCAL;Database=Solicitudes;Trusted_Connection=True;TrustServerCertificate=True;"
   }
   ```

## Pasos para ejecutar
**Desde Visual Studio:**
1. Abrir el archivo `Solicitudes.slnx`.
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

## Funcionalidades pendientes
- **Filtro combinado en pantalla:** No se implementó el filtro combinado por estado y prioridad en la vista de administrador (opcional).
- **Tabla de responsables:** No se agregó la tabla `Responsable` ni su relación con llave foránea (opcional).
- **Pruebas automatizadas y bitácora:** Quedaron pendientes las pruebas unitarias de validación y el registro de errores en archivo o tabla de bitácora (opcionales).
- **Paginación y autenticación:** El listado muestra todos los registros sin paginación y no cuenta con inicio de sesión por roles.

## Problemas encontrados
- Al configurar Entity Framework Core surgieron diferencias de versión entre los paquetes NuGet y el SDK instalado, lo cual se resolvió ajustando las versiones compatibles en el proyecto.
- Se presentaron ajustes iniciales con la cadena de conexión en `appsettings.json` y con la verificación del servicio local de SQL Server para asegurar que las restricciones (`CHECK` y `DEFAULT`) funcionaran correctamente.
- Al principio los registros nuevos no aparecían en la vista de administrador porque estaba corriendo una compilación anterior del proyecto; se solucionó deteniendo la ejecución y volviendo a compilar desde Visual Studio.