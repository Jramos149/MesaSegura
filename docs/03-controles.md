# Controles implementados y verificados localmente

Commit de implementación publicado en la rama `desarrollo`: `981fc53b082a4ea7ee5aba82837f42a4fdaba29f`. Los rangos corresponden al código de esa versión. La incorporación a `main` requiere que el PR pase los controles y reciba la aprobación del equipo.

| Control | Amenaza | Verificación | Código local | Permalink GitHub |
|---|---|---|---|---|
| Argon2id y altas por entorno | S1, I2 | `test_flujo_por_rol_y_hash` | [main.py](../app/main.py), líneas 90–112 | [Código en GitHub](https://github.com/Jyosedax/MesaSegura/blob/981fc53b082a4ea7ee5aba82837f42a4fdaba29f/app/main.py#L90-L112) |
| Respuesta genérica y límite atómico | S1, D1 | `test_limite_y_error_generico` | [main.py](../app/main.py), líneas 217–245 y [store.py](../app/store.py) | [Código en GitHub](https://github.com/Jyosedax/MesaSegura/blob/981fc53b082a4ea7ee5aba82837f42a4fdaba29f/app/main.py#L217-L245) |
| Cookie HttpOnly, Secure, SameSite y sesión expirable | S2 | `test_logout_invalida_cookie_y_expira_en_servidor` | [main.py](../app/main.py), líneas 156–171 y 247–257 | [Código en GitHub](https://github.com/Jyosedax/MesaSegura/blob/981fc53b082a4ea7ee5aba82837f42a4fdaba29f/app/main.py#L156-L171) |
| Logout invalida la sesión en el servidor | S2 | `test_logout_invalida_cookie_y_expira_en_servidor` | [main.py](../app/main.py), líneas 261–268 | [Código en GitHub](https://github.com/Jyosedax/MesaSegura/blob/981fc53b082a4ea7ee5aba82837f42a4fdaba29f/app/main.py#L261-L268) |
| CSRF en login y operaciones autenticadas | T1 | `test_csrf_validacion_errores_y_cabeceras` | [main.py](../app/main.py), líneas 67–69, 177–180 y 217–221 | [Código en GitHub](https://github.com/Jyosedax/MesaSegura/blob/981fc53b082a4ea7ee5aba82837f42a4fdaba29f/app/main.py#L177-L180) |
| Aislamiento del listado, detalle y actualización | I1, E1 | `test_incidente_aislamiento_y_datos_intactos`, `test_tecnico_sin_asignacion` | [main.py](../app/main.py), líneas 186–195 y 271–324 | [Código en GitHub](https://github.com/Jyosedax/MesaSegura/blob/981fc53b082a4ea7ee5aba82837f42a4fdaba29f/app/main.py#L186-L195) |
| Consultas parametrizadas, formulario acotado y validación | T2, D1 | `test_flujo_por_rol_y_hash`, `test_csrf_validacion_errores_y_cabeceras` | [main.py](../app/main.py), líneas 72–87 y 283–324 | [Código en GitHub](https://github.com/Jyosedax/MesaSegura/blob/981fc53b082a4ea7ee5aba82837f42a4fdaba29f/app/main.py#L283-L324) |
| CSP, no sniff, anti-framing, HSTS y errores genéricos | I2, D1 | `test_csrf_validacion_errores_y_cabeceras` | [main.py](../app/main.py), líneas 114–154 | [Código en GitHub](https://github.com/Jyosedax/MesaSegura/blob/981fc53b082a4ea7ee5aba82837f42a4fdaba29f/app/main.py#L114-L154) |
| Registro de cambios y denegación sin datos sensibles | R1, R2 | Registro local de Edge y prueba del incidente | [main.py](../app/main.py), líneas 54–59, 182–184 y 309–324 | [Código en GitHub](https://github.com/Jyosedax/MesaSegura/blob/981fc53b082a4ea7ee5aba82837f42a4fdaba29f/app/main.py#L309-L324) |

## Verificaciones locales

- Python 3.12.16. Seis pruebas de integración exitosas y 94 % de cobertura de sentencias. Starlette emitió un aviso de deprecación para el uso de HTTPX con TestClient. Ver [tests](../tests/test_workflows.py).
- Microsoft Edge. Se probaron dos solicitantes y un técnico en sesiones separadas. Navegación, formulario, aislamiento, cambio de estado y logout. También se usó una vista móvil de 390 px. [Captura de la bandeja](evidencias/bandeja-local.png)
- `pip-audit --strict -r requirements-dev.txt` devolvió «No known vulnerabilities found». `actionlint` validó los workflows.
- [Uso de IA y dependencias](../USO_DE_IA.md).
