if exists (select * from dbo.sysobjects where id = object_id(N'[GroupEmployee]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [GroupEmployee]
GO

CREATE TABLE [GroupEmployee] (
	[GroupEmployeeNo] [smallint] NOT NULL ,
	[GroupEmployeeName] [varchar] (250)  NOT NULL,
	[SupervisoryEmployeeNo] smallint
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[GroupEmployee] ADD CONSTRAINT [PK_GroupEmployee] PRIMARY KEY  CLUSTERED 
	(
		[GroupEmployeeNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO

 CREATE UNIQUE INDEX [GroupEmployeeName] ON [dbo].[GroupEmployee]([GroupEmployeeName]) WITH  FILLFACTOR = 90 ON [PRIMARY]

