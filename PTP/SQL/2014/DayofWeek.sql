if exists (select * from dbo.sysobjects where id = object_id(N'[DayofWeek]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [DayofWeek]
GO

CREATE TABLE [DayofWeek] (
	[DayofWeekNo] [smallint] NOT NULL ,
	[DayofWeekName] [varchar] (20)  NOT NULL,
	[DayofWeekID] smallint
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[DayofWeek] ADD CONSTRAINT [PK_DayofWeek] PRIMARY KEY  CLUSTERED 
	(
		[DayofWeekNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO
CREATE UNIQUE INDEX [DayofWeekName] ON [dbo].[DayofWeek]([DayofWeekName]) WITH  FILLFACTOR = 90 ON [PRIMARY]

go
insert into DayofWeek(DayofWeekNo, DayofWeekName,DayofWeekID)
select 1, 'понедельник',2
insert into DayofWeek(DayofWeekNo, DayofWeekName,DayofWeekID)
select 2, 'вторник',3
insert into DayofWeek(DayofWeekNo, DayofWeekName,DayofWeekID)
select 3, 'среда',4
insert into DayofWeek(DayofWeekNo, DayofWeekName,DayofWeekID)
select 4, 'четверг',5
insert into DayofWeek(DayofWeekNo, DayofWeekName,DayofWeekID)
select 5, 'пятница',6
insert into DayofWeek(DayofWeekNo, DayofWeekName,DayofWeekID)
select 6, 'суббота',7
insert into DayofWeek(DayofWeekNo, DayofWeekName,DayofWeekID)
select 7, 'воскресенье',1
