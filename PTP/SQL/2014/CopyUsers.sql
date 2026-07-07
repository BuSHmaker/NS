if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[CopyUsers]') and OBJECTPROPERTY(id, N'IsProcedure') = 1)
drop procedure [dbo].[CopyUsers]
GO



SET QUOTED_IDENTIFIER OFF 
GO
SET ANSI_NULLS ON 
GO


Create                  PROCEDURE CopyUsers(@UserNoOld smallint, @UserNoNew smallint) 
AS
BEGIN

 DECLARE @TmpStr NVarChar(4000),
         @Columns VarChar(2000),
         @Column  VarChar(100)
         

 SET @Columns = 'New.CodeAccess=Old.CodeAccess'
 
 DECLARE TmpCur CURSOR LOCAL
 FOR
 SELECT COLUMN_NAME from INFORMATION_SCHEMA.columns
 WHERE TABLE_NAME=N'Users'
   and COLUMN_NAME not in ('UserNo','UserName','CodeAccess','Password') 

 OPEN TmpCur

 FETCH NEXT FROM TmpCur
 INTO @Column

 WHILE @@FETCH_STATUS=0 
  BEGIN 
   SET @Columns=@Columns+','+'New.'+@Column+'=Old.'+@Column   


   FETCH NEXT FROM TmpCur
   INTO @Column
  END

 CLOSE TmpCur

 PRINT @Columns
 
 SET @TmpStr ='
               Update New set '+@Columns+'
               from Users New, Users Old
               where New.UserNo = @UserNoNew
                 and Old.UserNo = @UserNoOld  '

 EXEC sp_executesql @TmpStr,
                      N'@UserNoNew integer,@UserNoOld integer',
                      @UserNoNew=@UserNoNew,@UserNoOld=@UserNoOld

END











GO
SET QUOTED_IDENTIFIER OFF 
GO
SET ANSI_NULLS ON 
GO

