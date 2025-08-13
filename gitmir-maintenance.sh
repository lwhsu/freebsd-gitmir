#!/bin/sh

repo_base="/home/git"

repo_list="${repo_list} doc"
#repo_list="${repo_list} ports"
repo_list="${repo_list} src"

cd ${repo_base}
for repo in ${repo_list}; do
	cd ${repo}.git && \
	git maintenance run && \
	cd -
done
