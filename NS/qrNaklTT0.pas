unit qrNaklTT0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,Math,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, RxMemDS, DBTables,
  IniFiles;

const
  FIRSTLISTLINES = 5;
  SECONDLISTLINES = 21;
  LENGTHLINE = 70;
  SPLITER = ',';
type
  TqrNaklTT_0 = class(TQuickRep)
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
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    qrlSummaAll: TQRLabel;
    qrlSummaNDS: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    quRashod: TQuery;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodVidName: TStringField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    quNaklR: TQuery;
    quRashodLiters: TBCDField;
    quRashodKolPerPak: TBCDField;
    quRashodTovarNo: TSmallintField;
    quRashodTop5: TRxMemoryData;
    quRashodTop5EdIzm: TStringField;
    quRashodTop5Kol: TBCDField;
    quRashodTop5PriceOut: TBCDField;
    quRashodTop5Liters: TBCDField;
    quRashodTop5KolPerPak: TBCDField;
    quRashodTop5FullName: TStringField;
    quRashodTop5Summa: TBCDField;
    quRashodTop5SummaNDS: TFloatField;
    quRashodTop5LineNo: TIntegerField;
    quRashodTop5KolPak: TBCDField;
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
    quWork: TQuery;
    qrlNaklInfo: TQRLabel;
    qrlDopNoms: TQRLabel;
    qrlDopNoms2: TQRLabel;
    quNaklRLocked: TBooleanField;
    quNaklRDopNo: TStringField;
    quNaklRDateDop: TDateTimeField;
  private

  public

  end;

var
  qrNaklTT_0: TqrNaklTT_0;
  procedure PrintNaklTT(NaklNo:integer);
  procedure SplitLines(sFullLine:string;var Line1,Line2:string; LengthLine: integer);
implementation

uses Utils, data, qrNaklTT1, GetSpravkaTT0;

{$R *.DFM}
procedure PrintNaklTT(NaklNo:integer);
var
 i, CountLines, CountDopLists :integer;
 Year,Month,Day:word;
 s1,s2 : string;
 Summa,SummaNDS:Currency;
 lAddNomTT, UpdateTT : Boolean;
begin
 CountDopLists := 0;
 qrNaklTT_0:=TqrNaklTT_0.Create(Application);
 qrNaklTT_1:=TqrNaklTT_1.Create(Application);
 fmGetSpravkaTT:=TfmGetSpravkaTT.Create(Application);
 try
 with qrNaklTT_0 do
  begin
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.Open;



   DecodeDate(quNaklRDateNakl.AsDateTime,Year,Month,Day);
   qrlDay.Caption:=Format('%.2d',[Day]);
   qrlMonth.Caption:=MonthToStringUkr(Month,True);
   qrlYear.Caption:=Format('%d',[Year-2000]);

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
   qrlOuter.Caption:=dmDataModule.quGetPost.FieldByName('NameLong').AsString+';'+
                     dmDataModule.quGetPost.FieldByName('Address').AsString;
   qrlAddressOuter.Caption:=dmDataModule.quGetPost.FieldByName('Address').AsString;
