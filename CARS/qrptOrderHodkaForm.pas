unit qrptOrderHodkaForm;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TfmqrptOrderHodka = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    qrDetailBand: TQRBand;
    QRSysData1: TQRSysData;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRShape2: TQRShape;
    QRLabel4: TQRLabel;
    QRShape3: TQRShape;
    QRLabel5: TQRLabel;
    QRShape4: TQRShape;
    QRLabel6: TQRLabel;
    QRShape5: TQRShape;
    QRLabel7: TQRLabel;
    QRShape6: TQRShape;
    QRLabel8: TQRLabel;
    QRShape7: TQRShape;
    QRLabel9: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    qrlDate: TQRLabel;
    procedure qrDetailBandBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
     FDateBegin: TDateTime;
     FDateEnd:   TDateTime;
  public
    property DateBegin: TDateTime Read FDateBegin Write FDateBegin;
    property DateEnd  : TDateTime Read FDateEnd Write FDateEnd;
  end;

var
  fmqrptOrderHodka: TfmqrptOrderHodka;


implementation

{$R *.DFM}

uses Data0;

procedure TfmqrptOrderHodka.qrDetailBandBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  //qrlKolCount.Caption:= IntToStr(dmDataModule.GetTotalKolFromContainerData(dmDataModule.qryContainerCNT_ID.AsInteger));
end;

procedure TfmqrptOrderHodka.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin

  qrlDate.Caption:= '';

  if (DateBegin > 0) AND (DateEnd > 0) then
    qrlDate.Caption:= ' я ' + DateToStr(DateBegin) + ' он ' + DateToStr(DateEnd);

  if DateBegin > 0 then
    qrlDate.Caption:= ' мю ' + DateToStr(DateBegin);

  if (DateBegin = 0) AND (DateEnd = 0) then
    qrlDate.Caption:= 'бяе';

end;

end.
