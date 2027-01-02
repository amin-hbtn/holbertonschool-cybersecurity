#!/bin/bash
awk -F ':' '$3==0 && NR>1 {print $1}' $1
