# When the preparation fails

Before giving you an exercise, the application prepares it: it runs some steps inside the machines. Each step has a time, and when it ends it says with a code how it went. 0 means well.

## The ones that fail

The application has to say in which machine it was, with which code and what it wrote. It cannot let you grade, or give you a zero.

| Exercise | What has to be read |
| --- | --- |
| There is no wind | `cutter`, the code 3 and `No hay viento` |
| The manoeuvre takes too long | `cutter`, and that the time ran out |
| It breaks when the lab is prepared | `dinghy`, the code 7 and `Se ha roto el palo mayor` |
| The buoy does not understand the order | `buoy`, and what its console answered |
| The buoy takes too long | `buoy`, and that the time ran out |
| The engine of Windows stops | `steamer`, the code 3 and `El motor se ha parado` |
| The engine of Windows takes too long | `steamer`, and that the time ran out |

If what fails is an exercise, the machines go back to how they were, and the other exercises work in them. If it is the lab, none is left.

## The ones that you decide

In the crane of the dock, a step fails if it finds a file that you have created. Begin with «Deciding what breaks down», which explains which ones they are.
