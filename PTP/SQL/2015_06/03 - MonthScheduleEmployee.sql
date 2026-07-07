if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[MonthScheduleEmployee]') and OBJECTPROPERTY(id, N'IsProcedure') = 1)
drop procedure [dbo].[MonthScheduleEmployee]
GO


SET QUOTED_IDENTIFIER ON 
GO
SET ANSI_NULLS ON 
GO


--MonthScheduleEmployee 7


CREATE    PROCEDURE MonthScheduleEmployee
 @PlanScheduleOfVisitsNo smallint
AS
BEGIN
 DECLARE @TmpStr    NVarChar(1000),
         @TmpStr2   NVarChar(1000),
         @ResultStr NVarChar(1000),
         @EmployeeNo SmallInt,
         @MonthNo    SmallInt,
         @YearNo     SmallInt      
 
 --SELECT @EmployeeNo = EmployeeNo,@MonthNo = MonthNo, @YearNo = YearNo FROM   PlanScheduleOfVisits WHERE PlanScheduleOfVisitsNo = @PlanScheduleOfVisitsNo
 
/*
 CREATE TABLE #Tmp (TradePointNo SmallInt, d1 varchar(5) , d2 varchar(5), d3 varchar(5), d4 varchar(5), d5 varchar(5), d6 varchar(5), d7 varchar(5), d8 varchar(5), d9 varchar(5), d10 varchar(5)
					 , d11 varchar(5),d12 varchar(5),d13 varchar(5),d14 varchar(5),d15 varchar(5),d16 varchar(5),d17 varchar(5),d18 varchar(5),d19 varchar(5), d20 varchar(5)
					 , d21 varchar(5),d22 varchar(5),d23 varchar(5),d24 varchar(5),d25 varchar(5),d26 varchar(5),d27 varchar(5),d28 varchar(5),d29 varchar(5), d30 varchar(5)
 					 , d31 varchar(5))
*/
SELECT psvd.TradePointNo, tp.TradePointName,
    MAX(CASE PlanDayNo WHEN 1 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d1,
    MAX(CASE PlanDayNo WHEN 2 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d2,
    MAX(CASE PlanDayNo WHEN 3 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d3,
    MAX(CASE PlanDayNo WHEN 4 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d4,
    MAX(CASE PlanDayNo WHEN 5 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d5,
    MAX(CASE PlanDayNo WHEN 6 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d6,
    MAX(CASE PlanDayNo WHEN 7 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d7,
    MAX(CASE PlanDayNo WHEN 8 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d8,
    MAX(CASE PlanDayNo WHEN 9 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d9,
    MAX(CASE PlanDayNo WHEN 10 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d10,
    MAX(CASE PlanDayNo WHEN 11 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d11,
    MAX(CASE PlanDayNo WHEN 12 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d12,
    MAX(CASE PlanDayNo WHEN 13 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d13,
    MAX(CASE PlanDayNo WHEN 14 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d14,
    MAX(CASE PlanDayNo WHEN 15 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d15,
    MAX(CASE PlanDayNo WHEN 16 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d16,
    MAX(CASE PlanDayNo WHEN 17 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d17,
    MAX(CASE PlanDayNo WHEN 18 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d18,
    MAX(CASE PlanDayNo WHEN 19 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d19,
    MAX(CASE PlanDayNo WHEN 20 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d20,
    MAX(CASE PlanDayNo WHEN 21 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d21,
    MAX(CASE PlanDayNo WHEN 22 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d22,
    MAX(CASE PlanDayNo WHEN 23 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d23,
    MAX(CASE PlanDayNo WHEN 24 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d24,
    MAX(CASE PlanDayNo WHEN 25 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d25,
    MAX(CASE PlanDayNo WHEN 26 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d26,
    MAX(CASE PlanDayNo WHEN 27 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d27,
    MAX(CASE PlanDayNo WHEN 28 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d28,
    MAX(CASE PlanDayNo WHEN 29 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d29,
    MAX(CASE PlanDayNo WHEN 30 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d30,
    MAX(CASE PlanDayNo WHEN 31 THEN left(convert(varchar, PlanTimeSchedule,108),5)  ELSE '' END) AS d31
FROM PlanScheduleOfVisitsDetail psvd join TradePoint tp on tp.TradePointNo = psvd.TradePointNo 
where PlanScheduleOfVisitsNo = @PlanScheduleOfVisitsNo
GROUP BY psvd.TradePointNo, tp.TradePointName



END















GO
SET QUOTED_IDENTIFIER OFF 
GO
SET ANSI_NULLS ON 
GO

