# Cuando falla la preparación

Antes de darte un ejercicio, la aplicación lo prepara: ejecuta unos pasos dentro de las máquinas. Cada paso tiene un tiempo, y al terminar dice con un código cómo ha ido. El 0 es que bien.

## Los que fallan

La aplicación tiene que decir en qué máquina ha sido, con qué código y qué escribió. No puede dejarte corregir ni ponerte un cero.

| Ejercicio | Lo que se tiene que leer |
| --- | --- |
| No hay viento | `cutter`, el código 3 y `No hay viento` |
| La maniobra tarda demasiado | `cutter`, y que se acabó el tiempo |
| Se rompe al preparar el laboratorio | `dinghy`, el código 7 y `Se ha roto el palo mayor` |
| La boya no entiende la orden | `buoy`, y lo que contestó su consola |
| La boya tarda demasiado | `buoy`, y que se acabó el tiempo |
| El motor de Windows se para | `steamer`, el código 3 y `El motor se ha parado` |
| El motor de Windows tarda demasiado | `steamer`, y que se acabó el tiempo |

Si lo que falla es un ejercicio, las máquinas vuelven a como estaban, y los demás ejercicios funcionan en ellas. Si es el laboratorio, no queda ninguna.

## Los que decides tú

En la grúa del muelle, un paso falla si encuentra un archivo que tú has creado. Empieza por «Decidir qué se avería», que explica cuáles son.
