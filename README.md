# Pulso Radio

Visualizador de audio para Windows con espectro radial o de barras, portadas dinámicas y letras sincronizadas.

## Empezar

1. En **Releases**, descarga `Pulso-Radio-v0.1.0-Windows-x64.zip`.
2. Extrae el ZIP y abre `PulsoRadio.exe`.
3. Reproduce música con tu reproductor habitual. **Órbita** y **Barras** son dos vistas del mismo espectro.
4. Para ver letras, abre **Letras → Activar búsqueda automática (LRCLIB)**. Puedes cargar un archivo `.lrc` o corregir el desfase en pasos de 0,5 s.

Arrastra un borde o la esquina inferior derecha de cada panel para cambiar su tamaño, o su encabezado para moverlo. **Restablecer** vuelve al diseño original y **Fijar ventana** lo mantiene encima de otras aplicaciones.

## Compatibilidad

Primera versión probada en Windows 11 de 64 bits. Requiere .NET Framework 4.x (4.8 recomendado) y Windows PowerShell 5.1; no usa npm, Python ni paquetes NuGet. El ejecutable no incluye firma de editor. Windows puede mostrar un aviso al abrirlo: verifica el origen y el SHA-256 de la versión antes de ejecutarla.

El espectro lee la mezcla de la salida predeterminada de Windows mediante WASAPI. La portada, el título, el artista y el tiempo dependen de lo que publique el reproductor en los controles multimedia de Windows. Algunas aplicaciones o pistas no ofrecen todos esos datos; algunas salidas protegidas no se pueden analizar. La cobertura de letras depende de LRCLIB y de la versión de la canción.

## Privacidad

No usa el micrófono, no graba audio y no recopila telemetría. El audio se procesa localmente. La búsqueda en [LRCLIB](https://lrclib.net/docs) está desactivada al abrir la app. Si la activas, se envían el título, el artista y, si se conoce, la duración. **Consultar esta canción en Genius** abre una búsqueda en el navegador solo si la eliges. Los archivos LRC se leen en tu equipo y no se incluyen en la distribución.

El diseño de paneles se guarda en `%LOCALAPPDATA%\PulsoRadio\Diseno.ini`.

## Compilar

En Windows, desde la carpeta del proyecto:

```powershell
.\build.ps1 -Test -Package
```

El resultado queda en `dist\`. **-Test** prueba el análisis de archivos LRC sin consultar Internet. **-Package** crea el ZIP portátil y el archivo de comprobación SHA-256.

- `src/Pulso.cs`: aplicación Windows Forms, captura y análisis, interfaz y letras.
- `src/Media.ps1`: lee la sesión multimedia de Windows. El compilador la integra en el ejecutable.

Esta distribución no incluye música, portadas, letras comerciales ni credenciales. Pulso Radio es un proyecto independiente y no está afiliado a los servicios mencionados.
