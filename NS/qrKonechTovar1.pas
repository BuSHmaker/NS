unit qrKonechTovar1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrKonechTovar2 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    quSaleCash: TQuery;
    quSaleCashVidName: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel1: TQRLabel;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel2: TQRLabel;
    quSaleCashSumma: TBCDField;
  private

  public

  end;

var
  qrKonechTovar2: TqrKonechTovar2;
  procedure KonechTovar2;
implementation

uses GetDate0;

{$R *.DFM}
procedure KonechTovar2;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;
 Screen.Cursor:=crHourGlass;

 qrKonechTovar2:=TqrKonechTovar2.Create(Application);
 try
 qrKonechTovar2.QRLabel1.Caption:='Продано конечному потребителю за '+DateToStr(Period[1])+'-'+DateToStr(Period[2]);
 qrKonechTovar2.quSaleCash.ParamByName('DateBegin').AsDate:=Period[1];
 qrKonechTovar2.quSaleCash.ParamByName('DateEnd').AsDate:=Period[2]+1;
 qrKonechTovar2.quSaleCash.Open;
 Screen.Cursor:=crDefault;;
 qrKonechTovar2.Preview;
 finally
 qrKonechTovar2.quSaleCash.Close;
 qrKonechTovar2.Free;
 Screen.Cursor:=crDefault;
 end;
end;

end.
