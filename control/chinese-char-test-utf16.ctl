load data
CHARACTERSET UTF16
infile 'data/cset.ChineseCharTest-unicode.dat'
 "str '<EORD>'"
truncate
into table jkstill.chinese_char_test
fields terminated by '<EOFD>'
trailing nullcols
(
id ,
txt  "DECODE(:txt, CHR(00), NULL, :txt)",
photo_clob CHAR(10485760)
)

