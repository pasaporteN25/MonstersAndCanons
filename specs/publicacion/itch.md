# Subir Monsters & Canons 1.0.0 a itch.io (T601, RF-758, RF-759, D-240)

Lo sube **Lucas** desde su cuenta. Ningún agente publica ni sube nada en su nombre (T239). Los textos de la página están en `pagina.md` y las notas de la versión, en `notas-version-1.0.md`.

## 1 · Los tres archivos

Se arman desde `main` actualizado, en la carpeta del proyecto (PowerShell, con Godot 4.7.2 y sus plantillas de exportación instaladas):

```powershell
godot --headless --import
godot --headless --path . --export-release "Web" build/web/index.html
godot --headless --path . --export-release "Windows Desktop" build/MonstersCanons.exe
godot --headless --path . --export-release "Linux" build/MonstersCanons.x86_64
```

Y se comprimen con la versión en el nombre:

```powershell
Compress-Archive -Force -Path build/web/* -DestinationPath build/MonstersCanons-1.0.0-web.zip
Compress-Archive -Force -Path build/MonstersCanons.exe -DestinationPath build/MonstersCanons-1.0.0-windows.zip
Compress-Archive -Force -Path build/MonstersCanons.x86_64 -DestinationPath build/MonstersCanons-1.0.0-linux.zip
```

| Archivo | Qué es | Cómo se marca en itch |
|---|---|---|
| `MonstersCanons-1.0.0-web.zip` | `index.html`, `index.js`, `index.wasm`, `index.pck` y los íconos, **sueltos en la raíz del ZIP** (no dentro de una carpeta) | ✔ *This file will be played in the browser* |
| `MonstersCanons-1.0.0-windows.zip` | `MonstersCanons.exe` (un solo archivo, con todo adentro) | ✔ Windows |
| `MonstersCanons-1.0.0-linux.zip` | `MonstersCanons.x86_64` (un solo archivo). El ZIP de Windows no guarda el permiso de ejecución: quien lo baja hace `chmod +x MonstersCanons.x86_64` | ✔ Linux |

## 2 · Crear el proyecto en itch.io

*Dashboard → Create new project*:

1. **Title:** Monsters & Canons. **Project URL:** la que propone itch (por ejemplo `monsters-canons`).
2. **Short description:** la de `pagina.md`.
3. **Classification:** Games. **Kind of project:** **HTML** (así la página muestra el juego para jugar en el navegador; los descargables se agregan igual).
4. **Release status:** Released. **Pricing:** *No payments* (o *$0 or donate*, si querés aceptar donaciones).
5. **Uploads:** subir los tres ZIP y marcar cada uno como dice la tabla.
6. **Embed options** (aparecen al marcar el ZIP web):
   - **Viewport dimensions:** 1280 × 720.
   - ✔ **Mobile friendly** solo si querés que se ofrezca en el celular (ver «Límites»). Orientación: *Landscape*.
   - ✔ **Fullscreen button**.
   - ✘ **SharedArrayBuffer support**: **no hace falta** (la exportación es sin hilos, D-240).
   - **Frame options:** *Click to launch in fullscreen* es opcional; con *Embed in page* se juega dentro de la página.
7. **Details:** descripción larga, género *Strategy*, etiquetas de `pagina.md`, idioma español, **Made with: Godot**, y las capturas (1280 × 720).
8. **Visibility:** primero **Draft**, abrir la página, jugar un nivel en el navegador y bajar los dos descargables; recién después pasar a **Public**.

## 3 · Antes de pasar a Public

- La web arranca, el menú principal **no** muestra «Salir» y se juega con mouse y teclado.
- Al recargar la página, el progreso sigue (se guarda en el navegador).
- Opciones dice **«Versión 1.0.0»** y al primer arranque aparecen las **Novedades 1.0** sin el rótulo «Borrador».

## 4 · Límites conocidos (D-240)

- **Guardado en la web:** vive en el almacenamiento de ese navegador para el sitio de itch. Borrar los datos del sitio, usar una ventana privada o cambiar de navegador lo pierde. No pasa al descargable ni al revés.
- **Celular en el navegador:** arranca con la interfaz de PC; en Opciones se puede elegir «Interfaz: Celular». Para el celular, lo recomendado es la app de Google Play.
- **Mapas de la comunidad en la web:** el editor funciona, pero no hay una carpeta visible para agregar mapas de otras personas.
- **Windows SmartScreen:** el `.exe` no está firmado, así que Windows puede avisar «Windows protegió su PC» → *Más información* → *Ejecutar de todas formas*. Conviene decirlo en la página.
- **Peso:** la web baja unos 100 MB la primera vez (el navegador la guarda en caché).

## 5 · Actualizaciones

Para una versión nueva: subir `config/version` (RF-554), agregar su entrada en Novedades (RF-605), exportar de nuevo y **reemplazar** cada archivo en *Edit game → Uploads* (o usar **butler**, la herramienta de línea de comandos de itch, que sube solo lo que cambió: `butler push build/web usuario/monsters-canons:web --userversion 1.0.1`).
