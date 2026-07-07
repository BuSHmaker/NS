unit StoreCheckReport0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, ExtCtrls, ToolWin, Mask, ToolEdit,PostForRashod0,
  DB, DBTables, RxQuery, Grids, DBGridEh,Data, ADODB,IUtils, ComObj;

const
 NonTovarColumnCount=2;

type
  TfmStoreCheckReport0 = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    GroupBox4: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    cePost: TComboEdit;
    edAddress: TEdit;
    DBGridEh1: TDBGridEh;
    quStoreCheck: TRxQuery;
    quStoreCheckNaklNo: TIntegerField;
    quStoreCheckPostNo: TSmallintField;
    quStoreCheckDateStore: TDateTimeField;
    quStoreCheckNamePost: TStringField;
    quStoreCheckUserNo: TSmallintField;
    quStoreCheckUserName: TStringField;
    quStoreCheckDateInsert: TDateTimeField;
    quStoreCheckAddressNo: TSmallintField;
    quStoreCheckAddress: TStringField;
    quStoreCheckSpravka: TStringField;
    dsStoreCheck: TDataSource;
    spReportStoreCheck0: TADOStoredProc;
    SaveDialogForExcel: TSaveDialog;
    procedure cePostButtonClick(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
  private
    { Private declarations }
   AddrPost:TRetPostForRashod;

  public
    { Public declarations }

  end;

var
  fmStoreCheckReport0: TfmStoreCheckReport0;
  procedure StoreCheckReportAddressPost;
implementation
//uses DateUtils;

{$R *.dfm}
procedure StoreCheckReportAddressPost;
var  Year,Month,Day:word;
begin
 fmStoreCheckReport0:=TfmStoreCheckReport0.Create(Application);
 try
 DecodeDate(Date(),Year,Month,Day);
 fmStoreCheckReport0.DateTimePicker1.Date:= EncodeDate(Year,1,1);
 fmStoreCheckReport0.DateTimePicker2.Date:=Date();

 fmStoreCheckReport0.ShowModal;
 finally
 fmStoreCheckReport0.quStoreCheck.Close;
 fmStoreCheckReport0.Free;
 end;
end;

procedure TfmStoreCheckReport0.cePostButtonClick(Sender: TObject);
begin
  AddrPost:=PostForRashod(0);
  cePost.Text:= AddrPost.NamePost;
  edAddress.Text:= AddrPost.Address;
  quStoreCheck.Close;
  quStoreCheck.ParamByName('PostNo').AsInteger:= AddrPost.PostNo;
  quStoreCheck.ParamByName('AddressNo').AsInteger:= AddrPost.AddressNo;
  quStoreCheck.ParamByName('DateBegin').AsDate:= DateTimePicker1.Date;
  quStoreCheck.ParamByName('DateEnd').AsDate:= DateTimePicker2.Date;
  quStoreCheck.Open;

end;

procedure TfmStoreCheckReport0.ToolButton3Click(Sender: TObject);
begin
  fmStoreCheckReport0.Close;
end;

procedure TfmStoreCheckReport0.ToolButton2Click(Sender: TObject);
var Excel : TExcel;
    i,j,nRow,nCol:integer;
    TempStr:string;
    FData: Variant;
    Sheet,Range: Variant;

begin
 if AddrPost.PostNo < 1 then
  begin
   ShowMessage('Не задана торговая точка');
   exit;
  end;

 if not quStoreCheck.Active then
  begin
   ShowMessage(' Не задана торговая точка');
   exit;
  end;

 if quStoreCheck.RecordCount =0 then
  begin
   ShowMessage('Нет информации по данной точке');
   exit;
  end;


 try
  if not CheckExcelInstall then begin
    ShowMessage('EXCEL не установлен');
    exit;
  end;
  Screen.Cursor:=crHourGlass;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Сторчек по точке.xls';
  if SaveDialogForExcel.Execute then
   begin
    spReportStoreCheck0.Close;
    spReportStoreCheck0.Parameters.FindParam('@DateBegin').Value:= DateTimePicker1.Date ;
    spReportStoreCheck0.Parameters.FindParam('@DateEnd').Value:=DateTimePicker2.Date;
    spReportStoreCheck0.Parameters.FindParam('@PostNo').Value:= AddrPost.PostNo;
    spReportStoreCheck0.Parameters.FindParam('@AddressNo').Value:=AddrPost.AddressNo;

    spReportStoreCheck0.Open;
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
    begin
     NameSheet(1,'Сторчек по точке');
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

end.
