#!/bin/sh

repo_base="/home/git"
repo_list="${repo_list} doc"
#repo_list="${repo_list} ports" # ports is skipped intentionally because we don't have ports ci in jenkins now
repo_list="${repo_list} src"

cd ${repo_base}
for repo in ${repo_list}; do
	if [ -e ${repo} ]; then
		echo "**** Error: ${repo} already exist! ****"
		exit 1
	fi
	git clone --verbose --mirror https://git.freebsd.org/${repo}.git
	cd ${repo}.git
	git repack -badl
	cd -
	touch ${repo}.git/git-daemon-export-ok
done
