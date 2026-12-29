# Repo para EU - DevOps&Cloud - UNIR

Este repositorio incluye un proyecto sencillo para demostrar los conceptos de pruebas unitarias, pruebas de servicio, uso de Wiremock y pruebas de rendimiento
El objetivo es que el alumno entienda estos conceptos, por lo que el código y la estructura del proyecto son especialmente sencillos.
Este proyecto sirve también como fuente de código para el pipeline de Jenkins..

## Entorno Jenkins con Docker

Entorno 100 % en contenedores: no hay que instalar nada en el PC salvo Docker.

| Contenedor | Hostname | Nodo Jenkins | Executors |
|---|---|---|---|
| `jenkins` | `jenkins-principal` | `built-in` (label `principal`) | 2 |
| `agente1` | `agente1` | `agente1` | 2 |
| `agente2` | `agente2` | `agente2` | 2 |

Las tres imágenes incluyen Python 3 (pytest, flask, coverage, flake8, bandit), JMeter 5.6.3 y WireMock 3.9.1 (`$WIREMOCK_JAR`).
Plugins preinstalados: Pipeline, Git, GitHub, JUnit, Coverage, Warnings NG, Performance, Workspace Cleanup, Stage View, Timestamper, JCasC y Job DSL.

### Uso

Desde la raíz del repositorio:

```bash
docker compose up -d --build     # primera vez (tarda unos minutos)
docker compose up -d             # siguientes veces
docker compose down              # parar (los datos de Jenkins se conservan)
docker compose down -v           # parar y BORRAR todos los datos de Jenkins
```

Jenkins: <http://localhost:8080> — usuario `admin` / contraseña `admin`. Se pueden cambiar con las variables de entorno
`JENKINS_ADMIN_USER`, `JENKINS_ADMIN_PASSWORD` y `REPO_URL` (o un fichero `.env` en la raíz).

Los agentes se conectan solos (por WebSocket) al arrancar. Las imágenes y la configuración están en `docker/`; la configuración de Jenkins está como código en `docker/casc/jenkins.yaml`
(usuarios, nodos y jobs); si la cambias, ejecuta `docker compose up -d --build`.

### Jobs creados automáticamente

Ambos son *Pipeline script from SCM* contra `REPO_URL`:

| Job | Rama | Script | Retos |
|---|---|---|---|
| `CP1-A-pipeline-CI` | parámetro `RAMA` (`master` / `feature_fix_coverage`) | `JENKINSFILE` | 1 y 3 |
| `CP1-A-reto2-agentes` | `master` | `JENKINSFILE_agentes` | 2 |

El reto 1 y el reto 3 comparten job a propósito: así la gráfica de evolución de cobertura muestra el salto
de 96,8 % / 83,3 % (master) a 100 % / 100 % (feature_fix_coverage).

### Experimento del reto 2 (executors = 1)

*Manage Jenkins → Nodes →* `Built-In Node`, `agente1` y `agente2` *→ Configure →* `Number of executors` = 1
y relanza `CP1-A-reto2-agentes`. De las 5 etapas paralelas solo arrancan 3 a la vez (una por nodo):
en el principal, `Static` y `Security Test` se ejecutan una detrás de otra, y en `agente1` lo mismo ocurre con `Unit`
y `Performance` (el orden depende de Jenkins); `Coverage` se retrasa porque depende de `Unit`
(se ve en las marcas de tiempo de los `Running on ...` y en que ya no aparecen workspaces `...@2`).
Para volver a 2 executors, repite el cambio o reinicia de cero con `docker compose down -v && docker compose up -d`.

### Webhooks (opcional)

GitHub no puede llamar a `localhost`. Si quieres disparar los builds por push, usa un túnel (p. ej. `ngrok` en Docker)
o configura *Poll SCM* en el job.
