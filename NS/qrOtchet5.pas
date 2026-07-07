unit qrOtchet5;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, RxQuery;

type
  TfmOtchet5 = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    quNaklP: TRxQuery;
    quNaklPNom: TIntegerField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRCompositeReport1: TQRCompositeReport;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel8: TQRLabel;
    quSaldo: TQuery;
    quNaklPTipTara: TSmallintField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPSumma: TBCDField;
    quNaklPSummaTara: TBCDField;
    quNaklPSummaDolg: TBCDField;
    quNaklPBuhName: TStringField;
    QRDBText6: TQRDBText;
    QRLabel9: TQRLabel;
    QRExpr3: TQRExpr;
    quNaklPNameTipTara: TStringField;
    QRDBText7: TQRDBText;
    QRLabel10: TQRLabel;
    quNaklPSummaBreak: TBCDField;
    QRDBText8: TQRDBText;
    QRExpr4: TQRExpr;
    QRLabel11: TQRLabel;
    procedure QRLabel2Print(sender: TObject; var Value: String);
    procedure QRCompositeReport1AddReports(Sender: TObject);
    procedure QRExpr1Print(sender: TObject; var Value: String);
    procedure quNaklPCalcFields(DataSet: TDataSet);
    procedure QRExpr4Print(sender: TObject; var Value: String);
  private
  public
   PostNo:integer;
   NamePost:string;
   Saldo:double;
   DateBegin,DateEnd:TDateTime;
  end;

var
  fmOtchet5: TfmOtchet5;
  procedure OtchetPost;
implementation

uses post, data, qrOtchet5_1, qrOtchet5_2, qrOtchet5_3, qrOtchet5_4,
  SelTip,GetDate0, qrOtchet5_5, qrOtchet5_6, qrOtchet5_7, qrOtchet5_8,
  QRExpr, qrOtchet5_9, Dialogs, qrOtchet5_10;

