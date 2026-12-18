# SexyIRC — material de la Mac App Store

Material para publicar **SexyIRC 1.0** en la Mac App Store (pago único, sin suscripción ni compras dentro de la app).
El código de la app está en [eddyv73/sexyirc](https://github.com/eddyv73/sexyirc); nada de este repo entra en el build.

| Ruta | Qué es |
|---|---|
| [`app-store-connect.md`](app-store-connect.md) | Checklist con la respuesta exacta para cada sección de App Store Connect: categorías, precio, clasificación por edad, privacidad, exportación, notas para App Review, guía 1.2 y riesgos. Empieza aquí. |
| `metadata/es-MX/`, `metadata/en-US/` | Un archivo por campo, listo para copiar y pegar: `name`, `subtitle`, `promotional_text`, `description`, `keywords`, `release_notes`, `support_url`, `marketing_url`, `privacy_url`. Español es el idioma principal. |
| [`check-limits.sh`](check-limits.sh) | Comprueba los límites de App Store Connect (nombre 2–30, subtítulo 30, texto promocional 170, descripción 4000, palabras clave 100 bytes sin espacios tras las comas, URLs https). |
| `screenshots/es-MX/<talla>/` | Capturas con un titular arriba, en español. |
| `screenshots/en-US/<talla>/` | Las mismas con el titular en inglés (la interfaz sigue en español). |
| `screenshots/raw/<talla>/` | La ventana sola, sin titular. |
| [`privacy-policy.md`](privacy-policy.md) | Política de privacidad (es + en). Su enlace es la URL de privacidad que va en App Store Connect. |

Tallas: `2880x1800` (la que se sube) y `1440x900`. Ambas 16:10, PNG sin canal alfa, como pide Apple.

## Capturas

| Archivo | Titular (es / en) | Qué muestra |
|---|---|---|
| `01-chat.png` | IRC rápido, hecho para el teclado / Fast IRC, built for the keyboard | `#dev` con conversación, menciones resaltadas, árbol de dos redes, lista de nicks |
| `02-palette.png` | Ctrl+K: salta a cualquier canal o red / Ctrl+K: jump to any channel or network | La paleta abierta, con los buffers sin leer primero |
| `03-channels.png` | Descubre canales con /list / Discover channels with /list | El panel de `/list` con 20 canales ordenados por usuarios |
| `04-network.png` | TLS, SASL y proxy SOCKS5 por red / TLS, SASL and SOCKS5 proxy per network | El diálogo de editar red sobre la ventana |
| `05-dcc.png` | Privados, WHOIS y DCC directo / Private chats, WHOIS and direct DCC | Un privado con WHOIS y una oferta DCC `[aceptar] [rechazar]` |
| `06-accents.png` | Una terminal moderna, cuatro acentos / A modern terminal, four accents | `#música` con el acento rosa y colores mIRC |
| `07-search.png` | Busca en cualquier conversación / Search any conversation | La búsqueda ⌘F con coincidencias resaltadas, acento azul |

Todo el contenido es de demostración: nicks inventados (nova, luna, ana, bob…), servidores bajo `example.net`,
nada leído de la configuración real. Para regenerarlas, desde el repo sexyirc (hace falta el SDK de .NET 10):

```bash
export DOTNET_ROLL_FORWARD=Major
dotnet build tools/SexyIRC.HeadlessTest
rm -rf ../sexyirc-appstore/screenshots
dotnet run --project tools/SexyIRC.HeadlessTest --no-build -- --appstore ../sexyirc-appstore/screenshots
```

El código está en `tools/SexyIRC.HeadlessTest/AppStoreAssets.cs`: arma la ventana real sin pantalla (1440×900
puntos), la dibuja a 2x y a 1x y compone el titular.

## Textos

```bash
./check-limits.sh
```

Las notas de versión (`release_notes.txt`) no se piden en la primera versión; quedan como base para la 1.0.1.
