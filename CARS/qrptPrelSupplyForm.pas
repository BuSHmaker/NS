unit qrptPrelSupplyForm;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery, OrderHodkaForm;

type
  TqrptDocPrelSupply = class(TQuickRep)
    QRBand1: TQRBand;
    qrlCaption: TQRLabel;
    qrDetailBand: TQRBand;
    QRDBText1: TQRDBText;
    QRSubDetail1: TQRSubDetail;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel2: TQRLabel;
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
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRSysData1: TQRSysData;
    QRLabel10: TQRLabel;
    qrlKolCount: TQRLabel;
    rxqryContainer: TRxQuery;
    rxqryContainerCNT_ID: TAutoIncField;
    rxqryContainerCNT_NAME: TStringField;
    rxqryContainerCNT_DATE: TDateTimeField;
    dsContainer: TDataSource;
    rxqryContainerData: TRxQuery;
    rxqryContainerDataOrderNo: TIntegerField;
    rxqryContainerDataRegionName: TStringField;
    rxqryContainerDataName: TStringField;
    rxqryContainerDataAddress: TStringField;
    rxqryContainerDataDateOrder: TDateTimeField;
    rxqryContainerDataKol: TBCDField;
    rxqryContainerDataNote: TStringField;
    dsContainerDate: TDataSource;
    procedure qrDetailBandBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private

  public

  end;

var
  qrptDocPrelSupply: TqrptDocPrelSupply;

  procedure ShowQrptDocPrelSupply(SetOrderHodka: TSetOrderHodka);

implementation

{$R *.DFM}

uses Data0;

var
  NewSetOrderHodka: TSetOrderHodka;

procedure ShowQrptDocPrelSupply(SetOrderHodka: TSetOrderHodka);
var
  TmpStr: String;

begin
  NewSetOrderHodka:= SetOrderHodka;
  TmpStr:= '';
  if (SetOrderHodka.DateBegin > 0) OR (SetOrderHodka.DateEnd > 0) then
  begin
    TmpStr:= TmpStr + ' WHERE ';
    if SetOrderHodka.DateBegin > 0 then
      TmpStr:= TmpStr + ' (CNT_DATE>=:DateBegin) ';
    if SetOrderHodka.DateEnd > 0 then
      TmpStr:= TmpStr + ' AND (CNT_DATE<=:DateEnd) ';
  end;

  qrptDocPrelSupply:= TqrptDocPrelSupply.Create(Application);
  with qrptDocPrelSupply do
    try
      rxqryContainer.Close;
      rxqryContainer.MacroByName('w').AsString:= TmpStr;
      rxqryContainer.Prepare;
      if SetOrderHodka.DateBegin > 0 then
        rxqryContainer.ParamByName('DateBegin').AsDate:= SetOrderHodka.DateBegin;
      if SetOrderHodka.DateEnd > 0 then
        rxqryContainer.ParamByName('DateEnd').AsDate:= SetOrderHodka.DateEnd;
      rxqryContainerData.Open;
      rxqryContainer.Open;
      Preview;
    finally
      rxqryContainer.Close;
      rxqryContainerData.Close;
      Free;
    end;
end;

procedure TqrptDocPrelSupply.qrDetailBandBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  qrlKolCount.Caption:= IntToStr(dmDataModule.GetTotalKolFromContainerData(rxqryContainerCNT_ID.AsInteger));
end;


procedure TqrptDocPrelSupply.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
const
  str= 'Предварительные заказы';

begin
  qrlCaption.Caption:= str;
  if (NewSetOrderHodka.DateBegin > 0) then
    qrlCaption.Caption:= str + ' на ' + DatetoStr(NewSetOrderHodka.DateBegin);

  if (NewSetOrderHodka.DateBegin <> NewSetOrderHodka.DateEnd) AND (NewSetOrderHodka.DateBegin > 0) AND (NewSetOrderHodka.DateEnd > 0) then
    qrlCaption.Caption:= str + ' с ' + DatetoStr(NewSetOrderHodka.DateBegin) + ' по ' + DateToStr(NewSetOrderHodka.DateEnd);

end;

end.
