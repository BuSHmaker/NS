unit ExportNakl0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, StdCtrls, DBTables, RxQuery;

type
  TfmExportNakl = class(TForm)
    quNaklRSaltov: TRxQuery;
    GroupBox1: TGroupBox;
    quNaklRSaltovOKPO: TStringField;
    quNaklRSaltovDateNakl: TDateTimeField;
    quNaklRSaltovNom: TIntegerField;
    quNaklRSaltovAddress: TStringField;
    quNaklRSaltovBarCode: TStringField;
    quNaklRSaltovNameTovar: TStringField;
    quNaklRSaltovEdIzm: TStringField;
    quNaklRSaltovKolPerPak: TBCDField;
    quNaklRSaltovPriceOut: TBCDField;
    quNaklRSaltovKol: TBCDField;
    quNaklRSaltovAddressNo: TSmallintField;
    taSH: TTable;
    SaveDialog1: TSaveDialog;
    taSHOKPO: TStringField;
    taSHDATE: TDateField;
    taSHNTTN: TStringField;
    taSHTTID: TStringField;
    taSHTTNAME: TStringField;
    taSHIZDID: TStringField;
    taSHIZDNAME: TStringField;
    taSHEDIZM: TStringField;
    taSHKVOINPAK: TFloatField;
    taSHPRICE: TFloatField;
    taSHKVO: TFloatField;
    taSHSUMMA: TFloatField;
    taSHSUMMANDS: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmExportNakl: TfmExportNakl;
  procedure ExportSalovHleb(NaklS:string);
implementation

uses data;

{$R *.dfm}
procedure ExportSalovHleb(NaklS:string);
begin
 fmExportNakl:=TfmExportNakl.Create(Application);
 try
 with fmExportNakl do
  begin
   quNaklRSaltov.MacroByName('NaklS').AsString:=NaklS;
   quNaklRSaltov.ParamByName('FirmNo').AsInteger:=dmDataModule.FirmNo;
   quNaklRSaltov.Open;
   taSH.Exclusive:=True;
   taSH.Open;
   taSH.EmptyTable;
   while not quNaklRSaltov.Eof do
    begin
     taSH.Append;
     taSHOKPO.AsString:=quNaklRSaltovOKPO.AsString;
     taSHDATE.AsDateTime:=quNaklRSaltovDateNakl.AsDateTime;
     taSHNTTN.AsString:=quNaklRSaltovNom.AsString;
     taSHTTID.AsString:=quNaklRSaltovAddressNo.AsString;
     taSHTTNAME.AsString:=quNaklRSaltovAddress.AsString;
     taSHIZDID.AsString:=quNaklRSaltovBarCode.AsString;
     taSHIZDNAME.AsString:=quNaklRSaltovNameTovar.AsString;
     taSHEDIZM.AsString:=quNaklRSaltovEdIzm.AsString;
     taSHKVOINPAK.AsCurrency:=quNaklRSaltovKolPerPak.AsCurrency;
     taSHPRICE.AsCurrency:=quNaklRSaltovPriceOut.AsFloat/1.2;
     taSHKVO.AsCurrency:=quNaklRSaltovKol.AsCurrency;
     taSHSUMMA.AsCurrency:=quNaklRSaltovKol.AsCurrency*quNaklRSaltovPriceOut.AsFloat/1.2;
     taSHSUMMANDS.AsCurrency:=quNaklRSaltovKol.AsCurrency*quNaklRSaltovPriceOut.AsFloat/6;
     taSH.Post;
     quNaklRSaltov.Next;
    end;
   taSH.Close;
   SaveDialog1.DefaultExt:='dbf';

   SaveDialog1.FileName:=FormatDateTime('dd.mm.yyyy',Date())+'.dbf';
   if SaveDialog1.Execute then
    begin
     Windows.CopyFile(PChar(ExtractFilePath(ParamStr(0))+'SH.dbf'),PChar(SaveDialog1.FileName),False);
    end;
  end;
 finally
 fmExportNakl.taSH.Close;
 fmExportNakl.quNaklRSaltov.Close;
 fmExportNakl.Free;
 end;
end;

end.
