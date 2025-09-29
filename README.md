
This is an experiment to see if data containing MS Codepage characters and Chines character can be loaded in one pass from SQL Server.

I used the Oracle WE8MSWIN1252 character set to load similar data in a project.

The data was dumped from SQL Server with bcp, and loaded with SQL*Loader.

The Chinese characters were storeed in VARCHAR columns in SQL Server.

When loading the tables, the MS Codepage characters were fine, but the Chinese characters were replaced with question marks.

ChatGPT think that using the AL16UTF16 character set in SQL*Loader would solve the problem.

That is what am going to test.

## bcp

The '-w' option is used to specify that the data should be exported in Unicode format.

With the test data being used, the data file is the same with or without the '-w' option.

## Create the SQL Server table and insert the test data

### ~/.odbc.ini

MS Sql Server ODBC Driver 18 is installed

The database is called 'cset'.

 ``text
[cset]
Driver = ODBC Driver 18 for SQL Server
# Server = [protocol:]server[,port]
Server = tcp:192.168.1.66,1433
Encrypt = no
Database = cset

ClientCharset = UTF-8

[master]
Driver = ODBC Driver 18 for SQL Server
# Server = [protocol:]server[,port]
Server = tcp:192.168.1.66,1433
Encrypt = no
Database = master

ClientCharset = UTF-8
```

### Create the table

There is a script `ss-sql/insert-data.sql` that creates a table and inserts some test data.o

That script is deprecated.  Use `insert-data-pl` instead, as it will include a JPG in each row.

```text
./ss-query.sh ss-sql/create-table.sql
./insert-data.pl  --database cset -username jkstill --password grok
```
### Query the table

```text
./ss-query.sh ss-sql/select-data.sql
```

## Dump the data with bcp

There isa script `bcp-driver.sh`, but it is deprecated, as it does not work with Unicode data.

```text
./bcp-driver-unicode.sh
```

## Create the Oracle table

Login to the Oracle database

```text
@sql/create-table
```

## Load the data with SQL*Loader

Keep reading before running the load.

```text
./sqlldr-driver.sh control/[chinese-char-test-utf16.ctl | chinese-char-test-al32utf8.ctl | chinese-char-test-we8mswin1252.ctl]
```

There are several control files to try.

However, the only one that worked correclty with both MS Code page non-ASCII data and Chinese characters was `chinese-char-test-utf16.ctl`.

```text
./sqlldr-driver.sh control/[-char-test-utf16.ctl 
```

## Convert the CLOB data to BLOB

Convert the hex that was dump from SQL Server to binary data.

```text
./clob-to-blob.pl --database 'lestrade/orcl1901' --username jkstill --password grok
```

## Query the Oracle table

```text
@sql/select-data
```
or 

```text
select.sh
```

## Recreate the Photo from the BLOB

```text
/get-photo.pl --database 'lestrade/orcl1901' --username jkstill --password grok
```

Check the JPG files.

```text
$  md5sum */kinglet.jpg
70a86c8a042519c345354449cf0fc671  images/kinglet.jpg
70a86c8a042519c345354449cf0fc671  photos-reconstituted/kinglet.jpg
```

## Results

All combinations of tests were tried.

Exactly one worked:

- bcp with '-w' option
- sqlldr with `CHARACTERSET UTF16` in the sqlldr control file 

When that combination was used, all characters were loaded correctly: with MS Codepage characters and Chinese characters.


# Appendix - Language Environment

```text
$  locale
LANG=en_US.UTF-8
LC_CTYPE=en_US.UTF-8
LC_NUMERIC="en_US.UTF-8"
LC_TIME="en_US.UTF-8"
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
```

The NLS_LANG value will be overridden by the value in the sqlldr control file.

```text
$  set | grep NLS
NLS_DATE_FORMAT='yyyy-mm-dd hh24:mi:ss'
NLS_LANG=AMERICAN_AMERICA.UTF8
NLS_NCHAR_CONV_EXCP=TRUE
```

