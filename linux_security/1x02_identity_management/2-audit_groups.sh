#!/bin/bash
for user in $(awk -F: '$3>=1000 {print $1}' $1);do
	
	for group in docker disk shadow;do
		if id -nG "$user" | grep "$group" &>/dev/null;then
			echo "$user:$group"
		fi
	done
done
		
