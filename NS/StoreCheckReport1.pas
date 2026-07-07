unit StoreCheckReport1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ComCtrls, StdCtrls, ExtCtrls, ToolWin, DB,
  DBTables, RxQuery,ComObj, IUtils,ADODB, CheckLst;

const
 NonTovarColumnCount=2;

type
  TfmStoreCheckReport1 = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    Panel1: TPanel;
    GroupBox4: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    DBGridEh1: TDBGridEh;
    GroupBox1: TGroupBox;
    DateTimePicker3: TDateTimePicker;
    Label1: TLabel;
    Label4: TLabel;
    DateTimePicker4: TDateTimePicker;
    quAddressPost: TRxQuery;
    dsAddressPost: TDataSource;
    quAddressPostPostNo: TSmallintField;
    quAddressPostNamePost: TStringField;
    quAddressPostAddressNo: TSmallintField;
    quAddressPostAddress: TStringField;
    ToolButton1: TToolButton;
    spReportStoreCheck0: TADOStoredProc;
    SaveDialogForExcel: TSaveDialog;
    quAddressPostSotrudName: TStringField;
    GroupBox8: TGroupBox;
    rbAllSotrud: TRadioButton;
    rbSelectSotrud: TRadioButton;
    GroupBox9: TGroupBox;
    clbSotrud: TCheckListBox;
    quSotrud: TRxQuery;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    procedure ToolButton3Click(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure rbAllSotrudClick(Sender: TObject);
    procedure rbSelectSotrudClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmStoreCheckReport1: TfmStoreCheckReport1;
  procedure StoreCheckReportPeriod;

implementation

{$R *.dfm}
procedure StoreCheckReportPeriod;
var  Year,Month,Day:word;
     i: integer;
begin
 fmStoreCheckReport1:=TfmStoreCheckReport1.Create(Application);
 try
 with fmStoreCheckReport1 do
  begin
   rbAllSotrud.Checked:=true;

   quSotrud.Close;
   quSotrud.Open;
   if rbAllSotrud.Checked then clbSotrud.Enabled := false;

   clbSotrud.Items.Clear;
   While Not quSotrud.Eof do  begin
     clbSotrud.Items.AddObject(quSotrud.FieldValues['SotrudName'],TObject(quSotrudSotrudNo.AsInteger));
     quSotrud.Next;
   end;
   For i:=0 to clbSotrud.Count-1 do clbSotrud.Checked[i]:= false;

   DecodeDate(Date(),Year,Month,Day);
   DateTimePicker1.Date:= Date();
   DateTimePicker2.Date:= Date();
   DateTimePicker3.Date:= EncodeDate(Year,1,1);
   DateTimePicker4.Date:= Date();

   ShowModal;
  end;
 finally
 fmStoreCheckReport1.quSotrud.Close;
 fmStoreCheckReport1.quAddressPost.Close;
 fmStoreCheckReport1.Free;
 end;
end;

procedure TfmStoreCheckReport1.ToolButton3Click(Sender: TObject);
begin
  fmStoreCheckReport1.Close;
end;

procedure TfmStoreCheckReport1.ToolButton1Click(Sender: TObject);
var Sotrud:string;
    i: integer;
begin
 Sotrud:=' 0=0';
 if rbSelectSotrud.Checked then begin
   Sotrud:='';
   For i:=0 to clbSotrud.Count - 1 do
   if  clbSotrud.Checked[i]=true then
    Sotrud:=Sotrud+','+IntToStr(Integer(clbSotrud.Items.Objects[i]));

   if Sotrud = '' then begin
    ShowMessage('Нет установленных ТП ');
    exit;
   end;
   Delete(Sotrud,1,1);
   Sotrud:=' Sotrud.SotrudNo in ('+Sotrud+')';
 end;

 quAddressPost.Close;
 quAddressPost.ParamByName('DateBegin').AsDate:= DateTimePicker1.Date;
 quAddressPost.ParamByName('DateEnd').AsDate:= DateTimePicker2.Date;
 quAddressPost.MacroByName('Where').AsString:= Sotrud;
 quAddressPost.Open;
end;

procedure TfmStoreCheckReport1.ToolButton2Click(Sender: TObject);
var Excel : TExcel;
    i,j,nRow,nCol:integer;
    TempStr:string;
    FData: Variant;
    Sheet,Range: Variant;

begin
 if not quAddressPost.Active then
  begin
   ShowMessage(' Обновите информацию по точкам');
   exit;
  end;

 if quAddressPost.RecordCount =0 then
  begin
   ShowMessage('Не указана точка. Обновите информацию');
   exit;
  end;
 try
  if not CheckExcelInstall then begin
    ShowMessage('EXCEL не установлен');
    exit;
  end;
  Screen.Cursor:=crHourGlass;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Сторчек по точке '+quAddressPostNamePost.AsString+' ('+quAddressPostAddress.AsString+').xls';
  if SaveDialogForExcel.Execute then
   begin
    spReportStoreCheck0.Close;
    spReportStoreCheck0.Parameters.FindParam('@DateBegin').Value:= DateTimePicker3.Date ;
    spReportStoreCheck0.Parameters.FindParam('@DateEnd').Value:=DateTimePicker4.Date;
    spReportStoreCheck0.Parameters.FindParam('@PostNo').Value:= quAddressPostPostNo.AsInteger;
    spReportStoreCheck0.Parameters.FindParam('@AddressNo').Value:=quAddressPostAddressNo.AsInteger;

    spReportStoreCheck0.Open;
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
    begin
     NameSheet(1,'Сторчек по точке ');
     nRow:=1; nCol:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;
     Range:=Sheet.Range[Sheet.Cells[1,NonTovarColumnCount+1],Sheet.Cells[1,spReportStoreCheck0.FieldCount+4]];
     Range.Orientation :=90;

     for i:=0 to spReportStoreCheck0.FieldCount -1 do
      begin
       Sheet.Cells[nRow,nCol] :=spReportStoreCheck0.Fields[i].DisplayName;
  //     Sheet.Columns[nCol].AutoFit;
       inc(nCol) ;
      end;

     FData:=VarArrayCreate([1,spReportStoreCheck0.RecordCount,1,spReportStoreCheck0.FieldCount],varVariant);
     i:=1;
     spReportStoreCheck0.First;
     while not spReportStoreCheck0.EOF do  begin
      for j:=0 to spReportStoreCheck0.FieldCount-1 do begin
        if (spReportStoreCheck0.Fields.Fields[j].ClassType.ClassName = 'TBCDField') then
         TempStr:= ReplaceStr(spReportStoreCheck0.Fields.Fields[j].AsString,',','.')
        else
         TempStr:= spReportStoreCheck0.Fields.Fields[j].AsString;
         FData[i,j+1]:= TempStr;
      end;
      spReportStoreCheck0.Next;
      inc(i);
     end;

     //выделяем диапазон для вставки данных
     Range:=Sheet.Range[Sheet.Cells[nRow+1,1],Sheet.Cells[VarArrayHighBound(FData,1)+nRow,VarArrayHighBound(FData,2)]];
     //вставляем данные
     Range.Value:=FData;

     for i:=1 to spReportStoreCheck0.FieldCount do
       Sheet.Columns[i].AutoFit;

     Show;
     Save;
//     Excel.Free;
    end;

   end;
  Screen.Cursor:=crDefault;


 finally
 Screen.Cursor:=crDefault;
 spReportStoreCheck0.Close;
 Excel.Free;
 end;
end;

procedure TfmStoreCheckReport1.rbAllSotrudClick(Sender: TObject);
begin
 if rbAllSotrud.Checked = true then clbSotrud.Enabled:= false;
end;

procedure TfmStoreCheckReport1.rbSelectSotrudClick(Sender: TObject);
begin
 if rbSelectSotrud.Checked = true then clbSotrud.Enabled:= true;
end;

end.
