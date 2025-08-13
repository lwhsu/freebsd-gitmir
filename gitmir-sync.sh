#!/bin/sh

repo_base="/home/git"
repo_list="${repo_list} doc"
#repo_list="${repo_list} ports"
repo_list="${repo_list} src"

while true; do
	cd ${repo_base}
	for repo in ${repo_list}; do
		cd ${repo}.git && git remote update --prune && cd -
		touch ${repo}.git/git-daemon-export-ok
	done
	sleep 5
done
