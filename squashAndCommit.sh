#!/bin/sh

message=`git log --format=%B origin/master..HEAD | sort| uniq| grep -v '^$'`
git reset --soft origin/master
git commit -m "$message"
