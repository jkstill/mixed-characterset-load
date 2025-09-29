

use cset;
go
-- insert into sql server

begin transaction;

delete from dbo.ChineseCharTest;

INSERT INTO dbo.ChineseCharTest (id, txt) VALUES
(1, N'Greater than or equal to ≥; less than or equal to ≤'),
(2, N'Café déjà vu – naïve façade résumé; Straße ß; trademark ™'),
(3, N'你好 (Hello)'),
(4, N'世界 (World)'),
(5, N'谢谢 (Thank you)'),
(6, N'再见 (Goodbye)'),
(7, N'Mixed: Café ≥ 你好 世界 ™'),
(8, N'Combo: façade ≤ 谢谢 ß 再见');

commit;

