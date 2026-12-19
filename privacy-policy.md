# SexyIRC — Política de privacidad / Privacy Policy

Última actualización / Last updated: 17 de diciembre de 2026 / December 17, 2026

[Español](#español) · [English](#english)

## Español

SexyIRC es un cliente IRC para Mac. Esta política explica qué pasa con tus datos cuando lo usas.

**SexyIRC no recopila datos.** El desarrollador no recibe ninguna información tuya ni de cómo usas la app:

- No hay analíticas, telemetría, informes de uso, publicidad ni rastreo de ningún tipo.
- No hay cuentas de SexyIRC ni servidores propios. No hace falta registrarse.
- La app no consulta servicios externos (ni siquiera para conocer tu dirección IP).

**Conexiones.** SexyIRC solo se conecta a los servidores IRC que tú configuras (y, si lo activas, al proxy SOCKS5 que indiques). Lo que escribes en IRC —mensajes, tu nick, canales a los que entras— lo reciben esos servidores y las personas con las que hablas, como en cualquier cliente IRC. Cada red IRC tiene sus propias normas y su propia política de privacidad, que no controla SexyIRC.

**Qué se guarda en tu Mac.** Todo se guarda localmente, dentro de la carpeta de datos de la app, y nunca se envía al desarrollador:

- La configuración (`networks.json`): redes, servidores, nick, canales, ajustes y las contraseñas que escribas (de servidor, SASL o proxy). El archivo solo puede leerlo tu usuario.
- El log local, si está activado: un archivo de texto por canal y día. Nunca guarda lo que envías a NickServ o ChanServ. Puedes desactivarlo desde la paleta (`log: …`) y borrar la carpeta cuando quieras.
- Un registro de errores (`crash.log`) que solo existe en tu Mac.
- Los archivos que aceptas por DCC, en la carpeta de descargas de la app.

**Información que otros usuarios pueden ver.** Por cómo funciona IRC:

- Tu nick, usuario, nombre real y el nombre de host que muestre tu red son visibles para otros usuarios.
- SexyIRC responde a peticiones CTCP estándar (VERSION, PING, TIME) con el nombre y la versión de la app y tu hora local.
- DCC (archivos y chat directo) muestra tu dirección IP a la otra persona. SexyIRC te avisa antes del primer DCC, nunca acepta nada sin que pulses `[aceptar]` y desactiva DCC en las redes que usan proxy.

**Notificaciones.** Las notificaciones de menciones y privados las muestra macOS en tu Mac; no pasan por ningún servidor del desarrollador.

**Niños.** SexyIRC no está dirigido a menores de 13 años y no recopila datos de nadie.

**Cambios.** Si esta política cambia, la nueva versión se publicará en esta misma página con su fecha.

**Contacto.** Dudas sobre privacidad o para reportar abuso: escribe a contact@wister.mx o abre un issue en https://github.com/eddyv73/sexyirc/issues.

## English

SexyIRC is an IRC client for the Mac. This policy explains what happens to your data when you use it.

**SexyIRC collects no data.** The developer receives no information about you or about how you use the app:

- No analytics, telemetry, usage reports, advertising or tracking of any kind.
- No SexyIRC accounts and no servers of its own. No sign-up is needed.
- The app does not contact outside services (not even to learn your IP address).

**Connections.** SexyIRC connects only to the IRC servers you configure (and, if you turn it on, to the SOCKS5 proxy you enter). What you send on IRC — messages, your nick, the channels you join — is received by those servers and by the people you talk to, as with any IRC client. Each IRC network has its own rules and privacy policy, which SexyIRC does not control.

**What is stored on your Mac.** Everything is stored locally, in the app's data folder, and is never sent to the developer:

- The configuration (`networks.json`): networks, servers, nick, channels, settings and the passwords you enter (server, SASL or proxy). Only your user account can read the file.
- The local log, when it is on: one text file per channel and day. It never records what you send to NickServ or ChanServ. You can turn it off from the palette (`log: …`) and delete the folder at any time.
- An error log (`crash.log`) that exists only on your Mac.
- Files you accept over DCC, in the app's downloads folder.

**What other users can see.** Because of how IRC works:

- Your nick, username, real name and the host name your network shows are visible to other users.
- SexyIRC answers standard CTCP requests (VERSION, PING, TIME) with the app's name and version and your local time.
- DCC (files and direct chat) shows your IP address to the other person. SexyIRC warns you before the first DCC, never accepts anything until you click `[aceptar]`, and turns DCC off on networks that use a proxy.

**Notifications.** Notifications for mentions and private messages are shown by macOS on your Mac; they do not go through any server of the developer.

**Children.** SexyIRC is not directed at children under 13 and collects no data from anyone.

**Changes.** If this policy changes, the new version will be published on this same page with its date.

**Contact.** Privacy questions or abuse reports: email contact@wister.mx or open an issue at https://github.com/eddyv73/sexyirc/issues.
