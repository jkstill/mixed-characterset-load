
set linesize 200 trimspool on
set pagesize 1000
set feedback on

col id format 9999
col txt format a100

select id,txt
	, nvl(dbms_lob.getlength(photo),0) as blob_len
	, nvl(dbms_lob.getlength(photo_clob),0) as clob_len
from chinese_char_test
order by id;


