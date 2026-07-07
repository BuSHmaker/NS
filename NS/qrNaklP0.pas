unit qrNaklP0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TqrNaklP = class(TQuickRep)
    ColumnHeaderBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRGroup1: TQRGroup;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel23: TQRLabel;
    QRBand1: TQRBand;
    QRShape24: TQRShape;
    QRShape23: TQRShape;
    QRShape22: TQRShape;
    QRShape21: TQRShape;
    QRShape20: TQRShape;
    QRShape19: TQRShape;
    QRShape5: TQRShape;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    qrlPriceNoNDS: TQRLabel;
    QRLabel22: TQRLabel;
    QRSysData1: TQRSysData;
    QRDBText3: TQRDBText;
    QRBand3: TQRBand;
    QRShape1: TQRShape;
    QRBand2: TQRBand;
    QRLabel4: TQRLabel;
    qrSumma: TQRLabel;
    QRShape2: TQRShape;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel27: TQRLabel;
    quNaklPTmp: TRxQuery;
    quWork: TQuery;
    quNaklPTmpNameTovar: TStringField;
    quNaklPTmpVidName: TStringField;
    quNaklPTmpEdIzm: TStringField;
    quNaklPTmpTip: TSmallintField;
    quNaklPTmpKol: TFloatField;
    quNaklPTmpPrice: TFloatField;
    QRLabel24: TQRLabel;
    quNaklPTmpSpirt: TBooleanField;
    quNaklP: TQuery;
    quNaklPNom: TIntegerField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPSumma: TBCDField;
    quNaklPTipTara: TSmallintField;
    quNaklPNameLong: TStringField;
    quNaklPVidNaklNo: TSmallintField;
    quNaklPSummaTara: TBCDField;
    QRLabel14: TQRLabel;
    quNaklPDateContract: TDateTimeField;
    quNaklPNomContract: TStringField;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    quNaklPNameContract: TStringField;
    quNaklPContractNo: TSmallintField;
    procedure qrlPriceNoNDSPrint(sender: TObject; var Value: String);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRLabel15Print(sender: TObject; var Value: String);
    procedure QRLabel18Print(sender: TObject; var Value: String);
    procedure qrSummaPrint(sender: TObject; var Value: String);
    procedure QRLabel20Print(sender: TObject; var Value: String);
    procedure QRLabel19Print(sender: TObject; var Value: String);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure QRLabel24Print(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);
  private
    NameTmpTable:string;
    SummaWithOutNDS, Kol, SummaNakl, SummaTara:double;
    SpirtExists:boolean;
  public

  end;

var
  qrNaklP: TqrNaklP;
  procedure PrintNaklPNew(NaklNo:integer);
implementation

uses data, Utils, GetSpravka3;

