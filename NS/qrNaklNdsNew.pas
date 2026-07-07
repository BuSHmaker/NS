unit qrNaklNdsNew;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Dialogs, Db, DBTables;

type
  TqrNaklRNdsNew = class(TQuickRep)
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRBand1: TQRBand;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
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
    QRDBText2: TQRDBText;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel68: TQRLabel;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRBand2: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel96: TQRLabel;
    QRLabel97: TQRLabel;
    QRLabel98: TQRLabel;
    QRBand3: TQRBand;
    QRLabel99: TQRLabel;
    QRLabel100: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRLabel103: TQRLabel;
    QRLabel104: TQRLabel;
    QRLabel105: TQRLabel;
    QRLabel106: TQRLabel;
    QRLabel107: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel109: TQRLabel;
    QRLabel110: TQRLabel;
    QRLabel111: TQRLabel;
    QRLabel112: TQRLabel;
    QRLabel113: TQRLabel;
    QRLabel114: TQRLabel;
    QRLabel115: TQRLabel;
    QRLabel116: TQRLabel;
    QRLabel117: TQRLabel;
    QRLabel118: TQRLabel;
    QRLabel119: TQRLabel;
    QRLabel120: TQRLabel;
    QRLabel121: TQRLabel;
    QRLabel122: TQRLabel;
    QRLabel123: TQRLabel;
    QRLabel124: TQRLabel;
    QRLabel125: TQRLabel;
    QRLabel126: TQRLabel;
    QRLabel127: TQRLabel;
    QRLabel128: TQRLabel;
    QRLabel129: TQRLabel;
    QRLabel130: TQRLabel;
    QRLabel131: TQRLabel;
    QRLabel132: TQRLabel;
    QRLabel133: TQRLabel;
    QRLabel134: TQRLabel;
    QRLabel135: TQRLabel;
    QRLabel136: TQRLabel;
    QRLabel137: TQRLabel;
    QRLabel138: TQRLabel;
    QRLabel139: TQRLabel;
    QRLabel140: TQRLabel;
    QRLabel141: TQRLabel;
    QRLabel142: TQRLabel;
    QRLabel143: TQRLabel;
    QRLabel144: TQRLabel;
    QRLabel145: TQRLabel;
    QRLabel146: TQRLabel;
    QRLabel147: TQRLabel;
    QRLabel148: TQRLabel;
    QRLabel149: TQRLabel;
    QRLabel150: TQRLabel;
    QRLabel151: TQRLabel;
    QRLabel152: TQRLabel;
    QRLabel153: TQRLabel;
    QRLabel154: TQRLabel;
    QRLabel155: TQRLabel;
    QRLabel156: TQRLabel;
    QRLabel157: TQRLabel;
    QRLabel158: TQRLabel;
    QRLabel159: TQRLabel;
    QRLabel160: TQRLabel;
    QRLabel161: TQRLabel;
    QRLabel162: TQRLabel;
    QRLabel163: TQRLabel;
    QRLabel164: TQRLabel;
    QRLabel165: TQRLabel;
    QRLabel166: TQRLabel;
    QRLabel167: TQRLabel;
    QRLabel168: TQRLabel;
    QRLabel169: TQRLabel;
    QRLabel170: TQRLabel;
    QRLabel171: TQRLabel;
    QRLabel172: TQRLabel;
    QRLabel173: TQRLabel;
    QRLabel174: TQRLabel;
    QRLabel175: TQRLabel;
    QRLabel176: TQRLabel;
    QRLabel177: TQRLabel;
    QRLabel178: TQRLabel;
    QRLabel179: TQRLabel;
    QRLabel180: TQRLabel;
    QRLabel181: TQRLabel;
    QRLabel193: TQRLabel;
    QRLabel194: TQRLabel;
    QRLabel196: TQRLabel;
    QRLabel197: TQRLabel;
    QRLabel198: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape16: TQRShape;
    QRLabel7: TQRLabel;
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quWork: TQuery;
    quSelfPost: TQuery;
    quSelfPostNameLong: TStringField;
    quNaklR: TQuery;
    quNaklRNom: TIntegerField;
    quNaklRNameLong: TStringField;
    quNaklRBuh: TSmallintField;
    quNaklRSumma: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRSummaBreak: TBCDField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRCodeNDS: TStringField;
    quNaklRNoSvidNDS: TStringField;
    quNaklRAddress: TStringField;
    quNaklRPhone: TStringField;
    quSelfPostCodeNDS: TStringField;
    quSelfPostNoSvidNDS: TStringField;
    quSelfPostAddress: TStringField;
    quSelfPostPhone: TStringField;
    quNaklRTransport: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodKol: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    QRBand4: TQRBand;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel182: TQRLabel;
    QRLabel183: TQRLabel;
    QRLabel184: TQRLabel;
    QRLabel185: TQRLabel;
    QRLabel186: TQRLabel;
    QRLabel187: TQRLabel;
    QRLabel188: TQRLabel;
    QRLabel189: TQRLabel;
    QRLabel190: TQRLabel;
    QRLabel191: TQRLabel;
    QRLabel80: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel81: TQRLabel;
    QRShape3: TQRShape;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    QRLabel82: TQRLabel;
    quRashodTara: TQuery;
    quRashodTaras: TBCDField;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel93Print(sender: TObject; var Value: String);
    procedure QRLabel94Print(sender: TObject; var Value: String);
    procedure QRLabel104Print(sender: TObject; var Value: String);
    procedure QRLabel155Print(sender: TObject; var Value: String);
    procedure QRLabel159Print(sender: TObject; var Value: String);
    procedure QRLabel108Print(sender: TObject; var Value: String);
    procedure qrNaklRNdsNewBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel169Print(sender: TObject; var Value: String);
    procedure QRLabel179Print(sender: TObject; var Value: String);
    procedure QRLabel114Print(sender: TObject; var Value: String);
    procedure QRLabel118Print(sender: TObject; var Value: String);
    procedure QRLabel128Print(sender: TObject; var Value: String);
    procedure QRLabel149Print(sender: TObject; var Value: String);
    procedure QRLabel145Print(sender: TObject; var Value: String);
    procedure QRLabel175Print(sender: TObject; var Value: String);
    procedure QRLabel92Print(sender: TObject; var Value: String);
    procedure QRLabel80Print(sender: TObject; var Value: String);
    procedure QuickRepStartPage(Sender: TCustomQuickRep);
  private
    SumNds,SumNakl,SumTransport,SumTara,SumSkidka:double;
  public

  end;

