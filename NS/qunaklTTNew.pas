unit qunaklTTNew;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,Math,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, RxMemDS, Db, DBTables,IniFiles;
const
  FIRSTLISTLINES = 21;
  SECONDLISTLINES = 55;
  LENGTHLINE = 70;
  SPLITER = ',';
type
  TqrNaklTTNew = class(TQuickRep)
    QRBand1: TQRBand;
    qrlDay: TQRLabel;
    qrlMonth: TQRLabel;
    qrlYear: TQRLabel;
    qrlCar: TQRLabel;
    qrlSpedition: TQRLabel;
    qrlDriver: TQRLabel;
    qrlOuter: TQRLabel;
    qrlAddressOuter: TQRLabel;
    qrlInner: TQRLabel;
    qrlAddressInner: TQRLabel;
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodVidName: TStringField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    quRashodLiters: TBCDField;
    quRashodKolPerPak: TBCDField;
    quRashodTovarNo: TSmallintField;
    quNaklR: TQuery;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNom: TIntegerField;
    quNaklRSumma: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRBuh: TSmallintField;
    quNaklRNameLong: TStringField;
    quNaklRRS: TStringField;
    quNaklRAddress: TStringField;
    quNaklRMFO: TStringField;
    quNaklROKPO: TStringField;
    quNaklRAddressFact: TStringField;
    quNaklRNameBank: TStringField;
    quNaklRLicenseNo: TStringField;
    quNaklRLicenseDate: TDateTimeField;
    quNaklRLocked: TBooleanField;
    quNaklRDopNo: TStringField;
    quNaklRDateDop: TDateTimeField;
    quRashodTop5: TRxMemoryData;
    quRashodTop5LineNo: TIntegerField;
    quRashodTop5FullName: TStringField;
    quRashodTop5Liters: TBCDField;
    quRashodTop5KolPerPak: TBCDField;
    quRashodTop5Kol: TBCDField;
    quRashodTop5EdIzm: TStringField;
    quRashodTop5PriceOut: TBCDField;
    quRashodTop5Summa: TBCDField;
    quRashodTop5SummaNDS: TFloatField;
    quRashodTop5KolPak: TBCDField;
    quWork: TQuery;
    qrlPricep: TQRLabel;
    qrlInnerShort: TQRLabel;
    qrlSummaAll: TQRLabel;
    qrlSummaNDS: TQRLabel;
    qrlExpeditor: TQRLabel;
    qrlNaklInfo: TQRLabel;
    qrlDopNoms: TQRLabel;
    qrlDopNoms2: TQRLabel;
    quRashodSertificat: TStringField;
    quRashodTop5PriceOutWithoutNDS: TFloatField;
    qrlWeight: TQRLabel;
    quNaklRWeight: TBCDField;
  private

  public
     SummaNDS:Double;
  end;

var
  qrNaklTTNew: TqrNaklTTNew;
  procedure PrintNaklTTNew(NaklNo:integer);
  procedure SplitLinesNew(sFullLine:string;var Line1,Line2:string; LengthLine: integer);

implementation
uses Utils, data, qrTTTeloUnit, GetSpravkaTT0, qrTTTelo2, qrTTTelo3;
{$R *.DFM}
procedure PrintNaklTTNew(NaklNo:integer);
var
 i,k, CountLines, CountDopLists :integer;
 Year,Month,Day:word;
 s1,s2 : string;
 Summa, Weight:Double;
 lAddNomTT, UpdateTT : Boolean;
 sumKolPak,SumKol,SumSum:Currency;
 flag:Boolean;
begin
 CountDopLists := 0;
 qrNaklTTNew:=TqrNaklTTNew.Create(Application);
 qrTTTelo:=TqrTTTelo.Create(Application);
 fmGetSpravkaTT:=TfmGetSpravkaTT.Create(Application);
 try
 with qrNaklTTNew do
  begin
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;
   DecodeDate(quNaklRDateNakl.AsDateTime,Year,Month,Day);
   qrlDay.Caption:=Format('%.2d',[Day]);
   qrlMonth.Caption:=MonthToStringUkr(Month,True);
   qrlYear.Caption:=Format('%.2d',[Year-2000]);
