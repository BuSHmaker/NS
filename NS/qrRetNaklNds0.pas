unit qrRetNaklNds0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Printers, Db, DBTables,
  QRExport;

type
  TqrRetNaklNds = class(TQuickRep)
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
    quNaklP: TQuery;
    quNaklPAddress: TStringField;
    quNaklPPhone: TStringField;
    quNaklPCodeNDS: TStringField;
    quNaklPNoSvidNDS: TStringField;
    quNaklPNameLong: TStringField;
    quSelfPost: TQuery;
    quSelfPostAddress: TStringField;
    quSelfPostPhone: TStringField;
    quSelfPostCodeNDS: TStringField;
    quSelfPostNoSvidNDS: TStringField;
    quSelfPostNameLong: TStringField;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    quNaklPNom: TIntegerField;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    QRLabel67: TQRLabel;
    QRHTMLFilter1: TQRHTMLFilter;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRCompositeReport1AddReports(Sender: TObject);
  private

  public

  end;

var
  qrRetNaklNds: TqrRetNaklNds;
  procedure PrintRetNaklNDS(NaklNo:Integer);
implementation

uses data, qrRetNaklNds1, GetSpravka;

{$R *.DFM}
procedure PrintRetNaklNDS(NaklNo:Integer);
var
 EditTmp,EditTmpNom:TEdit;
 TmpLabel:TLabel;
begin
 qrRetNaklNds:=TqrRetNaklNds.Create(Application);
 qrRetNaklNds_1:=TqrRetNaklNds_1.Create(Application);
 fmGetSpravka:=TfmGetSpravka.Create(Application);
 try
 TmpLabel:=TLabel.Create(fmGetSpravka);
 TmpLabel.Parent:=fmGetSpravka;
 TmpLabel.Top:=0;
 TmpLabel.Left:=fmGetSpravka.cbxDogovor.Left;
 TmpLabel.Caption:='№';


 EditTmpNom:=TEdit.Create(fmGetSpravka);
 EditTmpNom.Parent:=fmGetSpravka;
 EditTmpNom.Top:=16;
 EditTmpNom.Left:=fmGetSpravka.cbxDogovor.Left;
 EditTmpNom.Width:=72;
 EditTmpNom.AutoSelect:=False;

 EditTmp:=TEdit.Create(fmGetSpravka);
 EditTmp.Parent:=fmGetSpravka;
 EditTmp.Top:=16;
 EditTmp.Left:=fmGetSpravka.cbxDogovor.Left+EditTmpNom.Width+20;
 EditTmp.Width:=fmGetSpravka.cbxDogovor.Width-EditTmpNom.Width-20;
 EditTmp.AutoSelect:=False;

 TmpLabel:=TLabel.Create(fmGetSpravka);
 TmpLabel.Parent:=fmGetSpravka;
 TmpLabel.Top:=0;
 TmpLabel.Left:=EditTmp.Left;
 TmpLabel.Caption:='Справка';
 fmGetSpravka.ActiveControl:=EditTmpNom;

 fmGetSpravka.Label2.Top:=fmGetSpravka.Label2.Top+20;
 fmGetSpravka.cbxDogovor.Top:=fmGetSpravka.cbxDogovor.Top+20;

 fmGetSpravka.Label3.Top:=fmGetSpravka.Label3.Top+20;
 fmGetSpravka.cbForma.Top:=fmGetSpravka.cbForma.Top+20;

 fmGetSpravka.Bevel1.Top:=fmGetSpravka.Bevel1.Top+2;
 fmGetSpravka.bbOk.Top:=fmGetSpravka.bbOk.Top+2;

 qrRetNaklNds.quNaklP.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrRetNaklNds.quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
 qrRetNaklNds_1.quPrihod.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrRetNaklNds.quNaklP.Open;
 qrRetNaklNds.quSelfPost.Open;
 qrRetNaklNds_1.quPrihod.Open;

 EditTmpNom.Text:=qrRetNaklNds.quNaklPNom.AsString;
 //EditTmp.Text:='від № за договором від '+qrRetNaklNds.quNaklPDateDogovor.AsString+' №'+qrRetNaklNds.quNaklPDogovorNo.AsString;

 with qrRetNaklNds do
  begin
     quPostContracts.Close;
     quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
     quPostContracts.Open;
     fmGetSpravka.cbxDogovor.Items.Clear;
     while not quPostContracts.Eof do
       begin

// fmGetSpravka.edDogovor.Text:=format('Договор купли-продажи № %s от %s',
//                        [qrRetNaklNds.quNaklPDogovorNo.AsString,qrRetNaklNds.quNaklPDateDogovor.AsString]);

          fmGetSpravka.cbxDogovor.Items.Add(Format('%s № %s от %s',
                              [quPostContractsNameContract.AsString,
                               quPostContractsNomContract.AsString,
                               quPostContractsDateContract.AsString]));
          quPostContracts.Next;
       end;
    if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.Text := fmGetSpravka.cbxDogovor.Items[0];
  end;

 fmGetSpravka.ShowModal;
 qrRetNaklNds.QRLabel67.Caption:=EditTmpNom.Text;
 qrRetNaklNds.QRLabel65.Caption:=fmGetSpravka.cbxDogovor.Text;
 qrRetNaklNds.QRLabel66.Caption:=fmGetSpravka.cbForma.Text;
 qrRetNaklNds.QRLabel18.Caption:=EditTmp.Text;
 qrRetNaklNds.Preview;
 qrRetNaklNds_1.Preview;
 finally
 qrRetNaklNds_1.quPrihod.Close;
 qrRetNaklNds.quNaklP.Close;
 qrRetNaklNds.quPostContracts.Close;
 qrRetNaklNds.quSelfPost.Close;
 qrRetNaklNds_1.Free;
 qrRetNaklNds.Free;
 fmGetSpravka.Free;
 end;
end;
procedure TqrRetNaklNds.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
 KodNds:string [12];
begin
 KodNds:=quNaklPCodeNds.AsString;
 if length(Trim(KodNds))=0 then
  while Length(KodNds)<12 do KodNds:=' '+KodNds
 else
  while Length(KodNds)<12 do KodNds:='0'+KodNds;
 QRLabel6.Caption:=quNaklPNameLong.AsString;
 //Код НДС
 QRLabel32.Caption:=KodNds[1];QRLabel33.Caption:=KodNds[2];QRLabel34.Caption:=KodNds[3];
 QRLabel35.Caption:=KodNds[4];QRLabel36.Caption:=KodNds[5];QRLabel37.Caption:=KodNds[6];
 QRLabel38.Caption:=KodNds[7];QRLabel39.Caption:=KodNds[8];QRLabel40.Caption:=KodNds[9];
 QRLabel41.Caption:=KodNds[10];QRLabel42.Caption:=KodNds[11];QRLabel43.Caption:=KodNds[12];
 //адрес
 QRLabel11.Caption:=quNaklPAddress.AsString;
 QRLabel12.Caption:=quNaklPPhone.AsString;
 QRLabel13.Caption:=quNaklPNoSvidNds.AsString;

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

procedure TqrRetNaklNds.QRCompositeReport1AddReports(Sender: TObject);
begin
 QRCompositeReport1.Reports.Add(qrRetNaklNds);
 QRCompositeReport1.Reports.Add(qrRetNaklNds_1);
end;

end.