var
  qrNaklRNdsNew: TqrNaklRNdsNew;
  procedure PrintNaklNdsNew(NaklNo:integer);
implementation

uses GetSpravka, IniFiles, data, Days0;

{$R *.DFM}
procedure PrintNaklNdsNew(NaklNo:integer);
begin
 Screen.Cursor:=crHourGlass;
 qrNaklRNdsNew:=TqrNaklRNdsNew.Create(Application);
 fmGetSpravka:=TfmGetSpravka.Create(Application);




 try
 with qrNaklRNdsNew do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('update NaklR set Closed=1 where NaklNo=:NaklNo and Closed=0');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;
   if data.InsertHistoryDoc then
     begin
       quWork.SQL.Clear;
       quWork.SQL.Add('insert into HistoryDoc '+
                      ' (TipDoc,DocNo,Spravka,UserNo, TipChange) '+
                      'values '+
                      ' (2,:NaklNo,''Печать налоговой накладной'',:UserNo,14)');
       quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
       quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
       quWork.ExecSQL;
    end;
  end;
 qrNaklRNdsNew.quNaklR.ParamByName('NaklNo').Asinteger:=NaklNo;
 qrNaklRNdsNew.quNaklR.Open;
 qrNaklRNdsNew.quRashod.ParamByName('NaklNo').Asinteger:=NaklNo;
 qrNaklRNdsNew.quRashod.Open;
 qrNaklRNdsNew.quRashodTara.ParamByName('NaklNo').Asinteger:=NaklNo;
 qrNaklRNdsNew.quRashodTara.Open;
 qrNaklRNdsNew.quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
 qrNaklRNdsNew.quSelfPost.Open;
 qrNaklRNdsNew.SumNakl:=0;
 qrNaklRNdsNew.quRashod.First;
 while not qrNaklRNdsNew.quRashod.Eof do
    begin
     qrNaklRNdsNew.SumNakl:=qrNaklRNdsNew.SumNakl+(qrNaklRNdsNew.quRashodKol.AsFloat*qrNaklRNdsNew.quRashodPriceOut.AsFloat);
     qrNaklRNdsNew.quRashod.Next;
    end;
 qrNaklRNdsNew.quPostContracts.Close;
 qrNaklRNdsNew.quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrNaklRNdsNew.quPostContracts.Open;
 fmGetSpravka.cbxDogovor.Items.Clear;
 while not qrNaklRNdsNew.quPostContracts.Eof do
   begin
    fmGetSpravka.cbxDogovor.Items.Add(Format('%s № %s от %s',
                              [qrNaklRNdsNew.quPostContractsNameContract.AsString,
                              qrNaklRNdsNew.quPostContractsNomContract.AsString,
                             qrNaklRNdsNew.quPostContractsDateContract.AsString]));
    qrNaklRNdsNew.quPostContracts.Next;
   end;
 if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.Text := fmGetSpravka.cbxDogovor.Items[0];
 fmGetSpravka.ShowModal;
 qrNaklRNdsNew.QRLabel64.Caption:=fmGetSpravka.cbxDogovor.Text;
 qrNaklRNdsNew.QRLabel66.Caption:=fmGetSpravka.cbForma.Text;
 Screen.Cursor:=crDefault;



 qrNaklRNdsNew.Preview;
 finally
 qrNaklRNdsNew.quNaklR.Close;
 qrNaklRNdsNew.quSelfPost.Close;
 qrNaklRNdsNew.quRashod.Close;
  qrNaklRNdsNew.quRashodTara.Close;
 qrNaklRNdsNew.quPostContracts.Close;
 qrNaklRNdsNew.Free;
 fmGetSpravka.Free;
 end;