//   qrlInnerShort.Caption:=quNaklRNameLong.AsString;
   qrlInner.Caption:=quNaklRNameLong.AsString+';'+
                     quNaklRAddress.AsString+'; р/р '+
                     quNaklRRS.AsString+' в '+
                     quNaklRNameBank.AsString+' МФО '+
                     quNaklRMFO.AsString+';ЕДРПОУ '+
                     quNaklROKPO.AsString+';'+
                     quNaklRLicenseNo.AsString+' від '+
                     quNaklRLicenseDate.AsString;
   qrlAddressInner.Caption:=quNaklRAddressFact.AsString;
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   qrlInnerShort.Caption:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   qrlOuter.Caption:=dmDataModule.quGetPost.FieldByName('NameLong').AsString+';'+
                     dmDataModule.quGetPost.FieldByName('Address').AsString+'; р/р '+
                     dmDataModule.quGetPost.FieldByName('RS').AsString+' в '+
                     dmDataModule.quGetPost.FieldByName('NameBank').AsString+' МФО '+
                     dmDataModule.quGetPost.FieldByName('MFO').AsString+';ЕДРПОУ '+
                     dmDataModule.quGetPost.FieldByName('OKPO').AsString+';'+
                     dmDataModule.quGetPost.FieldByName('LicenseNo').AsString+' від '+
                     dmDataModule.quGetPost.FieldByName('LicenseDate').AsString;
   qrlAddressOuter.Caption:=dmDataModule.quGetPost.FieldByName('Address').AsString;

//   fmGetSpravkaTT.edSpedition.Text:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;


   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=data.GetCarrierNo;
   dmDataModule.quGetPost.Open;
   fmGetSpravkaTT.edSpedition.Text:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;

   quWork.SQL.Clear;
   quWork.SQL.text:='select Drivers.DriverName,Cars.CarName,Expeditors.ExpeditorName '+
                  'from HodkaD,HodkaM left outer join Drivers on HodkaM.DriverNo=Drivers.DriverNo '+
                  '                   left outer join Cars on HodkaM.CarNo=Cars.CarNo '+
                  '                   left outer join Expeditors on HodkaM.ExpeditorNo=Expeditors.ExpeditorNo '+
                  'where HodkaD.NaklNo=:NaklNo and '+
                  '      HodkaM.HodkaNo=HodkaD.HodkaNo';
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.Open;
   fmGetSpravkaTT.edDriver.Text:=quWork.FieldByName('DriverName').AsString;
   fmGetSpravkaTT.edCar.Text:=quWork.FieldByName('CarName').AsString;
   fmGetSpravkaTT.edExpeditor.Text:=quWork.fieldByName('ExpeditorName').asstring;
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add(' select NomTT, DopNomTT, DateInsert, UserNo '+
                  ' from TT '+
                  ' where NaklNo=:NaklNo ');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.Open;

   // Блокировка ввода номеров

  { if quNaklRLocked.asBoolean then
     begin
      fmGetSpravkaTT.edFirstNom.ReadOnly := True;
      fmGetSpravkaTT.edDopNoms.ReadOnly := True;
     end;}
   if quWork.RecordCount > 0 then
     begin
       fmGetSpravkaTT.edFirstNom.Text := quWork.FieldByName('NomTT').AsString;
       fmGetSpravkaTT.edDopNoms.Text := quWork.FieldByName('DopNomTT').AsString;
       fmGetSpravkaTT.lbDateInsert.Caption := 'Дата печати: '+quWork.FieldByName('DateInsert').AsString+
       ' ('+GetDBUserName(quWork.FieldByName('UserNo').AsInteger)+')';
       lAddNomTT := False;
     end else lAddNomTT := True;
   quWork.Close;

{   quWork.SQL.Clear;
   quWork.SQL.Add(' Select count(*) CountLines '+
                  ' from Rashod,NaklR,Tovar left outer join VidTov on (VidTov.VidNo=Tovar.VidNo) '+
                  ' where (Rashod.NaklNo=:NaklNo) and '+
                  '       (Rashod.NaklNo=NaklR.NaklNo) and '+
                  '       (Tovar.TovarNo=Rashod.TovarNo) and '+
                  '       (VidTov.Spirt=1)');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.Open;}
   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.Open;

   CountLines := quRashod.RecordCount;
