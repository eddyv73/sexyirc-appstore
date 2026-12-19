# SexyIRC en App Store Connect — respuestas, sección por sección

Checklist para dar de alta **SexyIRC 1.0 para macOS** en App Store Connect. Cada campo tiene la respuesta exacta
para copiar; los textos largos están en `metadata/` (un archivo por campo) y las capturas en `screenshots/`.
Límites verificados en la ayuda de App Store Connect (diciembre de 2026); `appstore/check-limits.sh` los comprueba.

Estado: ☐ por hacer · ☑ hecho. Todo empieza en ☐.

---

## 1. Nueva app (Apps → ＋ → Nueva app)

| Campo | Valor |
|---|---|
| ☐ Plataforma | **macOS** |
| ☐ Nombre | `SexyIRC` (2–30 caracteres; ver el riesgo del nombre en §12) |
| ☐ Idioma principal | **Español (México)** — la interfaz de la app está en español |
| ☐ Bundle ID | `dev.sexyirc.app` (registrarlo antes en Certificates, Identifiers & Profiles → Identifiers, tipo App IDs → App, plataforma macOS) |
| ☐ SKU | `SEXYIRC-MAC-001` (interno, no se puede cambiar; letras, números, guiones, puntos y guiones bajos) |
| ☐ Acceso de usuarios | Acceso completo |

> El Bundle ID no se puede cambiar después de subir el primer build y debe coincidir con `CFBundleIdentifier` del
> `.app` que firma `tools/publish*.sh`.

## 2. Información de la app (General → App Information)

| Campo | Valor |
|---|---|
| ☐ Nombre (es-MX) | `metadata/es-MX/name.txt` → **SexyIRC** |
| ☐ Subtítulo (es-MX) | `metadata/es-MX/subtitle.txt` → **Cliente IRC rápido y moderno** (28/30) |
| ☐ Localización adicional | Inglés (EE. UU.) con `metadata/en-US/*` → subtítulo **Fast, modern IRC client** |
| ☐ Categoría principal | **Redes sociales** (Social Networking) |
| ☐ Categoría secundaria | **Herramientas para desarrolladores** (Developer Tools) |
| ☐ Derechos de contenido | Ver §8 |
| ☐ Clasificación por edad | Ver §6 |
| ☐ URL de la política de privacidad | `https://github.com/eddyv73/sexyirc-appstore/blob/main/privacy-policy.md` |

**Por qué estas categorías.** IRC es mensajería en grupo y en privado: *Redes sociales* es donde la gente busca un
cliente de chat y donde Apple coloca apps de mensajería. Como secundaria, *Developer Tools*: hoy IRC lo usan sobre
todo comunidades de software libre y de desarrollo (los canales de proyectos, `#dev`, etc.), la app tiene estética de
terminal y está hecha para el teclado, y en esa categoría compite con muchas menos apps que en *Productividad*.
*Productividad* sería la alternativa si App Review o los datos de descargas lo sugieren; la secundaria se puede
cambiar en cualquier versión nueva.

## 3. Precio y disponibilidad (Pricing and Availability)

| Campo | Valor |
|---|---|
| ☐ Precio base | **USD 5.00** con Estados Unidos como país base (decidido: "5 USD de por vida") |
| ☐ Disponibilidad | Todos los países y regiones (175); revisar la lista de abajo |
| ☐ Compras dentro de la app | Ninguna |
| ☐ Suscripciones | Ninguna |
| ☐ Pedido anticipado | No |
| ☐ Distribución en Mac con Apple silicon (iPhone/iPad) | No aplica: es una app nativa de macOS |

**4.99 o 5.00.** Desde 2023 Apple tiene ~900 puntos de precio y en USD permite terminaciones .99, .00, .90 y .95, así
que **USD 5.00 existe**. Elegido: **5.00** (decisión del dueño). La alternativa era 4.99: es lo que el comprador espera en la Mac App Store, se lee como "menos de
5", y Apple ajusta los demás países a precios locales "redondos" desde el país base. Si prefieres el mensaje
"5 dólares, de por vida", 5.00 también es válido y la diferencia de ingresos es de un centavo por venta.

**Ingreso por venta.** Inscríbete en el **App Store Small Business Program** (comisión del 15 % en lugar del 30 %
mientras ganes menos de USD 1 millón al año): a 5.00 recibes ≈ **USD 4.25** por venta en EE. UU. (antes de impuestos
locales, que Apple descuenta en algunos países). La inscripción se pide aparte, en developer.apple.com → App Store
Small Business Program, y se aplica desde el periodo siguiente.