end;

procedure TqrNaklRNdsNew.QRBand1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
var
 KodNds:string [12];
begin

 KodNds:=quNaklRCodeNds.AsString;
 if length(Trim(KodNds))=0 then
  while Length(KodNds)<12 do KodNds:=' '+KodNds
 else
  while Length(KodNds)<12 do KodNds:='0'+KodNds;
 if Length(quNaklRNameLong.AsString)>30 then QRLabel196.Font.Size:=9;
 if Length(quNaklRNameLong.AsString)>50 then QRLabel196.Font.Size:=8;
 if Length(quNaklRNameLong.AsString)>70 then QRLabel196.Font.Size:=7;
 if Length(quNaklRNameLong.AsString)>100 then QRLabel196.Font.Size:=6;
  if Length(quNaklRNameLong.AsString)>120 then QRLabel196.Font.Size:=5;
 QRLabel196.Caption:=quNaklRNameLong.AsString;
 if Length(quNaklRNameLong.AsString)<50 then
     begin
       QRLabel196.Caption:=quNaklRNameLong.AsString;
       QRLabel82.Caption :=' ';
     end
    else
     begin
      QRLabel196.Caption:= quNaklRNameLong.AsString;//Copy(quNaklRNameLong.AsString,1,50);
      QRLabel82.Caption :='';//Copy(quNaklRNameLong.AsString,51,100);
     end;
 //Код НДС
 QRLabel32.Caption:=KodNds[1];QRLabel33.Caption:=KodNds[2];QRLabel34.Caption:=KodNds[3];
 QRLabel35.Caption:=KodNds[4];QRLabel36.Caption:=KodNds[5];QRLabel37.Caption:=KodNds[6];
 QRLabel38.Caption:=KodNds[7];QRLabel39.Caption:=KodNds[8];QRLabel40.Caption:=KodNds[9];
 QRLabel41.Caption:=KodNds[10];QRLabel42.Caption:=KodNds[11];QRLabel43.Caption:=KodNds[12];
 //адрес
 QRLabel51.Caption:=quNaklRAddress.AsString;
 QRLabel55.Caption:=quNaklRPhone.AsString;
 QRLabel59.Caption:=quNaklRNoSvidNds.AsString;

 KodNds:=quSelfPostCodeNds.AsString;
 if length(Trim(KodNds))=0 then
  while Length(KodNds)<12 do KodNds:=' '+KodNds
 else
  while Length(KodNds)<12 do KodNds:='0'+KodNds;
 QRLabel15.Caption:=quSelfPostNameLong.AsString;
 //Код НДС
 QRLabel20.Caption:=KodNds[1];QRLabel21.Caption:=KodNds[2];QRLabel22.Caption:=KodNds[3];
 QRLabel23.Caption:=KodNds[4];QRLabel24.Caption:=KodNds[5];QRLabel25.Caption:=KodNds[6];
 QRLabel26.Caption:=KodNds[7];QRLabel27.Caption:=KodNds[8];QRLabel28.Caption:=KodNds[9];
 QRLabel29.Caption:=KodNds[10];QRLabel30.Caption:=KodNds[11];QRLabel31.Caption:=KodNds[12];
 //адрес
 QRLabel50.Caption:=quSelfPostAddress.AsString;
 QRLabel54.Caption:=quSelfPostPhone.AsString;
 QRLabel58.Caption:=quSelfPostNoSvidNds.AsString;
end;

procedure TqrNaklRNdsNew.QRLabel93Print(sender: TObject; var Value: String);
begin
 Value:=Format('%.6f',[quRashodPriceOut.AsFloat/1.2]);
 qrNaklRNdsNew.SumNds:=qrNaklRNdsNew.SumNds+(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat)*quRashodKol.AsFloat;
end;

