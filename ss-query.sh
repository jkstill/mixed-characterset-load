#!/usr/bin/env bash


SCRIPTDIR="$(dirname $(readlink -f $0))"

cd $SCRIPTDIR || { echo failed to "cd $SCRIPTDIR"; exit 1; }

ssQueryFile="$1"

[[ -r "$ssQueryFile" ]] || {
	echo
	echo "cannot read $ssQueryFile\n";
	exit 1
}

credsFile="ss-creds.txt"
[[ -r "$credsFile" ]] || {
	echo
	echo "cannot read $credsFile\n";
	exit 1
}

: << 'COMMENT'

 -y SQLCMDMAXVARTYPEWIDTH 
 -Y SQLCMDMAXFIXEDTYPEWIDTH 

Also can be used within sql script

:setvar SQLCMDMAXVARTYPEWIDTH 30
:setvar SQLCMDMAXFIXEDTYPEWIDTH 30


COMMENT

#sqlcmd -C -h -1 -X -C -S $(cat ~/ss-flsplm-server.txt) -U flsplm -P $(cat ~/ss-flsplm-cred.txt) -d flsplm  -i "$ssQueryFile" 

sqlcmd -u -y 50 -Y 30 -C -h -1 -X -C -S "$(grep ^server $credsFile | cut -f2 -d:)" -U "$(grep ^username $credsFile | cut -f2 -d:)" -P "$(grep ^password $credsFile | cut -f2 -d:)"   -i "$ssQueryFile" 

exit $?

