if exists (select * from dbo.sysobjects where id = object_id(N'[EmployeeTradePoint]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [EmployeeTradePoint]
GO



CREATE TABLE [EmployeeTradePoint] (
	[EmployeeNo] [int] NOT NULL ,
	[TradePointNo] [smallint] NOT NULL 
	CONSTRAINT [PK_EmployeeTradePoint] PRIMARY KEY  CLUSTERED 
	(
		[EmployeeNo],[TradePointNo] 
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO