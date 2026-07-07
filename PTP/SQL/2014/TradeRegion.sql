if exists (select * from dbo.sysobjects where id = object_id(N'[TradeRegion]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [TradeRegion]
GO

CREATE TABLE [TradeRegion] (
	[TradeRegionNo] [smallint] NOT NULL ,
	[TradeRegionName] [varchar] (100)  NOT NULL 
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[TradeRegion] ADD CONSTRAINT [PK_TradeRegion] PRIMARY KEY  CLUSTERED 
	(
		[TradeRegionNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO


 CREATE UNIQUE INDEX [TradeRegionName] ON [dbo].[TradeRegion]([TradeRegionName]) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO
 insert into TradeRegion(TradeRegionNo, TradeRegionName)
Select 1,'Харьков'
GO
 insert into TradeRegion(TradeRegionNo, TradeRegionName)
Select 2,'Лозовая'
GO
 insert into TradeRegion(TradeRegionNo, TradeRegionName)
Select 3,'Павлоград'
GO