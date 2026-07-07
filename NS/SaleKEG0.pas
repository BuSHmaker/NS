unit SaleKEG0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, ComCtrls, StdCtrls, CheckLst, ToolWin,
  ADODB;

type
  TfmSaleKEG = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    GroupBox1: TGroupBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker2: TDateTimePicker;
    DateTimePicker1: TDateTimePicker;
    GroupBox2: TGroupBox;
    clbCompany: TCheckListBox;
    StatusBar2: TStatusBar;
    GroupBox3: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    DateTimePicker4: TDateTimePicker;
    DateTimePicker3: TDateTimePicker;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName1: TStringField;
    spSaleKEG: TADOStoredProc;
    SaveDialogForExcel: TSaveDialog;
    procedure ToolButton3Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSaleKEG: TfmSaleKEG;
  procedure SaleKEG;

implementation

uses dateUtils,IUtils;
{$R *.dfm}

procedure SaleKEG;
var
 Year,Month,Day:word;
 i:integer;
begin
 fmSaleKEG:=TfmSaleKEG.Create(Application);
 try
  with  fmSaleKEG do
   begin
    DecodeDate(Date(),Year,Month,Day);
    DateTimePicker1.Date:=EncodeDate(Year,1,1);
    DateTimePicker2.Date:=EncodeDate(Year,Month,DaysInMonth(Date()));
    DateTimePicker3.Date:=EncodeDate(Year,Month,1);
    DateTimePicker4.Date:=EncodeDate(Year,Month,DaysInMonth(Date()));

    quCompany.Close;
    quCompany.Open;
    clbCompany.Items.Clear;
    While Not quCompany.Eof do  begin
     clbCompany.Items.AddObject(quCompany.FieldValues['CompanyName1'],TObject(quCompanyCompanyNo.AsInteger));
     quCompany.Next;
    end;
    For i:=0 to clbCompany.Count-1 do clbCompany.Checked[i]:= true;

    ShowModal;
   end;
 finally
  fmSaleKEG.Free;
 end
end;
procedure TfmSaleKEG.ToolButton3Click(Sender: TObject);
begin
  fmSaleKEG.Close;
end;

procedure TfmSaleKEG.ToolButton2Click(Sender: TObject);
var Company:string;
    Excel : TExcel;
    i,j,nRow:integer;
    TempStr:string;
    FData: Variant;
    Sheet,Range: Variant;
begin
 try
 Screen.Cursor:=crHourGlass;
 Company:='';
 For i:=0 to clbCompany.Count-1 do
 if  clbCompany.Checked[i]=true then
  Company:=Company+','+IntToStr(Integer(clbCompany.Items.Objects[i]));
  if Company = '' then begin
 ShowMessage('Нет установленных брендов ');
 exit;
 end;
 Delete(Company,1,1);
 Company:='('+Company+')';

 spSaleKEG.Close;
 spSaleKEG.Parameters.FindParam('@DateBegin1').Value:= DateTimePicker1.Date ;
 spSaleKEG.Parameters.FindParam('@DateEnd1').Value:=DateTimePicker2.Date;
 spSaleKEG.Parameters.FindParam('@DateBegin2').Value:= DateTimePicker3.Date ;
 spSaleKEG.Parameters.FindParam('@DateEnd2').Value:=DateTimePicker4.Date;
 spSaleKEG.Parameters.FindParam('@Company').Value:=Company;
// spSaleKEG.Open;

  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Продажи КЕГ.xls';
  if SaveDialogForExcel.Execute then
   begin
    spSaleKEG.Open;
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
    begin
     NameSheet(1,'Продажи');
     nRow:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;

     for i:=0 to spSaleKEG.FieldCount -1 do
       Sheet.Cells[nRow,i+1] :=spSaleKEG.Fields[i].DisplayName;

     FData:=VarArrayCreate([1,spSaleKEG.RecordCount,1,spSaleKEG.FieldCount],varVariant);
     i:=1;

     spSaleKEG.First;
     while not spSaleKEG.EOF do  begin
      for j:=0 to spSaleKEG.FieldCount-1 do begin
        if (spSaleKEG.Fields.Fields[j].ClassType.ClassName = 'TBCDField') or
           (spSaleKEG.Fields.Fields[j].ClassType.ClassName = 'TIntegerField') then
         begin
          TempStr:= ReplaceStr(spSaleKEG.Fields.Fields[j].AsString,',','.');
          if TempStr='0' then TempStr:=''
         end
        else
         TempStr:= spSaleKEG.Fields.Fields[j].AsString;

        FData[i,j+1]:= TempStr;
      end;
      spSaleKEG.Next;
      inc(i);
     end;

     //выделяем диапазон для вставки данных
     Range:=Sheet.Range[Sheet.Cells[nRow+1,1],Sheet.Cells[VarArrayHighBound(FData,1)+nRow,VarArrayHighBound(FData,2)]];
     //вставляем данные
     Range.Value:=FData;

     for i:=1 to spSaleKEG.FieldCount do
       Sheet.Columns[i].AutoFit;

     Show;
     Save;
     Excel.Free;
    end;
   end;

 finally
 Screen.Cursor:=crDefault;
 spSaleKEG.Close;
 end;
 //
end;

end.
