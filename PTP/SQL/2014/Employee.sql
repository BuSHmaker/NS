if exists (select * from dbo.sysobjects where id = object_id(N'[Employee]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [Employee]
GO

CREATE TABLE [Employee] (
	[EmployeeNo] [int] NOT NULL ,
	[LastName] [varchar] (150)  NOT NULL ,
	[FirstName] [varchar] (150)  NOT NULL ,
	[PatronymicName] [varchar] (150)  NOT NULL ,
	[INN] varchar(100),
	[JobTitleNo] smallint,
	[GroupEmployeeNo] smallint,
	[NotWork] [bit] NOT NULL CONSTRAINT [DF_EmployeeNotWork] DEFAULT (0),
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Employee] ADD CONSTRAINT [PK_Employee] PRIMARY KEY  CLUSTERED 
	(
		[EmployeeNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO


 