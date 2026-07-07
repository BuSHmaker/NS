if exists (select * from dbo.sysobjects where id = object_id(N'[Menu]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [Menu]
GO






CREATE TABLE [Menu] (
	[UserNo] [smallint] NOT NULL ,
	[ItemName] [varchar] (20) COLLATE Cyrillic_General_CI_AS NOT NULL ,
	[Enabled] [bit] NOT NULL ,
	CONSTRAINT [PK_Menu] PRIMARY KEY  CLUSTERED 
	(
		[UserNo],
		[ItemName]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] ,
	CONSTRAINT [FK_Menu_Users] FOREIGN KEY 
	(
		[UserNo]
	) REFERENCES [Users] (
		[UserNo]
	) ON DELETE CASCADE 
) ON [PRIMARY]
GO