//   quWork.FieldByName('CountLines').AsInteger;
   quWork.Close;
   quWork.SQL.Clear;
   if CountLines <= FIRSTLISTLINES then
      begin
        if CountLines = 0 then
          begin
           UpdateTT := False;
           fmGetSpravkaTT.lbFirstNom.Visible := False;
           fmGetSpravkaTT.edFirstNom.Visible := False;
           fmGetSpravkaTT.lbDopNoms.Visible := False;
           fmGetSpravkaTT.edDopNoms.Visible := False;
          end
        else
          begin
           UpdateTT := True;
           fmGetSpravkaTT.lbDopNoms.Visible := False;
           fmGetSpravkaTT.edDopNoms.Visible := False;
          end;
      end
      else
      begin
        UpdateTT := True;
        CountDopLists := Ceil((CountLines - FIRSTLISTLINES) / SECONDLISTLINES);
        fmGetSpravkaTT.lbDopNoms.Caption := fmGetSpravkaTT.lbDopNoms.Caption +
        ' (всего '+IntToStr(CountDopLists)+')';
      end;


if fmGetSpravkaTT.ShowModal=mrOk then
   begin
   qrlPricep.Caption:=fmGetSpravkaTT.EdPricep.Text;
   qrlDriver.Caption:=fmGetSpravkaTT.edDriver.Text;
   qrlCar.Caption:=fmGetSpravkaTT.edCar.Text;
   qrlExpeditor.Caption:=fmGetSpravkaTT.EdExpeditor.Text;
   qrlSpedition.Caption:=fmGetSpravkaTT.edSpedition.Text;
   qrlNaklInfo.Caption := 'Накл.№ '+quNaklRNom.AsString + ' от '+quNaklRDateNakl.asString;
   if UpdateTT then
     begin
       //qrNaklTT_1.qrlFirstNom.Caption := fmGetSpravkaTT.edFirstNom.Text;
       qrlDopNoms.Caption := fmGetSpravkaTT.edDopNoms.Text;
       s1 := '';
       s2 := '';
       SplitLinesNew(fmGetSpravkaTT.edDopNoms.Text, s1,s2,LENGTHLINE);
       qrlDopNoms.Caption := s1;
       qrlDopNoms2.Caption := s2;
     end
     else
     begin
       //qrNaklTT_1.qrlFirstNom.Caption := '';
       qrlDopNoms.Caption := '';
       qrlDopNoms2.Caption := '';
     end;

   if (UpdateTT) then
     begin
      if lAddNomTT then
       begin
         if (fmGetSpravkaTT.edDopNoms.Text <> '') or (fmGetSpravkaTT.edFirstNom.Text <> '') then
           begin
             quWork.SQL.Clear;
             quWork.SQL.Add(' insert into TT(NaklNo, NomTT, DopNomTT, UserNo, DateInsert, KolDopList) '+
                            ' values (:NaklNo,  :NomTT, :DopNomTT, :UserNo, :DateInsert, :KolDopList) ');
             quWork.ParamByName('NomTT').AsString:=fmGetSpravkaTT.edFirstNom.Text;
             quWork.ParamByName('DopNomTT').AsString:=fmGetSpravkaTT.edDopNoms.Text;
             quWork.ParamByName('KolDopList').AsInteger:=CountDopLists;
             quWork.ParamByName('UserNo').AsInteger:=data.UserNo;
             quWork.ParamByName('DateInsert').AsDate:=GetDateFromSQL;
             quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
             quWork.ExecSQL;
           end;
       end
       else
       begin
         quWork.SQL.Clear;
         quWork.SQL.Add(' update TT set NomTT = :NomTT, DopNomTT = :DopNomTT , KolDopList = :KolDopList '+
                        ' where NaklNo = :NaklNo ');
         quWork.ParamByName('NomTT').AsString:=fmGetSpravkaTT.edFirstNom.Text;
         quWork.ParamByName('DopNomTT').AsString:=fmGetSpravkaTT.edDopNoms.Text;
         quWork.ParamByName('KolDopList').AsInteger:=CountDopLists;
         quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
         quWork.ExecSQL;
       end;
      end
      else
      begin
         quWork.SQL.Clear;
         quWork.SQL.Add(' delete from TT '+
                        ' where NaklNo = :NaklNo ');
         quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
         quWork.ExecSQL;
      end;

   Summa:=0; SummaNDS:=0;
   while not quRashod.Eof do
    begin
     Summa:=Summa+quRashodKol.AsFloat*quRashodPriceOut.AsFloat;
     SummaNDS:=SummaNDS+quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat);
     quRashod.Next;
    end;
   quRashod.First;
   qrlSummaAll.Caption:=IntToStringUkr(Trunc(Round(Summa*100)/100))+
                        format('грн. %.2d коп',[Round(Frac(Round(Summa*100)/100)*100)]);

   qrlSummaNDS.Caption:=IntToStringUkr(Trunc(Round(SummaNDS*100)/100))+
                        format('грн. %.2d коп',[Round(Frac(Round(SummaNDS*100)/100)*100)]);
