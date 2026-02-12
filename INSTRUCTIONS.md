# Instrucciones para Finalizar y Ejecutar la App LearnCode

¡Hola! He terminado de construir la interfaz de usuario de tu aplicación LearnCode basándome en las capturas de pantalla que me proporcionaste. Todas las pantallas principales están creadas con los datos estáticos que se veían en los diseños.

Para que la aplicación se vea exactamente como en el diseño (especialmente las fuentes) y para que puedas ejecutarla, por favor sigue estos dos pasos:

---

### Paso 1: Añadir la Fuente "Poppins"

La interfaz está configurada para usar la fuente "Poppins", pero necesita ser añadida al proyecto.

1.  **Descarga la Fuente**:
    *   Ve a Google Fonts: [fonts.google.com/specimen/Poppins](https://fonts.google.com/specimen/Poppins)
    *   Haz clic en **"Download family"** para descargar los archivos de la fuente.

2.  **Crea la Carpeta y Copia los Archivos**:
    *   Dentro de la carpeta del proyecto `learncode_app`, crea una nueva carpeta llamada `assets`.
    *   Dentro de `assets`, crea otra carpeta llamada `fonts`.
    *   Descomprime el archivo que descargaste y copia los archivos de la fuente que desees (por ejemplo, `Poppins-Regular.ttf`, `Poppins-Bold.ttf`, `Poppins-Medium.ttf`, etc.) en la carpeta `learncode_app/assets/fonts/`.

3.  **Actualiza el archivo `pubspec.yaml`**:
    *   Abre el archivo `pubspec.yaml` que está en la raíz de `learncode_app`.
    *   Busca la sección que dice `# To add assets to your application...` y descomenta o añade la sección `assets:`.
    *   Busca la sección que dice `# To add custom fonts to your application...` y descomenta o añade la sección de `fonts` de la siguiente manera, asegurándote de que la indentación sea correcta.

    ```yaml
    flutter:
      uses-material-design: true

      # Para añadir assets (imágenes, etc.)
      # assets:
      #   - assets/images/a_dot_burr.jpeg

      # Para añadir fuentes personalizadas
      fonts:
        - family: Poppins
          fonts:
            - asset: assets/fonts/Poppins-Regular.ttf
            - asset: assets/fonts/Poppins-Medium.ttf
              weight: 500
            - asset: assets/fonts/Poppins-Bold.ttf
              weight: 700
            # Añade aquí más estilos si los necesitas (Light, Italic, etc.)
    ```

    **Importante**: La indentación en los archivos `YAML` es muy estricta. Asegúrate de que `fonts:` esté al mismo nivel que `uses-material-design:`.

---

### Paso 2: Ejecutar la Aplicación

Una vez que hayas añadido la fuente, ¡estás listo para probar la app!

1.  **Abre tu Terminal**.
2.  **Navega a la carpeta del proyecto**:
    ```bash
    cd learncode_app
    ```
3.  **Ejecuta la aplicación**:
    *   **Para verla en el navegador (Chrome):**
        ```bash
        flutter run -d chrome
        ```
    *   **Para verla en un emulador de Android** (asegúrate de tener uno abierto desde Android Studio):
        ```bash
        flutter run
        ```

¡Y eso es todo! Verás la aplicación que hemos construido. Desde aquí, el siguiente paso sería conectar la app a un backend real para gestionar usuarios, lecciones y progreso.

Ha sido un placer trabajar en este proyecto. ¡Espero que te guste el resultado!
