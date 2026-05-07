# Blueprint de la Aplicación Florería Ajolote

## Descripción General

La Florería Ajolote es una aplicación de comercio electrónico desarrollada en Flutter que permite a los usuarios comprar flores y a los administradores gestionar el inventario y los empleados.

## Estructura del Proyecto

El proyecto sigue una arquitectura limpia, separando la lógica de negocio, la interfaz de usuario y los servicios.

- **`lib/`**: Directorio principal del código fuente.
  - **`main.dart`**: Punto de entrada de la aplicación.
  - **`models/`**: Contiene los modelos de datos (ej. `flower_model.dart`, `employee_model.dart`).
  - **`screens/`**: Contiene las diferentes pantallas de la aplicación, organizadas por roles (admin, user, auth).
  - **`services/`**: Contiene los servicios de la aplicación (ej. `auth_service.dart`, `firestore_service.dart`).
  - **`widgets/`**: Contiene los widgets reutilizables (ej. `custom_header.dart`, `custom_footer.dart`).
  - **`router/`**: Contiene la configuración de la navegación con `go_router`.
  - **`theme/`**: Contiene la configuración del tema de la aplicación.

## Características Implementadas

- **Autenticación de usuarios:**
  - Inicio de sesión y registro con Firebase Auth.
  - Redirección basada en el rol del usuario (administrador o cliente).
- **Panel de administrador:**
  - Dashboard con estadísticas en tiempo real (número de flores y empleados).
  - Gestión de empleados (CRUD completo).
  - Gestión de flores (CRUD completo).
- **Panel de cliente:**
  - Pantalla de inicio que muestra las flores disponibles en una cuadrícula.
  - Navegación básica con una barra de navegación inferior.
- **Servicios genéricos:**
  - `FirestoreService` genérico para interactuar con cualquier colección de Firestore.
- **Diseño y tema:**
  - Tema personalizado con una paleta de colores y fuentes consistentes.
  - Widgets reutilizables para el encabezado y el pie de página.

## Plan de Desarrollo

- **Funcionalidad del carrito de compras:**
  - Implementar la lógica para añadir flores al carrito de compras.
  - Crear una pantalla para el carrito de compras donde los usuarios puedan ver y modificar su pedido.
  - Integrar un proceso de pago.
- **Perfil de usuario:**
  - Crear una pantalla de perfil donde los usuarios puedan ver y actualizar su información.
  - Mostrar el historial de pedidos del usuario.
- **Mejoras en la interfaz de usuario:**
  - Añadir animaciones y transiciones para mejorar la experiencia de usuario.
  - Mejorar el diseño de la pantalla de detalles de la flor.
- **Notificaciones:**
  - Implementar notificaciones push para informar a los usuarios sobre el estado de sus pedidos.
- **Pruebas:**
  - Añadir pruebas unitarias y de widgets para asegurar la calidad del código.
