# MesaSegura

Mesa de ayuda web para registrar solicitudes ficticias y consultar su avance.
Cada solicitante ve sus propios tickets y el técnico cambia el estado de los que tiene asignados.

## Actores y alcance

Visitante sin sesión, dos solicitantes ficticios (alba y bruno), un técnico ficticio (tecnico), equipo mantenedor y servicios GitHub, SonarQube Cloud y Render. Las cuentas se aprovisionan desde el entorno. Cada solicitud nueva se asigna al técnico de demostración. No hay registro público, carga de archivos ni reasignación desde la interfaz.

| Activo | Contenido | Criticidad |
|---|---|---|
| Identidades | Rol y hash Argon2id | Alta |
| Sesiones | Identificador opaco en navegador y datos de sesión en servidor | Alta |
| Tickets | Autor, técnico asignado, título, descripción y estado ficticios | Alta |
| Código e imagen | Repositorio, dependencias, artefacto y SBOM | Alta |
| Configuración de despliegue | Token Sonar, hook Render y controles de aprobación | Alta |
| Logs | Evento, hora UTC, rol y razón controlada | Media |
| Disponibilidad | Proceso único, estado de salud y monitoreo | Media |

![Flujos y fronteras de confianza](dfd.svg)

SQLite contiene usuarios, sesiones, tickets y contadores. El modo de demostración usa un archivo local en el contenedor efímero. Un reinicio del proceso puede conservar el archivo si sigue disponible. Un reemplazo del contenedor o la pérdida del volumen elimina los datos y obliga a autenticarse de nuevo. En cada arranque se invalidan las sesiones y se aprovisionan las identidades con el entorno vigente. El alcance previsto es una instancia con datos inventados.

## STRIDE

| ID | Categoría | Amenaza | Mitigación | Comprobación prevista |
|---|---|---|---|---|
| S1 | Suplantación | Uso de credenciales adivinadas | Argon2id y límite por cliente y cuenta | Agotar un límite con fixture y verificar rechazo |
| S2 | Suplantación | Reutilización de sesión finalizada | Invalidación y expiración en servidor | Verificar sesión caducada y cierre |
| T1 | Manipulación | Cambio de estado sin consentimiento | Token CSRF asociado a sesión | Verificar rechazo sin token |
| T2 | Manipulación | Entrada de ticket interpretada como SQL | Parámetros y validación | Guardar texto con apóstrofos como dato |
| R1 | Repudio | Negación de una modificación de estado | Evento con hora, rol y referencia interna de ticket | Comprobar evento tras transición válida |
| R2 | Repudio | Intentos denegados sin rastro | Evento de denegación con razón fija | Capturar log acotado en prueba |
| I1 | Divulgación | Lectura de otro ticket | Filtro persistente por objeto y rol | Comprobar aislamiento entre solicitantes |
| I2 | Divulgación | Exposición de secretos en repositorio o logs | Entorno, logs estructurados y Gitleaks | Revisar historial y salida filtrada |
| D1 | Denegación | Formularios muy grandes o carga costosa de autenticación | Límite de cuerpo y de intentos | Verificar respuesta 413 y límite |
| D2 | Denegación | Servicio indisponible o instancia reemplazada | /health, reintentos, alertas y alcance efímero documentado | Medir recuperación desde monitor |
| E1 | Elevación | Solicitante cambia un estado de técnico | Autorización por rol y objeto | Comprobar rechazo incluso para ticket propio |
| E2 | Elevación | Código no revisado obtiene permisos de despliegue | Ruleset, entorno aprobado y token de mínimo privilegio | Revisar reglas, PR y ejecución en main |
