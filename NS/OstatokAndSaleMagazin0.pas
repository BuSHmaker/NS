unit OstatokAndSaleMagazin0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, DBTables, Grids, DBGrids, RXDBCtrl,
  ComCtrls, Mask, ToolEdit, DateUtil;

type
  TfmOstatokAndSale = class(TForm)
    RxDBGrid1: TRxDBGrid;
    dsOstatokAndSalesMagazin: TDataSource;
    spOstatokAndSalesMagazin: TStoredProc;
    Panel1: TPanel;
    bbExit: TBitBtn;
    bbPrint: TBitBtn;
    quWork: TQuery;
    UpdateSQL1: TUpdateSQL;
    Panel2: TPanel;
    spOstatokAndSalesMagazinTovarNo: TSmallintField;
    spOstatokAndSalesMagazinKolOst: TBCDField;
    spOstatokAndSalesMagazinKolSale: TBCDField;
    spOstatokAndSalesMagazinKolZak: TBCDField;
    spOstatokAndSalesMagazinPriceIn: TBCDField;
    spOstatokAndSalesMagazinPriceOut: TBCDField;
    spOstatokAndSalesMagazinNameTovar: TStringField;
    spOstatokAndSalesMagazinVidName: TStringField;
    spOstatokAndSalesMagazinKolHoldShop: TBCDField;
    deDateBegin: TDateEdit;
    deDateEnd: TDateEdit;
    Label1: TLabel;
    quUpdateTovar: TQuery;
    spOstatokAndSalesMagazinCompanyName: TStringField;
    spOstatokAndSalesMagazinKolPerPak: TBCDField;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure bbPrintClick(Sender: TObject);
    procedure Panel2Exit(Sender: TObject);
    procedure deDateBeginChange(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure spOstatokAndSalesMagazinKolHoldShopChange(Sender: TField);
  private
    { Private declarations }
    SearchString:string;
    PeriodChanged:boolean;
  public
    { Public declarations }
  end;

var
  fmOstatokAndSale: TfmOstatokAndSale;
  procedure OstatokAndSaleMagazin;

implementation

uses GetDate0, data, SelectOtdel0, qrOstatokAndSalesMagazin0;

{$R *.DFM}

procedure OstatokAndSaleMagazin;
begin

 fmOstatokAndSale:=TfmOstatokAndSale.Create(Application);
 try
 with fmOstatokAndSale do
  begin
   deDateEnd.Date:=Date();
   deDateBegin.Date:=IncMonth(Date(),-1);
   PeriodChanged:=True;
   Panel2Exit(nil);
   ShowModal;
  end;
 finally
 fmOstatokAndSale.spOstatokAndSalesMagazin.Close;
 fmOstatokAndSale.Free;
 Screen.Cursor:=crDefault;
 end;

end;

procedure TfmOstatokAndSale.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

procedure TfmOstatokAndSale.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;
begin
 if (Key in Data.SearchSetWithoutDigits) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].ReadOnly) then
  begin
   SearchString:=SearchString+Key;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loPartialKey,loCaseInsensitive]);
   except
   Found:=False;
   end;
   if (not Found) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString) then
    begin
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
     Key:=Chr(0);
    end
  end
 else
  SearchString:='';
end;


procedure TfmOstatokAndSale.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if spOstatokAndSalesMagazinKolOst.AsFloat<spOstatokAndSalesMagazinKolHoldShop.AsFloat then
  AFont.Color:=clRed;
end;

procedure TfmOstatokAndSale.bbPrintClick(Sender: TObject);
begin
 qrOstatokAndSalesMagazin:=TqrOstatokAndSalesMagazin.Create(Application);
 try
 qrOstatokAndSalesMagazin.Preview;
 finally
 qrOstatokAndSalesMagazin.Free;
 end;
end;

procedure TfmOstatokAndSale.Panel2Exit(Sender: TObject);
begin
 if PeriodChanged then
  begin
   PeriodChanged:=False;
   spOstatokAndSalesMagazin.Close;
   spOstatokAndSalesMagazin.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
   spOstatokAndSalesMagazin.ParamByName('@DateEnd').AsDate:=deDateEnd.Date;
   spOstatokAndSalesMagazin.Open;
  end;
end;

procedure TfmOstatokAndSale.deDateBeginChange(Sender: TObject);
begin
 PeriodChanged:=True;
end;

procedure TfmOstatokAndSale.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 Screen.Cursor:=crHourGlass;
 spOstatokAndSalesMagazin.Close;
 case ACol of
  0:spOstatokAndSalesMagazin.ParamByName('@order').AsString:='VidTov.VidName,Tovar.NameTovar';
  1:spOstatokAndSalesMagazin.ParamByName('@order').AsString:='Company.Company,VidTov.VidName,Tovar.NameTovar';
  2:spOstatokAndSalesMagazin.ParamByName('@order').AsString:='Tovar.NameTovar';
  3:spOstatokAndSalesMagazin.ParamByName('@order').AsString:='KolOst,Tovar.NameTovar';
  4:spOstatokAndSalesMagazin.ParamByName('@order').AsString:='KolSale,Tovar.NameTovar';
  5:spOstatokAndSalesMagazin.ParamByName('@order').AsString:='Tovar.KolHoldShop,Tovar.NameTovar';
 end;
 spOstatokAndSalesMagazin.Open;;
 Screen.Cursor:=crDefault;
end;

procedure TfmOstatokAndSale.spOstatokAndSalesMagazinKolHoldShopChange(
  Sender: TField);
begin
 quUpdateTovar.ParamByName('TovarNo').AsSmallInt:=spOstatokAndSalesMagazinTovarNo.AsInteger;
 quUpdateTovar.ParamByName('KolHoldShop').AsCurrency:=spOstatokAndSalesMagazinKolHoldShop.AsCurrency;
 quUpdateTovar.ExecSQL;
end;

end.
