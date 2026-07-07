if exists (select * from dbo.sysobjects where id = object_id(N'[ScheduleOfVisits]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [ScheduleOfVisits]
GO
CREATE TABLE [ScheduleOfVisits] (
	[ScheduleOfVisitsNo] int Not NULL,	
	[DayOfWeekNo] [smallint] NOT NULL ,
	[EmployeeNo] [int] NOT NULL ,
	CONSTRAINT [PK_ScheduleOfVisits] PRIMARY KEY  CLUSTERED 
	(
		[ScheduleOfVisitsNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
go
 CREATE  UNIQUE  INDEX [ScheduleOfVisits_DayOfWeekNo_EmployeeNo] ON [dbo].[ScheduleOfVisits](DayOfWeekNo, EmployeeNo) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO
ALTER TABLE [dbo].[ScheduleOfVisits] ADD CONSTRAINT [FK_ScheduleOfVisits_DayOfWeek] FOREIGN KEY 
	(
		[DayOfWeekNo]
	) REFERENCES [DayOfWeek] (
		[DayOfWeekNo]
	)
GO

ALTER TABLE [dbo].[ScheduleOfVisits] ADD CONSTRAINT [FK_ScheduleOfVisits_Employee] FOREIGN KEY 
	(
		[EmployeeNo]
	) REFERENCES [Employee] (
		[EmployeeNo]
	)
GO


GO
if exists (select * from dbo.sysobjects where id = object_id(N'[ScheduleOfVisitsDetail]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [ScheduleOfVisitsDetail]
GO
CREATE TABLE [ScheduleOfVisitsDetail] (
	[ScheduleOfVisitsDetailNo] int Not NULL	,
	[ScheduleOfVisitsNo] int Not NULL	,
	[TimeSchedule] datetime NOT NULL ,
	[TradePointNo] [smallint] NOT NULL ,
	CONSTRAINT [PK_ScheduleOfVisitsDetail] PRIMARY KEY  CLUSTERED 
	(
		[ScheduleOfVisitsDetailNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO
 CREATE  UNIQUE  INDEX [ScheduleOfVisitsDetail_ScheduleOfVisitsNo_TimeSchedule_TradePointNo] ON [dbo].[ScheduleOfVisitsDetail](ScheduleOfVisitsNo,TimeSchedule,TradePointNo) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO

ALTER TABLE [dbo].[ScheduleOfVisitsDetail] ADD CONSTRAINT [FK_ScheduleOfVisitsDetail_ScheduleOfVisits] FOREIGN KEY 
	(
		[ScheduleOfVisitsNo]
	) REFERENCES [ScheduleOfVisits] (
		[ScheduleOfVisitsNo]
	)ON DELETE CASCADE 
GO

ALTER TABLE [dbo].[ScheduleOfVisitsDetail] ADD CONSTRAINT [FK_ScheduleOfVisitsDetail_TradePoint] FOREIGN KEY 
	(
		[TradePointNo]
	) REFERENCES [TradePoint] (
		[TradePointNo]
	)ON DELETE CASCADE 
GO

--------------------------------------------------------

if exists (select * from dbo.sysobjects where id = object_id(N'[PlanScheduleOfVisits]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [PlanScheduleOfVisits]
GO
CREATE TABLE [PlanScheduleOfVisits] (
	[PlanScheduleOfVisitsNo] int Not NULL,	
	[MonthNo] [tinyint] NOT NULL ,
	[YearNo] [smallint] NOT NULL ,
	[EmployeeNo] [int] NOT NULL ,
	CONSTRAINT [PK_PlanScheduleOfVisits] PRIMARY KEY  CLUSTERED 
	(
		[PlanScheduleOfVisitsNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
go
 CREATE  UNIQUE  INDEX [PlanScheduleOfVisits_YearNo_MonthNo_EmployeeNo] ON [dbo].[PlanScheduleOfVisits](YearNo,MonthNo, EmployeeNo) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO


ALTER TABLE [dbo].[PlanScheduleOfVisits] ADD CONSTRAINT [FK_PlanScheduleOfVisits_Employee] FOREIGN KEY 
	(
		[EmployeeNo]
	) REFERENCES [Employee] (
		[EmployeeNo]
	)
GO

if exists (select * from dbo.sysobjects where id = object_id(N'[PlanScheduleOfVisitsDetail]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [PlanScheduleOfVisitsDetail]
GO
CREATE TABLE [PlanScheduleOfVisitsDetail] (
	[PlanScheduleOfVisitsDetailNo] int Not NULL,	
	[PlanScheduleOfVisitsNo] int Not NULL,	
	[PlanTimeSchedule] datetime NOT NULL ,
	[TradePointNo] [smallint] NOT NULL ,
	PlanDayNo smallint default(0) not null,
	CONSTRAINT [PK_PlanScheduleOfVisitsDetail] PRIMARY KEY  CLUSTERED 
	(
		[PlanScheduleOfVisitsDetailNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
go
 CREATE  UNIQUE  INDEX [PlanScheduleOfVisitsDetail_PlanScheduleOfVisitsNo_PlanDayNo_TradePointNo] ON [dbo].[PlanScheduleOfVisitsDetail](PlanScheduleOfVisitsNo,PlanDayNo,TradePointNo) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO
ALTER TABLE [dbo].[PlanScheduleOfVisitsDetail] ADD CONSTRAINT [FK_PlanScheduleOfVisitsDetail_PlanScheduleOfVisits] FOREIGN KEY 
	(
		[PlanScheduleOfVisitsNo]
	) REFERENCES [PlanScheduleOfVisits] (
		[PlanScheduleOfVisitsNo]
	)ON DELETE CASCADE 
GO

ALTER TABLE [dbo].[PlanScheduleOfVisitsDetail] ADD CONSTRAINT [FK_PlanScheduleOfVisitsDetail_TradePoint] FOREIGN KEY 
	(
		[TradePointNo]
	) REFERENCES [TradePoint] (
		[TradePointNo]
	)
GO



