# Aplicación Delphi para Android - Tomar Fotos y Guardar en SQLite

## Descripción
Esta aplicación permite tomar fotos con la cámara del dispositivo Android y guardarlas en una base de datos SQLite junto con una descripción opcional.

## Archivos del Proyecto

### 1. PhotoApp.dpr
Archivo principal del proyecto que inicializa la aplicación y crea los formularios.

### 2. uMain.pas / uMain.fmx
Formulario principal con:
- **Image1**: Muestra la vista previa de la foto tomada
- **ButtonTakePhoto**: Botón para activar la cámara
- **EditDescription**: Campo para ingresar descripción de la foto
- **ButtonSave**: Botón para guardar la foto en la base de datos
- **MemoLog**: Muestra el registro de operaciones

### 3. uDataModule.pas / uDataModule.dfm
Módulo de datos que maneja:
- Conexión a SQLite usando FireDAC
- Creación de la tabla Photos
- Guardado de fotos como BLOB

## Características

- **Toma de fotos**: Usa `TTakePhotoFromCameraAction` para acceder a la cámara
- **Almacenamiento**: Las fotos se guardan como BLOB en SQLite
- **Base de datos**: Se crea automáticamente en el directorio de documentos de la app
- **Tabla Photos**: 
  - ID (autoincremental)
  - PhotoData (BLOB)
  - Description (TEXT)
  - DateCreated (TIMESTAMP)

## Requisitos

- Delphi 10.4 Sydney o superior
- Plataforma Android configurada
- SDK de Android instalado
- Permisos de cámara en el manifiesto

## Configuración de Permisos

En el archivo `AndroidManifest.template.xml`, asegúrate de incluir:

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-feature android:name="android.hardware.camera" />
<uses-feature android:name="android.hardware.camera.autofocus" />
```

## Pasos para Compilar

1. Abrir el proyecto en Delphi IDE
2. Configurar la plataforma como Android
3. Conectar un dispositivo Android o configurar un emulador
4. Compilar y ejecutar (F9)

## Uso

1. Presionar "Tomar Foto" para abrir la cámara
2. Tomar la foto y confirmar
3. Opcionalmente agregar una descripción
4. Presionar "Guardar en BD" para almacenar la foto

## Notas Importantes

- La base de datos se crea en: `/storage/emulated/0/Android/data/[app_id]/files/photos.db`
- Las fotos se almacenan completas en la base de datos (puede crecer rápidamente)
- Para producción, considerar comprimir las imágenes antes de guardar

## Estructura de la Base de Datos

```sql
CREATE TABLE Photos (
  ID INTEGER PRIMARY KEY AUTOINCREMENT,
  PhotoData BLOB NOT NULL,
  Description TEXT,
  DateCreated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```
