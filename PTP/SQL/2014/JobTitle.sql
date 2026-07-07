if exists (select * from dbo.sysobjects where id = object_id(N'[JobTitle]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [JobTitle]
GO

CREATE TABLE [JobTitle] (
	[JobTitleNo] [smallint] NOT NULL ,
	[JobTitleName] [varchar] (250)  NOT NULL 
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[JobTitle] ADD CONSTRAINT [PK_JobTitle] PRIMARY KEY  CLUSTERED 
	(
		[JobTitleNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO


 CREATE UNIQUE INDEX [JobTitleName] ON [dbo].[JobTitle]([JobTitleName]) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO
 insert into JobTitle(JobTitleNo, JobTitleName)
Select 1,'торговый представитель'
GO
 insert into JobTitle(JobTitleNo, JobTitleName)
Select 2,'супервайзер'
GO