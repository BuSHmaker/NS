unit qrKonechTovar0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrKonechTovar = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    quRashod: TQuery;
    quRashodVidName: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel1: TQRLabel;
  private

  public

  end;

var
  qrKonechTovar: TqrKonechTovar;
  procedure KonechTovar;
implementation

uses GetDate0;

{$R *.DFM}
procedure KonechTovar;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;
 Screen.Cursor:=crHourGlass;

 qrKonechTovar:=TqrKonechTovar.Create(Application);
 try
 qrKonechTovar.QRLabel1.Caption:='Продано конечному потребителю за '+DateToStr(Period[1])+'-'+DateToStr(Period[2]);
 qrKonechTovar.quRashod.ParamByName('DateBegin').AsDate:=Period[1];
 qrKonechTovar.quRashod.ParamByName('DateEnd').AsDate:=Period[2];
 qrKonechTovar.quRashod.Open;
 Screen.Cursor:=crDefault;;
 qrKonechTovar.Preview;
 finally
 qrKonechTovar.quRashod.Close;
 qrKonechTovar.Free;
 Screen.Cursor:=crDefault;;
 end;
end;

end.
