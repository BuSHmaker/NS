unit qrTaraPostSaldo0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TqrTaraPostSaldo = class(TQuickRep)
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    spTaraPostSaldo: TStoredProc;
    spTaraPostSaldoNameTara: TStringField;
    spTaraPostSaldoKolRas: TBCDField;
    spTaraPostSaldoTipTara: TSmallintField;
    spTaraPostSaldoNameTipTara: TStringField;
    spTaraPostSaldoKolPrih: TBCDField;
    procedure QRLabel4Print(sender: TObject; var Value: String);
    procedure spTaraPostSaldoCalcFields(DataSet: TDataSet);
  private

  public

  end;

var
  qrTaraPostSaldo: TqrTaraPostSaldo;
  procedure TaraPostSaldo;
implementation

uses GetDate0, post, data;

{$R *.DFM}
procedure TaraPostSaldo;
var
 Period:TPeriodDate;
 RetPost:TRetPost;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

 Screen.Cursor:=crHourGlass;
 qrTaraPostSaldo:=TqrTaraPostSaldo.Create(Application);
 try
 with qrTaraPostSaldo do
  begin
   QRLabel6.Caption:='Отчет по таре '+RetPost.NamePost+'   '+DateToStr(Period[1])+'-'+DateToStr(Period[2]);
   spTaraPostSaldo.ParamByName('@DateBegin').AsDate:=Period[1];
   spTaraPostSaldo.ParamByName('@DateEnd').AsDate:=Period[2];
   spTaraPostSaldo.ParamByName('@PostNo').AsInteger:=RetPost.PostNo;
   spTaraPostSaldo.Open;
  end;
 Screen.Cursor:=crDefault;
 qrTaraPostSaldo.Preview;
 finally
 Screen.Cursor:=crDefault;
 qrTaraPostSaldo.spTaraPostSaldo.Close;
 qrTaraPostSaldo.Free;
 end;
end;

procedure TqrTaraPostSaldo.QRLabel4Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2n',[spTaraPostSaldoKolRas.AsFloat-spTaraPostSaldoKolPrih.AsFloat]);
end;

procedure TqrTaraPostSaldo.spTaraPostSaldoCalcFields(DataSet: TDataSet);
begin
 case spTaraPostSaldoTipTara.AsInteger of
  1:spTaraPostSaldoNameTipTara.AsString:='Официальная';
  2:spTaraPostSaldoNameTipTara.AsString:='Неофициальная';
 end;
end;

end.
