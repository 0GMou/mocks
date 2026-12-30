# La carga

Si tienes prisa, ve a [lo que cambió el segundo año](#año-2-el-manifiesto-y-después).

## Los papeles

El manifiesto dice qué hay a bordo, y el conocimiento de embarque, de quién es. Los de hoy se descargan aquí:

- [la lista de las cajas](files/02_cargo_1.2.csv) y [quién las carga](files/crew);
- [los dos papeles, en un paquete](files/cargo.tar.gz);
- [la plantilla de los avisos][plantilla];
- [la ficha de cada barco](files/archivo-del-astillero-de-brisa/papeles-de-todos-los-barcos-que-han-pasado-por-los-muelles/lo-que-se-apunta-de-cada-uno-al-salir/nombre-puerto-carga-peso-y-quien-lo-firma.txt), que está al final de muchas carpetas.

[plantilla]: files/notices/template.txt "Servicio, puerto y firma"

Fuera de aquí, mira [un puerto de ejemplo](http://example.com/) o <https://example.org/>.

## Lo que pesa

Lo que más pesa va abajo. Un metro cúbico de agua de mar pesa 1,025 toneladas:

    peso = volumen × 1,025

> [!DANGER]
> Este tipo de aviso no existe, así que es solo una cita.

> [!NOTE] Y este tampoco es un aviso, porque su texto empieza en la primera línea.

## Año 2: **el** `manifiesto`, ¿y después?

El segundo año se perdió un papel, y desde entonces se hace así:

1. Se cuenta lo que hay:
   - las cajas:
     - las secas;
     - las que gotean;
   - los barriles.
2. Se apunta.

   Con tinta, y no con lápiz.
3. Se firma.

---

Quien firma escribe su nombre,  
su turno\
y la hora, en tres líneas.

### Lo que se escribe tal cual

Los asteriscos de \*caja\* se ven, y también `\*` y &amp;copy;. El signo &copy; lo pone una entidad, y una caja cabe si `ancho < 2` y 1 < 2 & 3 > 2.

#### Con letra pequeña

La orden es larga, y se mueve dentro de su recuadro:

```bash
pesar --barco brisa --bodega proa --cajas 1,2,3,4,5,6 --barriles 1,2 --unidad toneladas --decimales 3 --guardar /srv/carga/brisa-proa.csv --avisar grua
```

##### Con letra más pequeña

La sexta caja va **_arriba del todo_**, y no `abajo`.

###### Con la más pequeña

Aquí se acaba la hoja.

## La baliza, sin palabras

El mismo vídeo de [las banderas](lessons/flags.md#la-sirena), pero sin subtítulos:

![La baliza, encendida y apagada, sin subtítulos](assets/beacon.mp4)

Y uno tan viejo que el navegador no lo entiende. En su lugar tiene que haber un botón que lo descarga:

![La baliza vieja](assets/old-beacon.mp4)

Vuelve a [las banderas](lessons/flags.md).
