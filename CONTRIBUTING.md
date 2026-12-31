# Cómo contribuir

Las correcciones y los ejemplos nuevos son bienvenidos.

1. Haz un fork del repositorio y crea una rama a partir de `main`.
2. Haz tus cambios siguiendo las pautas de abajo.
3. Comprueba que todo compila (necesitas Visual Studio con C++):

   ```powershell
   powershell -ExecutionPolicy Bypass -File .github/scripts/build.ps1
   ```

4. Abre un pull request explicando qué cambia y por qué.

## Pautas

- **No muevas ni renombres las carpetas existentes**: los enlaces y los proyectos de Visual Studio dependen de sus nombres.
- Cada ejemplo va en su propia carpeta en la raíz, con un solo programa.
- Empieza el código con un comentario que diga qué demuestra o qué ejercicio resuelve.
- Agrega el ejemplo a la tabla de su tema en el [README](README.md).
- No subas binarios ni carpetas `Debug`, `Release`, `x64` o `.vs`; el `.gitignore` ya los excluye.
- Guarda los archivos Markdown en UTF-8.

## Reportar un error

Abre un [issue](https://github.com/brian-emarquez/C-Plus-Plus-Course/issues) con la carpeta del ejemplo, tu compilador y el mensaje de error completo.