//------------
   Weight:=  quNaklRWeight.AsFloat;
   qrlWeight.Caption:=IntToStringUkr(Trunc(Round(Weight*100)/100))+ ' кг';
//------------
   qrTTTeloUnit.qrTTTelo.QRLabel2.Caption:=format('%.2n',[SummaNDS]);
   qrTTTelo.quRashodTop5.Open;
   for i:=1 to 21 do
    begin
     qrTTTelo.quRashodTop5.Append;
     if not quRashod.Eof then
      begin
       qrTTTelo.quRashodTop5LineNo.AsInteger:=i;
       qrTTTelo.quRashodTop5FullName.AsString:=quRashodVidName.AsString+' '+quRashodNameTovar.AsString;
       qrTTTelo.quRashodTop5EdIzm.AsString:=quRashodEdIzm.AsString;
       qrTTTelo.quRashodTop5Sertificat.AsString:=quRashodSertificat.AsString;
       qrTTTelo.quRashodTop5Kol.AsCurrency:=quRashodKol.AsCurrency;
       qrTTTelo.quRashodTop5KolPerPak.AsCurrency:=quRashodKolPerPak.AsCurrency;
       qrTTTelo.quRashodTop5Liters.AsCurrency:=quRashodLiters.AsCurrency;
       qrTTTelo.quRashodTop5PriceOut.AsCurrency:=quRashodPriceOut.AsCurrency;
       qrTTTelo.quRashodTop5Summa.AsFloat:=quRashodPriceOut.AsFloat*quRashodKol.AsFloat;
       qrTTTelo.quRashodTop5PriceWithOutNDS.AsFloat:=StrToCurr(CurrToStrF(quRashodPriceWithOutNDS.AsFloat,ffFixed,2));
       if quRashodKolPerPak.AsCurrency>0 then
        qrTTTelo.quRashodTop5KolPak.AsCurrency:=quRashodKol.AsFloat/quRashodKolPerPak.AsFloat;
       qrTTTelo.quRashodTop5SummaNDS.AsFloat:=quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat);
       quRashod.Next;
      end
     else
      begin
       qrTTTelo.quRashodTop5FullName.AsString:='----------';
      end;
     qrTTTelo.quRashodTop5.Post;
    end;
   k:=22;
   qrNaklTTNew.Preview;
   qrTTTelo.Preview;
   flag:=true;
   while not(quRashod.Eof) do
   Begin
    qrTTtelo_2:= TqrTTtelo_2.Create(Application);
    qrTTtelo_3:= TqrTTtelo_3.Create(Application);
    qrTTtelo_2.quRashodTop5.open;
    qrTTtelo_3.quRashodTop5.open;
    sumKolPak:=0;
    SumKol:=0;
    SumSum:=0;
    DecodeDate(quNaklRDateNakl.AsDateTime,Year,Month,Day);
    qrTTtelo_2.qrlDay.Caption:=Format('%.2d',[Day]);
    qrTTtelo_2.qrlMonth.Caption:=MonthToStringUkr(Month,True);
    qrTTtelo_2.qrlYear.Caption:=Format('%.2d',[Year-2000]);
    qrTTtelo_2.qrlSeriya.Caption:=copy(fmGetSpravkaTT.edFirstNom.Text,1,pos(' ',fmGetSpravkaTT.edFirstNom.Text)-1);
    qrTTtelo_2.qrlNumber.Caption:=copy(fmGetSpravkaTT.edFirstNom.Text,pos(' ',fmGetSpravkaTT.edFirstNom.Text)+1,length(fmGetSpravkaTT.edFirstNom.Text));
    for i:=1 to 25 do
    Begin
     qrTTtelo_2.quRashodTop5.Append;
     if not quRashod.Eof then
      begin
       qrTTtelo_2.quRashodTop5LineNo.AsInteger:=k;
       qrTTtelo_2.quRashodTop5FullName.AsString:=quRashodVidName.AsString+' '+quRashodNameTovar.AsString;
       qrTTtelo_2.quRashodTop5EdIzm.AsString:=quRashodEdIzm.AsString;
       qrTTtelo_2.quRashodTop5Sertificat.AsString:=quRashodSertificat.AsString;
       qrTTtelo_2.quRashodTop5Kol.AsCurrency:=quRashodKol.AsCurrency;
       qrTTtelo_2.quRashodTop5KolPerPak.AsCurrency:=quRashodKolPerPak.AsCurrency;
       qrTTtelo_2.quRashodTop5Liters.AsCurrency:=quRashodLiters.AsCurrency;
       qrTTtelo_2.quRashodTop5PriceOut.AsCurrency:=StrToCurr(CurrToStrF(quRashodPriceOut.AsCurrency,ffFixed,2));
       qrTTtelo_2.quRashodTop5Summa.AsFloat:=quRashodPriceOut.AsFloat*quRashodKol.AsFloat;
       qrTTTelo_2.quRashodTop5PriceWithOutNDS.AsFloat:=StrToCurr(CurrToStrF(quRashodPriceWithOutNDS.AsFloat,ffFixed,2));
       if quRashodKolPerPak.AsCurrency>0 then
        qrTTtelo_2.quRashodTop5KolPak.AsCurrency:=quRashodKol.AsFloat/quRashodKolPerPak.AsFloat;
       qrTTtelo_2.quRashodTop5SummaNDS.AsFloat:=quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat);
