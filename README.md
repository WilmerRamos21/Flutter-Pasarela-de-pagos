# Pasarela de Pagos Simulada - Flutter & Firebase (Firestore)

Este proyecto es una aplicación móvil desarrollada en **Flutter** que simula el flujo completo de una pasarela de pagos, conectándose en tiempo real con **Google Cloud Firestore** para el almacenamiento y persistencia de las transacciones. Desarrollado como un proyecto práctico de laboratorio académico.

## 🚀 Características
* **Catálogo de Productos:** Manejo de modelos dinámicos de productos con precios asignados.
* **Formulario de Pago Seguro:** Formulario de captura con validaciones nativas para el número de tarjeta, titular, fecha de expiración y CVV.
* **Simulador Algorítmico:** Simulación aleatoria del estado de la transacción (`APROBADO` / `RECHAZADO`).
* **Persistencia en la Nube:** Conexión e inserción inmediata de registros en colecciones de Firebase Firestore.
* **Arquitectura Limpia:** Separación de responsabilidades mediante Capas de Modelos, Servicios (Firebase) y Vistas (UI).

---

## 🛠️ Tecnologías Utilizadas
* **Frontend:** [Flutter SDK](https://flutter.dev/) & Dart
* **Backend / Base de datos:** [Firebase Cloud Firestore](https://firebase.google.com/)
* **Herramientas de CLI:** FlutterFire CLI para la vinculación multiplataforma (Android, iOS, Web)

---

## 📂 Estructura del Proyecto (Puntos Clave)

```text
lib/
│
├── models/
│   └── product_model.dart       # Clase de Producto y lista de ítems estáticos
│
├── screens/
│   └── formulario_pago_page.dart # Formulario de captura, lógica de simulación y UI
│
├── services/
│   ├── firebase_service.dart    # Inicialización asíncrona centralizada de Firebase
│   └── pago_service.dart        # Conexión e inserción de documentos en Firestore
│
├── firebase_options.dart        # Configuraciones generadas por FlutterFire CLI
└── main.dart                    # Punto de entrada de la aplicación
```

## ⚙️ Configuración e Instalación
### 1. Prerrequisitos
Asegúrate de tener instalado Flutter en tu sistema y herramientas de Firebase:
``` bash
npm install -g firebase-tools
firebase login
```

### 2. Clonar el repositorio
``` bash
git clone https://github.com/WilmerRamos21/Flutter-Pasarela-de-pagos.git
cd flutter_pasarela_pagos
```

### 3. Instalar dependencias de Flutter
``` bash
flutter pub get
```

### 4. Vincular tu propio proyecto de Firebase
Ejecuta el asistente de configuración para regenerar las credenciales en tu entorno local:
Si el comando corto falla, usa la ruta del cache de Dart:
``` bash
~/.pub-cache/bin/flutterfire configure
```

### Selecciona tu proyecto de la consola de Firebase y marca las plataformas (Android, iOS, Web).

## 📊 Estructura de Datos en Firestore
Los pagos se almacenan en una colección llamada pagos_simulados. Cada documento contiene la siguiente estructura NoSQL:

- producto: String (Nombre del producto adquirido)

- total: Number (Monto de la transacción)

- titular: String (Nombre del cliente)

- ultimos4: String (Últimos 4 dígitos extraídos de la tarjeta por seguridad)

- estado: String (APROBADO o RECHAZADO)

- fecha: Timestamp (FieldValue.serverTimestamp() del servidor)

## Evidencia

### Formulario y Producto
![form](screenshots/formulario.png)

----

### Pago Aprobado
![pago](screenshots/aprobado.png)

----

### Base de datos Firebase

![bd](screenshots/base.png)

## 📝 Licencia
ste proyecto fue desarrollado únicamente con fines educativos y de práctica de laboratorio. Libre de ser modificado o expandido.


