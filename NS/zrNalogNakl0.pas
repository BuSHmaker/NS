unit zrNalogNakl0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ZReport, ZRCtrls, Db, DBTables;

type
  TfmzrNalogNakl = class(TForm)
    ZReport1: TZReport;
    ZReport1PageHeader: TZRBand;
    ZReport1Detail: TZRBand;
    ZRSystemLabel1: TZRSystemLabel;
    ZRLabel1: TZRLabel;
    ZReport1Header: TZRBand;
    ZRFrameLine3: TZRFrameLine;
    ZRFrameLine2: TZRFrameLine;
    ZRLabel2: TZRLabel;
    ZRLabel3: TZRLabel;
    ZRLabel4: TZRLabel;
    ZRLabel5: TZRLabel;
    ZRLabel6: TZRLabel;
    ZRLabel7: TZRLabel;
    ZRLabel8: TZRLabel;
    ZRLabel9: TZRLabel;
    ZRLabel10: TZRLabel;
    ZRLabel13: TZRLabel;
    ZRLabel14: TZRLabel;
    ZRLabel15: TZRLabel;
    ZRLabel16: TZRLabel;
    ZRLabel17: TZRLabel;
    ZRLabel18: TZRLabel;
    ZRLabel19: TZRLabel;
    ZRLabel11: TZRLabel;
    ZRLabel20: TZRLabel;
    ZRLabel21: TZRLabel;
    ZRLabel22: TZRLabel;
    ZRLabel23: TZRLabel;
    ZRLabel24: TZRLabel;
    ZRLabel25: TZRLabel;
    ZRLabel26: TZRLabel;
    ZRLabel12: TZRLabel;
    ZRLabel27: TZRLabel;
    ZRLabel28: TZRLabel;
    ZRLabel29: TZRLabel;
    ZRLabel30: TZRLabel;
    ZRLabel31: TZRLabel;
    ZRLabel32: TZRLabel;
    ZRLabel33: TZRLabel;
    ZRLabel34: TZRLabel;
    ZRLabel35: TZRLabel;
    ZRLabel36: TZRLabel;
    ZRLabel37: TZRLabel;
    ZRLabel38: TZRLabel;
    ZRLabel39: TZRLabel;
    ZRLabel40: TZRLabel;
    ZRLabel41: TZRLabel;
    ZRLabel42: TZRLabel;
    ZRLabel43: TZRLabel;
    ZRLabel44: TZRLabel;
    ZRLabel45: TZRLabel;
    ZRLabel46: TZRLabel;
    ZRLabel47: TZRLabel;
    ZRLabel48: TZRLabel;
    ZRLabel49: TZRLabel;
    ZReport1ColumnHeader: TZRBand;
    ZRLabel50: TZRLabel;
    ZRLabel51: TZRLabel;
    ZRLabel52: TZRLabel;
    ZRLabel53: TZRLabel;
    ZRLabel54: TZRLabel;
    ZRLabel55: TZRLabel;
    ZRLabel56: TZRLabel;
    ZRLabel57: TZRLabel;
    ZRLabel58: TZRLabel;
    ZRLabel59: TZRLabel;
    ZRLabel60: TZRLabel;
    ZRLabel61: TZRLabel;
    ZRLabel62: TZRLabel;
    ZRLabel63: TZRLabel;
    ZRLabel64: TZRLabel;
    ZRLabel65: TZRLabel;
    ZRLabel66: TZRLabel;
    ZRLabel67: TZRLabel;
    ZRLabel68: TZRLabel;
    ZRLabel69: TZRLabel;
    ZRLabel70: TZRLabel;
    ZRLabel71: TZRLabel;
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodPriceOut: TBCDField;
    quRashodKol: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    zrvNameTovar: TZRField;
    zrvEdIzm: TZRField;
    zrvPriceOut: TZRField;
    zrvKol: TZRField;
    zrvPriceWithOutNDS: TZRField;
    quNaklR: TQuery;
    quNaklRNom: TIntegerField;
    quNaklRNameLong: TStringField;
    quNaklRBuh: TSmallintField;
    quNaklRDogovorNo: TStringField;
    quNaklRSumma: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRSummaBreak: TBCDField;
    quNaklRDateDogovor: TDateTimeField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRCodeNDS: TStringField;
    quNaklRNoSvidNDS: TStringField;
    quNaklRAddress: TStringField;
    quNaklRPhone: TStringField;
    quNaklRTransport: TBCDField;
    quNaklRDogovorName: TStringField;
    zrvNom: TZRField;
    zrvNameLong: TZRField;
    zrvDateNakl: TZRField;
    zrvCodeNDS: TZRField;
    zrvNoSvidNDS: TZRField;
    zrvAddress: TZRField;
    zrvPhone: TZRField;
    quSelfPost: TQuery;
    quSelfPostNameLong: TStringField;
    quSelfPostCodeNDS: TStringField;
    quSelfPostNoSvidNDS: TStringField;
    quSelfPostAddress: TStringField;
    quSelfPostPhone: TStringField;
    zrvSelfNameLong: TZRField;
    zrvSelfCodeNDS: TZRField;
    zrvSelfNoSvidNDS: TZRField;
    zrvSelfAddress: TZRField;
    zrvSelfPhone: TZRField;
    zrvSumma7: TZRExpression;
    zrvSummaNDS: TZRExpression;
    zrvSummaNakl: TZRExpression;
    zrvSummaV_11: TZRExpression;
    zrvSummaVII_7: TZRExpression;
    zrvSummaTara: TZRExpression;
    quWork: TQuery;
    ZReport1Footer: TZRBand;
    ZRLabel156: TZRLabel;
    ZRLabel157: TZRLabel;
    ZRLabel158: TZRLabel;
    ZRLabel159: TZRLabel;
    ZRLabel160: TZRLabel;
    ZRLabel161: TZRLabel;
    ZRLabel162: TZRLabel;
    ZRLabel163: TZRLabel;
    ZRLabel164: TZRLabel;
    ZRLabel165: TZRLabel;
    ZRLabel166: TZRLabel;
    ZRLabel167: TZRLabel;
    ZRLabel168: TZRLabel;
    ZRLabel169: TZRLabel;
    ZRLabel170: TZRLabel;
    ZRLabel171: TZRLabel;
    ZRLabel172: TZRLabel;
    ZRLabel173: TZRLabel;
    ZRLabel174: TZRLabel;
    ZRLabel175: TZRLabel;
    ZRLabel176: TZRLabel;
    ZRLabel177: TZRLabel;
    ZRLabel178: TZRLabel;
    ZRLabel179: TZRLabel;
    ZRLabel180: TZRLabel;
    ZRLabel181: TZRLabel;
    ZRLabel182: TZRLabel;
    ZRLabel183: TZRLabel;
    ZRLabel184: TZRLabel;
    ZRLabel185: TZRLabel;
    ZRLabel186: TZRLabel;
    ZRLabel187: TZRLabel;
    ZRLabel188: TZRLabel;
    ZRLabel189: TZRLabel;
    ZRLabel190: TZRLabel;
    ZRLabel191: TZRLabel;
    ZRLabel192: TZRLabel;
    ZRLabel193: TZRLabel;
    ZRLabel194: TZRLabel;
    ZRLabel195: TZRLabel;
    ZRLabel196: TZRLabel;
    ZRLabel197: TZRLabel;
    ZRLabel198: TZRLabel;
    ZRLabel199: TZRLabel;
    ZRLabel200: TZRLabel;
    ZRLabel201: TZRLabel;
    ZRLabel202: TZRLabel;
    ZRLabel203: TZRLabel;
    ZRLabel204: TZRLabel;
    ZRLabel205: TZRLabel;
    ZRLabel206: TZRLabel;
    ZRLabel207: TZRLabel;
    ZRLabel208: TZRLabel;
    ZRLabel209: TZRLabel;
    ZRLabel210: TZRLabel;
    ZRLabel211: TZRLabel;
    ZRLabel212: TZRLabel;
    ZRLabel213: TZRLabel;
    ZRLabel214: TZRLabel;
    ZRLabel215: TZRLabel;
    ZRLabel216: TZRLabel;
    ZRLabel217: TZRLabel;
    ZRLabel218: TZRLabel;
    ZRLabel219: TZRLabel;
    ZRLabel220: TZRLabel;
    ZRLabel221: TZRLabel;
    ZRLabel222: TZRLabel;
    ZRLabel223: TZRLabel;
    ZRLabel224: TZRLabel;
    ZRLabel225: TZRLabel;
    ZRLabel226: TZRLabel;
    ZRLabel227: TZRLabel;
    ZRLabel228: TZRLabel;
    ZRLabel229: TZRLabel;
    ZRLabel230: TZRLabel;
    ZRLabel231: TZRLabel;
    ZRLabel232: TZRLabel;
    ZRLabel233: TZRLabel;
    ZRLabel234: TZRLabel;
    ZRLabel235: TZRLabel;
    ZRLabel236: TZRLabel;
    ZRLabel237: TZRLabel;
    ZRLabel238: TZRLabel;
    ZRLabel239: TZRLabel;
    zrvI: TZRExpression;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    quRashodTara: TQuery;
    quRashodTaraNameTovar: TStringField;
    quRashodTaraEdIzm: TStringField;
    quRashodTaraKol: TBCDField;
    quRashodTaraPriceOut: TBCDField;
    quRashodTaraPriceWithOutNDS: TFloatField;
    ZRLabel72: TZRLabel;
    ZRLabel73: TZRLabel;
    ZRLabel74: TZRLabel;
    ZRLabel75: TZRLabel;
    procedure zrvSumma7GetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvSummaNDSGetValue(Sender: TZRVariable; var Value: Variant);
    procedure zrvSummaNaklGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvSummaV_11GetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvSummaVII_7GetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvSummaTaraGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvIGetValue(Sender: TZRVariable; var Value: Variant);
  private
    { Private declarations }
    SummaNDS,SummaNakl,SummaTara:double;
  public
    { Public declarations }
  end;

