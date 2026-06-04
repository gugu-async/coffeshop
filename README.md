# coffeShop UI

Una aplicación móvil moderna, intuitiva y visualmente atractiva desarrollada en **Flutter**, diseñada para la exploración y gestión de pedidos en una repostería premium. 

Este proyecto se enfoca en ofrecer una experiencia de usuario (UX) excepcional y fluida, implementando layouts dinámicos, microinteracciones y animaciones suaves para guiar al usuario desde el descubrimiento del producto hasta la preparación de la orden.

### Demo en Video
🎬 [Haz clic aquí para ver el video demostrativo de la aplicación](https://x.com/gugu_async/status/1695235117059301433)

### Inspiración del Diseño
La interfaz de usuario se desarrolló tomando como base el diseño publicado en **Dribbble**. Puedes ver la referencia visual aquí:

![Diseño de Referencia](https://cdn.dribbble.com/userupload/9309945/file/original-16a70323098c7b8bd5e1084b39b41ae9.jpg?resize=752x&vertical=center) 

* **Concepto de Referencia:** [Ver Shot en Dribbble](https://dribbble.com/shots/22277649-Coffee-Shop-App)


> ⚠️ **Nota de Propósito:** Este repositorio es una **Prueba de Concepto (PoC)** enfocada en el desarrollo de la interfaz de usuario (UI/UX), arquitecturas limpias de presentación y manejo de estado dinámico. Siéntete libre de clonarlo, bifurcarlo (*fork*) y utilizar el código como base para tus propios desarrollo

---

## 🚀 Características Clave (UI/UX)

La aplicación está dividida en módulos clave diseñados bajo flujos de navegación optimizados y con soporte completo para **Tema Claro y Tema Oscuro**:

### 1. Pantalla de Exploración y Descubrimiento (Home)
- **Filtros Dinámicos:** Segmentación rápida por categorías principales (Bebidas y Postres).
- **Tarjetas de Producto Enriquecidas:** Visualización en cuadrícula o lista que incluye:
  - Imagen de alta fidelidad del producto.
  - Nombre comercial y precio base.
  - **Indicadores de Oferta:** Etiquetas visuales para destacar promociones especiales.
  - **Sistema de Calificación:** Recomendación basada en estrellas de reputación.
  - **Interacción Rápida:** Botón dedicado para marcar el producto como favorito de forma inmediata.

### 2. Vista de Detalle Avanzada del Producto
- **Descripción Expandida:** Información detallada e ingredientes base del postre o bebida.
- **Selector de Cantidad:** Control intuitivo para incrementar o decrementar las unidades del pedido.
- **Configuración de Tamaño:** Selección de dimensiones o porciones (Chico, Mediano, Grande).
- **Modificadores e Ingredientes Adicionales:** Opciones personalizables con costo extra (añadir queso, canela, crema, entre otros).
- **Cálculo Reactivo en Tiempo Real:** Visualización instantánea del costo total acumulado según la cantidad y los *toppings* seleccionados.
- **Microinteracciones:** Botón "Agregar a la compra" integrado con una animación suave y fluida al ser presionado para confirmar la acción.

### 3. Pantalla de Favoritos
- Panel centralizado que recupera y muestra exclusivamente los productos que el usuario ha marcado como favoritos, permitiendo un acceso directo a sus opciones recurrentes.

### 4. Gestión de Carrito y Checkout (Lista de Compras)
- **Lista de Pedidos:** Visualización de los artículos seleccionados con sus respectivas especificaciones.
- **Control de Artículos:** Opción rápida para eliminar ítems o cancelar la intención de compra de un producto específico antes de procesar.
- **Módulo de Cupones:** Campo interactivo para aplicar cupones de descuento, reflejando la deducción en el desglose final.
- **Resumen Financiero:** Visualización clara del subtotal, descuentos aplicados y el gran total a pagar.
- **Llamado a la Acción (CTA):** Botón estilizado "Ordenar Ahora" para finalizar el flujo comercial de la interfaz.
---

## 🛠️ Requisitos del Sistema y Tecnologías

El proyecto saca provecho de las optimizaciones modernas del lenguaje Dart, específicamente de los **Constructor Tear-offs** (inferencia de tipos en constructores implícitos como funciones de primera clase). Debido a esto, se establecen los siguientes requisitos mínimos de SDK:

- **Dart SDK:** `>= 2.15.0`
- **Flutter SDK:** `>= 2.8.0`

### Dependencias Principales

- **[Flutter Riverpod](https://pub.dev/packages/flutter_riverpod):** Utilizado para la gestión del estado global del tema (`ThemeMode`), garantizando desacoplamiento, testabilidad y renderizado eficiente.

```yaml
dependencies:
  flutter:
    sdk: flutter
  go_router: ^17.3.0
  flutter_riverpod: ^3.3.1
  riverpod_annotation: ^4.0.2
  google_fonts: ^8.1.0
  flutter_svg: ^2.3.0
```