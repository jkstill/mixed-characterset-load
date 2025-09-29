#!/usr/bin/env bash

# This script is used to run the bcp command with the provided arguments.

dataDir="data"

mkdir -p "$dataDir"

credsFile="ss-creds.txt"


# -c will not allow for proper handling of Unicode data, so we use -w for wide char
bcp cset.dbo.ChineseCharTest out $dataDir/cset.ChineseCharTest.dat -c -q -CRAW -t '<EOFD>' -r '<EORD>' -a 16384 -u \
	-S "$(grep ^server $credsFile | cut -f2 -d:)" \
	-U "$(grep ^username $credsFile | cut -f2 -d:)" \
	-P "$(grep ^password $credsFile | cut -f2 -d:)"

