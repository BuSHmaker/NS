
alter table TimetableOfDelivery add GroupDistributionNo smallint not null default (1)
go
alter table TimetableOfDelivery add CONSTRAINT [FK_TimetableOfDelivery_GroupDistributionNo] FOREIGN KEY 
	(
		[GroupDistributionNo]
	) REFERENCES [GroupDistribution] (
		[GroupDistributionNo]
	) 
go
alter TABLE [TimetableOfDelivery] drop CONSTRAINT [PK_TimetableOfDelivery]
go
alter TABLE [TimetableOfDelivery] add CONSTRAINT [PK_TimetableOfDelivery] PRIMARY KEY  CLUSTERED 
	(
		[DayofWeekNo],
		[TradePointNo],
		[GroupDistributionNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY]
go