{$R *.DFM}
procedure OtchetPost;
var
 RetPost:TRetPost;
 Tip:string;
 Period:TPeriodDate;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;
 tip:=SelectTip(data.CodeAccess<=2);
 if Tip='' then exit;
 Period:=ZapDate(4);
 if Period[1]=0 then exit;
 //create
 Screen.Cursor:=crHourGlass;
 fmOtchet5  :=TfmOtchet5  .Create(Application);
 fmOtchet5_1:=TfmOtchet5_1.Create(Application);
 fmOtchet5_2:=TfmOtchet5_2.Create(Application);
 fmOtchet5_3:=TfmOtchet5_3.Create(Application);
 fmOtchet5_4:=TfmOtchet5_4.Create(Application);
 fmOtchet5_5:=TfmOtchet5_5.Create(Application);
 fmOtchet5_6:=TfmOtchet5_6.Create(Application);
 fmOtchet5_7:=TfmOtchet5_7.Create(Application);
 fmOtchet5_8:=TfmOtchet5_8.Create(Application);
 fmOtchet5_9:=TfmOtchet5_9.Create(Application);
 fmOtchet5_10:=TfmOtchet5_10.Create(Application);
 try
 //
 fmOtchet5.PostNo:=RetPost.PostNo;
 fmOtchet5.NamePost:=RetPost.NamePost;
 fmOtchet5.DateBegin:=Period[1];
 fmOtchet5.DateEnd  :=Period[2];
 with fmOtchet5 do
  begin
   //расчет сальдо
   quSaldo.SQL.Clear;
   quSaldo.SQL.Add('select Sum((R.Kol-ISNULL(R.KolBreak,0)-ISNULL(R.KolSub,0)+ISNULL(R.KolAdd,0))*R.PriceOut) Summa ');
   quSaldo.SQL.Add('from NaklR, Rashod as R ');
   quSaldo.SQL.Add('where DateNakl<:DateBegin and  R.NaklNo= NaklR.NaklNo   and ');
   quSaldo.SQL.Add('Buh in '+Tip+' and (PostNo=:PostNo) and (NaklR.ToArh=0) and (NaklR.ServiceNo<>6) ');
   quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   quSaldo.Open;
   Saldo:=fmOtchet5.quSaldo.FieldByName('Summa').AsFloat;
   
  { //------ недовоз возвратной тары
   quSaldo.Close;
   quSaldo.SQL.Clear;
   quSaldo.SQL.Add('Select Sum(IsNull(RT.KolSub,0)*RT.Price+IsNull(RT.KolBreak,0)*RT.Price-IsNull(RT.KolAdd,0)*RT.Price) Summa ');
   quSaldo.SQL.Add(' From RashodTara as RT, NaklR as NR  ');
   quSaldo.SQL.Add(' where (RT.NaklNo=NR.NaklNo) and (RT.TipTara <> 3) and (NR.DateNakl<:DateBegin ) and ');
   quSaldo.SQL.Add(' (NR.Buh in '+Tip+' ) and  (NR.PostNo=:PostNo) and  (NR.ServiceNo<>6)');
   quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   quSaldo.Open;
   Saldo:=Saldo+fmOtchet5.quSaldo.FieldByName('Summa').AsFloat;  }


   quSaldo.Close;
   //тара
   quSaldo.SQL.Clear;
   quSaldo.SQL.Add('select SUM((Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(KolAdd,0))*Price) SummaTara '+
   //quSaldo.SQL.Add('select SUM(Kol*Price) SummaTara '+
                   'from  NaklR,RashodTara                     '+
                   'where (DateNakl<:DateBegin) and '+
                   '      (RashodTara.TipTara>=3)          and '+
                   '      Buh in '+Tip+'        and  '+
                   '      (PostNo=:PostNo)      and  '+
                   '      (NaklR.NaklNo=RashodTara.NaklNo) and (NaklR.ToArh=0) and (NaklR.ServiceNo<>6)');
   quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   quSaldo.Open;
   //ShowMessage(quSaldo.FieldByName('SummaTara').AsString);
   Saldo:=Saldo+quSaldo.FieldByName('SummaTara').AsFloat;
   quSaldo.Close;
   //приходы
   quSaldo.SQL.Clear;
   quSaldo.SQL.Add('select Sum((P.Kol-IsNull(P.KolBreak,0))*Price) Summa ');
   quSaldo.SQL.Add('from NaklP , Prihod as P');
   quSaldo.SQL.Add('where DateNakl<:DateBegin and ');
   quSaldo.SQL.Add(' Buh in '+Tip+' and (PostNo=:PostNo) and (NaklP.ToArh=0)  and (P.NaklNo=NaklP.NaklNo) ');
   quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   quSaldo.Open;
   Saldo:=Saldo-quSaldo.FieldByName('Summa').AsFloat;
   quSaldo.Close;
   //тара
   quSaldo.SQL.Clear;
   quSaldo.SQL.Add('select Sum(PT.Kol*Price) Summa     '+
                   'from NaklP , PrihodTara as PT                     '+
                   'where (DateNakl<:DateBegin) and '+
                   '      (TipTara>=3)          and '+
                   '      (Buh in '+Tip+')      and '+
                   '      (PostNo=:PostNo)   and (Pt.NaklNo=NaklP.NaklNo)       ');
   quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   quSaldo.Open;
   Saldo:=Saldo-quSaldo.FieldByName('Summa').AsFloat;
   quSaldo.Close;

   fmOtchet5.quSaldo.SQL.Clear;
   fmOtchet5.quSaldo.SQL.Add('select Sum(Summa) Summa ');
   fmOtchet5.quSaldo.SQL.Add('from PlatR ');
   fmOtchet5.quSaldo.SQL.Add('where DatePlat <:DateBegin and ');
   fmOtchet5.quSaldo.SQL.Add('Buh in '+Tip+' and (PostNo=:PostNo)');
   fmOtchet5.quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   fmOtchet5.quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5.quSaldo.Open;
   fmOtchet5.Saldo:=fmOtchet5.Saldo+fmOtchet5.quSaldo.FieldByName('Summa').AsFloat;
   fmOtchet5.quSaldo.Close;

   fmOtchet5.quSaldo.SQL.Clear;
   fmOtchet5.quSaldo.SQL.Add('select Sum(Summa) Summa ');
   fmOtchet5.quSaldo.SQL.Add('from PlatP_ ');
   fmOtchet5.quSaldo.SQL.Add('where DatePlat <:DateBegin and ');
   fmOtchet5.quSaldo.SQL.Add('Buh in '+Tip+' and (PostNo=:PostNo)');
   fmOtchet5.quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   fmOtchet5.quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5.quSaldo.Open;
   fmOtchet5.Saldo:=fmOtchet5.Saldo-fmOtchet5.quSaldo.FieldByName('Summa').AsFloat;
   fmOtchet5.quSaldo.Close;

   //Прочие док-ты
   fmOtchet5.quSaldo.SQL.Clear;
   fmOtchet5.quSaldo.SQL.Add('select Sum(case tip when 1 then Summa when 2 then -Summa end) Summa ');
   fmOtchet5.quSaldo.SQL.Add('from OtherDoc ');
   fmOtchet5.quSaldo.SQL.Add('where DateDoc <:DateBegin and ');
   fmOtchet5.quSaldo.SQL.Add('     (PostNo=:PostNo) and '+
                             '     Buh in '+Tip);
   fmOtchet5.quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   fmOtchet5.quSaldo.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5.quSaldo.Open;
   fmOtchet5.Saldo:=fmOtchet5.Saldo-fmOtchet5.quSaldo.FieldByName('Summa').AsFloat;
   fmOtchet5.quSaldo.Close;
   //возвраты
   quSaldo.SQL.Clear;
   quSaldo.SQL.Add('select IsNull(Sum(ISNULL(SummaOut,0)-ISNULL(SummaRetTara,0)),0) Summa ');
   quSaldo.SQL.Add('from NaklRRet ');
   quSaldo.SQL.Add('where DateNakl<:DateBegin and ');
   quSaldo.SQL.Add('Buh in '+Tip+' and (PostNo=:PostNo)');
   quSaldo.ParamByName('DateBegin').AsDate:=Period[1];
   quSaldo.ParamByName('PostNo').AsInteger:=PostNo;

   quSaldo.Open;
   Saldo:=Saldo-quSaldo.FieldByName('Summa').AsFloat;
   quSaldo.Close;

   //*************************
   fmOtchet5_5.SumPrihodTov:=0;
   fmOtchet5_5.SummaRashodBreak:=0;
   fmOtchet5_5.SumOtherPrih:=0;
   fmOtchet5_5.SumOtherRash:=0;
   fmOtchet5_5.SumPrihodMany:=0;
   fmOtchet5_5.SumRashodMany:=0;
   fmOtchet5_5.SumRashodTov:=0;
   fmOtchet5_5.SumSaleTara:=0;
   fmOtchet5_5.SumZakTara:=0;
   //*************************

   fmOtchet5.quNaklP.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5.quNaklP.ParamByName('DateBegin').AsDateTime:=Period[1];
   fmOtchet5.quNaklP.ParamByName('DateEnd').AsDateTime:=Period[2];
   fmOtchet5.quNaklP.MacroByName('Tip').AsString:=Tip;

   fmOtchet5_1.quNaklR.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_1.quNaklR.ParamByName('DateBegin').AsDateTime:=Period[1];
   fmOtchet5_1.quNaklR.ParamByName('DateEnd').AsDateTime:=Period[2];
   fmOtchet5_1.quNaklR.MacroByName('Tip').AsString:=Tip;

   fmOtchet5_1.quRashod.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_1.quRashod.ParamByName('DateBegin').AsDateTime:=Period[1];
   fmOtchet5_1.quRashod.ParamByName('DateEnd').AsDateTime:=Period[2];

   fmOtchet5_1.quRashodTara.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_1.quRashodTara.ParamByName('DateBegin').AsDateTime:=Period[1];
   fmOtchet5_1.quRashodTara.ParamByName('DateEnd').AsDateTime:=Period[2];

   fmOtchet5_2.quPlatR.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_2.quPlatR.ParamByName('DateBegin').AsDateTime:=Period[1];
   fmOtchet5_2.quPlatR.ParamByName('DateEnd').AsDateTime:=Period[2];
   fmOtchet5_2.quPlatR.MacroByName('Tip').AsString:=Tip;

   fmOtchet5_3.quPlatP.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_3.quPlatP.ParamByName('DateBegin').AsDateTime:=Period[1];
   fmOtchet5_3.quPlatP.ParamByName('DateEnd').AsDateTime:=Period[2];
   fmOtchet5_3.quPlatP.MacroByName('Tip').AsString:=Tip;

   fmOtchet5_6.quNaklRTara.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_6.quNaklRTara.ParamByName('DateBegin').AsDateTime:=Period[1];
   fmOtchet5_6.quNaklRTara.ParamByName('DateEnd').AsDateTime:=Period[2];
   fmOtchet5_6.quNaklRTara.MacroByName('Tip').AsString:=Tip;

   fmOtchet5_7.quOtherDoc.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_7.quOtherDoc.ParamByName('DateBegin').AsDate:=Period[1];
   fmOtchet5_7.quOtherDoc.ParamByName('DateEnd').AsDate:=Period[2];
   fmOtchet5_7.quOtherDoc.MacroByName('Tip').AsString:=Tip;

   fmOtchet5_8.quOtherDoc.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_8.quOtherDoc.ParamByName('DateBegin').AsDate:=Period[1];
   fmOtchet5_8.quOtherDoc.ParamByName('DateEnd').AsDate:=Period[2];
   fmOtchet5_8.quOtherDoc.MacroByName('Tip').AsString:=Tip;

   fmOtchet5_9.quNaklPTara.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_9.quNaklPTara.ParamByName('DateBegin').AsDate:=Period[1];
   fmOtchet5_9.quNaklPTara.ParamByName('DateEnd').AsDate:=Period[2];

   fmOtchet5_10.quNaklRRet.ParamByName('PostNo').AsInteger:=PostNo;
   fmOtchet5_10.quNaklRRet.ParamByName('DateBegin').AsDate:=Period[1];
   fmOtchet5_10.quNaklRRet.ParamByName('DateEnd').AsDate:=Period[2];
   fmOtchet5_10.quNaklRRet.MacroByName('_Buh').AsString:=Tip;
 end;
 fmOtchet5.quNaklP.Open;
 //fmOtchet5_1.quTara.Open;
 fmOtchet5_1.quNaklR.Open;
 fmOtchet5_1.quNaklR.Open;
 fmOtchet5_1.quRashod.Open;
 fmOtchet5_1.quRashodTara.Open;
 fmOtchet5_2.quPlatR.Open;
 fmOtchet5_3.quPlatP.Open;
 fmOtchet5_6.quNaklRTara.Open;
 fmOtchet5_7.quOtherDoc.Open;
 fmOtchet5_8.quOtherDoc.Open;
 fmOtchet5_9.quNaklPTara.Open;
 fmOtchet5_10.quNaklRRet.Open;

 Screen.Cursor:=crDefault;
 fmOtchet5.QRCompositeReport1.Preview;
 finally
 Screen.Cursor:=crDefault;
 fmOtchet5.quNaklP.Close;
 fmOtchet5_6.quNaklRTara.Close;
 fmOtchet5_7.quOtherDoc.Close;
 fmOtchet5_8.quOtherDoc.Close;
 fmOtchet5_9.quNaklPTara.Close;
 fmOtchet5_10.quNaklRRet.Close;
 fmOtchet5  .Free;
 fmOtchet5_1.Free;
 fmOtchet5_2.Free;
 fmOtchet5_3.Free;
 fmOtchet5_4.Free;
 fmOtchet5_5.Free;
 fmOtchet5_6.Free;
 fmOtchet5_7.Free;
 fmOtchet5_8.Free;
 fmOtchet5_9.Free;
 fmOtchet5_10.Free;
 end;
