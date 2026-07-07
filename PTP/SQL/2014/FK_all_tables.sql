ALTER TABLE Employee ADD CONSTRAINT [FK_Employee_GroupEmployee] FOREIGN KEY 
	(GroupEmployeeNo) REFERENCES GroupEmployee (GroupEmployeeNo) 
GO

ALTER TABLE Employee ADD CONSTRAINT [FK_Employee_JobTitle] FOREIGN KEY 
	(JobTitleNo) REFERENCES JobTitle (JobTitleNo) 
GO

ALTER TABLE EmployeeTradePoint ADD CONSTRAINT [FK_EmployeeTradePoint_Employee] FOREIGN KEY 
	(EmployeeNo) REFERENCES Employee (EmployeeNo)  
GO
--alter table EmployeeTradePoint drop constraint  FK_EmployeeTradePoint_TradePoint
ALTER TABLE EmployeeTradePoint ADD CONSTRAINT [FK_EmployeeTradePoint_TradePoint] FOREIGN KEY 
	(TradePointNo) REFERENCES TradePoint (TradePointNo) ON DELETE CASCADE 
GO
ALTER TABLE logTable ADD CONSTRAINT [FK_logTable_logAction] FOREIGN KEY 
	(logActionNo) REFERENCES logAction (logActionNo)  
GO

ALTER TABLE logTable ADD CONSTRAINT [FK_logTable_logObject] FOREIGN KEY 
	(logObjectNo) REFERENCES logObject (logObjectNo)  
GO

ALTER TABLE PopulatedPoint ADD CONSTRAINT [FK_PopulatedPoint_TypePopulatedPoint] FOREIGN KEY 
	(TypePopulatedPointNo) REFERENCES TypePopulatedPoint (TypePopulatedPointNo)  
GO

ALTER TABLE PopulatedPoint ADD CONSTRAINT [FK_PopulatedPoint_Region] FOREIGN KEY 
	(RegionNo) REFERENCES Region (RegionNo)  
GO
ALTER TABLE Region ADD CONSTRAINT [FK_Region_State] FOREIGN KEY 
	(StateNo) REFERENCES State (StateNo)  
GO
--alter table TimetableOfDelivery drop constraint  FK_TimetableOfDelivery_DayofWeek

ALTER TABLE TimetableOfDelivery ADD CONSTRAINT [FK_TimetableOfDelivery_DayofWeek] FOREIGN KEY 
	(DayofWeekNo) REFERENCES DayofWeek (DayofWeekNo) ON DELETE CASCADE  
GO
---alter table TimetableOfDelivery drop constraint  FK_TimetableOfDelivery_TradePoint

ALTER TABLE TimetableOfDelivery ADD CONSTRAINT [FK_TimetableOfDelivery_TradePoint] FOREIGN KEY 
	(TradePointNo) REFERENCES TradePoint (TradePointNo) ON DELETE CASCADE   
GO

ALTER TABLE TradePoint ADD CONSTRAINT [FK_TradePoint_PopulatedPoint] FOREIGN KEY 
	(PopulatedPointNo) REFERENCES PopulatedPoint (PopulatedPointNo)  
GO

ALTER TABLE TradePoint ADD CONSTRAINT [FK_TradePoint_TypeTradePoint] FOREIGN KEY 
	(TypeTradePointNo) REFERENCES TypeTradePoint (TypeTradePointNo)  
GO

ALTER TABLE TradePoint ADD CONSTRAINT [FK_TradePoint_TradeRegion] FOREIGN KEY 
	(TradeRegionNo) REFERENCES TradeRegion (TradeRegionNo)  
GO

ALTER TABLE TradePoint ADD CONSTRAINT [FK_TradePoint_PlanCategory] FOREIGN KEY 
	(PlanCategoryNo) REFERENCES PlanCategory (PlanCategoryNo)  
GO