var
  fmzrNalogNakl: TfmzrNalogNakl;
  procedure PrintNalogNaklDos(NaklNo:integer;FormaOplat,Osnovanie:string;Preview:boolean);
implementation

uses data, GetSpravka, Utils;

{$R *.DFM}
procedure PrintNalogNaklDos(NaklNo:integer;FormaOplat,Osnovanie:string;Preview:boolean);
var
i: integer;
begin
 fmzrNalogNakl:=TfmzrNalogNakl.Create(Application);
 fmGetSpravka:=TfmGetSpravka.Create(Application);

 try
 with fmzrNalogNakl do
  begin
   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.Open;

   //-----Bez razruva
      
     { While Not quRashod.Eof Do
      begin
      //qrNaklRNdsNew.Page.Length:=qrNaklRNdsNew.Page.Length+10 ;
      ZReport1.Printer.Options.IgnoreStyles:=true;
      quRashod.Next;
      end;   }

   //------------

   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashodTara.Open;

   quNaklR.ParamByName('NaklNo').Asinteger:=NaklNo;
   quNaklR.Open;

   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quSelfPost.Open;

   quWork.SQL.Clear;
   quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.Open;
   ZRLabel237.Caption:=quWork.FieldByName('FIO').AsString;
   quWork.Close;

   if FormaOplat=chr(0) then
    begin
     quPostContracts.Close;
     quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
     quPostContracts.Open;
     fmGetSpravka.cbxDogovor.Items.Clear;
     while not quPostContracts.Eof do
       begin
          fmGetSpravka.cbxDogovor.Items.Add(Format('%s є %s от %s',
                              [quPostContractsNameContract.AsString,
                               quPostContractsNomContract.AsString,
                               quPostContractsDateContract.AsString]));
          quPostContracts.Next;
       end;
    if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.Text := fmGetSpravka.cbxDogovor.Items[0];
     fmGetSpravka.ShowModal;
     Osnovanie:=fmGetSpravka.cbxDogovor.Text;
     FormaOplat:=fmGetSpravka.cbForma.Text;
    end;

   ZRLabel34.Caption:=Osnovanie;
   ZRLabel35.Caption:=FormaOplat;
 {  SummaNakl := quNaklRSumma.AsFloat;
   if quNaklRTipTara.AsInteger in [3,4] then
    SummaNakl := SummaNakl+quNaklRSummaTara.AsCurrency;
   if quNaklRTipTara.AsInteger=1 then//ќфициальна€
    SummaTara := quNaklRSummaTara.AsFloat
   else
    SummaTara:=0;
   SummaNakl:=SummaNakl+SummaTara;}
   SummaNDS := 0;
   SummaTara:=0;
   SummaNakl:=0;
   quRashod.First;
   while not quRashod.Eof do
    begin
     SummaNakl := SummaNakl + quRashodPriceOut.AsFloat*quRashodKol.AsFloat;
     SummaNDS := SummaNDS+(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat)*quRashodKol.AsFloat;
     quRashod.Next;
    end;
   quRashodTara.First;
   while not quRashodTara.Eof do
    begin
     SummaTara := SummaTara + quRashodTaraPriceOut.AsFloat*quRashodTaraKol.AsFloat;
     quRashodTara.Next;
    end;
   SummaNakl := TruncationTo(SummaNakl,2);
   SummaNDS  := TruncationTo(SummaNDS,2);
   SummaTara := TruncationTo(SummaTara,2);
   if not quRashod.IsEmpty then
   begin
     if Preview then
      begin
       ZReport1.Preview;
      end
     else
      begin
       ZReport1.Options.Copies:=2;
       ZReport1.Print;
      end;
   end;

  end;

 finally
 fmzrNalogNakl.quRashod.Close;
 fmzrNalogNakl.quRashodTara.Close;
 fmzrNalogNakl.quNaklR.Close;
 fmzrNalogNakl.quPostContracts.Close;
 fmzrNalogNakl.quSelfPost.Close;
 fmzrNalogNakl.Free;
 fmGetSpravka.Free;
 end;
end;

procedure TfmzrNalogNakl.zrvSumma7GetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=format('%.6f',[(round((quRashodPriceOut.AsFloat/1.2)*1000000)/1000000)*quRashodKol.AsFloat]);
end;

procedure TfmzrNalogNakl.zrvSummaNDSGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=SummaNDS;
end;

procedure TfmzrNalogNakl.zrvSummaNaklGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=SummaNakl+SummaTara;
end;

procedure TfmzrNalogNakl.zrvSummaV_11GetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=format('%.2f',[SummaNakl-SummaNds]);
end;

procedure TfmzrNalogNakl.zrvSummaVII_7GetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=format('%.2f',[SummaNakl]);
end;

procedure TfmzrNalogNakl.zrvSummaTaraGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:=SummaTara;
end;

procedure TfmzrNalogNakl.zrvIGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 if quRashod.Bof then
  Value:='I'
 else
  Value:='';
end;

end.
