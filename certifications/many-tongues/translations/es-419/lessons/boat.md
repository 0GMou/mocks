# El barco del correo

El barco del correo lleva cartas a cinco puertos. En cada uno se habla otra lengua, y la carta es siempre la misma.

![Un barco con un sobre en lugar de la vela](assets/boat.svg)

## Lo que lleva

- Cartas, que pesan poco.
- Paquetes, que van abajo.

| Puerto | Día | Cartas |
| --- | --- | ---: |
| Areia | lunes | 12 |
| Pedra | miércoles | 140 |

Para contar las cartas de hoy, escribe esta orden y lee el número:

```sh
ls cartas/ | wc -l
```

Después lee [las estampillas](lessons/stamps.md).
