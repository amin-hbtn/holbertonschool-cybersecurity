#!/bin/bash
ls -l $1 | awk -v size=1024 '$5 > size {print $9}'
