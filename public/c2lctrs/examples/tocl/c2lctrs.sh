#!/bin/bash

TEMPFILE=temp.c

# Does't work as expected
# ./c99-to-c89-release-1.0.3/c99wrap ./c2lctrs $1 

./c99conv $1 $TEMPFILE
./c2lctrs $TEMPFILE