{$R *.DFM}
procedure PrintNaklPNew(NaklNo:integer);
begin
 qrNaklP:=TqrNaklP.Create(Application);
 fmGetSpravka3:=TfmGetSpravka3.Create(Application);
 try
 qrNaklP.quNaklP.ParamByName('NaklNo').AsInteger:=NaklNo;
 qrNaklP.quNaklP.Open;

 fmGetSpravka3.cbxDogovor.Items.Clear;

 if qrNaklP.quNaklPVidNaklNo.AsInteger=2 then //возврат тары
  fmGetSpravka3.cbxDogovor.Items.Add('Возвратная тара ');

 if qrNaklP.quNaklPContractNo.AsInteger<>0 then
  begin
   fmGetSpravka3.cbxDogovor.Items.Add(Format('%s № %s от %s',
                              [qrNaklP.quNaklPNameContract.AsString,
                               qrNaklP.quNaklPNomContract.AsString,
                               qrNaklP.quNaklPDateContract.AsString]));
  end
 else
  begin
   qrNaklP.quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
   qrNaklP.quPostContracts.Open;
   while not qrNaklP.quPostContracts.Eof do
    begin
     fmGetSpravka3.cbxDogovor.Items.Add(Format('%s № %s от %s',
                                [qrNaklP.quPostContractsNameContract.AsString,
                                 qrNaklP.quPostContractsNomContract.AsString,
                                 qrNaklP.quPostContractsDateContract.AsString]));
     qrNaklP.quPostContracts.Next;
    end;
   qrNaklP.quPostContracts.Close;
  end;

 if fmGetSpravka3.cbxDogovor.Items.Count>0 then
  fmGetSpravka3.cbxDogovor.ItemIndex:=0;
 if fmGetSpravka3.ShowModal=mrOk then
  qrNaklP.QRLabel29.Caption:=fmGetSpravka3.cbxDogovor.Text;

 with qrNaklP do
  begin
   SpirtExists:=False;
   SummaNakl:=quNaklPSumma.AsFloat+quNaklPSummaTara.AsFloat;
   QRLabel25.Caption:=quNaklPNameLong.AsString;
   quWork.SQL.Clear;
   quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quWork.Open;
   QRLabel10.Caption:=quWork.FieldByName('NameLong').AsString;
   quWork.Close;
   //
   NameTmpTable:='#NaklPTmp';
   quNaklPTmp.MacroByName('NameTmpTable').AsString:=NameTmpTable;
   quWork.SQL.Clear;
   quWork.SQL.Add('CREATE TABLE '+NameTmpTable+' '+
                  '(NameTovar  VARCHAR(30) NULL ,'+
                  ' VidName    VARCHAR(30) NULL ,'+
                  ' EdIzm      VARCHAR(5)  NULL ,'+
                  ' Tip        SMALLINT    ,'+
                  ' Spirt      Bit  null    ,'+
                  ' PrihNo     SMALLINT    ,'+
                  ' Kol        FLOAT ,'+
                  ' Price      FLOAT )');
   quWork.ExecSQL;

   quWork.SQL.Clear;
   quWork.SQL.Add('insert into '+NameTmpTable+' (NameTovar,VidName,EdIzm,Kol,Price,PrihNo,Spirt,Tip)  '+
                  'select NameTovar,VidName,EdIzm,Kol,Price,PrihNo,VidTov.PrintAkziz,cast(1 as SmallInt) '+
                  'from Prihod,Tovar left outer join VidTov on (VidTov.VidNo=Tovar.VidNo)'+
                  'where (NaklNo=:NaklNo) and                                            '+
                  '      (Tovar.TovarNo=Prihod.TovarNo)                                  ');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;


   quWork.SQL.Clear;
   quWork.SQL.Add('insert into '+NameTmpTable+' (NameTovar,Kol,Price,PrihNo,Tip,Spirt) '+
                  'select NameTara NameTovar,PrihodTara.Kol,PrihodTara.Price,PrihodTara.PrihNo,cast( :Tip as SmallInt),0 '+
                  'from PrihodTara,Tara                                   '+
                  'where (NaklNo=:NaklNo)  and                            '+
                  '      (Tara.TaraNo=PrihodTara.TaraNo)                  ');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   if quNaklPTipTara.AsInteger>=3 then
    quWork.ParamByName('Tip').AsSmallInt:=3  //тара с НДС
   else
    quWork.ParamByName('Tip').AsSmallInt:=2;
   quWork.ExecSQL;


   quNaklPTmp.Open;
  end;
 qrNaklP.Preview;
 finally
 qrNaklP.quNaklPTmp.Close;
 qrNaklP.quWork.SQL.Clear;
 qrNaklP.quWork.SQL.Add('drop table '+qrNaklP.NameTmpTable+' ');
 try
 qrNaklP.quWork.ExecSQL;
 except
 end;
 fmGetSpravka3.Free;
 qrNaklP.Free;
 end;
end;

procedure TqrNaklP.qrlPriceNoNDSPrint(sender: TObject; var Value: String);
begin
 if quNaklPTmpTip.AsInteger<>2 then
  Value:=format('%.6f',[quNaklPTmpPrice.AsFloat/1.2])
 else
  Value:=format('%.6f',[quNaklPTmpPrice.AsFloat]);
end;

procedure TqrNaklP.QRLabel22Print(sender: TObject; var Value: String);
begin
 if quNaklPTmpTip.AsInteger<>2 then
  begin
   Value:=format('%.6f',[(quNaklPTmpPrice.AsFloat*quNaklPTmpKol.AsFloat)/1.2]);
   SummaWithOutNDS:=SummaWithOutNDS+StrToFloat(Value);
  end
 else
  Value:=format('%.6f',[quNaklPTmpPrice.AsFloat*quNaklPTmpKol.AsFloat]);
 Kol:=Kol+quNaklPTmpKol.AsFloat;
 if quNaklPTmpSpirt.AsBoolean then
  SpirtExists:=True;
end;

procedure TqrNaklP.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 Kol:=0;
 SummaWithOutNDS:=0;
 if quNaklPTipTara.AsInteger=1 then
  SummaTara:=quNaklPSummaTara.AsFloat
 else
  SummaTara:=0;
end;

procedure TqrNaklP.QRLabel15Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SummaWithOutNDS]);
end;

procedure TqrNaklP.QRLabel18Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SummaNakl-SummaWithOutNDS-SummaTara]);
end;

procedure TqrNaklP.qrSummaPrint(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[SummaNakl]);
end;

procedure TqrNaklP.QRLabel20Print(sender: TObject; var Value: String);
begin
 Value:=IntToString(Trunc(SummaNakl))+' грн. '+
  format('%.2d коп.',[Round(Frac(SummaNakl)*100)]);
end;

procedure TqrNaklP.QRLabel19Print(sender: TObject; var Value: String);
begin
 Value:=format('%.2f',[Kol])
end;

procedure TqrNaklP.QRLabel21Print(sender: TObject; var Value: String);
begin
 Value:='('+IntToString(Trunc(Kol))+')';
end;

procedure TqrNaklP.QRLabel24Print(sender: TObject; var Value: String);
begin
 if SummaTara>0 then
  Value:=format('Тара %.2f',[SummaTara])
 else
  Value:='';
end;

procedure TqrNaklP.QRLabel13Print(sender: TObject; var Value: String);
begin
 if Not SpirtExists then
  Value:='';
end;

end.