//>>>>>>>>>>>>>>>>>>>>>>>>>>
    sumKolPak:=sumKolPak+qrTTtelo_2.quRashodTop5KolPak.AsCurrency;
    SumKol:=SumKol+quRashodKol.AsCurrency;
    SumSum:=SumSum+(quRashodPriceOut.AsFloat*quRashodKol.AsFloat);
//>>>>>>>>>>>>>>>>>>>>>>>>>>
       Inc(k);
       quRashod.Next;
      end
     else
      begin
       if i > 23 then
       qrTTtelo_2.quRashodTop5FullName.AsString:='----------'
       else
       Begin
        qrTTtelo_2.quRashodTop5FullName.AsString:='Усього:';
        qrTTtelo_2.quRashodTop5KolPak.AsCurrency:=sumKolPak;
        qrTTtelo_2.quRashodTop5Kol.AsCurrency:=SumKol;
        qrTTtelo_2.quRashodTop5Summa.AsFloat:=SumSum;
        qrTTtelo_2.quRashodTop5.Post;
        qrTTtelo_2.quRashodTop5.Append;
        qrTTtelo_2.quRashodTop5FullName.AsString:='у т.ч. ПДВ';
        qrTTtelo_2.quRashodTop5Summa.AsFloat:=SumSum/5;
        Flag:=false;
        Break;
       end;
      end;     //if
     qrTTtelo_2.quRashodTop5.Post;
    end; // for
   if flag then
   Begin
    for i:=1 to 30 do
    Begin
     qrTTtelo_3.quRashodTop5.Append;
     if not quRashod.Eof then
      begin
       qrTTtelo_3.quRashodTop5LineNo.AsInteger:=k;
       qrTTtelo_3.quRashodTop5FullName.AsString:=quRashodVidName.AsString+' '+quRashodNameTovar.AsString;
       qrTTtelo_3.quRashodTop5EdIzm.AsString:=quRashodEdIzm.AsString;
       qrTTtelo_3.quRashodTop5Sertificat.AsString:=quRashodSertificat.AsString;
       qrTTtelo_3.quRashodTop5Kol.AsCurrency:=quRashodKol.AsCurrency;
       qrTTtelo_3.quRashodTop5KolPerPak.AsCurrency:=quRashodKolPerPak.AsCurrency;
       qrTTtelo_3.quRashodTop5Liters.AsCurrency:=quRashodLiters.AsCurrency;
       qrTTtelo_3.quRashodTop5PriceOut.AsCurrency:=StrToCurr(CurrToStrF(quRashodPriceOut.AsCurrency,ffFixed,2));
       qrTTtelo_3.quRashodTop5Summa.AsFloat:=quRashodPriceOut.AsFloat*quRashodKol.AsFloat;
       qrTTTelo_3.quRashodTop5PriceWithOutNDS.AsFloat:=StrToCurr(CurrToStrF(quRashodPriceWithOutNDS.AsFloat,ffFixed,2));
       if quRashodKolPerPak.AsCurrency>0 then
        qrTTtelo_3.quRashodTop5KolPak.AsCurrency:=quRashodKol.AsFloat/quRashodKolPerPak.AsFloat;
       qrTTtelo_3.quRashodTop5SummaNDS.AsFloat:=quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat);
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    sumKolPak:=sumKolPak+qrTTtelo_3.quRashodTop5KolPak.AsCurrency;
    SumKol:=SumKol+quRashodKol.AsCurrency;
    SumSum:=SumSum+(quRashodPriceOut.AsFloat*quRashodKol.AsFloat);
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
       inc(k);
       quRashod.Next;
      end
     else
      begin
       qrTTtelo_3.quRashodTop5FullName.AsString:='----------';
      end;
     qrTTtelo_3.quRashodTop5.Post;
    end; // FOR
    qrTTTelo_3.qrlSumKolPak.Caption:=currtostrF(sumKolPak,ffNumber,2);
    qrTTTelo_3.qrlSumKol.Caption:=CurrToStrF(sumKol,ffNumber,2);
    qrTTTelo_3.qrlSumSum.Caption:=currtostrF(sumSum,ffNumber,2);
    qrTTTelo_3.qrlSumSumNDS.Caption:=currtostrF(sumSum/5,ffNumber,2);
    end;
    qrTTtelo_2.Preview;
    if flag then qrTTtelo_3.Preview;
    qrTTtelo_2.Free;
    qrTTtelo_3.Free;
   end;// while
  end;
  end;
 finally
  qrNaklTTNew.quRashod.Close;
  qrNaklTTNew.quNaklR.Close;
  qrNaklTTNew.Free;
  qrTTTelo.Free;
  try
   qrTTtelo_2.Free;
   qrTTtelo_3.Free;
  except end;
 end;
end;


procedure SplitLinesNew(sFullLine:string;var Line1,Line2:string; LengthLine: integer);
var i,l: integer;
 begin

   Line1 := sFullLine;
   i:=1;
   l:=0;
   while (i <= Length(sFullLine)) and (i <= LengthLine) do
     begin
       if sFullLine[i] = SPLITER then l := i;
       i:=i+1;
     end;
   Line2 := '';
   if (l > 0) and (Length(sFullLine)>LengthLine) then
     begin
       Line1 := Copy(sFullLine,1,l);
       Line2 := Copy(sFullLine,l+1,Length(sFullLine));
       if Line2[1] = ' ' then Line2 := Copy(Line2, 2, Length(Line2));
       if Line2[1] = ' ' then Line2 := Copy(Line2, 2, Length(Line2));
       if Line2[1] = ' ' then Line2 := Copy(Line2, 2, Length(Line2));
     end
     else Line1 := sFullLine;
 end;


end.

