unit SelectColnPrice0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, DBCtrls, DB, DBTables, RxQuery;

type
  TfmSelectColnPr = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    DBLookupComboBox1: TDBLookupComboBox;
    quColnPrice: TRxQuery;
    quColnPriceColnPriceNo: TSmallintField;
    quColnPriceColnPriceName: TStringField;
    quColnPriceColnPriceNameShort: TStringField;
    quColnPriceFormula: TStringField;
    quColnPriceOrder_: TSmallintField;
    quColnPriceEnabled: TBooleanField;
    dsColnPrice: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectColnPr: TfmSelectColnPr;
  function SelectOneColnPrice(where:string):integer;

implementation

{$R *.dfm}

function SelectOneColnPrice(where:string):integer;
begin
 fmSelectColnPr:=TfmSelectColnPr.Create(Application);
 try
 with fmSelectColnPr do
  begin
   quColnPrice.Close;
   quColnPrice.MacroByName('where').AsString := where;
   quColnPrice.Open;
   Result:=-100;
   if (ShowModal=mrOk) and (DBLookupComboBox1.KeyValue <> null) then Result:= DBLookupComboBox1.KeyValue;
  end;
 finally
 fmSelectColnPr.quColnPrice.Close;
 fmSelectColnPr.Free;
 end;

end;

end.
