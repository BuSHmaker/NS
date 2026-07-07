unit IUtils;

interface
uses Controls, Forms,Windows,  SysUtils, classes,Dialogs, RXDBCtrl,Db, DBTables, Grids,
     DBGrids,RxQuery,Graphics,ComObj, DBGridEh, frxClass, frxExportXML, frxDBSet, frxExportPDF,
  frxExportXLS, frxExportRTF;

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


{Тоже для DBGridEx}
procedure SetSortingInDBGridEh(RxQuery: TRxQuery;DBGridEh:TDBGridEh; ACol: Integer;const KeyFields: String; const KeyValues: Variant);
procedure SearchInDBGridEhKeyPress(DBGridEh:TDBGridEh; var Key:Char; var SearchString:string; WithDigits : Boolean );
procedure SelectRowInDBGridEhKeyDown(DBGridEh:TDBGridEh;var Key: Word; var SearchString:string);


Procedure SetLanguage(Language: string);
Procedure ENGLISH;
Procedure RUSSIAN;
function ReplaceStr(ChangeStr,OldSubStr,NewSubStr:string):String;
Type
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
      procedure NameSheet(nSheet:integer;sName:string);
      procedure InsertCell(nSheet,nCol,nRow:integer;s:string);
      procedure ColorRow(nSheet, nRow: integer; Color: TColor);
      procedure BoldRow(nSheet, nRow: integer);
      procedure UnderlineRow(nSheet, nRow: integer);
      procedure Show;
  end;
{ Расчет нового поля - No}
function AutoIncrement(quWork: TQuery; FieldInc, TableName : string;FieldMain : string='';FieldMainNo : integer=0 ):integer;
function GetQueryValue(quWork: TQuery; FieldInc, TableName : string;FieldMain : string;FieldMainNo : integer ):String;
procedure DeleteQuery(quWork: TQuery; TableName : string;FieldMain : string;FieldMainNo : integer );
function CheckSumEAN13(str: string): String;
function MonthToString(Value:integer;RodPad:boolean):string;
function DateToString(dDate:TDateTime):String ;
procedure DeleteWithMessage(WordForMessage:string;RxQuery: TRxQuery);
procedure PostWithMessage(RxQuery: TRxQuery; Saved : Boolean=True);
procedure PostWithMessageReOpen(RxQuery: TRxQuery; Saved : Boolean; const KeyFields: String;const KeyValues: Variant);
procedure SaveException(DataSet: TDataSet; E: Exception; User:string);
procedure ShowReport(FileReports:string;frxReport:TfrxReport);
var FIO, ReportsFolder : string;
function Coder(Value:string):string;
implementation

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
  VK_DOWN,VK_UP:SearchString:='';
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
{ TExcel }

constructor TExcel.Create(Count: integer; sFileName : string);
var i:integer;
begin
// Обьект EXCEL
   XLApp:= CreateOleObject('Excel.Application');
   XLFileName := sFileName;

// Чтоб не задавал вопрос о сохранении документа
   XLApp.DisplayAlerts := false;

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
end.
