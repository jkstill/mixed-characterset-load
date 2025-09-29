#!/usr/bin/env perl

use warnings;
use strict;
use FileHandle;
use DBI;
use Getopt::Long;
use Data::Dumper;
use Data::HexConverter;

my %optctl = ();

my($db, $username, $password);
my ($help, $sysdba, $connectionMode, $localSysdba, $sysOper) = (0,0,0,0,0);

Getopt::Long::GetOptions(
	\%optctl,
	"database=s"	=> \$db,
	"username=s"	=> \$username,
	"password=s"	=> \$password,
	"sysdba!"		=> \$sysdba,
	"local-sysdba!"=> \$localSysdba,
	"sysoper!"		=> \$sysOper,
	"z|h|help"		=> \$help
);

if (! $localSysdba) {

	$connectionMode = 0;
	if ( $sysOper ) { $connectionMode = 4 }
	if ( $sysdba ) { $connectionMode = 2 }

	usage(1) unless ($db and $username and $password);
}


$|=1; # flush output immediately

my $dbh ;

if ($localSysdba) {
	$dbh = DBI->connect(
		'dbi:Oracle:',undef,undef,
		{
			RaiseError => 1,
			AutoCommit => 0,
			ora_session_mode => 2
		}
	);
} else {
	$dbh = DBI->connect(
		'dbi:Oracle:' . $db,
		$username, $password,
		{
			RaiseError => 1,
			AutoCommit => 0,
			ora_session_mode => $connectionMode
		}
	);
}

die "Connect to  $db failed \n" unless $dbh;
$dbh->{RowCacheSize} = 100;

$dbh->{LongReadLen} = 10 * 2**20;

my $sth = $dbh->prepare(qq{
	select id,photo_clob from chinese_char_test
});

$sth->execute();

# for a real program, lock the row first

my $updateSth = $dbh->prepare(qq{
	update chinese_char_test set photo = ? where id = ?
});

while ( my ($id,$clob) = $sth->fetchrow_array ) {
	print "Processing ID=$id\n";

	my $blob = Data::HexConverter::hex_to_binary(\$clob);

	$updateSth->bind_param(1, $blob, {ora_type => 113}); # 113 = SQLT_BLOB
	$updateSth->bind_param(2, $id);

	$updateSth->execute;

	#if (defined $blob_lob_locator) {
	#$blob_lob_locator->truncate(0);
	#$blob_lob_locator->write($clob);
	#} else {
	#warn "No BLOB locator found for ID=$id\n";
	#}

}

$dbh->commit();

$dbh->disconnect;

sub usage {
	my $exitVal = shift;
	$exitVal = 0 unless defined $exitVal;
	use File::Basename;
	my $basename = basename($0);
	print qq/

usage: $basename

  -database      target instance
  -username      target instance account name
  -password      target instance account password
  -sysdba        logon as sysdba
  -sysoper       logon as sysoper
  -local-sysdba  logon to local instance as sysdba. ORACLE_SID must be set
                 the following options will be ignored:
                   -database
                   -username
                   -password

  example:

  $basename -database dv07 -username scott -password tiger -sysdba  

  $basename -local-sysdba 

/;
   exit $exitVal;
};



