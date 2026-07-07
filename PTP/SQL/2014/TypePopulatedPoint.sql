if exists (select * from dbo.sysobjects where id = object_id(N'[PopulatedPoint]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [PopulatedPoint]
GO

CREATE TABLE [PopulatedPoint] (
	[PopulatedPointNo] [smallint] NOT NULL ,
	[PopulatedPointName] [varchar] (250)  NOT NULL,
	[TypePopulatedPointNo] [smallint] NOT NULL ,
	[RegionNo] [smallint] NOT NULL 
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[PopulatedPoint] ADD CONSTRAINT [PK_PopulatedPoint] PRIMARY KEY  CLUSTERED 
	(
		[PopulatedPointNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO
CREATE UNIQUE INDEX [PopulatedPointName_RegionNo] ON [dbo].[PopulatedPoint]([PopulatedPointName],RegionNo) WITH  FILLFACTOR = 90 ON [PRIMARY]

go
insert into PopulatedPoint(PopulatedPointNo, PopulatedPointName,TypePopulatedPointNo, RegionNo)
select 1, 'Лозовая', 1, 3
insert into PopulatedPoint(PopulatedPointNo, PopulatedPointName,TypePopulatedPointNo, RegionNo)
select 2, 'Понютино',3,3
insert into PopulatedPoint(PopulatedPointNo, PopulatedPointName,TypePopulatedPointNo, RegionNo)
select 3, 'Михайловка',4,1