procedure TqrNaklRNdsNew.QRLabel94Print(sender: TObject; var Value: String);
begin
 Value:=format('%.6f',[(round((quRashodPriceOut.AsFloat/1.2)*1000000)/1000000)*quRashodKol.AsFloat]);
end;

procedure TqrNaklRNdsNew.QRLabel104Print(sender: TObject; var Value: String);
begin
 Value:=format('%.3f',[qrNaklRNdsNew.SumNakl-qrNaklRNdsNew.SumNds]);
end;

procedure TqrNaklRNdsNew.QRLabel155Print(sender: TObject; var Value: String);
begin
 Value:=format('%.3f',[(qrNaklRNdsNew.SumNakl-qrNaklRNdsNew.SumNds)+qrNaklRNdsNew.SumTransport/1.2-
                       qrNaklRNdsNew.SumSkidka/1.2]);
end;

procedure TqrNaklRNdsNew.QRLabel159Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[qrNaklRNdsNew.SumNakl-qrNaklRNdsNew.SumNds+qrNaklRNdsNew.SumTransport/1.2-
                       qrNaklRNdsNew.SumSkidka/1.2]);
end;

procedure TqrNaklRNdsNew.QRLabel108Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[qrNaklRNdsNew.SumNakl-qrNaklRNdsNew.SumNDS]);
end;

procedure TqrNaklRNdsNew.qrNaklRNdsNewBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin


 quWork.SQL.Clear;
 quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.Open;
 QRLabel6.Caption:=quWork.FieldByName('FIO').AsString;
 quWork.Close;
// qrNaklRNdsNew.SumNakl:=quNaklRSumma.AsFloat;

// if quNaklRTipTara.AsInteger in [3,4] then
//  qrNaklRNdsNew.SumNakl:=qrNaklRNdsNew.SumNakl+quNaklRSummaTara.AsCurrency;
 qrNaklRNdsNew.SumTransport:=quNaklRTransport.AsFloat;
 qrNaklRNdsNew.SumSkidka:=0;
 qrNaklRNdsNew.SumNds:=0;
{ if quNaklRTipTara.AsInteger=1 then//Официальная
  qrNaklRNdsNew.SumTara:=quNaklRSummaTara.AsFloat
 else
  qrNaklRNdsNew.SumTara:=0;}
 qrNaklRNdsNew.SumTara := quRashodTaras.AsFloat;
 qrNaklRNdsNew.SumNakl:=qrNaklRNdsNew.SumNakl+qrNaklRNdsNew.SumTara- quRashodTaras.AsFloat;
end;

procedure TqrNaklRNdsNew.QRLabel169Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[(qrNaklRNdsNew.SumNds-
                        qrNaklRNdsNew.SumTransport/1.2+
                        qrNaklRNdsNew.SumSkidka/1.2)])
end;

procedure TqrNaklRNdsNew.QRLabel179Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[(qrNaklRNdsNew.SumNakl+qrNaklRNdsNew.SumTara)])
end;

procedure TqrNaklRNdsNew.QRLabel114Print(sender: TObject; var Value: String);
begin
 Value:=format('%.3f',[(qrNaklRNdsNew.SumTransport/1.2)])
end;

procedure TqrNaklRNdsNew.QRLabel118Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2',[(qrNaklRNdsNew.SumTransport/1.2)])
end;

procedure TqrNaklRNdsNew.QRLabel128Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[(qrNaklRNdsNew.SumTara)]);
end;

procedure TqrNaklRNdsNew.QRLabel149Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[(qrNaklRNdsNew.SumSkidka/1.2)])
end;

procedure TqrNaklRNdsNew.QRLabel145Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.3f',[(qrNaklRNdsNew.SumSkidka/1.2)])
end;

procedure TqrNaklRNdsNew.QRLabel175Print(sender: TObject;
  var Value: String);
begin
 Value:=format('%.2f',[(qrNaklRNdsNew.SumNakl+qrNaklRNdsNew.SumTransport+qrNaklRNdsNew.SumSkidka)])
end;

procedure TqrNaklRNdsNew.QRLabel92Print(sender: TObject;
  var Value: String);
begin
 if quRashod.Bof then Value:='I';
end;

procedure TqrNaklRNdsNew.QRLabel80Print(sender: TObject;
  var Value: String);
begin
 if qrNaklRNdsNew.PageNumber=1 then Value:='';
end;

procedure TqrNaklRNdsNew.QuickRepStartPage(Sender: TCustomQuickRep);
begin
 //ShowMessage(IntToStr(Ord(qrNaklRNdsNew.State)));
 if (qrNaklRNdsNew.PageNumber>1) then
  ShowMessage('Страница '+IntToStr(qrNaklRNdsNew.PageNumber));
end;

end.
