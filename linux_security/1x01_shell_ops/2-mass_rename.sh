#!/bin/bash
ls -a $1/*.log | xargs -I {} mv {} {}.log.old
