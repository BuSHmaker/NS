SET QUOTED_IDENTIFIER ON 
GO
SET ANSI_NULLS ON 
GO


-- FillMonthScheduleEmployee 7

ALTER     PROCEDURE FillMonthScheduleEmployee
 @PlanScheduleOfVisitsNo smallint
AS
BEGIN
 DECLARE @EmployeeNo SmallInt,
         @MonthNo    SmallInt,
         @YearNo     SmallInt,
	 @DayNo	     smallint,
	 @CurrentDay datetime,
	 @StartMonth datetime,
	 @EndMonth datetime,
	 @MaxPlanScheduleOfVisitsDetailNo bigint
      
 
 SELECT @EmployeeNo = EmployeeNo,@MonthNo = MonthNo, @YearNo = YearNo FROM   PlanScheduleOfVisits WHERE PlanScheduleOfVisitsNo = @PlanScheduleOfVisitsNo
 

set @StartMonth = convert(datetime,convert(varchar,@YearNo)+'-'+convert(varchar,@MonthNo)+'-01')
select @EndMonth = DateAdd(dd,-1,DateAdd(mm, 1, @StartMonth )), @CurrentDay = @StartMonth, @DayNo = 1
--select @StartMonth, @EndMonth
create table #Month (MonthDay datetime,MonthDayNo smallint, DayofWeekNo smallint )
while @CurrentDay < DateAdd(dd,1,@EndMonth )
begin
  insert into #Month (MonthDay ,MonthDayNo , DayofWeekNo ) 
  SELECT @CurrentDay, @DayNo, (SELECT DayofWeekNo FROM DayofWeek WHERE DayofWeekID = DATEPART(dw, @CurrentDay))
  SELECT @CurrentDay = DATEADD(dd,1, @CurrentDay), @DayNo= @DayNo+1	
end
create table #Tmp (TimeSchedule datetime,TradePointNo smallint, MonthDayNo smallint, Rowid int identity(1,1))
insert into #Tmp (TimeSchedule,TradePointNo, MonthDayNo )
select svd.TimeSchedule,svd.TradePointNo , m.MonthDayNo
from dbo.ScheduleOfVisits sv 
join dbo.ScheduleOfVisitsDetail svd on svd.ScheduleOfVisitsNo = sv.ScheduleOfVisitsNo 
join #Month m on sv.DayOfWeekNo = m.DayofWeekNo
where sv.EmployeeNo = @EmployeeNo

delete PlanScheduleOfVisitsDetail  where PlanScheduleOfVisitsNo = @PlanScheduleOfVisitsNo
select @MaxPlanScheduleOfVisitsDetailNo = isnull(Max(PlanScheduleOfVisitsDetailNo),0) from PlanScheduleOfVisitsDetail

insert into PlanScheduleOfVisitsDetail (PlanScheduleOfVisitsDetailNo, PlanScheduleOfVisitsNo,PlanTimeSchedule,TradePointNo,PlanDayNo )
select @MaxPlanScheduleOfVisitsDetailNo+Rowid,@PlanScheduleOfVisitsNo, TimeSchedule, TradePointNo ,MonthDayNo from #Tmp  
 
end

GO
SET QUOTED_IDENTIFIER OFF 
GO
SET ANSI_NULLS ON 
GO

