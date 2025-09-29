load data
CHARACTERSET WE8MSWIN1252
infile 'data/cset.ChineseCharTest.dat'
 "str '<EORD>'"
truncate
into table jkstill.chinese_char_test
fields terminated by '<EOFD>'
trailing nullcols
(
id ,
txt  "DECODE(:txt, CHR(00), NULL, :txt)"
)

