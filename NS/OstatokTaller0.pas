unit OstatokTaller0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, DBTables, Grids, DBGrids, RXDBCtrl;

type
  TfmOstatokTaller = class(TForm)
    RxDBGrid1: TRxDBGrid;
    dsOstatokTaller: TDataSource;
    spOstatokTaller: TStoredProc;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    spOstatokTallerTovarNo: TSmallintField;
    spOstatokTallerOstNS: TBCDField;
    spOstatokTallerOstTaller: TBCDField;
    spOstatokTallerKolSaleTaller: TBCDField;
    spOstatokTallerNameTovar: TStringField;
    spOstatokTallerCompanyName: TStringField;
    bbPrint: TBitBtn;
    spOstatokTallerPrice: TBCDField;
    spOstatokTallerKolPerPak: TBCDField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure bbPrintClick(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
    DateBegin,DateEnd:TDate;
  public
    { Public declarations }
  end;

var
  fmOstatokTaller: TfmOstatokTaller;
  procedure OstatokTaller;
implementation

uses data, GetDate0, qrOstatokTaller0, SelectItem0;

{$R *.DFM}

procedure OstatokTaller;
var
 Period:TPeriodDate;
 i:integer;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 i:=SelectItem('Магазин',['Клочковская','Славянская']);
 if i=-1 then exit;

 Screen.Cursor:=crHourGlass;
 fmOstatokTaller:=TfmOstatokTaller.Create(Application);
 try
 with fmOstatokTaller do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   RxDBGrid1.Col:=2;
   case i of
    0:spOstatokTaller.StoredProcName:='dbo.OstatokTaller';
    1:spOstatokTaller.StoredProcName:='dbo.OstatokSlav';
   end;
   spOstatokTaller.Params.Clear;
   spOstatokTaller.Params.CreateParam(ftDate,'@DateBegin',ptInput);
   spOstatokTaller.Params.CreateParam(ftDate,'@DateEnd',ptInput);
   spOstatokTaller.ParamByName('@DateBegin').AsDate:=Period[1];
   spOstatokTaller.ParamByName('@DateEnd').AsDate:=Period[2];
   spOstatokTaller.Open;
   Screen.Cursor:=crDefault;
   ShowModal;
  end;
 finally
 fmOstatokTaller.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmOstatokTaller.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
  VK_SPACE :begin
             RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
             SearchString:='';
            end;
 end;

end;

procedure TfmOstatokTaller.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;

end;

procedure TfmOstatokTaller.bbPrintClick(Sender: TObject);
begin
 qrOstatokTaller:=TqrOstatokTaller.Create(Application);
 try
 qrOstatokTaller.QRLabel9.Caption:='Продажи за '+DateToStr(DateBegin)+' - '+DateToStr(DateEnd);
 qrOstatokTaller.Preview;
 finally
 qrOstatokTaller.Free;
 end;
end;

end.
