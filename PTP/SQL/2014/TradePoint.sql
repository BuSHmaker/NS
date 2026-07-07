if exists (select * from dbo.sysobjects where id = object_id(N'[TradePoint]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [TradePoint]
GO

CREATE TABLE [TradePoint] (
	[TradePointNo] [smallint] NOT NULL ,
	[TradePointName] [varchar] (100)  NULL,
	[Address] [varchar] (250)  NULL,
	[Note] [varchar] (500)   NULL,
	[MainOrganization] [varchar] (250)  NULL,
	[PopulatedPointNo] [smallint] NOT NULL ,
	[TypeTradePointNo] [smallint] NOT NULL ,
	[TradeRegionNo] [smallint] NOT NULL ,
	[PlanCategoryNo] smallint not null,
	StartTimeOfWork datetime,
	EndTimeOfWork datetime,
	[NotWork] [bit] NOT NULL CONSTRAINT [DF_TradePointNotWork] DEFAULT (0)

) ON [PRIMARY]
GO
ALTER TABLE [dbo].[TradePoint] ADD CONSTRAINT [PK_TradePoint] PRIMARY KEY  CLUSTERED 
	(
		[TradePointNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO

alter table TradePoint alter column [TradePointName] [varchar] (100)  NOT NULL
go
alter table TradePoint add
	StartTimeOfBreak datetime,
	EndTimeOfBreak datetime,
	GEOlongitude decimal(10,6),
	GEOwidth decimal(10,6)