
create table chinese_char_test (
	id number(3) not null primary key,
	txt varchar(200) not null,
	photo blob,
	photo_clob clob
);
