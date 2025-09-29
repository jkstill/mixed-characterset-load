#!/usr/bin/env bash


credsFile="ora-creds.txt"

[[ -r "$credsFile" ]] || { echo "Credentials file '$credsFile' not found or not readable." >&2; exit 1; }

password=$(grep ^password "$credsFile" | cut -d':' -f2)
username=$(grep ^username "$credsFile" | cut -d':' -f2)
database=$(grep ^database "$credsFile" | cut -d':' -f2)

echo exit | sqlplus -s "$username/$password@$database" @sql/select.sql

