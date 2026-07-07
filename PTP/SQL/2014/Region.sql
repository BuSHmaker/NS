if exists (select * from dbo.sysobjects where id = object_id(N'[Region]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [Region]
GO

CREATE TABLE [Region] (
	[RegionNo] [smallint] NOT NULL ,
	[RegionName] [varchar] (250)  NOT NULL,
	[StateNo] smallint
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Region] ADD CONSTRAINT [PK_Region] PRIMARY KEY  CLUSTERED 
	(
		[RegionNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO
CREATE UNIQUE INDEX [RegionName] ON [dbo].[Region]([RegionName]) WITH  FILLFACTOR = 90 ON [PRIMARY]

go
insert into Region(RegionNo, RegionName,StateNo)
select 1, 'Харьковский',1
insert into Region(RegionNo, RegionName,StateNo)
select 2, 'Золочевский',1
insert into Region(RegionNo, RegionName,StateNo)
select 3, 'Лозовской',1
insert into Region(RegionNo, RegionName,StateNo)
select 4, 'Волчанский',1