//   fmGetSpravkaTT.edSpedition.Text:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;

   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=data.GetCarrierNo();
   dmDataModule.quGetPost.Open;
   fmGetSpravkaTT.edSpedition.Text:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('select Drivers.DriverName,Cars.CarName '+
                  'from HodkaD,HodkaM left outer join Drivers on HodkaM.DriverNo=Drivers.DriverNo '+
                  '                   left outer join Cars on HodkaM.CarNo=Cars.CarNo '+
                  'where HodkaD.NaklNo=:NaklNo and '+
                  '      HodkaM.HodkaNo=HodkaD.HodkaNo');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.Open;
   fmGetSpravkaTT.edDriver.Text:=quWork.FieldByName('DriverName').AsString;
   fmGetSpravkaTT.edCar.Text:=quWork.FieldByName('CarName').AsString;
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
   qrlDriver.Caption:=fmGetSpravkaTT.edDriver.Text;
   qrlCar.Caption:=fmGetSpravkaTT.edCar.Text;
   qrlSpedition.Caption:=fmGetSpravkaTT.edSpedition.Text;
   qrlNaklInfo.Caption := 'Накл.№ '+quNaklRNom.AsString + ' от '+quNaklRDateNakl.asString;
   if UpdateTT then
     begin
       qrNaklTT_1.qrlFirstNom.Caption := fmGetSpravkaTT.edFirstNom.Text;
       qrlDopNoms.Caption := fmGetSpravkaTT.edDopNoms.Text;
       s1 := '';
       s2 := '';
       SplitLines(fmGetSpravkaTT.edDopNoms.Text, s1,s2,LENGTHLINE);
       qrlDopNoms.Caption := s1;
       qrlDopNoms2.Caption := s2;
     end
     else
     begin
       qrNaklTT_1.qrlFirstNom.Caption := '';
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
     Summa:=Summa+quRashodKol.AsCurrency*quRashodPriceOut.AsCurrency;
     SummaNDS:=SummaNDS+quRashodKol.AsCurrency*(quRashodPriceOut.AsCurrency-quRashodPriceWithOutNDS.AsCurrency);
     quRashod.Next;
    end;
   quRashod.First;
   qrlSummaAll.Caption:=IntToStringUkr(Trunc(Summa))+
                        format('грн. %.2d коп',[Round(Frac(Summa)*100)]);

   qrlSummaNDS.Caption:=IntToStringUkr(Trunc(SummaNDS))+
                        format('грн. %.2d коп',[Round(Frac(SummaNDS)*100)]);
   quRashodTop5.Open;
   for i:=1 to 5 do
    begin
     quRashodTop5.Append;
     if not quRashod.Eof then
      begin
       quRashodTop5LineNo.AsInteger:=i;
       quRashodTop5FullName.AsString:=quRashodVidName.AsString+' '+quRashodNameTovar.AsString;
       quRashodTop5EdIzm.AsString:=quRashodEdIzm.AsString;
       quRashodTop5Kol.AsCurrency:=quRashodKol.AsCurrency;
       quRashodTop5KolPerPak.AsCurrency:=quRashodKolPerPak.AsCurrency;
       quRashodTop5Liters.AsCurrency:=quRashodLiters.AsCurrency;
       quRashodTop5PriceOut.AsCurrency:=quRashodPriceOut.AsCurrency;
       quRashodTop5Summa.AsFloat:=quRashodPriceOut.AsFloat*quRashodKol.AsFloat;
       if quRashodKolPerPak.AsCurrency>0 then
        quRashodTop5KolPak.AsCurrency:=quRashodKol.AsFloat/quRashodKolPerPak.AsFloat;
       quRashodTop5SummaNDS.AsFloat:=quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat);
       quRashod.Next;
      end
     else
      begin
       quRashodTop5FullName.AsString:='----------';
      end;
     quRashodTop5.Post;
    end;
   i:=6;
   qrNaklTT_1.quRashodBot5.Open;
   while not quRashod.Eof do
    begin
     qrNaklTT_1.quRashodBot5.Append;
     qrNaklTT_1.quRashodBot5LineNo.AsInteger:=i;
     qrNaklTT_1.quRashodBot5FullName.AsString:=quRashodVidName.AsString+' '+quRashodNameTovar.AsString;
     qrNaklTT_1.quRashodBot5EdIzm.AsString:=quRashodEdIzm.AsString;
     qrNaklTT_1.quRashodBot5Kol.AsCurrency:=quRashodKol.AsCurrency;
     qrNaklTT_1.quRashodBot5KolPerPak.AsCurrency:=quRashodKolPerPak.AsCurrency;
     qrNaklTT_1.quRashodBot5Liters.AsCurrency:=quRashodLiters.AsCurrency;
     qrNaklTT_1.quRashodBot5PriceOut.AsCurrency:=quRashodPriceOut.AsCurrency;
     qrNaklTT_1.quRashodBot5Summa.AsFloat:=quRashodPriceOut.AsFloat*quRashodKol.AsFloat;
     if quRashodKolPerPak.AsCurrency>0 then
      qrNaklTT_1.quRashodBot5KolPak.AsCurrency:=quRashodKol.AsFloat/quRashodKolPerPak.AsFloat;
     qrNaklTT_1.quRashodBot5SummaNDS.AsFloat:=quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat);
     Inc(i);
     qrNaklTT_1.quRashodBot5.Post;
     quRashod.Next;
    end;
      qrNaklTT_0.Preview;
     if quRashod.RecordCount>5 then
      qrNaklTT_1.Preview;
    end;
  end;
 finally
 qrNaklTT_0.quRashod.Close;
 qrNaklTT_0.quNaklR.Close;
 qrNaklTT_0.Free;
 qrNaklTT_1.Free;
 end;
end;


procedure SplitLines(sFullLine:string;var Line1,Line2:string; LengthLine: integer);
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
