# Las máquinas de Lumen

| Máquina | Redes | Uso |
| --- | --- | --- |
| `client` | front | Donde están los visitantes |
| `web` | front, back | Publica el aviso |
| `storage` | back | Guarda el aviso original |

`storage` no tiene entrada directa: solo `web` puede llegar a ella.
