if exists (select * from dbo.sysobjects where id = object_id(N'[TimetableOfDelivery]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [TimetableOfDelivery]
GO



CREATE TABLE [TimetableOfDelivery] (
	DayofWeekNo [smallint] NOT NULL ,
	[TradePointNo] [smallint] NOT NULL ,
	TimeDelivery datetime null
	CONSTRAINT [PK_TimetableOfDelivery] PRIMARY KEY  CLUSTERED 
	(
		DayofWeekNo,[TradePointNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO