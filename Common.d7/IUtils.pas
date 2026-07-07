unit IUtils;

interface
uses Controls,  Forms,Windows,  SysUtils, classes,Dialogs, RXDBCtrl,Db, DBTables, Grids,
     DBGrids,RxQuery,Graphics,ComObj, DBGridEh, frxClass, frxExportXML, frxDBSet, frxExportPDF,
     frxExportXLS, cxCheckBox, cxCheckComboBox, frxExportRTF, ToolEdit, CheckLst, IniFiles,  Registry, TypInfo,
     ActiveX, ShlObj;
const
 ErrorLogFile = 'error.log';
 SearchSet = ['A'..'Z','a'..'z','а'..'я','А'..'Я','0'..'9'];
 SearchSetWithoutDigits = ['A'..'Z','a'..'z','а'..'я','А'..'Я'];
 ENGLISH_LANGUAGE = '00000409';
 RUSSIAN_LANGUAGE = '00000419';

{ Возвращает строку из помеченых в RxDBGrid полей.
  Если GetCurrentField - True и помеченых строк нет,
  то возвращает текущее поле, если False - по пустую строку - ''}

function GetSelectInRxDBGridItems(RxDBGrid: TRxDBGrid; NameField : string; GetCurrentField : Boolean):string;
{Тоже для DBGridEx}
function GetSelectInDBGridEhItems(DBGridEh: TDBGridEh; NameField : string; GetCurrentField : Boolean):string;

{ Возвращает из строки типа (12,14,23) объект TList со ссылками
  на Integer ( var No : ^Integer) - это эелемент, использовать
  No^ }
function GetListFromString(SelectPost:string):TList;
{Удаляет элементы TList - надо засунуть в FormDestroy}
procedure FreeListItems(var List:TList);


{ Быстрый поиск строки набором в колонке}
procedure SearchInRxDBGridKeyPress(RxDBGrid:TRxDBGrid; var Key:Char; var SearchString:string; WithDigits : Boolean );

{ Выделение  строк - обработка нажатий клавиш +, -, *
  и стрелок вверх и вниз для сброса поиска}
procedure SelectRowInRxDBGridKeyDown(RxDBGrid:TRxDBGrid;var Key: Word; var SearchString:string);
 { Выполняет сортировку данных в RxQuery при этом
   параметры для _OrderBy берется из свойства поля Origin}
procedure SetSortingInRxDBGrid(RxQuery: TRxQuery;RxDBGrid:TRxDBGrid; ACol: Integer;const KeyFields: String; const KeyValues: Variant);

{Тоже для RxDBGrid + SP}
procedure SetSortingInRxDBGridSP(StoredProc: TStoredProc;RxDBGrid:TRxDBGrid; ACol: Integer;const KeyFields: String; const KeyValues: Variant);

{Тоже для DBGridEx}
procedure SetSortingInDBGridEh(RxQuery: TRxQuery;DBGridEh:TDBGridEh; ACol: Integer;const KeyFields: String; const KeyValues: Variant);
procedure SearchInDBGridEhKeyPress(DBGridEh:TDBGridEh; var Key:Char; var SearchString:string; WithDigits : Boolean );
procedure SelectRowInDBGridEhKeyDown(DBGridEh:TDBGridEh;var Key: Word; var SearchString:string);

{Тоже для DBGridEx + SP}
procedure SetSortingInDBGridEhSP(StoredProc: TStoredProc;DBGridEh:TDBGridEh; ACol: Integer;const KeyFields: String; const KeyValues: Variant);

Procedure SetLanguage(Language: string);
Procedure ENGLISH;
Procedure RUSSIAN;

procedure SetEvent(ComponentWithEvent: TComponent;
  const Event: string;
  ComponentWithHandler: TComponent;
  const Handler: string);

function DateToSQLString(dDate:TDateTime):string;

function ReplaceStr(ChangeStr,OldSubStr,NewSubStr:string):String;
Type
  TGroupValues = class
                   CountGroups : integer;
                   CountValues : integer;
                   FirstColumn : integer;
                   arGroupValue : array of array of double;
                   constructor Create(nCountGroups, nCountValues,  nFirstColumn: integer);
                   function SumIn(Index: integer; Value: Double): Double;
                   procedure Ini;
                   function GetValue(Index: integer; IndexGroup : integer): Double;
                 end;
  TCheckListToComboEdit = class
      ComboEdit: TComboEdit;
      CheckListBox: TCheckListBox;
      fmForm : TForm;
      KeyField : string;
      Value : string;
      IniFileName : string;
      IniFileSection : string;
      procedure SaveToIniFile;
      procedure ReadFromIniFile;
      procedure ReadValue;
      procedure ComboEditButtonClick(Sender: TObject);
      procedure CheckListBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure CheckListBoxExit(Sender: TObject);
      constructor Create(rComboEdit         : TComboEdit;
                         rCheckListBox      : TCheckListBox;
                         rfmForm            : TForm;
                         CheckListBoxHeight : integer;
                         Query              : TQuery;
                         rKeyField  : string;
                         NameField : string);

   end;
  TExcel = class
      XLApp: Variant;   // Переменная в которой создаётся обьект EXCEL
      NewBook : Variant; // Переменная для сохранения файла
      CountSheets : integer;
      XLFileName : string;
      constructor Create(Count : integer; sFileName : string);
      constructor Open(sFileName : string);
      procedure Save;
      procedure Header(nSheet,nCol:integer;sHeader:string);
      procedure HeaderCol(nSheet,nCol,nAlign,nWidth:integer;sHeader:string);
      procedure HeaderSize(nSheet,nRow,nCol,nAlign,nWidth:integer;sHeader:string);
      procedure HeaderColRow(nSheet, nCol, nAlign,nWidth: integer; sHeader: string;nRow:integer);
      procedure HeaderColRow2(nSheet, nCol,nRow, nWidth,nUnion: integer; UnionV:boolean;sHeader: string);
      procedure NameSheet(nSheet:integer;sName:string);
      procedure InsertCell(nSheet,nCol,nRow:integer;s:string);
      procedure ColorRow(nSheet, nRow: integer; Color: TColor);
      procedure BoldRow(nSheet, nRow: integer);
      procedure UnderlineRow(nSheet, nRow: integer);
      procedure Show;
      function CheckExcelRun: boolean;
      procedure FormatCell(nSheet, nCol, nRow, size: integer; Bold,Underline:boolean);
  end;
   TWord = class
        XWord : Variant;
        XFileName : string;
        constructor Create;
        procedure New;
        procedure Save;
        procedure SaveAs(FileName:string);
        procedure Open(FileName:string);
        procedure OpenReadOnly(FileName:string);
        procedure Show;
        procedure Replace(sFindText,sResultText:string);
        procedure DeleteFindLine(sFindText:string);
        destructor Destroy; override;
  end;
    TDBCheckComboBox = class
              cxCheckCombobox : TcxCheckCombobox;
              DataSet : TDataSet;
              KeyField : string;
              NameField : string;
              FillChecked : Boolean;
              Tip       : Byte;
              ListKey : TStringList;
              constructor Create(_cxCheckCombobox : TcxCheckCombobox;_DataSet : TDataSet;
                                 _KeyField, _NameField : string;_Tip : Byte; _FillChecked : Boolean );
              function  GetKeyValue(Index : integer):string;
              function GetMarkResult:string;
              procedure SetDefaultCheck(DefKeys: string);
              destructor Destroy;override;
             end;


{ Расчет нового поля - No}
function AutoIncrement(quWork: TQuery; FieldInc, TableName : string;FieldMain : string='';FieldMainNo : integer=0 ):integer;
function GetQueryValue(quWork: TQuery; FieldInc, TableName : string;FieldMain : string;FieldMainNo : integer ):String;
procedure DeleteQuery(quWork: TQuery; TableName : string;FieldMain : string;FieldMainNo : integer );
function CheckSumEAN13(str: string): String;
function MonthToString(Value:integer;RodPad:boolean):string;
function DateToString(dDate:TDateTime):String ;
procedure DeleteWithMessage(WordForMessage:string;RxQuery: TRxQuery);
procedure DeleteWithMessageSP(WordForMessage:string;spStoredProc: TStoredProc);
procedure PostWithMessage(RxQuery: TRxQuery; Saved : Boolean=True);
procedure PostWithMessageSP(spStoredProc: TStoredProc; Saved : Boolean=true);
function PostWithMessageExepted(RxQuery: TRxQuery; Saved : Boolean=True):Boolean;
procedure PostWithMessageReOpen(RxQuery: TRxQuery; Saved : Boolean; const KeyFields: String;const KeyValues: Variant);
procedure SaveException(DataSet: TDataSet; E: Exception; User:string);
procedure ShowReport(FileReports:string;frxReport:TfrxReport);
var FIO, ReportsFolder : string;
function Coder(Value:string):string;
function MaxLenItemInArray(Value:array of string):string;
procedure SendEMail(SendToMail,Subject, Attach : string);
function CheckExcelInstall:boolean;
function GetSpecialPath(CSIDL: word): string;
function CheckOutlookInstall:boolean;
procedure CreateAndShowExcel(FileName:string; pNameSheet:string; DataSet:TDataSet);
procedure CreateAndShowExcelFilterColumn(FileName:string; pNameSheet:string; DataSet:TDataSet);
function IIF(Const a:Boolean;Const t,f:Variant):Variant;

function UTCToLocalTime(AValue: TDateTime): TDateTime;
function LocalTimeToUTC(AValue: TDateTime): TDateTime;

implementation

uses Variants, StdCtrls;

function UTCToLocalTime(AValue: TDateTime): TDateTime;
// AValue - время UTC
// Result - время с учётом локального GMT-смещения и правилами перехода на летнее время
var
  ST1, ST2: TSystemTime;
  TZ: TTimeZoneInformation;
begin
  // TZ - локальные настройки Windows
  GetTimeZoneInformation(TZ);
 
  // Преобразование TDateTime к WindowsSystemTime
  DateTimeToSystemTime(AValue, ST1);
 
  // Применение локальных настроек ко времени
  SystemTimeToTzSpecificLocalTime(@TZ, ST1, ST2);
 
  // Приведение SystemTime к TDateTime
  Result := SystemTimeToDateTime(ST2);
end;
 
function LocalTimeToUTC(AValue: TDateTime): TDateTime;
// AValue - локальное время
// Result - время UTC
var
  ST1, ST2: TSystemTime;
  TZ: TTimeZoneInformation;
begin
  // TZ - локальные (Windows) настройки
  GetTimeZoneInformation(TZ);
  // т.к. надо будет делать обратное преобразование - инвертируем bias
  TZ.Bias := -TZ.Bias;
  TZ.StandardBias := -TZ.StandardBias;
  TZ.DaylightBias := -TZ.DaylightBias;
 
  DateTimeToSystemTime(AValue, ST1);
 
  // Применение локальных настроек ко времени
  SystemTimeToTzSpecificLocalTime(@TZ, ST1, ST2);
 
  // Приведение WindowsSystemTime к TDateTime
  Result := SystemTimeToDateTime(ST2);
end;
 

procedure SaveException(DataSet: TDataSet; E: Exception; User:string);
var F:Text;
begin
 AssignFile(F,ErrorLogFile);
 ChDir(ExtractFilePath(ParamStr(0)));
 if FileExists(ErrorLogFile) then Append(f)
                             else rewrite(F);
 writeln(F,DateTimeToStr(Now)+' DataSet: '+ DataSet.Name+' User: '+User+' Message: '+ E.Message);
 CloseFile(F);
end;
procedure PostWithMessageReOpen(RxQuery: TRxQuery; Saved : Boolean; const KeyFields: String; const KeyValues: Variant);
begin
 PostWithMessage(RxQuery, Saved);
 if Saved then
   begin
       RxQuery.Close;
       RxQuery.Open;
       RxQuery.Locate(KeyFields,KeyValues,[]);
   end;
end;
procedure PostWithMessageSP(spStoredProc: TStoredProc; Saved : Boolean=true);
begin
  if Saved then
  begin
    if spStoredProc.State in [dsEdit,dsInsert] then
      try
          spStoredProc.Post;
       except
          on E: Exception do
           begin
             SaveException(spStoredProc, E, FIO);
             Application.MessageBox('Запись не удалась!','Внимание!',MB_OK);
           end;
      end;
  end
  else if spStoredProc.State in [dsEdit,dsInsert] then spStoredProc.Cancel;
end;

procedure PostWithMessage(RxQuery: TRxQuery; Saved : Boolean=true);
begin
  if Saved then
  begin
    if RxQuery.State in [dsEdit,dsInsert] then
      try
          RxQuery.Post;
       except
          on E: Exception do
           begin
             SaveException(RxQuery, E, FIO);
             Application.MessageBox('Запись не удалась!','Внимание!',MB_OK);
           end;
      end;
  end
  else if RxQuery.State in [dsEdit,dsInsert] then RxQuery.Cancel;
end;
function PostWithMessageExepted(RxQuery: TRxQuery; Saved : Boolean=True):Boolean;
var Exepted:Boolean;
begin
  Exepted := False;
  if Saved then
  begin
    if RxQuery.State in [dsEdit,dsInsert] then
      try
          RxQuery.Post;
       except
          on E: Exception do
           begin
             Exepted := True;
             SaveException(RxQuery, E, FIO);
             Application.MessageBox('Запись не удалась!','Внимание!',MB_OK);
           end;
      end;
  end
  else if RxQuery.State in [dsEdit,dsInsert] then RxQuery.Cancel;
 Result := Exepted;
end;

procedure DeleteWithMessage(WordForMessage:string;RxQuery: TRxQuery);
begin
  if Application.MessageBox(PChar(format('Вы действительно хотите удалить %s?',[WordForMessage])),'Удаление',MB_YESNO)=IDYES then
   try
      RxQuery.Delete;
   except
     on E: Exception do
        begin
           SaveException(RxQuery, E, FIO);
           Application.MessageBox('Удаление невозможно! Эти данные используются в других таблицах','Внимание!',MB_OK);
        end;
   end;
end;
procedure DeleteWithMessageSP(WordForMessage:string;spStoredProc: TStoredProc);
begin
  if Application.MessageBox(PChar(format('Вы действительно хотите удалить %s?',[WordForMessage])),'Удаление',MB_YESNO)=IDYES then
   try
      spStoredProc.Delete;
   except
     on E: Exception do
        begin
           SaveException(spStoredProc, E, FIO);
           Application.MessageBox('Удаление невозможно! Эти данные используются в других таблицах','Внимание!',MB_OK);
        end;
   end;
end;
function GetSelectInDBGridEhItems(DBGridEh: TDBGridEh; NameField : string; GetCurrentField : Boolean):string;
var i : integer;
begin
if DBGridEh.SelectedRows.Count>0 then
 begin
     Result:='(';
     for i:=0 to DBGridEh.SelectedRows.Count-1 do
      begin
       DBGridEh.DataSource.DataSet.Bookmark:=DBGridEh.SelectedRows[i];
       Result:=Result+DBGridEh.DataSource.DataSet.FieldByName(NameField).AsString+',';
      end;
     Result:=Copy(Result,1,Length(Result)-1);
     Result:=Result+')';
 end
 else
   if GetCurrentField then Result:= '('+DBGridEh.DataSource.DataSet.FieldByName(NameField).AsString+')'
                      else Result := '';
end;

function GetSelectInRxDBGridItems(RxDBGrid: TRxDBGrid; NameField : string; GetCurrentField : Boolean):string;
var i : integer;
begin
if RxDBGrid.SelectedRows.Count>0 then
 begin
     Result:='(';
     for i:=0 to RxDBGrid.SelectedRows.Count-1 do
      begin
       RxDBGrid.DataSource.DataSet.Bookmark:=RxDBGrid.SelectedRows[i];
       Result:=Result+RxDBGrid.DataSource.DataSet.FieldByName(NameField).AsString+',';
      end;
     Result:=Copy(Result,1,Length(Result)-1);
     Result:=Result+')';
 end
 else
   if GetCurrentField then Result:= '('+RxDBGrid.DataSource.DataSet.FieldByName(NameField).AsString+')'
                      else Result := '';
end;


function GetListFromString(SelectPost:string):TList;
var
   Str: string;
   n : integer;
   AItemList : ^Integer;
begin
 Result := TList.Create;
 Str := Copy(SelectPost,2,Length(SelectPost));
 n:= Pos(',',Str);
 while n > 0 do
   begin
     New(AItemList);
     AItemList^ := StrToInt(Copy(Str,1,n-1));
     Result.Add(AItemList);
     Str := Copy(Str,n+1,Length(Str));
     n:= Pos(',',Str);
   end;
   New(AItemList);
   AItemList^  := StrToInt(Copy(Str,1,Length(Str)-1));
   Result.Add(AItemList);
end;

procedure FreeListItems(var List:TList);
var
   AItemList : ^Integer;
   i: integer;
begin
   for i := 0 to (List.Count - 1) do
   begin
     AItemList := List.Items[i];
     Dispose(AItemList);
   end;
end;

procedure SelectRowInRxDBGridKeyDown(RxDBGrid:TRxDBGrid;var Key: Word; var SearchString:string);
var
 Rec:string;
begin
 case Key of
  VK_SPACE:begin
            RxDBGrid.SelectedRows.CurrentRowSelected:=not RxDBGrid.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
  VK_ADD:begin
          with RxDBGrid.DataSource.DataSet do
            begin
              Rec:=Bookmark;
              DisableControls;
              First;
              while not Eof do
               begin
                RxDBGrid.SelectedRows.CurrentRowSelected:=True;
                Next;
               end;
              Bookmark:=Rec;
              EnableControls;
             end;
           end;
  VK_SUBTRACT:begin
              with RxDBGrid.DataSource.DataSet do
               begin
                 Rec:=Bookmark;
                 DisableControls;
                 First;
                 while not Eof do
                  begin
                   RxDBGrid.SelectedRows.CurrentRowSelected:=False;
                   Next;
                  end;
                 Bookmark:=Rec;
                 EnableControls;
                end;
              end;
 VK_MULTIPLY:begin
              with RxDBGrid.DataSource.DataSet do
               begin
                 Rec:=Bookmark;
                 DisableControls;
                 First;
                 while not Eof do
                  begin
                   RxDBGrid.SelectedRows.CurrentRowSelected:=not RxDBGrid.SelectedRows.CurrentRowSelected;
                   Next;
                  end;
                 Bookmark:=Rec;
                 EnableControls;
              end;
             end;
  VK_DOWN,VK_UP: SearchString:='';
 end;
end;


procedure SearchInRxDBGridKeyPress(RxDBGrid:TRxDBGrid; var Key:Char; var SearchString:string; WithDigits : Boolean );
var Found:boolean;
begin
 if (Key in ['+','*','-']) then Key:=Chr(0);
 if (WithDigits and (Key in SearchSet)) or
   ((not WithDigits) and (Key in SearchSetWithoutDigits)) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=RxDBGrid.DataSource.DataSet.Locate(RxDBGrid.Columns[RxDBGrid.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   Found:=False;
   SearchString:='';
   end;
   if RxDBGrid.Columns[RxDBGrid.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  SearchString:='';
end;

procedure SetSortingInRxDBGrid(RxQuery: TRxQuery;RxDBGrid:TRxDBGrid; ACol: Integer;const KeyFields: String; const KeyValues: Variant);
begin
if RxQuery.FieldByName(RxDBGrid.Columns[ACol].FieldName).Origin <> '' then
  begin
     Screen.Cursor:=crHourGlass;
      RxQuery.Close;
       RxQuery.MacroByName('_OrderBy').AsString := RxQuery.FieldByName(RxDBGrid.Columns[ACol].FieldName).Origin;
      RxQuery.Open;
      RxQuery.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
  end;
end;
procedure SelectRowInDBGridEhKeyDown(DBGridEh:TDBGridEh;var Key: Word; var SearchString:string);
var
 Rec:string;
begin
 case Key of
  VK_SPACE:begin
            DBGridEh.SelectedRows.CurrentRowSelected:=not DBGridEh.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
  VK_ADD:begin
          with DBGridEh.DataSource.DataSet do
            begin
              Rec:=Bookmark;
              DisableControls;
              First;
              while not Eof do
               begin
                DBGridEh.SelectedRows.CurrentRowSelected:=True;
                Next;
               end;
              Bookmark:=Rec;
              EnableControls;
             end;
           end;
  VK_SUBTRACT:begin
              with DBGridEh.DataSource.DataSet do
               begin
                 Rec:=Bookmark;
                 DisableControls;
                 First;
                 while not Eof do
                  begin
                   DBGridEh.SelectedRows.CurrentRowSelected:=False;
                   Next;
                  end;
                 Bookmark:=Rec;
                 EnableControls;
                end;
              end;
 VK_MULTIPLY:begin
              with DBGridEh.DataSource.DataSet do
               begin
                 Rec:=Bookmark;
                 DisableControls;
                 First;
                 while not Eof do
                  begin
                   DBGridEh.SelectedRows.CurrentRowSelected:=not DBGridEh.SelectedRows.CurrentRowSelected;
                   Next;
                  end;
                 Bookmark:=Rec;
                 EnableControls;
              end;
             end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure SearchInDBGridEhKeyPress(DBGridEh:TDBGridEh; var Key:Char; var SearchString:string; WithDigits : Boolean );
var Found:boolean;
begin
 if (Key in ['+','*','-']) then Key:=Chr(0);
 if (WithDigits and (Key in SearchSet)) or
   ((not WithDigits) and (Key in SearchSetWithoutDigits)) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=DBGridEh.DataSource.DataSet.Locate(DBGridEh.Columns[DBGridEh.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   Found:=False;
   SearchString:='';
   end;
   if DBGridEh.Columns[DBGridEh.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  SearchString:='';
end;

procedure SetSortingInDBGridEh(RxQuery: TRxQuery;DBGridEh:TDBGridEh; ACol: Integer;const KeyFields: String; const KeyValues: Variant);
var AddString : string;
    SortMarkerEh : TSortMarkerEh;
begin
if ACol <> -1 then
begin
 if RxQuery.FieldByName(DBGridEh.Columns[ACol].FieldName).Origin <> '' then
  begin
     SortMarkerEh := smUpEh;
     Screen.Cursor:=crHourGlass;
     case DBGridEh.Columns[ACol].Title.SortMarker of
       smNoneEh : begin
                    SortMarkerEh := smUpEh;
                    AddString := '';
                  end;
       smDownEh : begin
                    SortMarkerEh := smUpEh;
                    AddString := '';
                  end;
       smUpEh : begin
                    SortMarkerEh := smDownEh;
                    AddString := ' DESC ';
                  end;
      end;
       DBGridEh.Columns[ACol].Title.SortMarker := SortMarkerEh;
      RxQuery.Close;
       RxQuery.MacroByName('_OrderBy').AsString := RxQuery.FieldByName(DBGridEh.Columns[ACol].FieldName).Origin+AddString;
      RxQuery.Open;
      RxQuery.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
  end;
 end
 else
  begin
     Screen.Cursor:=crHourGlass;
      RxQuery.Close;
      RxQuery.Open;
      RxQuery.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
  end;
end;

procedure SetLanguage(Language: string);
var Lang, LangFirst  : String;
    Exit : Boolean;
begin
SetLength(Lang, 8);
SetLength(LangFirst, 8);
GetKeyboardLayoutName(PChar(Lang));
LangFirst := Copy(Lang,1,8);
Exit := False;
while (not Exit) and (Lang <> Language) do
 begin
   ActivateKeyboardLayout(HKL_NEXT,KLF_REORDER);
   GetKeyboardLayoutName(PChar(Lang));
   if LangFirst = Lang then
   begin
     Exit:=True;
     ActivateKeyboardLayout(HKL_PREV,KLF_REORDER);
   end;
 end;
end;
procedure ENGLISH;
begin
 SetLanguage(ENGLISH_LANGUAGE);
end;
procedure RUSSIAN;
begin
 SetLanguage(RUSSIAN_LANGUAGE);
end;

function CheckOutlookInstall:boolean;    // Проверка, установлен ли OUTLOOK
var
  ClassID: TCLSID;
  Rez : HRESULT;
begin
// Ищем CLSID OLE-объекта
  Rez := CLSIDFromProgID(PWideChar(WideString('Outlook.Application')), ClassID);
  if Rez = S_OK then  // Объект найден
    Result := true
  else
    Result := false;
end;

{ TExcel }

function CheckExcelInstall:boolean;    // Проверка, установлен ли EXCEL
var
  ClassID: TCLSID;
  Rez : HRESULT;
begin
// Ищем CLSID OLE-объекта
  Rez := CLSIDFromProgID(PWideChar(WideString('Excel.Application')), ClassID);
  if Rez = S_OK then  // Объект найден
    Result := true
  else
    Result := false;
end;

function TExcel.CheckExcelRun: boolean;       //Определяем, запущен ли Excel
begin
  try
    XLApp:=GetActiveOleObject('Excel.Application');
    Result:=True;
  except
    Result:=false;
  end;
end;

constructor TExcel.Create(Count: integer; sFileName : string);
var i:integer;
begin
// Обьект EXCEL
  XLApp:= CreateOleObject('Excel.Application');
  XLFileName := sFileName;

// Чтоб не задавал вопрос о сохранении документа
  XLApp.DisplayAlerts := false;
  XLApp.Application.EnableEvents:=false;

// Новый документ
  NewBook := XLApp.Workbooks.Add(-4167);        // Активны три листа.
// XLApp.Workbooks.Add(-4167); // Активен один лист.
// или открываем шаблон.
// XLApp.WorkBooks.Open(MyDir + '\Шаблон.xls');

// Когда прога уже оттестирована лучше это делать в конце,
// быстрей работает

// Даём название страничке
   CountSheets := Count;
   for i := 2 to CountSheets do  XLApp.Workbooks[1].WorkSheets.Add;
end;

procedure TExcel.Header(nSheet,nCol:integer;sHeader:string);
var nRow:integer;
begin
   nRow := 2;
   XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Bold := True;
   XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Color := clBlack;
   XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Size := 11;
   XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Name := 'Times New Roman';
   XLApp.WorkBooks[1].WorkSheets[nSheet].Cells[nRow,1] := sHeader;

// Выравнивам по центру по вертикали
   XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].VerticalAlignment := 2;

// Выравнивам по центру по горизонтали
   XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].HorizontalAlignment := 3;

// Обьединяем ячейки
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range['A'+IntToStr(nRow)+':' + chr(ord('A')+nCol-1)+IntToStr(nRow)].Merge;
end;

procedure TExcel.HeaderCol(nSheet, nCol, nAlign,nWidth: integer; sHeader: string);
var nRow:integer;
begin
    nRow := 4;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Bold := True;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Color := clBlack;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Size := 10;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Name := 'Times New Roman';
    // Выравнивам по центру по вертикали
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].VerticalAlignment := 2;

    // обрисовка диапазона ячеек
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('A')+nCol-1) + IntToStr(nRow)].Borders.LineStyle := 1;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('A')+nCol-1) + IntToStr(nRow)].Borders.Weight := 2;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('A')+nCol-1) + IntToStr(nRow)].Borders.ColorIndex := 1;

    XLApp.WorkBooks[1].WorkSheets[nSheet].Columns[nCol].ColumnWidth := nWidth;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Columns[nCol].HorizontalAlignment := nAlign;

    // Выравнивам по центру по горизонтали
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].HorizontalAlignment := 3;

    XLApp.WorkBooks[1].WorkSheets[nSheet].Cells[nRow,nCol] := sHeader;
end;
procedure TExcel.HeaderColRow(nSheet, nCol, nAlign,nWidth: integer; sHeader: string;nRow:integer);
begin
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Bold := True;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Color := clBlack;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Size := 10;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Name := 'Times New Roman';
    // Выравнивам по центру по вертикали
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].VerticalAlignment := 2;

    // обрисовка диапазона ячеек
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('A')+nCol-1) + IntToStr(nRow)].Borders.LineStyle := 1;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('A')+nCol-1) + IntToStr(nRow)].Borders.Weight := 2;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('A')+nCol-1) + IntToStr(nRow)].Borders.ColorIndex := 1;

    XLApp.WorkBooks[1].WorkSheets[nSheet].Columns[nCol].ColumnWidth := nWidth;
//    XLApp.WorkBooks[1].WorkSheets[nSheet].Columns[nCol].HorizontalAlignment := nAlign;

    // Выравнивам по центру по горизонтали
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].HorizontalAlignment := 3;

    XLApp.WorkBooks[1].WorkSheets[nSheet].Cells[nRow,nCol] := sHeader;
end;

procedure TExcel.HeaderColRow2(nSheet, nCol,nRow, nWidth,nUnion: integer; UnionV:boolean;sHeader: string);
begin
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Bold := True;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Color := clBlack;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Size := 10;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Name := 'Times New Roman';
    // Выравнивам по центру по вертикали
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].VerticalAlignment := 2;

    XLApp.WorkBooks[1].WorkSheets[nSheet].Columns[nCol].ColumnWidth := nWidth;
   // XLApp.WorkBooks[1].WorkSheets[nSheet].Columns[nCol].HorizontalAlignment := nAlign;

   // Выравнивам по центру по горизонтали
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].HorizontalAlignment := 3;

    XLApp.WorkBooks[1].WorkSheets[nSheet].Cells[nRow,nCol] := sHeader;
   if (UnionV = true) then
    begin
    // Обьединяем ячейки по вертикали
      XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(nCol+64)+IntToStr(nRow)+':' + chr(nCol+64)+IntToStr(nRow+nUnion-1)].Merge;
    // обрисовка диапазона ячеек
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(nCol+64)+IntToStr(nRow)+':' + chr(nCol+64)+IntToStr(nRow+nUnion-1)].Borders.LineStyle := 1;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(nCol+64)+IntToStr(nRow)+':' + chr(nCol+64)+IntToStr(nRow+nUnion-1)].Borders.Weight := 2;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(nCol+64)+IntToStr(nRow)+':' + chr(nCol+64)+IntToStr(nRow+nUnion-1)].Borders.ColorIndex := 1;
    end
   else
    begin
    // Обьединяем ячейки по горизонтали
     XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(nCol+64)+IntToStr(nRow)+':' + chr(nCol+64+nUnion-1)+IntToStr(nRow)].Merge;
    // обрисовка диапазона ячеек
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(nCol+64)+IntToStr(nRow)+':' + chr(nCol+64+nUnion-1)+IntToStr(nRow)].Borders.LineStyle := 1;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(nCol+64)+IntToStr(nRow)+':' + chr(nCol+64+nUnion-1)+IntToStr(nRow)].Borders.Weight := 2;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(nCol+64)+IntToStr(nRow)+':' + chr(nCol+64+nUnion-1)+IntToStr(nRow)].Borders.ColorIndex := 1;
    end;
end;

procedure TExcel.InsertCell(nSheet, nCol, nRow: integer; s: string);
begin
   XLApp.WorkBooks[1].WorkSheets[nSheet].Cells[nRow,nCol] := s;
end;

procedure TExcel.ColorRow(nSheet, nRow: integer; Color: TColor);
begin
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Color := Color;
end;

procedure TExcel.NameSheet(nSheet:integer;sName: string);
begin
   XLApp.Workbooks[1].WorkSheets[nSheet].Name:=sName;
end;

constructor TExcel.Open(sFileName: string);
begin
// Обьект EXCEL
   XLApp:= CreateOleObject('Excel.Application');
   XLFileName := sFileName;
   XLApp.DisplayAlerts := false;
   XLApp.WorkBooks.Open(XLFileName);
   XLApp.Visible:=true;
end;

procedure TExcel.Save;
begin
try
   NewBook.SaveAs(XLFileName);
 except
   MessageDlg('Закройте все программы Excel и попробуйте еще раз!', mtInformation, [mbOk], 0);
end;
end;

procedure TExcel.Show;
begin
// Делаем его видимым
   XLApp.Visible:=true;
end;

procedure TExcel.FormatCell(nSheet, nCol,nRow, size: integer; Bold,Underline:boolean);
begin
   XLApp.WorkBooks[1].WorkSheets[nSheet].Cells[nRow,nCol].Font.Bold := Bold;
   XLApp.WorkBooks[1].WorkSheets[nSheet].Cells[nRow,nCol].Font.Underline := Underline;
   XLApp.WorkBooks[1].WorkSheets[nSheet].Cells[nRow,nCol].Font.Size:= size;

end;

procedure TExcel.BoldRow(nSheet, nRow: integer);
begin
   XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Bold := True;
end;

procedure TExcel.UnderlineRow(nSheet, nRow: integer);
begin
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Underline := True;
end;

procedure TExcel.HeaderSize(nSheet, nRow, nCol, nAlign, nWidth: integer;
  sHeader: string);
begin
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Bold := True;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Color := clBlack;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Size := 10;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].Font.Name := 'Times New Roman';
    // Выравнивам по центру по вертикали
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].VerticalAlignment := 2;

    // Выравнивам по центру по горизонтали
    XLApp.WorkBooks[1].WorkSheets[nSheet].Rows[nRow].HorizontalAlignment := 3;
    // обрисовка диапазона ячеек
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('A')+nCol-1) + IntToStr(nRow)].Borders.LineStyle := 1;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('A')+nCol-1) + IntToStr(nRow)].Borders.Weight := 2;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('A')+nCol-1) + IntToStr(nRow)].Borders.ColorIndex := 1;

    XLApp.WorkBooks[1].WorkSheets[nSheet].Columns[nCol].ColumnWidth := nWidth;
    XLApp.WorkBooks[1].WorkSheets[nSheet].Columns[nCol].HorizontalAlignment := nAlign;

    XLApp.WorkBooks[1].WorkSheets[nSheet].Cells[nRow,nCol] := sHeader;
end;

procedure CreateAndShowExcel(FileName:string; pNameSheet:string; DataSet:TDataSet);
var Excel : TExcel;
    i,j,nRow:integer;
    TempStr:string;
    FData: Variant;
    Sheet,Range: Variant;
begin
    Excel := TExcel.Create(0,FileName);
    with Excel do
    begin
     NameSheet(1,pNameSheet);
     nRow:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;

     for i:=0 to DataSet.FieldCount -1 do
       Sheet.Cells[nRow,i+1] :=DataSet.Fields[i].DisplayName;

     FData:=VarArrayCreate([1,DataSet.RecordCount,1,DataSet.FieldCount],varVariant);
     i:=1;

     DataSet.First;
     while not DataSet.EOF do  begin
      for j:=0 to DataSet.FieldCount-1 do begin
        if (DataSet.Fields.Fields[j].ClassType.ClassName = 'TBCDField') or
           (DataSet.Fields.Fields[j].ClassType.ClassName = 'TIntegerField') then
         begin
          TempStr:= ReplaceStr(DataSet.Fields.Fields[j].AsString,',','.');
          if TempStr='0' then TempStr:=''
         end
        else
         TempStr:= DataSet.Fields.Fields[j].AsString;

        FData[i,j+1]:= TempStr;
      end;
      DataSet.Next;
      inc(i);
     end;

     //выделяем диапазон для вставки данных
     Range:=Sheet.Range[Sheet.Cells[nRow+1,1],Sheet.Cells[VarArrayHighBound(FData,1)+nRow,VarArrayHighBound(FData,2)]];
     //вставляем данные
     Range.Value:=FData;

     for i:=1 to DataSet.FieldCount do
       Sheet.Columns[i].AutoFit;

     Show;
     Save;
     Excel.Free;
    end;

end;

function ReplaceStr(ChangeStr,OldSubStr,NewSubStr:string):String;
var nPos : integer;
    WorkStr : string;
begin
  WorkStr := ChangeStr;
  nPos := Pos(OldSubStr,WorkStr);
  if nPos > 0 then
    begin
     Delete(WorkStr,nPos,Length(OldSubStr));
     Insert(NewSubStr,WorkStr,nPos);
    end;
  Result := WorkStr;
end;
function AutoIncrement(quWork: TQuery; FieldInc, TableName : string;FieldMain : string='';FieldMainNo : integer=0 ):integer;
var WhereStr : string;
begin
   if FieldMain <> '' then WhereStr := ' where '+ FieldMain+'=:'+FieldMain
                      else WhereStr := '';
   quWork.SQL.Clear;
   quWork.SQL.Add('Select max('+FieldInc+') From '+ TableName + WhereStr);
   if FieldMain <> '' then quWork.ParamByName(FieldMain).AsInteger:=FieldMainNo;
   quWork.Open;
   Result := quWork.Fields[0].AsInteger + 1;
   quWork.Close;
   quWork.SQL.Clear;
end;

function CheckSumEAN13(str: string): String;
var i,SumNeChet,SumChet,s :integer;
  r:string;
begin
 r:='a';
 if Length(str) = 13 then
   begin
     if StrToInt64Def(str,-1) <> -1 then
        begin
          SumChet :=0;
          SumNeChet :=0;
          for i := 1 to 6 do
            begin
             SumChet := SumChet + StrToInt(str[i*2]);
             SumNeChet := SumNeChet + StrToInt(str[i*2-1]);
            end;
             s:= SumChet*3 + SumNeChet;
             r:= IntToStr(Round(10*(Int(s/10)+1))-s);
             if r='10' then r:='0';
        end else  r:='b';//MessageDlg('Штрих-код неопределенного формата', mtInformation, [mbOk], 0);
   end else r:='c';// MessageDlg('Штрих-код должен иметь 13 символов', mtInformation, [mbOk], 0);
 Result:=r;
end;

function MonthToString(Value:integer;RodPad:boolean):string;
begin
 Result:='';
 if RodPad then
  case Value of
   1:Result:='января';
   2:Result:='февраля';
   3:Result:='марта';
   4:Result:='апреля';
   5:Result:='мая';
   6:Result:='июня';
   7:Result:='июля';
   8:Result:='августа';
   9:Result:='сентября';
  10:Result:='октября';
  11:Result:='ноября';
  12:Result:='декабря';
  end
 else
  case Value of
   1:Result:='январь';
   2:Result:='февраль';
   3:Result:='март';
   4:Result:='апрель';
   5:Result:='май';
   6:Result:='июнь';
   7:Result:='июль';
   8:Result:='август';
   9:Result:='сентябрь';
  10:Result:='октябрь';
  11:Result:='ноябрь';
  12:Result:='декабрь';
  end;

end;

function DateToString(dDate:TDateTime):String ;
var   Year, Month, Day: Word;
      sMonth : string;
 begin
  DecodeDate(dDate, Year, Month, Day);
  sMonth := MonthToString(Month,True);
  Result := IntToStr(Day)+' '+AnsiUpperCase(Copy(sMonth,1,1)) + Copy(sMonth, 2, Length(sMonth))+' '+IntToStr(Year)+ ' г.'
end;

function GetQueryValue(quWork: TQuery; FieldInc, TableName : string;FieldMain : string;FieldMainNo : integer ):String;
var WhereStr : string;
begin
   WhereStr := ' where '+ FieldMain+'=:'+FieldMain;
   quWork.SQL.Clear;
   quWork.SQL.Add('Select '+FieldInc+' From '+ TableName + WhereStr);
   quWork.ParamByName(FieldMain).AsInteger:=FieldMainNo;
   quWork.Open;
   Result := quWork.Fields[0].AsString;
   quWork.Close;
   quWork.SQL.Clear;
end;

procedure DeleteQuery(quWork: TQuery; TableName : string;FieldMain : string;FieldMainNo : integer );
var WhereStr : string;
begin
   WhereStr := ' where '+ FieldMain+'=:'+FieldMain;
   quWork.SQL.Clear;
   quWork.SQL.Add('Delete  From '+ TableName + WhereStr);
   quWork.ParamByName(FieldMain).AsInteger:=FieldMainNo;
   quWork.ExecSQL;
   quWork.SQL.Clear;
end;
procedure ShowReport(FileReports:string;frxReport:TfrxReport);
begin
 ChDir(ReportsFolder);
 frxReport.LoadFromFile(FileReports);
 frxReport.ShowReport;
end;
function Coder(Value:string):string;
var i:integer;
begin
 Result:='';
 for i:=1 to length(Value) do
  Result:=Result+Chr(Ord(Value[i]) xor $A5);
end;

{ TWord }

constructor TWord.Create;
begin
   XWord:= CreateOleObject('Word.Application');
// Чтоб не задавал вопрос о сохранении документа
   XWord.DisplayAlerts := false;

end;

procedure TWord.DeleteFindLine(sFindText: string);
begin
 XWord.Selection.HomeKey(6);
 XWord.Selection.Find.ClearFormatting;
 XWord.Selection.Find.Text := sFindText;
 XWord.Selection.Find.Execute;
 XWord.Selection.HomeKey(5);
 XWord.Selection.EndKey(5,1);
 XWord.Selection.Delete(1,1);
end;

destructor TWord.Destroy;
begin
  XWord := Unassigned;
  inherited Destroy;
end;

procedure TWord.New;
begin
// Новый документ
 XWord.Documents.Add;

end;

procedure TWord.Open(FileName:string);
begin
 XWord.Documents.Open(FileName);
end;

procedure TWord.OpenReadOnly(FileName: string);
begin
 XWord.Documents.Open(FileName, False, True);
end;

procedure TWord.Replace(sFindText, sResultText: string);
begin
 XWord.Selection.HomeKey(6);
 XWord.Selection.Find.ClearFormatting;
{ XWord.Selection.Find.Replacement.ClearFormatting;}
 XWord.Selection.Find.Text := sFindText;
{ XWord.Selection.Find.Replacement.Text := sResultText;
 XWord.Selection.Find.Forward := True;
 XWord.Selection.Find.Wrap := 2;
 XWord.Selection.Find.Format := False;
 XWord.Selection.Find.MatchCase := False;
 XWord.Selection.Find.MatchWholeWord := False;
 XWord.Selection.Find.MatchWildcards := False;
 XWord.Selection.Find.MatchSoundsLike := False;
 XWord.Selection.Find.MatchAllWordForms := False;}
 XWord.Selection.Find.Execute;
 XWord.Selection.Delete;
 XWord.Selection.TypeText(sResultText);
end;

procedure TWord.Save;
begin
 XWord.ActiveDocument.SaveAs(XFileName);
end;

procedure TWord.SaveAs(FileName: string);
begin
 XFileName := FileName;
 Save;
end;

procedure TWord.Show;
begin
 XWord.Visible := True;
end;


{ TCheckListToComboEdit }

constructor TCheckListToComboEdit.Create(rComboEdit: TComboEdit;
  rCheckListBox : TCheckListBox; rfmForm : TForm;
  CheckListBoxHeight: integer; Query: TQuery;
  rKeyField, NameField: string);
var i : integer;
begin
  IniFileSection  := 'Options';
  IniFileName     := 'setup.ini';
  KeyField     := rKeyField;
  fmForm       := rfmForm;
  ComboEdit    := rComboEdit;
  CheckListBox := rCheckListBox;
  CheckListBox.Width := ComboEdit.Width;
  CheckListBox.Height := CheckListBoxHeight;
  Query.Open;
  Query.First;
  CheckListBox.Items.Clear;
  while not Query.Eof do
   begin
     i:=CheckListBox.Items.AddObject(Query.FieldByName(NameField).AsString,TObject(Query.FieldByName(KeyField).AsInteger));
     CheckListBox.Checked[i]:=True;
     Query.Next;
   end;
  Query.Close;
  ComboEdit.Text:='';
  Value:='';
  CheckListBoxExit(nil);
  CheckListBox.OnExit := CheckListBoxExit;
  CheckListBox.OnKeyDown := CheckListBoxKeyDown;
  ComboEdit.OnButtonClick := ComboEditButtonClick;
  ReadFromIniFile;
  ReadValue;
end;
procedure TCheckListToComboEdit.CheckListBoxKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT: begin
                for i:=0 to CheckListBox.Items.Count-1 do
                    CheckListBox.Checked[i]:=False;
               end;
  VK_ADD     : begin
                for i:=0 to CheckListBox.Items.Count-1 do
                 CheckListBox.Checked[i]:=True;
               end;
  VK_F12     : SaveToIniFile;
  VK_RETURN  : ComboEdit.SetFocus;
             //begin //потеря фокуса
               //CheckListBoxExit(nil);
             //end;
 end;
end;

procedure TCheckListToComboEdit.CheckListBoxExit(Sender: TObject);
begin
 CheckListBox.Visible:=False;
 ReadValue;
end;
procedure TCheckListToComboEdit.ComboEditButtonClick(Sender: TObject);
var
 P:TPoint;
begin
// CheckListBox.Width:=ComboEdit.Width;
// CheckListBox.Height:=CheckListBoxHeight;
 P.x:=0;
 P.y:=ComboEdit.Height;
 CheckListBox.Left:=  fmForm.ScreenToClient(ComboEdit.ClientToScreen(P)).x;
 CheckListBox.Top:= fmForm.ScreenToClient(ComboEdit.ClientToScreen(P)).y;
 CheckListBox.Ctl3D:=False;
 CheckListBox.Show;
 CheckListBox.SetFocus;
end;


procedure TCheckListToComboEdit.ReadFromIniFile;
var
 Ini:TIniFile;
 StringListNo : string;
 ListNo : TList;
 i,j :integer;
 No :^integer;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+IniFileName);
 StringListNo:=Ini.ReadString(IniFileSection, KeyField ,'-1');
 Ini.Free;
 if StringListNo <> '-1' then
  begin
    ListNo := GetListFromString(StringListNo);
     for i:= 0 to CheckListBox.Count-1 do
        begin
           CheckListBox.Checked[i] := False;
           for j := 0 to ListNo.Count-1 do
               begin
                No := ListNo[j];
                 if No^ = Integer(CheckListBox.Items.Objects[i]) then
                    CheckListBox.Checked[i] := True;
               end;
        end;
  end;
end;

procedure TCheckListToComboEdit.SaveToIniFile;
var
 Ini:TIniFile;
 s: string;
begin
 s :=ExtractFilePath(ParamStr(0))+IniFileName;
 Ini:=TIniFile.Create(s);
 ReadValue;
 Ini.WriteString(IniFileSection, KeyField ,Value);
 Ini.Free;
end;

procedure  TCheckListToComboEdit.ReadValue;
var
 i:integer;
begin
 Value:='';
 ComboEdit.Text:='';
 for i:=0 to CheckListBox.Items.Count-1 do
  begin
   if CheckListBox.Checked[i] then
    begin
     Value:=Value+IntToStr(Integer(CheckListBox.Items.Objects[i]))+',';
     ComboEdit.Text:=ComboEdit.Text+CheckListBox.Items[i]+',';
    end
  end;
 if Length(Value)>0 then
  begin
   Value:='('+Value;
   Value[Length(Value)]:=')';
  end;
end;

constructor TGroupValues.Create(nCountGroups, nCountValues,  nFirstColumn: integer);
var i : integer;
begin
 CountGroups := nCountGroups;
 CountValues := nCountValues;
 FirstColumn := nFirstColumn;
 SetLength(arGroupValue, CountGroups);
 for i := Low(arGroupValue) to High(arGroupValue) do
  begin
    SetLength(arGroupValue[i], CountValues);
  end;
 Ini;
end;

function TGroupValues.GetValue(Index, IndexGroup: integer): Double;
begin
// if (Low(arGroupValue) >= (IndexGroup-1)) and (High(arGroupValue) <= (IndexGroup-1)) then
//   begin
 //   if  (Low(arGroupValue[IndexGroup-1]) >= (Index-FirstColumn)) and (High(arGroupValue[IndexGroup-1]) <= (Index-FirstColumn)) then
 //      begin
        Result := arGroupValue[IndexGroup-1,Index-FirstColumn];
        arGroupValue[IndexGroup-1,Index-FirstColumn] := 0;
//       end else Result := -999;
//   end
//   else Result := -888;
end;

procedure TGroupValues.Ini;
var j, i  : integer;
begin
 for j := Low(arGroupValue) to High(arGroupValue) do
  for i := Low(arGroupValue[j]) to High(arGroupValue[j]) do arGroupValue[j,i] := 0;
end;

function TGroupValues.SumIn(Index: integer; Value: Double): Double;
var j : integer;
begin
   for j := Low(arGroupValue) to High(arGroupValue) do
     arGroupValue[j,Index-FirstColumn] := arGroupValue[j, Index-FirstColumn]+Value;
   Result := Value;
end;
function MaxLenItemInArray(Value:array of string):string;
var i, Max : integer;
    ResultStr : string;
begin
  Max := -1;
  ResultStr := '';
  for i:=Low(Value) to High(Value) do
    begin
       if Max < Length(Value[i]) then
            begin
             Max := Length(Value[i]);
             ResultStr := Value[i];
            end;
    end;
  Result := ResultStr;
end;

procedure SetSortingInDBGridEhSP(StoredProc: TStoredProc;DBGridEh:TDBGridEh; ACol: Integer;const KeyFields: String; const KeyValues: Variant);
var AddString : string;
    SortMarkerEh : TSortMarkerEh;
begin
if ACol <> -1 then
begin
 if StoredProc.FieldByName(DBGridEh.Columns[ACol].FieldName).Origin <> '' then
  begin
     SortMarkerEh := smUpEh;
     Screen.Cursor:=crHourGlass;
     case DBGridEh.Columns[ACol].Title.SortMarker of
       smNoneEh : begin
                    SortMarkerEh := smUpEh;
                    AddString := '';
                  end;
       smDownEh : begin
                    SortMarkerEh := smUpEh;
                    AddString := '';
                  end;
       smUpEh : begin
                    SortMarkerEh := smDownEh;
                    AddString := ' DESC ';
                  end;
      end;
       DBGridEh.Columns[ACol].Title.SortMarker := SortMarkerEh;
      StoredProc.Close;
       StoredProc.ParamByName('@Order').AsString := StoredProc.FieldByName(DBGridEh.Columns[ACol].FieldName).Origin+AddString;
      StoredProc.Open;
      StoredProc.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
  end;
 end
 else
  begin
     Screen.Cursor:=crHourGlass;
      StoredProc.Close;
      StoredProc.Open;
      StoredProc.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
  end;
end;
procedure SetEvent(ComponentWithEvent: TComponent;
  const Event: string;
  ComponentWithHandler: TComponent;
  const Handler: string);

var
  PropInfo: PPropInfo;
  Method: TMethod;

begin
  PropInfo := GetPropInfo(ComponentWithEvent.ClassInfo, Event);
  if PropInfo = nil then
    raise Exception.CreateFmt('Событие %s не найдено в классе %s',
      [Event, ComponentWithEvent.ClassName]);
  Method.Code := nil;
  if Assigned(ComponentWithHandler) and (Handler <> '') then
  begin
    Method.Code := ComponentWithHandler.MethodAddress(Handler);
    if Method.Code = nil then
      raise Exception.CreateFmt('Класс %s не имеет метода с именем %s',
        [ComponentWithHandler.ClassName,
        Handler]);
  end;
  Method.Data := ComponentWithHandler;
  SetMethodProp(ComponentWithEvent, PropInfo, Method);
end;

  { TDBCheckComboBox }

constructor TDBCheckComboBox.Create(_cxCheckCombobox: TcxCheckCombobox;
  _DataSet : TDataSet;_KeyField, _NameField : string;_Tip : Byte; _FillChecked : Boolean);
begin
   DataSet := _DataSet;
   cxCheckComboBox := _cxCheckComboBox;
   KeyField  := _KeyField;
   NameField := _NameField;
   Tip := _Tip;
   FillChecked := _FillChecked;

   DataSet.Close;
   DataSet.Open;
   DataSet.First;

   ListKey := TStringList.Create;
   cxCheckComboBox.Properties.Items.Clear;
   While not DataSet.Eof do
   Begin
    With  cxCheckComboBox.Properties.Items.Add do
    Begin
     Description:=DataSet.FieldByName(NameField).AsString;
     ShortDescription:=DataSet.FieldByName(NameField).AsString;
     ListKey.Add(DataSet.FieldByName(KeyField).AsString);
     Tag:=ListKey.Count-1;
     if FillChecked then
     cxCheckComboBox.States[cxCheckComboBox.Properties.Items.Count-1]:=cbsChecked;
    end;
    DataSet.Next;
   end;
end;

destructor TDBCheckComboBox.Destroy;
begin
  ListKey.Free;
  inherited;
end;

function TDBCheckComboBox.GetKeyValue(Index: integer): string;
begin
   Result := ListKey[cxCheckComboBox.Properties.Items[Index].Tag];
  Case Tip of
   2: Result := ''''+ Result +'''';
  end;
end;

function TDBCheckComboBox.GetMarkResult: string;
var s : string;
    i : integer;
begin
 s:='(';
 for i:=0 to cxCheckCombobox.Properties.Items.Count-1 do
  if cxCheckCombobox.States[i]=cbsChecked  then
   s:=s+GetKeyValue(i)+',';
 s[length(s)]:=')';
 if s=')' then s:='';
 Result := s;
end;



procedure TDBCheckComboBox.SetDefaultCheck(DefKeys: string);
var DefListKey : TList;
    i, j:integer;
    No : ^Integer;
begin
 DefListKey := GetListFromString(DefKeys);
 if DefListKey.Count > 0 then
   begin
    i := 0;
    while i < ListKey.Count do
    Begin
     for j:= 0 to DefListKey.Count-1 do
       begin
         No := DefListKey[j];
         if No^ = StrToInt(ListKey[i]) then cxCheckComboBox.States[i]:=cbsChecked;
       end;
     i := i+1;
    end;
   end;
end;

procedure SetSortingInRxDBGridSP(StoredProc: TStoredProc;RxDBGrid:TRxDBGrid; ACol: Integer;const KeyFields: String; const KeyValues: Variant);
var AddString : string;
begin
if ACol <> -1 then
begin
 if StoredProc.FieldByName(RxDBGrid.Columns[ACol].FieldName).Origin <> '' then
  begin
     Screen.Cursor:=crHourGlass;
      StoredProc.Close;
       StoredProc.ParamByName('@Order').AsString := StoredProc.FieldByName(RxDBGrid.Columns[ACol].FieldName).Origin+AddString;
      StoredProc.Open;
      StoredProc.Locate(KeyFields, KeyValues,[]);
     Screen.Cursor:=crDefault;
  end;
 end
 else
  begin
     Screen.Cursor:=crHourGlass;
      StoredProc.Close;
      StoredProc.Open;
      StoredProc.Locate(KeyFields,KeyValues,[]);
     Screen.Cursor:=crDefault;
  end;
end;
function DateToSQLString(dDate:TDateTime):string;
var Year, Month, Day: Word;
begin
  DecodeDate(dDate,Year, Month, Day);
  Result := IntToStr(Month)+'/'+IntToStr(Day)+'/'+IntToStr(Year);
end;

procedure SendEMail(SendToMail,Subject, Attach : string);
var
 Ini:TIniFile;
 StartupInfo:TStartupInfo;
 lpProcessInformation:TProcessInformation;
 MailProgramm : string;
 CommandLineString : PChar;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 MailProgramm:=Ini.ReadString('Options','MAIL','TheBat.exe');
 Ini.Free;
 CommandLineString := PChar(MailProgramm+' /MAILTO='+SendToMail+';SUBJECT='+Subject+';ATTACH='+ Attach);
// /MAILTO=some@address.com;S=Проверка;
 FillChar(StartupInfo, SizeOf(TStartupInfo), 0);
 StartupInfo.cb := SizeOf(TStartupInfo);
 StartupInfo.dwFlags := STARTF_USESHOWWINDOW or STARTF_FORCEONFEEDBACK;
 StartupInfo.wShowWindow :=SW_SHOWNORMAL;
 CreateProcess(nil,// pointer to name of executable module
               CommandLineString,        // pointer to command line string
               nil,           // pointer to process security attributes
               nil,           // pointer to thread security attributes
               False,         // handle inheritance flag
               NORMAL_PRIORITY_CLASS,// creation flags
               nil,           // pointer to new environment block
               nil,           // pointer to current directory name
               StartupInfo, // pointer to STARTUPINFO
               lpProcessInformation);// pointer to PROCESS_INFORMATION

end;

function GetSpecialPath(CSIDL: word): string;
var s: string;
begin
SetLength(s, MAX_PATH);
if not SHGetSpecialFolderPath(0, PChar(s), CSIDL, true)
 then s := '';
result := PChar(s);
end;

function IIF(Const a:Boolean;Const t,f:Variant):Variant;
Begin
If a Then Result:=t Else Result:=f;
End;

procedure CreateAndShowExcelFilterColumn(FileName:string; pNameSheet:string; DataSet:TDataSet);
const
 xlShiftToLeft = -4159;
 xlShiftUp = -4162;
var Excel : TExcel;
    i,j,nRow:integer;
    TempStr:string;
    FData: Variant;
    Sheet,Range: Variant;
begin
    Excel := TExcel.Create(0,FileName);
    with Excel do
    begin
     NameSheet(1,pNameSheet);
     nRow:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;

     for i:=0 to DataSet.FieldCount -1 do
       Sheet.Cells[nRow,i+1] :=DataSet.Fields[i].Origin;

     FData:=VarArrayCreate([1,DataSet.RecordCount,1,DataSet.FieldCount],varVariant);
     i:=1;

     DataSet.First;
     while not DataSet.EOF do  begin
      for j:=0 to DataSet.FieldCount-1 do begin
        if (DataSet.Fields.Fields[j].ClassType.ClassName = 'TBCDField') or
           (DataSet.Fields.Fields[j].ClassType.ClassName = 'TIntegerField') or
           (DataSet.Fields.Fields[j].ClassType.ClassName = 'TCurrencyField') then
         begin
          TempStr:= ReplaceStr(DataSet.Fields.Fields[j].AsString,',','.');
          if TempStr='0' then TempStr:=''
         end
        else
         TempStr:= DataSet.Fields.Fields[j].AsString;

        FData[i,j+1]:= TempStr;
      end;
      DataSet.Next;
      inc(i);
     end;

     //выделяем диапазон для вставки данных
     Range:=Sheet.Range[Sheet.Cells[nRow+1,1],Sheet.Cells[VarArrayHighBound(FData,1)+nRow,VarArrayHighBound(FData,2)]];
     //вставляем данные
     Range.Value:=FData;

     for i:=1 to DataSet.FieldCount do
       Sheet.Columns[i].AutoFit;

     // удаляем лишние колонки
     for i:=DataSet.FieldCount-1 downto 0 do
      if DataSet.Fields[i].Tag = 0 then
        Sheet.Columns[i+1].Delete(Shift:=xlShiftToLeft);

     Show;
     Save;
     Excel.Free;
    end;

end;

end.