**Países.** Sin motivo para excluir ninguno. Excepción a considerar: **China continental** exige licencias ICP para
algunas apps de mensajería/redes sociales y su revisión es más estricta; si App Review lo pide, quita China de la
lista en vez de retrasar el lanzamiento global.

**Requisitos previos.** Antes de vender una app de pago: firmar el **Paid Apps Agreement** (Business → Agreements),
y completar datos bancarios y fiscales (W-8BEN si no resides en EE. UU.). Sin eso la app no puede ponerse a la venta.

## 4. Página del producto, versión 1.0 (macOS App → 1.0 Prepare for Submission)

Repetir para cada localización (es-MX primero, en-US después).

| Campo | Archivo | Límite |
|---|---|---|
| ☐ Capturas de pantalla (Mac) | `screenshots/es-MX/2880x1800/*.png` · `screenshots/en-US/2880x1800/*.png` | 1–10, 16:10, sin alfa |
| ☐ Texto promocional | `metadata/<locale>/promotional_text.txt` | 170 caracteres (se puede cambiar sin nueva versión) |
| ☐ Descripción | `metadata/<locale>/description.txt` | 4000 caracteres, texto plano |
| ☐ Palabras clave | `metadata/<locale>/keywords.txt` | 100 bytes, separadas por comas |
| ☐ URL de soporte | `https://github.com/eddyv73/sexyirc/issues` | obligatoria |
| ☐ URL de marketing | `https://github.com/eddyv73/sexyirc` | opcional |
| ☐ Novedades de esta versión | `metadata/<locale>/release_notes.txt` | **no aparece en la 1.0** (Apple no lo pide en la primera versión); usarlo en la 1.0.1 |
| ☐ Versión | `1.0` | debe coincidir con `CFBundleShortVersionString` del build |
| ☐ Copyright | `© 2026 eddyv73` | |
| ☐ Build | el `.pkg` firmado (Mac Installer Distribution) que genera el flujo de empaquetado, subido con **Transporter** | |
| ☐ Información de contacto de App Review | nombre, teléfono y correo del dueño de la cuenta (no van en este repo) | |
| ☐ Requiere iniciar sesión | **No** | |
| ☐ Notas para App Review | §9 | 4000 caracteres |
| ☐ Publicación | "Publicar manualmente esta versión" para elegir el día | |

**Capturas.** Subir las 7 de `screenshots/<locale>/2880x1800/` en orden (01 → 07). Apple acepta 1280×800,
1440×900, 2560×1600 y 2880×1800; con una sola talla basta y Apple escala el resto. Las de `screenshots/raw/` son la
ventana sin texto encima, por si prefieres capturas "limpias".

**URL de soporte.** Apple pide que lleve a información de contacto real. GitHub Issues sirve para soporte técnico,
pero algunos revisores piden un correo: conviene añadir al README del repo (o a `privacy-policy.md` de este repo) un correo de
soporte dedicado (no el personal), p. ej. un alias tipo `soporte@…`. Ver §12.

## 5. Privacidad de la app (App Privacy)

| Pregunta | Respuesta |
|---|---|
| ☐ URL de la política de privacidad | `https://github.com/eddyv73/sexyirc-appstore/blob/main/privacy-policy.md` |
| ☐ ¿Tú o tus socios recopilan datos de esta app? | **No, no recopilamos datos de esta app** |
| Resultado en la ficha | **"Datos no recopilados" / "Data Not Collected"** |

Justificación (por si App Review pregunta): según la definición de Apple, "recopilar" es transmitir datos fuera del
dispositivo de forma que el desarrollador o terceros puedan acceder a ellos más allá de lo necesario para atender la
petición en tiempo real. SexyIRC no tiene servidor propio, ni analíticas, ni SDKs de terceros; los mensajes van
directamente del Mac a los servidores IRC que elige el usuario (servicios de terceros que el usuario configura, no
socios del desarrollador). Configuración, contraseñas y logs se guardan solo en el Mac.

## 6. Clasificación por edad (Age Ratings)

El cuestionario nuevo (vigente desde 2026; categorías 4+, 9+, 13+, 16+, 18+) tiene: controles, capacidades y
contenido. Respuestas:

**Controles dentro de la app**

