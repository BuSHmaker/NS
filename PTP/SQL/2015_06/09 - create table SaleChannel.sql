CREATE TABLE [SaleChannel] (
	[SaleChannelNo] [smallint] NOT NULL ,
	[SaleChannelName] [varchar] (250) COLLATE Cyrillic_General_CI_AS NOT NULL ,
	CONSTRAINT [PK_SaleChannel] PRIMARY KEY  CLUSTERED 
	(
		[SaleChannelNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
) ON [PRIMARY]
GO

ALTER TABLE TradePoint ADD [SaleChannelNo] [smallint] null

GO

ALTER TABLE TradePoint ADD CONSTRAINT [FK_TradePoint_SaleChannel] FOREIGN KEY 
	(
		[SaleChannelNo]
	) REFERENCES [SaleChannel] (
		[SaleChannelNo]
	)
GO
