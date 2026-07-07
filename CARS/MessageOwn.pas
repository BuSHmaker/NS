unit MessageOwn;

interface

uses
  WinTypes, Dialogs, SysUtils, Forms ;

const
  msgNoMessage = 0;
  msgQueryCancel = 1;
  msgQueryExit = 2;
  msgEmpAddError = 3;
  msgIllConnection = 4;
  msgPhotoDelete = 5;
  msgPhotoEdit = 6;
  msgPhotoAddError = 7;
  msgNoHelp = 8 ;
  msgNoNumber = 9 ;
  msgQueryOrderDelete = 10 ;
  msgNoOrder = 11 ;
  msgIllParam = 12;
  msgNoDateAppointment = 13 ;
  msgNoDepartment = 14 ;
  msgNoDepartmentPost = 15 ;
  msgNoOrderContents = 16 ;
  msgNoLeaveType = 17 ;
  msgNoPeriod = 18 ;
  msgNoLeaveDate = 19 ;
  msgQueryDeleteTotal = 20 ;
  msgNoDeleteDate = 21 ;
  msgNoWorkbookDate = 22 ;
  msgNoPostType = 23 ;
  msgNoNumberDate = 24 ;
  msgRestoreEmp = 25 ;
  msgEmpNotExist = 26 ;
  msgQueryDeleteRecord = 27 ;
  msgQueryExitUpdate = 28 ;
  msgTableEdit = 29;
  msgFindStart = 30;

  idAttention = 0;
  idError = 1;
  idConfirm = 2;
  idInform = 3;

function MsgOwn(MsgID, Kind:integer; Btn:word):integer;
function MsgDBError(TextMessage: string):Integer;


implementation

const

msgText : array [0..30] of string = (
                          '',
                          'Учетная запись о сотруднике изменена' +
                          #13#10 + 'Отменить коррекции ?',
                          'Редактируется учетная запись о сотруднике' +
                          #13#10 + 'Выйти без сохранения коррекций ?',
                          'Не введены требуемые учетные данные, или табельный номер не уникален',
                          'Неверные имя и/или пароль, или сервер не запущен' +
                          #13#10 + 'Проверьте реквизиты и повторите ввод',
                          'Фотография удаляется и восстановить ее невозможно' +
                          #13#10 + 'Удалить фотографию ?',
                          'Фотография удаляется и восстановить ее невозможно' +
                          #13#10 + 'Заменить фотографию ?',
                          'Ошибка добавления фотографии',
                          'В данной версии программы справка отсутствует',
                          'Табельный номер должен быть указан',
                          'Удаленный приказ восстановлению не подлежит' +
                          #13#10 + 'Удалить приказ ?',
                          'Номер приказа должен быть указан',
                          'Неверные параметры при запуске программы' +
                          #13#10 + 'Формат:  Personnel [сервер_БД имя_пользователя пароль_пользователя]',
                          'Дата назначения или перемещения должна быть указана',
                          'Подразделение должно быть указано',
                          'Штатная должность должна быть указана',
                          'Содержание приказа должно быть указано',
                          'Вид отпуска должен быть указан',
                          'Период, за который полагается отпуск, должен быть указан',
                          'Срок отпуска должен быть указан',
                          'Удаляется учетная запись указанного сотрудника' +
                          #13#10 + 'Удалить учетную запись и всю связанную информацию ?',
                          'Дата увольнения должна быть указана',
                          'Дата получения трудовой книжки должна быть указана',
                          'Тип должности должен быть указан',
                          'Дата приказа должна быть указана',
                          'Восстановить информацию об указанном сотруднике ?',
                          'Учетная запись сотрудника не создана',
                          'Удалить запись ?',
                          'Редактируется текущая запись' +
                          #13#10 + 'Выйти без сохранения коррекций ?',
                          'На текущей странице данные изменены. ' +
                          #13#10 + 'Отменить коррекции ?',
                          'Указанное подразделение не найдено' +
                          #13#10 + 'Повторить поиск от начала штатного расписания ?'
                                    );


// Вывод сообщений
function MsgOwn(MsgID, Kind: Integer; Btn:word): Integer;
var
  IDMess: Integer ;
  TypeMess: TMsgDlgType ;
  TypeBtn:  TMsgDlgButtons ;
begin
  case Kind of
    idAttention: TypeMess := mtWarning ;
    idError:     TypeMess := mtError ;
    idConfirm: TypeMess := mtConfirmation ;
    idInform: TypeMess := mtInformation ;
  else
    TypeMess := mtWarning ;
  end ;
  case Btn of
    mb_OK:          TypeBtn := [mbOK] ;
    mb_OKCancel:    TypeBtn := mbOkCancel ;
    mb_YesNo:       TypeBtn := [mbYes, mbNo] ;
    mb_YesNoCancel: TypeBtn := mbYesNoCancel ;
    mb_AbortRetryIgnore:       TypeBtn := [mbAbort] ;
  else
    TypeBtn := [mbOK] ;
  end ;
  if MsgID <= High(msgText) then
    IDMess := MsgID
  else
    IDMess := msgNoMessage ;
  Beep ;
  Result := MessageDlg( msgText[IDMess], TypeMess, TypeBtn, 0 );
end;

// Вывод сообщения об ошибках при работе с БД
function MsgDBError(TextMessage: string):Integer;
var
  posEOL, posTable: Integer;
  strTable: String;
  //CodError: String;
begin
   posEOL:= Pos(#10, TextMessage);
   if posEOL > 0 then
     begin
       Delete( TextMessage, 1, posEOL );
       posEOL:= Pos( #10, TextMessage);
       if posEOL > 0 then
         TextMessage:= Copy( TextMessage, posEOL, Length(TextMessage) );
     end;
   //Если верно , то есть сылка на другую таблицу
   if (Pos('FOREIGN KEY', TextMessage) > 0) AND (Pos('INTEG_', TextMessage) > 0 ) then
   begin
     //Определяем таблицу на которую сылаемся
     posTable:= Pos('table', TextMessage);
     strTable:= Copy(TextMessage, posTable + 7 , Length(TextMessage) - (posTable + 7));
     TextMessage:= 'Данная запись не может быть удалена' + #13'Существует сылка на данную запись в таблице ' + strTable;
   end;
   {CodError:= Copy(TextMessage, Pos('-', TextMessage) + 1, Pos(':', TextMessage) - 5);
   if CodError = '02292' then
     TextMessage:= 'Данная запись не может быть удалена' +  #10#13'Существует сылка на данную запись';
     }
   Result := MessageDlg(TextMessage, mtError, [mbOK], 0);
end;

end.