end;

procedure TfmOtchet5.QRLabel2Print(sender: TObject; var Value: String);
begin
 Value:=fmOtchet5.NamePost;
end;

procedure TfmOtchet5.QRCompositeReport1AddReports(Sender: TObject);
begin
 with Sender as TQRCompositeReport do
  begin
  Reports.Add(fmOtchet5_4);
  Reports.Add(fmOtchet5);
  Reports.Add(fmOtchet5_2);
  Reports.Add(fmOtchet5_1);
  Reports.Add(fmOtchet5_3);
  Reports.Add(fmOtchet5_6);
  Reports.Add(fmOtchet5_7);
  Reports.Add(fmOtchet5_8);
  Reports.Add(fmOtchet5_9);


   Reports.Add(fmOtchet5_10);

   Reports.Add(fmOtchet5_5);
  end;
end;

procedure TfmOtchet5.QRExpr1Print(sender: TObject; var Value: String);
begin
 if QRExpr1.Value.Kind<>resError then
  fmOtchet5_5.SumPrihodTov:=QRExpr1.Value.dblResult
 else
  fmOtchet5_5.SumPrihodTov:=0;


end;
procedure TfmOtchet5.quNaklPCalcFields(DataSet: TDataSet);
begin
 if quNaklPSummaTara.AsCurrency<>0 then
  begin
   if quNaklPTipTara.AsInteger=3 then
    quNaklPNameTipTara.AsString:='Продажная'
   else
    quNaklPNameTipTara.AsString:='Возвратная';
  end;
end;

procedure TfmOtchet5.QRExpr4Print(sender: TObject; var Value: String);
begin
 if QRExpr1.Value.Kind<>resError then
  fmOtchet5_5.SumPrihodTov:=fmOtchet5_5.SumPrihodTov-QRExpr4.Value.dblResult;
end;

end.
