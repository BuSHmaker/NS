if exists (select * from dbo.sysobjects where id = object_id(N'[TPMonth]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [TPMonth]
GO



CREATE TABLE [TPMonth] (
	[TPMonthNo] [smallint] NOT NULL ,
	[TPMonthName] [varchar] (20) COLLATE Cyrillic_General_CI_AS NOT NULL ,
	CONSTRAINT [PK_TPMonth] PRIMARY KEY  CLUSTERED 
	(
		[TPMonthNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO

INSERT INTO [TPMonth]([TPMonthNo], [TPMonthName])
SELECT 1, '€нварь'
UNION ALL SELECT 2, 'февраль'
UNION ALL SELECT 3, 'март'
UNION ALL SELECT 4, 'апрель'
UNION ALL SELECT 5, 'май'
UNION ALL SELECT 6, 'июнь'
UNION ALL SELECT 7, 'июль'
UNION ALL SELECT 8, 'август'
UNION ALL SELECT 9, 'сент€брь'
UNION ALL SELECT 10, 'окт€брь'
UNION ALL SELECT 11, 'но€брь'
UNION ALL SELECT 12, 'декабрь'

