# Catálogo de pruebas

[English](README.md)

Material para las pruebas automáticas de la [aplicación](https://github.com/0GMou/platform/blob/main/README.es.md). Las certificaciones son ficticias, cambian sin aviso y no sirven para estudiar.

## Contenido

| Certificación | Qué prueba |
| --- | --- |
| `reading-room` | Teoría, todos los tipos de pregunta y un simulacro de test. Sin laboratorios. En español, con traducción completa al inglés |
| `single-server` | Una máquina, ejercicios encadenados, reinicio antes de corregir, un programa que cambia en cada intento, una respuesta escrita y dos simulacros prácticos, uno de ellos con tres laboratorios y un reloj que se puede parar. Sin teoría ni preguntas. En español, con traducción al inglés |
| `small-network` | Tres máquinas, dos redes, un simulacro completo con informe y herramientas prohibidas, y otro que lo reinicia todo antes de corregir. También un script que se corrige en una máquina limpia, y dos máquinas unidas por un enlace sin direcciones. En inglés, traducida al español solo en parte, a propósito |
| `broken-start` | Máquinas que no arrancan o a las que nadie puede entrar, solo con su consola: una sola, dos a la vez junto a otra que se usa como siempre, y dos simulacros, uno de ellos en una sola máquina. En español, con traducción al inglés |
| `other-environments` | Una máquina Windows cuyo disco aporta el alumno, un contenedor y la cuenta del alumno en AWS, con ejercicios que parten de algo ya creado, otros que lo borran o lo cambian, y laboratorios y simulacros que se tienen que rechazar |
| `windows-office` | Un servidor Windows, un cliente y un dominio con los dos, instalados desde la ISO que pone el alumno. Reinicios al prepararse, cada tipo de comprobación y de paso en Windows, un alumno sin permisos de administrador, un segundo disco, una página web, Hyper-V dentro de una máquina, datos del alumno y tres exámenes |
| `network-devices` | Routers, conmutadores, un cortafuegos y ordenadores en Cisco Modeling Labs, un laboratorio con internet y tres simulacros. En español |
| `lighthouse` | Lo que no tienen las demás: temario, vídeos, avisos, descargas y archivos traducidos, los tipos nuevos de pregunta, un examen por partes con sus tiempos y un descanso, trabajos escritos con su traducción, un ejercicio que se comprueba en una máquina limpia, otro en el que se contesta con lo que se averigua, la página de una máquina y claves del autor que nadie más lee. En inglés, con traducción completa al español |
| `night-shift` | Prácticas, simulacros y tests que se sortean de una batería de ejercicios unidos por estados, también con preguntas y ejercicios en la misma parte, lo que no ha salido resuelto antes y puntos con decimales. En español |
| `shipyard` | Lo que no tienen las demás en una máquina Linux: datos del alumno, registro de lo que se hace, cuentas al detalle, puertos UDP, temporizadores y sockets, máquinas que se guardan preparadas, dos máquinas limpias a la vez, exámenes por partes con máquinas que se comparten o se dejan atrás, cada variante de las preguntas, todos los tipos de imagen, vídeo y sonido, y los textos, enlaces y nombres de archivo menos corrientes. En español |
| `bare-rack` | Ordenadores vacíos que arrancan o se instalan por la red desde otro, con un simulacro. En español |
| `many-disks` | Sistemas con otros formatos, empaquetados, procesadores y formas de arrancar, y equipos de red que solo tienen consola, solos o junto a un ordenador. En español |
| `own-system` | Discos e instaladores que aporta el alumno: con una lista de archivos admitidos, sin ella, con una descarga en su lugar o con varias formas de dar el mismo sistema. En español, con todo traducido al inglés |
| `crossroads` | Redes de todo tipo: rangos de /16 a /30, IPv6, un rango de internet, cables con dos extremos o con uno solo, una máquina en cuatro redes o en ninguna, y laboratorios de seis y de diez máquinas. También varias páginas a la vez, una que solo escucha en 127.0.0.1, otra que cuenta con una cookie y las de un simulacro, y Windows junto a Debian. En inglés |
| `rigging` | Las formas de preparar, aplicar y comprobar en una o dos máquinas Linux, también en contenedores: valores con signos que significan otra cosa, comprobaciones que se reutilizan, máquinas limpias con y sin `apply`, registro de programas, servicios y un simulacro con las máquinas compartidas. En español |
| `convoy` | Laboratorios con dos máquinas que se guardan preparadas: uno con internet, tres discos adicionales y servicios que se necesitan entre sí y se despiden antes de borrarse, y otro que también cabe en un contenedor, con un texto libre del alumno, un usuario sin permisos y una máquina en la que nadie puede entrar. También tiene imagen, sonido y vídeo traducidos, y una lección con errores a propósito. En inglés, con traducción completa al español |
| `rough-sea` | Lo que sale mal a propósito o no puede ni empezar: laboratorios que no caben, descargas que no son las anunciadas, instalaciones que fallan o no terminan, un sistema que caduca, routers que no contestan, preparaciones que fallan o tardan demasiado y lo que hay que devolver antes de borrar. En español, con traducción completa al inglés |
| `mixed-office` | Windows junto a Linux, dos servidores sin dominio en varias redes y con un cable, un servidor sin escritorio, otro en español, discos ya instalados, uno con BIOS y dos sistemas que la aplicación tiene que rechazar. En español, con traducción completa al inglés |
| `far-harbour` | Varios contenedores con sus redes, páginas y datos, uno con Alpine y otro para otro procesador. También máquinas que se pueden hacer en una nube, y laboratorios que algunos sitios tienen que rechazar diciendo por qué. En inglés, con traducción completa al español |
| `bridge` | Una máquina y la cuenta del alumno en AWS en el mismo laboratorio: pasos y comprobaciones en los dos lados, volver atrás, un reinicio antes de corregir y un simulacro. En español, con traducción completa al inglés |
| `loose-questions` | Solo tests, sin teoría, laboratorios ni simulacros: todas las variantes de las preguntas y de las variables, y los valores raros de la tarjeta, los bloques y el temario. En español, con la tarjeta en inglés |
| `paper-exams` | Once simulacros sin máquinas: de un minuto a una semana, escalas raras, penalizaciones, partes con su tiempo y su descanso, preguntas al azar y un parte. En inglés, con un simulacro traducido al español |
| `many-tongues` | Un mismo texto en seis idiomas, con regiones, otra escritura y uno que se escribe de derecha a izquierda. En portugués de Brasil, con algunas traducciones incompletas a propósito |
| `one-page` | La más pequeña que puede haber: una tarjeta y una lección, con una tabla de columnas alineadas. En inglés |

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
