if exists (select * from dbo.sysobjects where id = object_id(N'[logAction]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [logAction]
GO




CREATE TABLE [logAction] (
	logActionNo [smallint] NOT NULL ,
	logActionName varchar (150) COLLATE Cyrillic_General_CI_AS NOT NULL ,
	CONSTRAINT [PK_logAction] PRIMARY KEY  CLUSTERED 
	(
		[logActionNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO
insert into logAction(logActionNo, logActionName)
SELECT 1, 'Вход'
UNION ALL  SELECT 2, 'Выход'
UNION ALL  SELECT 3, 'Редактирование'
UNION ALL  SELECT 4, 'Добавление'
UNION ALL  SELECT 5, 'Удаление'
go

if exists (select * from dbo.sysobjects where id = object_id(N'[logObject]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [logObject]
GO




CREATE TABLE [logObject] (
	logObjectNo [smallint] NOT NULL ,
	logObjectName varchar (150) COLLATE Cyrillic_General_CI_AS NOT NULL ,
	CONSTRAINT [PK_logObject] PRIMARY KEY  CLUSTERED 
	(
		[logObjectNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO
insert into logObject(logObjectNo, logObjectName)
SELECT 1, 'Программа'
UNION ALL  SELECT 2, 'Дни недели'
UNION ALL  SELECT 3, 'Сотрудники'
UNION ALL  SELECT 4, 'Группы сотрудников'
UNION ALL  SELECT 5, 'Должности'
UNION ALL  SELECT 6, 'Категории планирования'
UNION ALL  SELECT 7, 'Населенные пункты'
UNION ALL  SELECT 8, 'Районы'
UNION ALL  SELECT 9, 'Области'
UNION ALL  SELECT 10, 'Торговые точки'
UNION ALL  SELECT 11, 'Торговые регионы'
UNION ALL  SELECT 12, 'Типы торговых точек'
UNION ALL  SELECT 13, 'Типы населенных пунктов'
UNION ALL  SELECT 14, 'Пользователи'
go
if exists (select * from dbo.sysobjects where id = object_id(N'[logTable]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [logTable]
GO




CREATE TABLE [logTable] (
	logTableNo [int] identity(1,1)  NOT NULL ,
	logActionNo [smallint] NOT NULL ,
	logObjectNo smallint not null,
	UserNo smallint not null,
	DateTimeInsert datetime default(getdate()),
	CONSTRAINT [PK_logTable] PRIMARY KEY  CLUSTERED 
	(
		[logTableNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO



