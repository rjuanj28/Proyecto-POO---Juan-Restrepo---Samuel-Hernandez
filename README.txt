Cabrita Sakura - Gestión de Usuarios, Productos y Categorías
Descripción

Cabrita Sakura es una aplicación de consola desarrollada en Java con Spring Boot para la gestión de usuarios, productos y categorías. La aplicación permite:

 - Registrar y gestionar usuarios con información básica (nombre, email, rol, estado de cuenta, dirección y teléfono).
 - CRUD de productos asociados a categorías.
 - CRUD de categorías.
 - Listados claros con los IDs para facilitar actualizaciones y eliminaciones.
 - Validaciones en la entrada de datos para evitar inconsistencias.

⚠️ Nota: Otras tablas presentes en la base de datos (carrito, compra, desarrollador_producto, fabrica, linea_carrito, linea_compra, trabajador_esclavizado) no tienen lógica CRUD implementada aún.

Requisitos

 - IDE recomendado: IntelliJ IDEA (por facilidad de importación y ejecución).
 - Java Development Kit (JDK): versión 24.
 - Base de datos MySQL: Se recomienda usar XAMPP para gestionar el servidor MySQL.

Configuración de la base de datos

 - Abrir XAMPP y arrancar MySQL.
 - Importar el archivo SQL proporcionado que crea la base de datos y todas las tablas necesarias.

Asegurate que tu archivo application.properties de Spring Boot con los datos correctos de la base de datos:

spring.datasource.url=jdbc:mysql://localhost:3306/cabrita_sakura
spring.datasource.username=root
spring.datasource.password=
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true


🔹 No es necesario crear la base de datos manualmente, el script SQL se encarga de ello.

Ejecución del proyecto

 - Abrir el proyecto en IntelliJ IDEA.
 - Verificar que el JDK 24 esté configurado en Project Structure → Project → Project SDK.
 - Ejecutar la clase Main.java como aplicación de Spring Boot.

En la consola se mostrará el menú principal:

--- MENÚ PRINCIPAL ---
1. Registrar usuario
2. Iniciar sesión
0. Salir


Seguir las instrucciones de la consola para crear usuarios, productos y categorías, o listar y actualizar los existentes.

Consideraciones

 - IDs visibles: Todos los listados muestran los IDs de usuarios, productos y categorías para facilitar actualizaciones o eliminaciones.
 - Validaciones: Todos los campos obligatorios y numéricos se validan antes de guardar.
 - Extensible: Se pueden agregar nuevas categorías o tipos de usuarios sin modificar la lógica principal.
 - Tablas sin CRUD: Las tablas adicionales (carrito, compra, etc.) están presentes en la base de datos pero no tienen funcionalidad implementada aún.