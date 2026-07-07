unit qrPereocenka_0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrPereocenka0 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRSysData1: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    quReadNameColnPrice: TQuery;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private

  public

  end;

var
  qrPereocenka0: TqrPereocenka0;

implementation

uses Pereocenka0, IniFiles, data;

{$R *.DFM}

procedure TqrPereocenka0.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 with fmPereocenka do
  begin
   PrintBand:=
      ((quOstatokPrice0Old.AsFloat<>quOstatokPrice0New.AsFloat)   or
       (quOstatokPrice1Old.AsFloat<>quOstatokPrice1New.AsFloat) or
       (quOstatokPrice2Old.AsFloat<>quOstatokPrice2New.AsFloat) or
       (quOstatokSurPrice0Old.AsFloat<>quOstatokSurPrice0New.AsFloat) 
       );
  end;
end;

procedure TqrPereocenka0.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
{var
 Ini:TIniFile;}
begin
{ Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');}
 QRLabel4.Caption := dmDataModule.ReadNameColnPrice(0); //Ini.ReadString('Options','Price0','');
 QRLabel10.Caption:= dmDataModule.ReadNameColnPrice(1); //Ini.ReadString('Options','Price1','');
 QRLabel11.Caption:= dmDataModule.ReadNameColnPrice(2); //Ini.ReadString('Options','Price2','');
{ Ini.Free;}
end;

end.
