# Catálogo de pruebas

[English](README.md)

Material para las pruebas automáticas de la [aplicación](https://github.com/0GMou/platform/blob/main/README.es.md). Las certificaciones son ficticias, cambian sin aviso y no sirven para estudiar.

## Contenido

| Certificación | Qué prueba |
| --- | --- |
| `reading-room` | Teoría, todos los tipos de pregunta y un simulacro de test. Sin laboratorios. En español, con traducción completa al inglés |
| `single-server` | Una máquina, ejercicios encadenados, reinicio antes de corregir y un simulacro práctico. Sin teoría ni preguntas |
| `small-network` | Tres máquinas, dos redes y un simulacro completo con informe y herramientas prohibidas. También dos máquinas unidas por un enlace sin direcciones. En inglés, traducida al español solo en parte, a propósito |
| `broken-start` | Una máquina que no arranca o a la que nadie puede entrar, solo con su consola, y un simulacro. En español, con traducción al inglés |
| `other-environments` | Una máquina Windows cuyo disco aporta el alumno, un contenedor y la cuenta del alumno en AWS, con ejercicios que parten de algo ya creado |
| `windows-office` | Un servidor y un cliente Windows, y un dominio con los dos, instalados desde la ISO que aporta el alumno. Reinicios durante la preparación |
| `network-devices` | Routers, un conmutador y dos ordenadores en Cisco Modeling Labs, con un examen de dos laboratorios. En español |
| `lighthouse` | Lo que no tienen las demás: temario, vídeos, avisos, descargas y archivos traducidos, los tipos nuevos de pregunta, un examen por partes con sus tiempos y un descanso, un ejercicio que se comprueba en una máquina limpia, otro en el que se contesta con lo que se averigua y la página de una máquina. En inglés, con traducción completa al español |
| `night-shift` | Prácticas, simulacros y tests que se sortean de una batería de ejercicios unidos por estados. En español |
| `shipyard` | Lo que no tienen las demás en una máquina Linux: datos del alumno, registro de lo que se hace, cuentas al detalle, puertos UDP, máquinas que se guardan preparadas, dos máquinas limpias a la vez, cada variante de las preguntas y todos los tipos de imagen, vídeo y sonido. En español |
| `bare-rack` | Un ordenador vacío que se instala por la red desde otro. En español |
| `many-disks` | Sistemas con otros formatos y empaquetados, uno que arranca con BIOS y tres routers que solo tienen consola. En español |
| `own-system` | Un disco y un instalador que aporta el alumno, de los que solo se admiten unos archivos concretos. En español |

## Lo que hace de nube y de servidor

Hay entornos que no pueden usarse en todas las pruebas, porque cuestan dinero o necesitan una licencia. En `servers/` está lo que contesta en su lugar, y nada de lo que contiene es una certificación:

| Carpeta | Como qué se comporta |
| --- | --- |
| `servers/cloud` | AWS y Oracle Cloud |
| `servers/cml` | Cisco Modeling Labs |
| `servers/proxmox` | Un servidor Proxmox VE, con sus propios paquetes |

La [aplicación](https://github.com/0GMou/platform/blob/main/docs/development.es.md#pruebas) dice qué prueba usa cada uno.

## Cambiar algo

Después de cualquier cambio, ejecuta `validator index .` con el [validador](https://github.com/0GMou/standard/blob/main/README.es.md#validador).

## Contribuir y seguridad

Consulta las [normas de contribución](https://github.com/0GMou/platform/blob/main/CONTRIBUTING.md) y la [política de seguridad](https://github.com/0GMou/platform/blob/main/SECURITY.md).

## Licencia

[GNU AGPL 3.0](LICENSE).
