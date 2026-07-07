if exists (select * from dbo.sysobjects where id = object_id(N'[TypeTradePoint]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [TypeTradePoint]
GO

CREATE TABLE [TypeTradePoint] (
	[TypeTradePointNo] [smallint] NOT NULL ,
	[TypeTradePointName] [varchar] (250)  NOT NULL 
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[TypeTradePoint] ADD CONSTRAINT [PK_TypeTradePoint] PRIMARY KEY  CLUSTERED 
	(
		[TypeTradePointNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO


 CREATE UNIQUE INDEX [TypeTradePointName] ON [dbo].[TypeTradePoint]([TypeTradePointName]) WITH  FILLFACTOR = 90 ON [PRIMARY]
GO
 insert into TypeTradePoint(TypeTradePointNo, TypeTradePointName)
Select 1,'супермаркет'
GO
 insert into TypeTradePoint(TypeTradePointNo, TypeTradePointName)
Select 2,'магазин'
GO
 insert into TypeTradePoint(TypeTradePointNo, TypeTradePointName)
Select 3,'киоск'



