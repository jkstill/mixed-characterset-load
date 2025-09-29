
-- create in SQL Server

use cset;
go

CREATE TABLE ChineseCharTest (
    id INT PRIMARY KEY,
    txt NVARCHAR(200),
    photo varbinary(max) NULL
);
