if exists (select * from dbo.sysobjects where id = object_id(N'[TimetableOfDelivery]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [TimetableOfDelivery]
GO




CREATE TABLE [TimetableOfDelivery] (
	[DayofWeekNo] [smallint] NOT NULL ,
	[TradePointNo] [smallint] NOT NULL ,
	[TimeDelivery] [datetime] NULL ,
	[GroupDistributionNo] [smallint] NOT NULL CONSTRAINT [DF__Timetable__Group__25518C17] DEFAULT (1),
	CONSTRAINT [PK_TimetableOfDelivery] PRIMARY KEY  CLUSTERED 
	(
		[DayofWeekNo],
		[TradePointNo],
		[GroupDistributionNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] ,
	CONSTRAINT [FK_TimetableOfDelivery_DayofWeek] FOREIGN KEY 
	(
		[DayofWeekNo]
	) REFERENCES [DayofWeek] (
		[DayofWeekNo]
	) ON DELETE CASCADE ,
	CONSTRAINT [FK_TimetableOfDelivery_GroupDistributionNo] FOREIGN KEY 
	(
		[GroupDistributionNo]
	) REFERENCES [GroupDistribution] (
		[GroupDistributionNo]
	),
	CONSTRAINT [FK_TimetableOfDelivery_TradePoint] FOREIGN KEY 
	(
		[TradePointNo]
	) REFERENCES [TradePoint] (
		[TradePointNo]
	) ON DELETE CASCADE 
) ON [PRIMARY]
GO


