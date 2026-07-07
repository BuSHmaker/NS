unit Otchet10;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, IniFiles, frxClass, frxDBSet, DB, DBTables, StdCtrls;

type
  TfmOtchet10 = class(TForm)
    GroupBox1: TGroupBox;
    quNaklTTN: TQuery;
    frxDBdsNaklTTN: TfrxDBDataset;
    frxDBdsOurFirm: TfrxDBDataset;
    quOurFirm: TQuery;
    quOurFirmNameLong: TStringField;
    quOurFirmOKPO: TStringField;
    quOurFirmNameBank: TStringField;
    quOurFirmMFO: TStringField;
    quOurFirmRS: TStringField;
    quCountTovar: TQuery;
    quCarrier: TQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    frxDBdsCarrier: TfrxDBDataset;
    quOurFirmAddress: TStringField;
    quOurFirmLicenseNo: TStringField;
    quOurFirmLicenseDate: TDateTimeField;
    quCarrierAddress: TStringField;
    quCarrierLicenseNo: TStringField;
    quCarrierLicenseDate: TDateTimeField;
    quAddressOurFirm: TQuery;
    quAddressOurFirmAddress: TStringField;
    frxDBdsAddressOurFirm: TfrxDBDataset;
    frxDBdsCountTovar: TfrxDBDataset;
    quCountTovarCountTovar: TIntegerField;
    quNaklTTNNameLong: TStringField;
    quNaklTTNOKPO: TStringField;
    quNaklTTNNameBank: TStringField;
    quNaklTTNUrAddress: TStringField;
    quNaklTTNMFO: TStringField;
    quNaklTTNRS: TStringField;
    quNaklTTNAddress: TStringField;
    quNaklTTNLicenseNo: TStringField;
    quNaklTTNLicenseDate: TDateTimeField;
    quNaklTTNDateNakl: TDateTimeField;
    quNaklTTNNomTT: TStringField;
    frxReport1: TfrxReport;
    quWork: TQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOtchet10: TfmOtchet10;
procedure ControlList(NaklNo : integer);
implementation

uses data;

{$R *.dfm}
procedure ControlList(NaklNo : integer);
var
   Ini:TIniFile;
   AddressNo : integer;
begin
  Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   AddressNo := INI.ReadInteger('Options','AddressNo',1);
  Ini.Free;

  fmOtchet10 := TfmOtchet10.Create(Application);
  try
    with fmOtchet10 do
    begin
      quNaklTTN.Close;
      quNaklTTN.ParamByName('NaklNo').AsInteger := NaklNo;
      quNaklTTN.Open;
      quOurFirm.Close;
      quOurFirm.ParamByName('PostNo').AsInteger := dmDataModule.FirmNo;
      quOurFirm.Open;
      quCountTovar.Close;
      quCountTovar.ParamByName('NaklNo').AsInteger := NaklNo;
      quCountTovar.Open;
      quCarrier.Close;
      quCarrier.ParamByName('PostNo').AsInteger := data.GetCarrierNo();
      quCarrier.Open;
      quAddressOurFirm.Close;
      quAddressOurFirm.ParamByName('PostNo').AsInteger := dmDataModule.FirmNo;
      quAddressOurFirm.ParamByName('AddressNo').AsInteger := AddressNo;
      quAddressOurFirm.Open;
      frxReport1.LoadFromFile(PathFR3+'ControlList0.fr3');
      frxReport1.ShowReport;
    end;
  finally
    fmOtchet10.quNaklTTN.Close;
    fmOtchet10.quOurFirm.Close;
    fmOtchet10.quCountTovar.Close;
    fmOtchet10.quCarrier.Close;
    fmOtchet10.quAddressOurFirm.Close;
    fmOtchet10.Free;
  end;

end;
end.
