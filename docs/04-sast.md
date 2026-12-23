# SonarQube Cloud

**Estado: Bloqueado.** El [proyecto público MesaSegura](https://sonarcloud.io/project/overview?id=Jyosedax_MesaSegura) está vinculado a GitHub. Las variables `SONAR_ORGANIZATION=jyosedax` y `SONAR_PROJECT_KEY=Jyosedax_MesaSegura` están configuradas. Falta guardar `SONAR_TOKEN` como secreto del repositorio y comprobar la ejecución de CI.

## Evidencia inicial

El análisis de `main` quedó registrado el 22 de diciembre de 2026 a las 21:24 (UTC-5), sobre el commit de diseño `cc612b674770e76312babd4965db63325a41b3f8`, con ID `bcaff68b-f771-4ae8-8a7b-bb6fa6946f9d`. Su Quality Gate figura como `NONE` (no calculado).

El [análisis inicial del PR #1](https://sonarcloud.io/dashboard?id=Jyosedax_MesaSegura&pullRequest=1) obtuvo `ERROR` por la calificación de seguridad del código nuevo. La [primera ejecución en GitHub](https://github.com/Jyosedax/MesaSegura/actions/runs/51227965647) confirmó pruebas, Gitleaks y dependencias en verde. `sast` falló con el secreto ausente e `imagen` quedó omitida por su dependencia de SAST.

## Correcciones del PR

| Hallazgo real | Antes | Después |
|---|---|---|
| [S8541 · Pruebas](https://sonarcloud.io/project/issues?id=Jyosedax_MesaSegura&pullRequest=1&open=AaKguH1UyhlVb78Tls6s) | pip permitía distribuciones fuente. | El job instala solo wheels. |
| [S8544 · Pruebas](https://sonarcloud.io/project/issues?id=Jyosedax_MesaSegura&pullRequest=1&open=AaKguH1UyhlVb78Tls6t) | El manifiesto no fijaba todas las transitivas de pruebas con hashes. | El lock contiene versiones y SHA-256 y pip exige los hashes. |
| [S6506 · Gitleaks](https://sonarcloud.io/project/issues?id=Jyosedax_MesaSegura&pullRequest=1&open=AaKguH1UyhlVb78Tls6u) | curl seguía redirecciones sin exigir HTTPS en todos los saltos. | Descarga y redirecciones limitadas a HTTPS. Se conserva la comprobación SHA-256 del binario. |
| [S8541 · Auditoría](https://sonarcloud.io/project/issues?id=Jyosedax_MesaSegura&pullRequest=1&open=AaKguH1UyhlVb78Tls6v) | Se instalaba pip-audit con versión directa fijada y posibilidad de distribuciones fuente. | pip-audit y sus transitivas se instalan solo de wheels verificados con SHA-256. |
| [S8541 · Docker](https://sonarcloud.io/project/issues?id=Jyosedax_MesaSegura&pullRequest=1&open=AaKguH1WyhlVb78Tls6w) | La imagen admitía distribuciones fuente. | La instalación de runtime solo acepta wheels. |
| [S8544 · Docker](https://sonarcloud.io/project/issues?id=Jyosedax_MesaSegura&pullRequest=1&open=AaKguH1WyhlVb78Tls6x) | Las versiones estaban fijadas sin comprobación de integridad durante la instalación. | El lock de runtime incorpora SHA-256 y Docker exige los hashes. |
| [S9379 · Accesibilidad](https://sonarcloud.io/project/issues?id=Jyosedax_MesaSegura&pullRequest=1&open=AaKguH0TyhlVb78Tls6r) | El foco se asignaba al campo de usuario al cargar la página. | Se eliminó el foco automático. |

El análisis automático posterior del PR confirmó los **siete hallazgos cerrados como FIXED** y Quality Gate `OK` en el commit [a367c55](https://github.com/Jyosedax/MesaSegura/commit/a367c55a030a6c721b0f1f41aef607d5fe0101c3). Son seis hallazgos de seguridad y uno de accesibilidad. La [ejecución de GitHub del mismo commit](https://github.com/Jyosedax/MesaSegura/actions/runs/51229315809) volvió a aprobar pruebas, Gitleaks y dependencias. El job obligatorio `sast` aún falla por falta del secreto. El análisis de CI está configurado para incluir la aplicación, los workflows y el Dockerfile.

| Evidencia | Estado |
|---|---|
| URL pública del proyecto | Verificado |
| Primer análisis de main y PR | Verificado. Gate de main no calculado, gate inicial del PR en rojo. |
| Quality Gate de CI y revisión de hotspots | Pendiente |
| Antes y después | Verificados. Siete incidencias cerradas en el análisis automático del PR. |

[Solución de problemas de CI en SonarQube Cloud](https://docs.sonarsource.com/sonarqube-cloud/appendices/troubleshooting)
