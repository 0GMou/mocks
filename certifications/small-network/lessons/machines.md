# The machines of Lumen

| Machine | Networks | Use |
| --- | --- | --- |
| `client` | front | Where the visitors are |
| `web` | front, back | Publishes the notice |
| `storage` | back | Keeps the original notice |

`storage` has no direct way in: only `web` can reach it.
