if exists (select * from dbo.sysobjects where id = object_id(N'[PlanCategory]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [PlanCategory]
GO

CREATE TABLE [PlanCategory] (
	[PlanCategoryNo] [smallint] NOT NULL ,
	[PlanCategoryName] [varchar] (100)  NOT NULL 
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[PlanCategory] ADD CONSTRAINT [PK_PlanCategory] PRIMARY KEY  CLUSTERED 
	(
		[PlanCategoryNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO


 CREATE UNIQUE INDEX [PlanCategoryName] ON [dbo].[PlanCategory]([PlanCategoryName]) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO
 insert into PlanCategory(PlanCategoryNo, PlanCategoryName)
Select 1,'Категория I'
GO
 insert into PlanCategory(PlanCategoryNo, PlanCategoryName)
Select 2,'Категория II'
GO
 insert into PlanCategory(PlanCategoryNo, PlanCategoryName)
Select 3,'Категория III'
GO