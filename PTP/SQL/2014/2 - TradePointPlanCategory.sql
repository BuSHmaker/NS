if exists (select * from dbo.sysobjects where id = object_id(N'[TradePointPlanCategory]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [TradePointPlanCategory]
GO



CREATE TABLE [TradePointPlanCategory] (
	[TradePointNo] [smallint] NOT NULL ,
	PlanCategoryNo [smallint] NOT NULL ,
	GroupDistributionNo [smallint] NOT NULL ,
	CONSTRAINT [PK_TradePointPlanCategory] PRIMARY KEY  CLUSTERED 
	(
		[PlanCategoryNo],
		[TradePointNo],
		GroupDistributionNo
	) WITH  FILLFACTOR = 90  ON [PRIMARY] ,
	CONSTRAINT [FK_TradePointPlanCategory_PlanCategoryNo] FOREIGN KEY 
	(
		[PlanCategoryNo]
	) REFERENCES [PlanCategory] (
		[PlanCategoryNo]
	),
	CONSTRAINT [FK_TradePointPlanCategory_GroupDistributionNo] FOREIGN KEY 
	(
		[GroupDistributionNo]
	) REFERENCES [GroupDistribution] (
		[GroupDistributionNo]
	) ON DELETE CASCADE ,	CONSTRAINT [FK_TradePointPlanCategory_TradePoint] FOREIGN KEY 
	(
		[TradePointNo]
	) REFERENCES [TradePoint] (
		[TradePointNo]
	)  
) ON [PRIMARY]
GO

 CREATE  UNIQUE  INDEX [IDX_TradePointPlanCategory_GroupDistributionNo] ON [dbo].[TradePointPlanCategory]([TradePointNo],[GroupDistributionNo]) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO

