# Antes de borrar

Un laboratorio puede tener algo fuera, como un registro a tu nombre. Entonces dice cómo devolverlo, y la aplicación lo hace dentro de las máquinas antes de borrarlas.

- Si la devolución falla, o la máquina ya no responde, el laboratorio se borra igual, y la aplicación avisa de que algo ha quedado sin devolver.
- También se devuelve cuando la preparación falla o la cancelas a medias, porque ya se podía haber pedido algo.

| Ejercicio | Lo que se tiene que ver |
| --- | --- |
| Devolver el amarre antes de irse | Con el amarre devuelto, se borra sin avisos. Sin devolverlo, o con la máquina rota, se borra con un aviso |
| El convoy se pierde y avisa a puerto | Falla `escort`. En el registro de la actividad se lee también que se ha devuelto lo de `flagship` |
| Empieza despacio: cancélalo a medias | Al cancelar no queda ninguna máquina, y en el registro se lee lo mismo |

Aquí el puerto es inventado: lo que se apunta y se devuelve es solo un archivo de la máquina.
