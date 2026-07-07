if exists (select * from dbo.sysobjects where id = object_id(N'[GroupDistribution]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [GroupDistribution]
GO




CREATE TABLE [GroupDistribution] (
	[GroupDistributionNo] [smallint] NOT NULL ,
	[GroupDistributionName] [varchar] (250) COLLATE Cyrillic_General_CI_AS NOT NULL 
	CONSTRAINT [PK_GroupDistribution] PRIMARY KEY  CLUSTERED 
	(
		[GroupDistributionNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO


