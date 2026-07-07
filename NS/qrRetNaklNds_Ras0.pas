unit qrRetNaklNds_Ras0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Printers, Db, DBTables,
  QRExport;

type
  TqrRetNaklNds_Ras = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRCompositeReport1: TQRCompositeReport;
    quNaklR: TQuery;
    quNaklRAddress: TStringField;
    quNaklRPhone: TStringField;
    quNaklRCodeNDS: TStringField;
    quNaklRNoSvidNDS: TStringField;
    quNaklRNameLong: TStringField;
    quSelfPost: TQuery;
    quSelfPostAddress: TStringField;
    quSelfPostPhone: TStringField;
    quSelfPostCodeNDS: TStringField;
    quSelfPostNoSvidNDS: TStringField;
    quSelfPostNameLong: TStringField;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    QRLabel67: TQRLabel;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    QRTextFilter1: TQRTextFilter;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRCompositeReport1AddReports(Sender: TObject);
  private

  public

  end;

var
  qrRetNaklNds_Ras: TqrRetNaklNds_Ras;
  procedure PrintRetNaklNDSRas(NaklNo:Integer);
implementation

uses data, qrRetNaklNds_Ras1, GetSpravka, IniFiles;

{$R *.DFM}
procedure PrintRetNaklNDSRas(NaklNo:Integer);
var s : string;
n: integer;
begin
 qrRetNaklNds_Ras:=TqrRetNaklNds_Ras.Create(Application);
 qrRetNaklNds_Ras_1:=TqrRetNaklNds_Ras_1.Create(Application);
 fmGetSpravka:=TfmGetSpravka.Create(Application);
 try
 qrRetNaklNds_Ras.quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrRetNaklNds_Ras.quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
 qrRetNaklNds_Ras_1.quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrRetNaklNds_Ras.quNaklR.Open;
 qrRetNaklNds_Ras.quSelfPost.Open;
 qrRetNaklNds_Ras_1.quRashod.Open;

 qrRetNaklNds_Ras.quPostContracts.Close;
 qrRetNaklNds_Ras.quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrRetNaklNds_Ras.quPostContracts.Open;
 fmGetSpravka.cbxDogovor.Items.Clear;
 while not qrRetNaklNds_Ras.quPostContracts.Eof do
   begin
    fmGetSpravka.cbxDogovor.Items.Add(format('вiд %s № %s за договором від %s № %s',
                        [qrRetNaklNds_Ras.quNaklRDateNakl.AsString,
                         qrRetNaklNds_Ras.quNaklRNom.AsString,
                         qrRetNaklNds_Ras.quPostContractsDateContract.AsString,
                         qrRetNaklNds_Ras.quPostContractsNomContract.AsString]));
    qrRetNaklNds_Ras.quPostContracts.Next;
   end;
 if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.Text := fmGetSpravka.cbxDogovor.Items[0];

 fmGetSpravka.ShowModal;
 s:= fmGetSpravka.cbxDogovor.Text;
 qrRetNaklNds_Ras.QRLabel18.Caption:=s;
 n:= Pos('за договором від',s) + 16;
 s:= Copy(s , n ,Length(s)-n );
 qrRetNaklNds_Ras.QRLabel65.Caption:=format('договор від %s ',[s]);
 qrRetNaklNds_Ras.QRLabel66.Caption:=fmGetSpravka.cbForma.Text;
 qrRetNaklNds_Ras.Preview;
 qrRetNaklNds_Ras_1.Preview;
 finally
 qrRetNaklNds_Ras_1.quRashod.Close;
 qrRetNaklNds_Ras.quNaklR.Close;
 qrRetNaklNds_Ras.quSelfPost.Close;
 qrRetNaklNds_Ras.quPostContracts.Close;
 qrRetNaklNds_Ras_1.Free;
 qrRetNaklNds_Ras.Free;
 fmGetSpravka.Free;
 end;
end;

procedure TqrRetNaklNds_Ras.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
 KodNds:string [12];
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 QRLabel67.Caption:=Ini.ReadString('Options','FIONaklNDSRet','');
 Ini.Free;
 KodNds:=quNaklRCodeNds.AsString;
 if length(Trim(KodNds))=0 then
  while Length(KodNds)<12 do KodNds:=' '+KodNds
 else
  while Length(KodNds)<12 do KodNds:='0'+KodNds;
 QRLabel6.Caption:=quNaklRNameLong.AsString;
 //Код НДС
 QRLabel32.Caption:=KodNds[1];QRLabel33.Caption:=KodNds[2];QRLabel34.Caption:=KodNds[3];
 QRLabel35.Caption:=KodNds[4];QRLabel36.Caption:=KodNds[5];QRLabel37.Caption:=KodNds[6];
 QRLabel38.Caption:=KodNds[7];QRLabel39.Caption:=KodNds[8];QRLabel40.Caption:=KodNds[9];
 QRLabel41.Caption:=KodNds[10];QRLabel42.Caption:=KodNds[11];QRLabel43.Caption:=KodNds[12];
 //адрес
 QRLabel11.Caption:=quNaklRAddress.AsString;
 QRLabel12.Caption:=quNaklRPhone.AsString;
 QRLabel13.Caption:=quNaklRNoSvidNds.AsString;

 KodNds:=quSelfPostCodeNds.AsString;
 if length(Trim(KodNds))=0 then
  while Length(KodNds)<12 do KodNds:=' '+KodNds
 else
  while Length(KodNds)<12 do KodNds:='0'+KodNds;
 QRLabel3.Caption:=quSelfPostNameLong.AsString;
 //Код НДС
 QRLabel20.Caption:=KodNds[1];QRLabel21.Caption:=KodNds[2];QRLabel22.Caption:=KodNds[3];
 QRLabel23.Caption:=KodNds[4];QRLabel24.Caption:=KodNds[5];QRLabel25.Caption:=KodNds[6];
 QRLabel26.Caption:=KodNds[7];QRLabel27.Caption:=KodNds[8];QRLabel28.Caption:=KodNds[9];
 QRLabel29.Caption:=KodNds[10];QRLabel30.Caption:=KodNds[11];QRLabel31.Caption:=KodNds[12];
 //адрес
 QRLabel7.Caption:=quSelfPostAddress.AsString;
 QRLabel8.Caption:=quSelfPostPhone.AsString;
 QRLabel9.Caption:=quSelfPostNoSvidNds.AsString;
end;

procedure TqrRetNaklNds_Ras.QRCompositeReport1AddReports(Sender: TObject);
begin
 QRCompositeReport1.Reports.Add(qrRetNaklNds_Ras);
 QRCompositeReport1.Reports.Add(qrRetNaklNds_Ras_1);
end;

end.
