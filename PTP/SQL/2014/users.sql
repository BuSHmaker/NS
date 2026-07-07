if exists (select * from dbo.sysobjects where id = object_id(N'[Users]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [Users]
GO
CREATE TABLE [Users] (
	[UserNo] [smallint] NOT NULL ,
	[UserName] [varchar] (20) COLLATE Cyrillic_General_CI_AS NOT NULL ,
	[CodeAccess] [smallint] NOT NULL ,
	[Password] [varchar] (20) COLLATE Cyrillic_General_CI_AS NULL ,
	[NotWork] [bit] NOT NULL CONSTRAINT [DF_Users_NotWork] DEFAULT (0),
	CONSTRAINT [PK_Users] PRIMARY KEY  NONCLUSTERED 
	(
		[UserNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Users] ADD CONSTRAINT [Users_Password] UNIQUE  NONCLUSTERED 
	(
		[Password]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO

ALTER TABLE [dbo].[Users] ADD CONSTRAINT [Users_UserName] UNIQUE  NONCLUSTERED 
	(
		[UserName]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO
insert into Users(UserNo, UserName, CodeAccess, [PassWord])
select 1, 'Панибратов',0,'1' 

