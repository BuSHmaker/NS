unit PrihodCompanyPeriod0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, DB, DBTables, Grids, DBGrids, RXDBCtrl,RXStrUtils,
  DBGridEh, frxClass, frxDBSet, RxMemDS, ActnList;

type
  TfmPrihodCompanyPeriod = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    DateBegin: TDateTimePicker;
    DateEnd: TDateTimePicker;
    ToolButton3: TToolButton;
    dsPrihodCompanyPeriods: TDataSource;
    spPrihodCompanyPeriods: TStoredProc;
    frxUDSPrComPer: TfrxUserDataSet;
    frxDSPrComPer: TfrxDBDataset;
    PageControl1: TPageControl;
    tsDetail: TTabSheet;
    DBGridEhDetail: TDBGridEh;
    tsGroup: TTabSheet;
    mdGroup: TRxMemoryData;
    DBGridEhGroup: TDBGridEh;
    dsGroup: TDataSource;
    ActionList1: TActionList;
    acEdit: TAction;
    AcPrint: TAction;
    frxGroup: TfrxDBDataset;
    frxUGroup: TfrxUserDataSet;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure frxUDSPrComPerCheckEOF(Sender: TObject; var Eof: Boolean);
    procedure frxUDSPrComPerFirst(Sender: TObject);
    procedure frxUDSPrComPerNext(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acEditExecute(Sender: TObject);
    procedure AcPrintExecute(Sender: TObject);
    procedure frxUGroupCheckEOF(Sender: TObject; var Eof: Boolean);
    procedure frxUGroupFirst(Sender: TObject);
    procedure frxUGroupNext(Sender: TObject);
    procedure frxReport2GetValue(const VarName: String;
      var Value: Variant);
    procedure mdGroupFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure spPrihodCompanyPeriodsFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure DBGridEhGroupKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    CNo:integer;
    strFilter:string;
  public
    { Public declarations }
  end;

var
  fmPrihodCompanyPeriod: TfmPrihodCompanyPeriod;
  procedure PrihodCompanyPeriod;
implementation

uses data, SelService0, EditPrihodCompanyPeriod0,
  SelectVidNakl1;

{$R *.dfm}

procedure PrihodCompanyPeriod;
var y,m,d:word;
Begin
try
 fmPrihodCompanyPeriod:=TfmPrihodCompanyPeriod.Create(Application);
 DecodeDate(Now,y,m,d);
 fmPrihodCompanyPeriod.DateBegin.Date:=EncodeDate(y,m,1);
 fmPrihodCompanyPeriod.DateEnd.Date:=Date();
 fmPrihodCompanyPeriod.ShowModal;
finally
 fmPrihodCompanyPeriod.Free;
end;
end;

procedure TfmPrihodCompanyPeriod.ToolButton2Click(Sender: TObject);
var
 kolDay, VidNakl, S:string;
 i:integer;
begin
 VidNakl:=SelectVidNaklP;
 if VidNakl='' then exit;

 KolDay:='7';
 if not InputQuery('Приходы по производителям','Введите длительность промежутка (дней)',KolDay) then exit;

 spPrihodCompanyPeriods.DisableControls;
 mdGroup.DisableControls;
 spPrihodCompanyPeriods.Close;
 spPrihodCompanyPeriods.ParamByName('@DateBegin').AsDate:=DateBegin.Date;
 spPrihodCompanyPeriods.ParamByName('@DateEnd').AsDate:=DateEnd.Date;
 spPrihodCompanyPeriods.ParamByName('@KolDay').AsInteger:=StrToInt(kolDay);
 spPrihodCompanyPeriods.ParamByName('@VidNakl').AsString:=VidNakl;
 spPrihodCompanyPeriods.Open;

 //Добавляю определение полей
 mdGroup.Close;
 mdGroup.FieldDefs.Clear;
 for i:=0 to spPrihodCompanyPeriods.FieldCount-1 do
  begin
   mdGroup.FieldDefs.Add(spPrihodCompanyPeriods.Fields[i].FieldName,spPrihodCompanyPeriods.Fields[i].DataType,spPrihodCompanyPeriods.Fields[i].Size);
  end;

 mdGroup.Open;
 while not spPrihodCompanyPeriods.Eof do
  begin
   if mdGroup.Locate('CompanyNo',spPrihodCompanyPeriods.FieldByName('CompanyNo').AsInteger,[]) then
    mdGroup.Edit
   else
    mdGroup.Append;
   mdGroup.FieldByName('CompanyNo').AsInteger:=spPrihodCompanyPeriods.FieldByName('CompanyNo').AsInteger;
   mdGroup.FieldByName('CompanyName').AsString:=spPrihodCompanyPeriods.FieldByName('CompanyName').AsString;
   for i:=0 to spPrihodCompanyPeriods.FieldCount-1 do
    begin
     if (Pos('_',spPrihodCompanyPeriods.Fields[i].FieldName)>0) and
        (spPrihodCompanyPeriods.Fields[i].DataType=ftBCD) then
      mdGroup.FieldByName(spPrihodCompanyPeriods.Fields[i].FieldName).AsCurrency:=mdGroup.FieldByName(spPrihodCompanyPeriods.Fields[i].FieldName).AsCurrency+spPrihodCompanyPeriods.Fields[i].AsCurrency;
    end;
   mdGroup.Post;

   spPrihodCompanyPeriods.Next;
  end;

 spPrihodCompanyPeriods.First;
 mdGroup.First;
 //Колонки для "Свернуто"
 DBGridEhGroup.Columns.Clear;
 for i:=0 to mdGroup.Fields.Count-1 do
  begin
   if ((mdGroup.Fields[i].FieldName='TovarNo') or
       (mdGroup.Fields[i].FieldName='NameTovar')) then
    Continue
   else
    if (mdGroup.Fields[i].FieldName='CompanyName') then
     begin
      with DBGridEhGroup.Columns.Add do
       begin
        FieldName:='CompanyName';
        Title.Caption:='Производитель';
        Width:=150;
       end
     end
    else
     if Pos('_',mdGroup.Fields[i].FieldName)>0 then
      begin
      with DBGridEhGroup.Columns.Add do
       begin
         FieldName:=mdGroup.Fields[i].FieldName;
         s:=ReplaceStr(mdGroup.Fields[i].FieldName,'B', 'С ');
         s:=ReplaceStr(s,'E', ' по ');
         s:=ReplaceStr(s,'_', '.');
         S:=Copy(S,1,Length(S)-2);
         if Copy(FieldName,Length(FieldName),1)='S' then
          S:=S+'|Сумма'
         else
          S:=S+'|Кол';
         Title.Caption:=s;
         Width:=85;
         DisplayFormat:=',0.00';
         Footer.FieldName:=mdGroup.Fields[i].FieldName;
         Footer.ValueType:=fvtSum;
         Footer.DisplayFormat:=',0.00';
       end;
      end;

  end;
 //Колонки для "развернуто"
 DBGridEhDetail.Columns.Clear;
 for i:=0 to spPrihodCompanyPeriods.Fields.Count-1 do
  begin
   if (spPrihodCompanyPeriods.Fields[i].FieldName='TovarNo') then
    Continue
   else
    if (spPrihodCompanyPeriods.Fields[i].FieldName='CompanyName') then
     begin
      with DBGridEhDetail.Columns.Add do
       begin
        FieldName:='CompanyName';
        Title.Caption:='Производитель';
        Width:=150;
       end
     end
    else
    if (spPrihodCompanyPeriods.Fields[i].FieldName='NameTovar') then
     begin
      with DBGridEhDetail.Columns.Add do
       begin
        FieldName:='NameTovar';
        Title.Caption:='Наименование';
        Width:=150;
       end
     end
    else
     if Pos('_',spPrihodCompanyPeriods.Fields[i].FieldName)>0 then
      begin
      with DBGridEhDetail.Columns.Add do
       begin
         FieldName:=spPrihodCompanyPeriods.Fields[i].FieldName;
         s:=ReplaceStr(spPrihodCompanyPeriods.Fields[i].FieldName,'B', 'С ');
         s:=ReplaceStr(s,'E', ' по ');
         s:=ReplaceStr(s,'_', '.');
         S:=Copy(S,1,Length(S)-2);
         if Copy(FieldName,Length(FieldName),1)='S' then
          S:=S+'|Сумма'
         else
          S:=S+'|Кол';
         Title.Caption:=s;
         Width:=63;
         DisplayFormat:=',0.00';
         Footer.FieldName:=spPrihodCompanyPeriods.Fields[i].FieldName;
         Footer.ValueType:=fvtSum;
         Footer.DisplayFormat:=',0.00';
       end;
      end;

  end;

 spPrihodCompanyPeriods.EnableControls;
 mdGroup.EnableControls;
 {
 with DBGridEh1.Columns.Add do
 Begin
  FieldName:='CompanyName';
  Title.Caption:='Производитель';
  Width:=150;
 end;

 for i:=2 to spPrihodCompanyPeriods.FieldCount-1 do
 Begin
  with DBGridEh1.Columns.Add do
  Begin
   FieldName:=spPrihodCompanyPeriods.Fields[i].FieldName;
   s:=ReplaceStr(spPrihodCompanyPeriods.Fields[i].FieldName,'B', 'С ');
   s:=ReplaceStr(s,'E', ' по ');
   s:=ReplaceStr(s,'_', '.');
   Title.Caption:=s;
   Width:=85;
   DisplayFormat:=',0.00';
   Footer.FieldName:=spPrihodCompanyPeriods.Fields[i].FieldName;
   Footer.ValueType:=fvtSum;
   Footer.DisplayFormat:=',0.00';
  end;
 end;}
end;

procedure TfmPrihodCompanyPeriod.ToolButton3Click(Sender: TObject);
begin
fmPrihodCompanyPeriod.Close;
end;

procedure TfmPrihodCompanyPeriod.frxUDSPrComPerCheckEOF(Sender: TObject;
  var Eof: Boolean);
begin
 EOF:=(CNo=DBGridEhDetail.Columns.Count-1)
end;

procedure TfmPrihodCompanyPeriod.frxUDSPrComPerFirst(Sender: TObject);
begin
 CNo:=3;
end;

procedure TfmPrihodCompanyPeriod.frxUDSPrComPerNext(Sender: TObject);
begin
 inc(CNo);
 inc(CNo);
end;

procedure TfmPrihodCompanyPeriod.frxReport1GetValue(const VarName: String;
  var Value: Variant);
var Sum: currency;
begin
 if VarName='REPTITLE' then
  Value:='Приход товара по производителям с '+ DateToStr(DateBegin.Date)+ ' по '+DateToStr(DateEnd.Date);

 if VarName='HEADER' then
  Value:=copy(DBGridEhDetail.Columns.Items[CNO-1].Title.Caption,1,pos('|',DBGridEhDetail.Columns.Items[CNO-1].Title.Caption)-1);

 if VarName = 'CELL1' then
  Value:=spPrihodCompanyPeriods.FieldByName(DBGridEhDetail.Columns.Items[CNo-1].FieldName).AsCurrency;

 if VarName = 'CELL2' then
  Value:=spPrihodCompanyPeriods.FieldByName(DBGridEhDetail.Columns.Items[CNo].FieldName).AsCurrency;

 if VarName = 'SUMMCELL1' then
 Begin
  Sum:=0;
  spPrihodCompanyPeriods.First;
  While not (spPrihodCompanyPeriods.eof) do
  Begin
   sum:=sum+spPrihodCompanyPeriods.FieldByName(DBGridEhDetail.Columns.Items[CNo-1].FieldName).AsCurrency;
   spPrihodCompanyPeriods.Next;
  end;
  Value:=Sum;
 end;

 if VarName = 'SUMMCELL2' then
 Begin
  Sum:=0;
  spPrihodCompanyPeriods.First;
  While not (spPrihodCompanyPeriods.eof) do
  Begin
   sum:=sum+spPrihodCompanyPeriods.FieldByName(DBGridEhDetail.Columns.Items[CNo].FieldName).AsCurrency;
   spPrihodCompanyPeriods.Next;
  end;
  Value:=Sum;
 end;
end;

procedure TfmPrihodCompanyPeriod.acEditExecute(Sender: TObject);
begin
 EditPrihodCompanyPeriod;
end;

procedure TfmPrihodCompanyPeriod.AcPrintExecute(Sender: TObject);
Var i:integer;
begin
//Печать
Case PageControl1.ActivePageIndex of
0:Begin
   try
    if DBGridEhGroup.SelectedRows.Count>0 then
    Begin
     strFilter:=',';
     for i:=0 to DBGridEhGroup.SelectedRows.Count-1 do
     Begin
      mdGroup.GotoBookmark(pointer(DBGridEhGroup.SelectedRows.items[i]));
      strFilter:=strFilter+mdGroup.fieldByName('CompanyNo').AsString+',';
     end;
     mdGroup.Filtered:=true;
    end;
    CNo:=3;
    frxReport2.LoadFromFile(PathFR3+'PrihodCompanyPeriodGr.fr3');
    frxReport2.ShowReport(true);
   finally
    mdGroup.Filtered:=false;
   end;
  end;
1:Begin
   try
    if DBGridEhDetail.SelectedRows.Count>0 then
    Begin
     strFilter:=',';
     for i:=0 to DBGridEhDetail.SelectedRows.Count-1 do
     Begin
      spPrihodCompanyPeriods.GotoBookmark(pointer(DBGridEhDetail.SelectedRows.items[i]));
      strFilter:=strFilter+spPrihodCompanyPeriods.fieldByName('TovarNo').AsString+',';
     end;
     spPrihodCompanyPeriods.Filtered:=true;
    end;
    CNo:=3;
    frxReport1.LoadFromFile(PathFR3+'PrihodCompanyPeriod0.fr3');
    frxReport1.ShowReport(true);
   finally
    spPrihodCompanyPeriods.Filtered:=false;
   end;
  end;
end;
end;

procedure TfmPrihodCompanyPeriod.frxUGroupCheckEOF(Sender: TObject;
  var Eof: Boolean);
begin
 EOF:=(CNo=mdGroup.Fields.Count-2);
end;

procedure TfmPrihodCompanyPeriod.frxUGroupFirst(Sender: TObject);
begin
 CNo:=2;
end;

procedure TfmPrihodCompanyPeriod.frxUGroupNext(Sender: TObject);
begin
 INC(CNo);
 INC(CNo);
end;
//
procedure TfmPrihodCompanyPeriod.frxReport2GetValue(const VarName: String;
  var Value: Variant);
var Sum:Currency;
begin
 if VarName='REPTITLE' then
  Value:='Приход товара по производителям с '+ DateToStr(DateBegin.Date)+ ' по '+DateToStr(DateEnd.Date);

 if VarName='HEADER' then
  Value:=copy(DBGridEhGroup.Columns.Items[CNO-1].Title.Caption,1,pos('|',DBGridEhGroup.Columns.Items[CNO-1].Title.Caption)-1);

 if VarName = 'CELL1' then
  Value:=mdGroup.FieldByName(DBGridEhGroup.Columns.Items[CNo-1].FieldName).AsCurrency;

 if VarName = 'CELL2' then
  Value:=mdGroup.FieldByName(DBGridEhGroup.Columns.Items[CNo].FieldName).AsCurrency;

 if VarName = 'SUMMCELL1' then
 Begin
  Sum:=0;
  mdGroup.First;
  While not (mdGroup.eof) do
  Begin
   sum:=sum+mdGroup.FieldByName(DBGridEhGroup.Columns.Items[CNo-1].FieldName).AsCurrency;
   mdGroup.Next;
  end;
  Value:=Sum;
 end;

 if VarName = 'SUMMCELL2' then
 Begin
  Sum:=0;
  mdGroup.First;
  While not (mdGroup.eof) do
  Begin
   sum:=sum+mdGroup.FieldByName(DBGridEhGroup.Columns.Items[CNo].FieldName).AsCurrency;
   mdGroup.Next;
  end;
  Value:=Sum;
 end;

end;

procedure TfmPrihodCompanyPeriod.mdGroupFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 accept:=pos(','+mdGroup.FieldByName('CompanyNo').AsString+',',strFilter)>0;
end;

procedure TfmPrihodCompanyPeriod.spPrihodCompanyPeriodsFilterRecord(
  DataSet: TDataSet; var Accept: Boolean);
begin
 accept:=pos(','+spPrihodCompanyPeriods.FieldByName('TovarNo').AsString+',',strFilter)>0;
end;

procedure TfmPrihodCompanyPeriod.DBGridEhGroupKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
case key of
   VK_SPACE:Begin
             (Sender as TDBGridEh).SelectedRows.CurrentRowSelected:=not((Sender as TDBGridEh).SelectedRows.CurrentRowSelected);
             if not((Sender as TDBGridEh).DataSource.DataSet.EOF) then
              (Sender as TDBGridEh).DataSource.DataSet.Next;
            end;
end;
end;

end.
