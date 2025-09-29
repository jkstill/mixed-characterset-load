
set nocount on

:setvar SQLCMDMAXVARTYPEWIDTH 50
:setvar SQLCMDMAXFIXEDTYPEWIDTH 70


use cset;
go
-- insert into sql server

select id, txt  from dbo.ChineseCharTest;


