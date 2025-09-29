#!/usr/bin/env bash

ctlFile="$1"
credsFile="ora-creds.txt"

[[ -z "$ctlFile" ]] && { echo "Usage: $0 <control-file>"; exit 1; }
[[ -r "$ctlFile" ]] || { echo "Control file '$ctlFile' not found"; exit 1; }
[[ -r "$credsFile" ]] || { echo "Credentials file '$credsFile' not found"; exit 1; }

password=$(grep ^password "$credsFile" | cut -d':' -f2)
username=$(grep ^username "$credsFile" | cut -d':' -f2)
database=$(grep ^database "$credsFile" | cut -d':' -f2)

mkdir -p log bad discard

sqlldr $username/$password@$database \
	silent=feedback \
	direct=true \
	direct_path_lock_wait=true \
	readsize=52428800 \
	streamsize=52428800 \
	bindsize=52428800 \
	rows=10000 \
	columnarrayrows=10000 \
	discard=discard/ \
	discardmax=1000000 \
	errors=1000000 \
	multithreading=true \
	control=$ctlFile \
	log=log/ \
	bad=bad/
