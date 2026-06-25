Prueba Técnica Bresme - Catálogo E-commerce

Hola. Esta es mi solución a la prueba técnica. He desarrollado una aplicación multiplataforma (Web y Mobile) usando Flutter para la gestión de catálogo, filtros avanzados, carrito de compras persistente y checkout simulado.


🚀 Características Principales

Listado de Productos: Carga eficiente desde JSON local con soporte para imágenes (placeholders dinámicos).

Filtros Avanzados: Búsqueda por texto, categoría, subcategoría y marca con actualización reactiva en tiempo real.

Carrito Persistente: Uso de Hive_ce para guardar el carrito localmente. 

Los datos se mantienen incluso al recargar la web o cerrar la app.

Checkout Simulado: Formulario de envío y resumen de pedido con cálculo automático de IVA (21%).

Automatización: Script en Python para la generación masiva de imágenes personalizadas.
Solución Implementada: Para garantizar una entrega funcional y robusta sin depender de la estabilidad del DOM de la web externa, desarrollé un script en Python (automation/scrape_images.py) que genera placeholders dinámicos personalizados. Este script toma la Marca y Descripción de cada producto y crea una imagen única vía API (placehold.co).
Resultado:
Cobertura: 100% de los productos tienen imagen identificativa.
Mantenibilidad: Si cambia un nombre en el Excel, la imagen se actualiza automáticamente al rerunear el script.
Rendimiento: Carga instantánea sin peticiones externas pesadas a la web de Bresme.

Testing: Pruebas de integración básicas para validar el renderizado inicial y la carga de datos.

🛠️ Tecnologías Utilizadas

Frontend: Flutter 3.29.2 (Dart), GetX (State Management & Navigation).
Persistencia: Hive_ce (NoSQL local para Web/Mobile).
Imágenes: CachedNetworkImage + Script de automatización Python.
Arquitectura: Modular inspirada en Clean Architecture + MvvM (Controller, Data, Domain, Page, Widgets).
⚙️ Instalación y Ejecución

Requisitos

Flutter SDK instalado.
Python 3.x (para el script de imágenes).
Pasos

Clonar el repositorio.
Instalar dependencias:
bash

flutter pub get

Ejecutar la app:
Móvil: flutter run
Web: flutter run -d chrome


🧠 Notas Técnicas y Arquitectura

De Web a App Móvil

Al usar Flutter, el 95% del código es compartido. La principal diferencia radica en la persistencia: en Web usamos localStorage/IndexedDB (automático con Hive CE), mientras que en móvil usamos el sistema de archivos nativo. La navegación también se adapta: URLs reales en web vs pila de navegación en móvil.
Estrategia Offline

La app es offline-first. Gracias a Hive CE, tanto el catálogo (caché inicial) como el carrito son accesibles sin conexión. Si mañana conectamos una API real, la estrategia sería: mostrar datos locales instantáneamente y actualizar en segundo plano.



📱 Bonus: App Móvil Nativa (+10 puntos)

Dado que esta solución está desarrollada en Flutter, el mismo código base funciona como aplicación nativa para iOS y Android sin necesidad de reescritura.

-iOS: Compila nativamente usando Swift/Objective-C (generado por Flutter).
-Android: Compila nativamente usando Kotlin/Java (generado por Flutter).

Para probar la versión móvil:
 Conecta un dispositivo o abre un emulador.
 Ejecuta flutter run.
 La app detectará automáticamente el entorno móvil y ajustará la navegación y el almacenamiento (Hive) al sistema de archivos nativo.


¿Qué cambiaría en un entorno productivo?

Unificar el stack tecnológico con Dart en el Backend: Utilizaría frameworks como Shelf. Esto permitiría compartir modelos de datos y lógica de validación entre el cliente y el servidor, reduciendo drásticamente la deuda técnica y los tiempos de desarrollo.

Migrar el JSON local a una API REST con paginación real.

Implementar autenticación JWT para el checkout.


Usaria un servicio de imágenes CDN en lugar de placeholders.


🤖 Cuestionario sobre Uso de IA

Soy honesto: uso IA para analizar los requerimientos. Me ayuda a acelerar tareas repetitivas, pero la lógica final siempre la decido yo.

¿Qué herramientas usas? Principalmente Qwen, ChatGPT, Kimi.
Un prompt que me haya salvado: "Necesito un script en Python que lea un archivo JSON de productos, extraiga el EAN13 y la descripción, e intente obtener la URL de la imagen desde la web del cliente. Si el scraping falla por protecciones del sitio, quiero que genere automáticamente una URL de placeholder dinámica usando la marca y el nombre del producto para asegurar que la UI nunca quede vacía."

¿Cuándo NO uso IA? En la estructura de carpetas y en la toma de decisiones arquitectónicas importantes. Ahí prefiero confiar en mi criterio para mantener el proyecto simple y bajo mi control.

¿Cuándo rechacé una respuesta de la IA? Me sugirió usar SharedPreferences para el carrito. Lo rechacé porque Hive es mucho más eficiente para listas de objetos y está mejor preparado para Web.

¿Cómo verifico las "alucinaciones"? Siempre analizo y pruebo el código. Si no compila o no hace lo que espero, leo la documentación oficial de la librería. La IA es una guía, no la verdad absoluta.


Mis 3 reglas de oro con la IA:
Entender cada línea que copio.
Mantener el control total del proyecto.
Siempre dudar de sus resultados.