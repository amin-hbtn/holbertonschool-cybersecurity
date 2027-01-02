#!/bin/bash
path="$1"

if [ -d "$path" ] ;then
	mkdir -p "$path/backups";
	
	for file in "$path"/*.log;do
		if [ "$(stat -c%s "$file")" -gt 1024 ];then
			gzip "$file";
			mv "$file.gz" "$path/backups/"
		else
			echo "Skipping small file: $(basename $file)"
		fi

	done
	
else
	exit 1;
fi
