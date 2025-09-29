#!/usr/bin/env bash

# This script is used to run the bcp command with the provided arguments.

mkdir -p data

credsFile="ss-creds.txt"

# use -w for unicode data
# if -c is used, it will not work for unicode data
bcp cset.dbo.ChineseCharTest out data/cset.ChineseCharTest-unicode.dat -w -q -t '<EOFD>' -r '<EORD>' -a 16384 -u \
	-S "$(grep ^server $credsFile | cut -f2 -d:)" \
	-U "$(grep ^username $credsFile | cut -f2 -d:)" \
	-P "$(grep ^password $credsFile | cut -f2 -d:)"

