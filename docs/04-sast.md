# SonarQube Cloud

**Estado: Bloqueado.** El proyecto nuevo necesita vinculación y una ejecución real. Hallazgos corregidos que se pueden acreditar: **0 de 3**. Cantidad detectada: pendiente del primer análisis.

1. Importar el nuevo repositorio público, conservar la URL y el primer resultado con el commit y la hora. Desactivar Automatic Analysis si se usa CI y verificar que el gate espera y devuelve su estado a GitHub.
2. En GitHub configurar `SONAR_PROJECT_KEY` y `SONAR_ORGANIZATION` como variables y `SONAR_TOKEN` como secreto del repositorio del equipo. Usar un token limitado al análisis. Evitar PR desde forks para este recorrido, porque GitHub no entrega el secreto a esos PR.
3. Revisar cada Security Hotspot. Registrar enlace e identificador, archivo, categoría, severidad o prioridad, decisión y por qué el contexto es seguro o requiere corrección.
4. Por cada hallazgo real corregido, registrar commit y evidencia antes, diff, prueba de regresión y análisis posterior. Si aparecen menos de tres, dejar constancia de la diferencia.

| Evidencia | Estado |
|---|---|
| URL pública del proyecto | Pendiente |
| Primer análisis y Quality Gate verde | Pendiente |
| Inventario completo de Security Hotspots | Pendiente |
| Antes, después y análisis de verificación | Pendiente |

[Solución de problemas de CI en SonarQube Cloud](https://docs.sonarsource.com/sonarqube-cloud/appendices/troubleshooting)
