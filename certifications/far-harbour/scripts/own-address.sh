#!/bin/sh
# What the texts say has to be true in the machine.
case " $(hostname -I) " in
    *" $MACHINE_ASHORE_ADDRESS "*) ;;
    *)
        echo "ashore has $(hostname -I), and the lab says $MACHINE_ASHORE_ADDRESS" >&2
        exit 1
        ;;
esac
