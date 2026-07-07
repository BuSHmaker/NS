if exists (select * from dbo.sysindexes where name = N'ScheduleOfVisitsDetail_ScheduleOfVisitsNo_TimeSchedule_TradePointNo' and id = object_id(N'[dbo].[ScheduleOfVisitsDetail]'))
drop index [dbo].[ScheduleOfVisitsDetail].[ScheduleOfVisitsDetail_ScheduleOfVisitsNo_TimeSchedule_TradePointNo]
GO

 CREATE  UNIQUE  INDEX [ScheduleOfVisitsDetail_ScheduleOfVisitsNo_TradePointNo] ON [dbo].[ScheduleOfVisitsDetail]([ScheduleOfVisitsNo],  [TradePointNo]) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO

