if exists (select * from dbo.sysobjects where id = object_id(N'[State]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [State]
GO

CREATE TABLE [State] (
	[StateNo] [smallint] NOT NULL ,
	[StateName] [varchar] (250)  NOT NULL
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[State] ADD CONSTRAINT [PK_State] PRIMARY KEY  CLUSTERED 
	(
		[StateNo]
	) WITH  FILLFACTOR = 90  ON [PRIMARY] 
GO
CREATE UNIQUE INDEX [StateName] ON [dbo].[State]([StateName]) WITH  FILLFACTOR = 90 ON [PRIMARY]

go
insert into State(StateNo, StateName)
select 1, 'Харьковская'
insert into State(StateNo, StateName)
select 2, 'Днепропетровская'