| Pregunta | Respuesta |
|---|---|
| ☐ Controles parentales | No |
| ☐ Verificación de edad (Age Assurance) | No |

**Capacidades**

| Pregunta | Respuesta | Motivo |
|---|---|---|
| ☐ Acceso web sin restricciones | **No** | La app no tiene navegador; los enlaces se abren en el navegador del sistema |
| ☐ Contenido generado por usuarios | **Sí** | Los usuarios intercambian mensajes y archivos en redes IRC públicas |
| ☐ Mensajería y chat | **Sí** | Es un cliente de chat |
| ☐ Redes sociales (feed o descubrimiento que amplifica contenido) | **No** | No hay feed, seguidores, "me gusta" ni recomendaciones; `/list` muestra nombres y temas de canales, no amplifica mensajes |
| ☐ Redes sociales desactivadas para menores de 13 | No aplica |
| ☐ Ubicación compartida | No |
| ☐ Publicidad | No |

**Contenido** (temas maduros, médicos, sexualidad, violencia, azar): **Ninguno** en todas las preguntas. La app no
incluye contenido propio de ese tipo; lo que escriban terceros en IRC queda cubierto por "contenido generado por
usuarios".

**Resultado.** Con esas respuestas Apple calcula previsiblemente **4+** (en la tabla actual, "contenido generado por
usuarios" y "mensajería y chat" aparecen ya en 4+). **Recomiendo** en *Age Categories and Override* elegir
**Override to Higher Age Rating → 16+**:

- Los canales IRC públicos no tienen filtro: cualquiera puede leer lenguaje adulto o enlaces de terceros.
- Apple trata como 16+ la navegación abierta; un chat abierto con desconocidos se le parece más que a una app infantil.
- El nombre "SexyIRC" con una clasificación 4+ es lo que más probablemente haría dudar a un revisor.
- El público real de IRC es adulto, así que la clasificación alta casi no cuesta ventas.

"Made for Kids": **No**. Age Suitability URL: vacío.

## 7. Cumplimiento de exportación (Export Compliance / encryption)

| Pregunta | Respuesta |
|---|---|
| ☐ ¿Tu app usa cifrado? | Sí, pero solo cifrado estándar exento |
| ☐ Tipo | Solo TLS estándar (el `SslStream` de .NET sobre la pila TLS del sistema) para conectar a servidores IRC |
| ☐ Documentación | No hace falta |
| ☐ Clave en `Info.plist` | `ITSAppUsesNonExemptEncryption` = **NO** (`<false/>`) |

Con la clave en `Info.plist`, App Store Connect no vuelve a preguntar en cada build. SexyIRC no implementa algoritmos
propios ni cifrado no estándar; SASL PLAIN es autenticación (viaja dentro de TLS), no cifrado. Esto lo cubre el
`Info.plist` que genera el otro flujo (`packaging/`): comprobar que la clave está.

## 8. Derechos de contenido (Content Rights)

| Pregunta | Respuesta |
|---|---|
| ☐ ¿Tu app contiene, muestra o accede a contenido de terceros? | **Sí** |
| ☐ ¿Tienes los derechos necesarios? | **Sí** |

Motivo: la app muestra mensajes que escriben terceros en redes IRC (contenido generado por usuarios, al que el usuario
accede con su propia conexión). El contenido incluido en la app es propio, salvo IBM Plex Mono (SIL Open Font License
1.1) y las bibliotecas de `THIRD-PARTY-NOTICES.md`, todas con licencias que permiten distribuirlas.

## 9. Notas para App Review (en inglés, para pegar)

```
SexyIRC is a native macOS IRC client. It has no accounts, no backend of its own and no in-app purchases: it connects
directly to public IRC servers chosen by the user. No login or demo account is needed.

The interface is in Spanish. A few words you will see: "conectar" = connect, "agregar red" = add network,
"canal" = channel, "aceptar/rechazar" = accept/reject.

How to test (about 2 minutes):
1. Open SexyIRC and press "acepto" (accept) on the first-launch notice. The sidebar lists preconfigured public networks. Click "Libera.Chat" (irc.libera.chat, port 6697,
   TLS) and choose "conectar" (or press ⌘K, type "libera" and press Enter).
2. The first time you connect, the app asks for a nick: type any nickname, e.g. "review123", and confirm.
3. When the network shows "directo" (connected), type in the message box at the bottom:
      /join #libera
   and press Enter. You will see the channel, its topic, the nick list and live messages. Type any text and press
   Enter to send it.
4. Other things to try: ⌘K (palette), "/list" (channel list), ⌘F (search), right-click a nick (whois, private
   chat, "ignorar" = ignore).
If Libera.Chat is unreachable from your network, use "OFTC" (irc.oftc.net, 6697, TLS) and "/join #oftc" instead.

User-generated content: the app does not host any content. On first launch the user must accept a notice ("antes de
empezar") stating that IRC networks are independent and not moderated by the app, that abusive content is not
tolerated, and how to block and report. To block an abusive user, right-click their nick and choose "ignorar", or type
"/ignore nick" (it also accepts masks like *!*@host); "/unignore" undoes it. Ignored users' messages, private messages
and DCC offers are hidden. To report abuse, right-click the nick and choose "reportar abuso…", type
"/report nick reason", or use Ayuda > "reportar abuso…": it opens a pre-filled email (network, channel, nick and that
user's recent lines) to contact@wister.mx, and reports are reviewed within 24 hours. Each IRC network also has its own
staff (e.g. Libera.Chat: https://libera.chat/policies). Support: contact@wister.mx (Ayuda > "soporte / contacto").

DCC file transfers are never accepted automatically: every offer must be accepted with "[aceptar]".
Encryption: only standard TLS through the system (exempt; ITSAppUsesNonExemptEncryption = NO).
```

Antes de pegar: confirmar en el build final que (a) el primer arranque muestra Libera.Chat y OFTC en el árbol, (b) el
diálogo de nick sale al primer conectar, y (c) que la conexión saliente funciona con el sandbox
(`com.apple.security.network.client`).

## 10. Guía 1.2 (contenido generado por usuarios)

Apple exige a las apps con contenido de usuarios: (1) filtrar material objetable, (2) un mecanismo para reportar
contenido ofensivo con respuesta oportuna, (3) poder bloquear usuarios abusivos y (4) información de contacto publicada.
Para clientes de protocolos abiertos (IRC, correo, Matrix…) App Review suele aceptar que la moderación es de cada red,
siempre que el cliente dé herramientas al usuario.

**Lo que SexyIRC ya tiene (verificado en el código):**

- **Bloquear usuarios**: `/ignore nick|máscara` y `/unignore`, por red y guardados; clic derecho en un nick →
  `ignorar` (`src/SexyIRC.App/Presentation/NickMenu.cs`, `Model/IgnoreMasks.cs`).
- **Herramientas de operador** para quien modera un canal: `/kick`, `/ban`, `/kickban`, `/unban`, `/banlist` con
  `[quitar]`, `/mode`, `/op`/`/deop`, `/voice`/`/devoice`, `/invite`, y lo mismo en el menú del nick → `operador`.
- **Nada llega solo**: las ofertas DCC requieren `[aceptar]`; DCC se desactiva con proxy.
- **Ocultar ruido**: ocultar entradas/salidas, quitar colores mIRC.
- **Salir de un canal o cerrar un privado**: `/part`, `/close`.
- **Contacto**: contact@wister.mx (en la app: Ayuda → soporte / contacto) y la URL de soporte (GitHub Issues).

**Huecos a cerrar antes de enviar (recomendado):**

1. **Reportar** — no hay una acción "reportar". Lo mínimo que suele bastar: una entrada `reportar abuso` en el menú
   del nick (y en la paleta) que explique cómo avisar a los operadores de la red (`/msg` a los operadores del canal o
   el contacto de abuso de la red) y abra la página de políticas de la red cuando sea conocida (Libera.Chat, OFTC…),
   más la opción de ignorar al usuario en el mismo paso.
2. **Filtro de contenido** — no hay filtro de palabras. Opcional pero útil para App Review: una lista de palabras
   ocultas (como `/highlight`, pero para ocultar líneas), o reutilizar `/ignore` con un patrón de texto.
3. **Contacto publicado** — añadir un correo de soporte dedicado (no personal) en el README y en la política de
   privacidad; GitHub Issues exige cuenta de GitHub y algunos revisores lo consideran insuficiente.
4. **Aviso de primer uso** — una línea en el primer arranque del tipo "las redes IRC son públicas y no están
   moderadas por SexyIRC; usa `ignorar` para bloquear a alguien" ayuda a App Review a ver que el usuario está informado.
5. Verificar que `/ignore` también oculta privados, notices, invitaciones y ofertas DCC del ignorado (la nota de
   §9 lo afirma).

## 11. Otros puntos del build que afectan la revisión (responsabilidad del flujo de empaquetado)

- **Sandbox** obligatorio en la Mac App Store: `com.apple.security.app-sandbox`, `network.client` (IRC), y
  `network.server` solo si se mantiene DCC activo (escucha conexiones). Los datos pasan a
  `~/Library/Containers/dev.sexyirc.app/`.
- **Descargas DCC**: hoy van a `~/Downloads/SexyIRC/`; con sandbox hace falta
  `com.apple.security.files.downloads.read-write` o guardar en el contenedor.
- **Importación de Halloy**: lee `~/Library/Application Support/halloy/`, fuera del contenedor; con sandbox no
  funciona. Ni la descripción ni las capturas la mencionan; conviene ocultar la opción en el build de la App Store.
- **Scripts en JavaScript**: la guía 2.5.2 prohíbe descargar o ejecutar código que cambie la funcionalidad de la app.
  Los scripts los escribe el propio usuario y corren aislados (sin archivos, red ni procesos), pero un revisor puede
  objetarlo. Por eso la descripción y las capturas **no** los mencionan; si App Review pregunta, explicar que son
  archivos locales del usuario, o quitarlos del build de la App Store.
- **Abrir carpeta de logs** (`open`): debe seguir funcionando dentro del contenedor (NSWorkspace sí puede abrirla).
- **Idioma**: declarar `CFBundleDevelopmentRegion = es` y `CFBundleLocalizations = [es]` para que la tienda muestre
  "Español" como idioma de la app; la ficha en inglés ya dice que la interfaz está en español.
- **Versión**: `CFBundleShortVersionString = 1.0` y `CFBundleVersion` creciente en cada build subido.
- **Categoría en Info.plist**: `LSApplicationCategoryType = public.app-category.social-networking`.
- **Copyright en Info.plist**: `NSHumanReadableCopyright = © 2026 eddyv73`.

## 12. Riesgos de App Review

| Riesgo | Probabilidad | Qué hacer |
|---|---|---|
| **Nombre "SexyIRC"** (guías 1.1 y 2.3: metadatos que sugieren contenido sexual que la app no tiene) | media | Mantenerlo: es la marca, no hay contenido sexual y la ficha lo deja claro; con override a 16+. Si App Review lo rechaza, el nombre de la tienda se cambia sin tocar el bundle ID: tener pensada una variante neutra (p. ej. "Sxy IRC") y seguir usando "SexyIRC" dentro de la app. |
| **1.2 contenido de usuarios** sin "reportar" | media | Cerrar los huecos 1 y 3 de §10 antes de enviar. |
| **2.5.2 scripts** | baja-media | No anunciarlos; si preguntan, explicar o desactivar. |
| **Funcionalidad mínima / 4.2** | baja | No aplica: es un cliente completo. |
| **URL de soporte sin contacto** | baja-media | Añadir un correo dedicado (§4). |
| **Sandbox / red local** | baja | El otro flujo; probar el `.pkg` final con Libera.Chat antes de enviar. |
| **Redes por defecto que fallan** | baja | En `NetworkConfig.Defaults()` EFNet está con TLS sin aceptar su certificado autofirmado y Undernet en 6697 con TLS (los presets dicen que Undernet no tiene TLS en 6697). Si el revisor prueba esas, verá un error: corregir los valores por defecto (o dejar solo Libera.Chat y OFTC). |

## 13. Antes de pulsar "Enviar a revisión"

- ☐ Paid Apps Agreement firmado, banco e impuestos completos.
- ☐ Small Business Program solicitado.
- ☐ Bundle ID `dev.sexyirc.app` registrado; certificados *Mac App Distribution* y *Mac Installer Distribution*.
- ☐ Build 1.0 subido, procesado y seleccionado en la versión.
- ☐ `appstore/check-limits.sh` en verde; textos pegados en es-MX y en-US.
- ☐ 7 capturas por idioma subidas en orden.
- ☐ App Privacy: "Datos no recopilados" publicado.
- ☐ Clasificación por edad respondida (override 16+).
- ☐ `privacy-policy.md` publicado en GitHub (repo sexyirc-appstore) (la URL de privacidad debe abrir).
- ☐ Notas para App Review pegadas; contacto de revisión completo.
- ☐ Probado el build final de la App Store en un Mac limpio: primer arranque, conectar a Libera.Chat, `/join`, enviar,
  `/ignore`, notificaciones.
