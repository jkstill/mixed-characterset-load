#!/usr/bin/env perl

use warnings;
use strict;

use DBI;

my $dsn = "dbi:ODBC:cset";
my $user = "jkstill";
my $password = 'grok';

my $dbh = DBI->connect($dsn, $user, $password, { RaiseError => 1, AutoCommit => 1 })
	or die "Cannot connect to database: $DBI::errstr";

print "Successfully connected to SQL Server!\n";

# Perform database operations (e.g., execute queries)
my $sth = $dbh->prepare("SELECT * FROM dbo.ChineseCharTest order by id");
$sth->execute();
while (my @row = $sth->fetchrow_array()) {
    print join(", ", @row), "\n";
}
$sth->finish();

$dbh->disconnect();
