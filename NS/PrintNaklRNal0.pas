unit PrintNaklRNal0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxDBSet, frxClass, Db, DBTables, PrintNaklRasTara0;

type
  TfmPrintNaklRNal = class(TForm)
    quRashod: TQuery;
    dsRashod: TDataSource;
    frxDBRashod: TfrxDBDataset;
    quNaklR: TQuery;
    quNaklRNom: TIntegerField;
    quNaklRNameLong: TStringField;
    quNaklRBuh: TSmallintField;
    quNaklRSumma: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRSummaBreak: TBCDField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRServiceName: TStringField;
    quNaklRNaklNo: TIntegerField;
    quNaklROKPO: TStringField;
    quRashodTovarNo: TSmallintField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodVidName: TStringField;
    quSelfPost: TQuery;
    quSelfPostNameLong: TStringField;
    quSelfPostLicenseNo: TStringField;
    quWork: TQuery;
    quRashodTara: TQuery;
    quRashodTaraNameTara: TStringField;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraPriceWithOutNDS: TFloatField;
    dsRashodTara: TDataSource;
    frxDBRashodTara: TfrxDBDataset;
    quRashodTaraTaraNo: TSmallintField;
    quRashodPrintAkziz: TSmallintField;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    quRashodSertificat: TStringField;
    quNaklRAddress: TStringField;
    quNaklRSummaSaleTara: TBCDField;
    frxDBNaklR: TfrxDBDataset;
    frxReport3: TfrxReport;
    quRashodTaraEdIzm: TStringField;
    frxReport2: TfrxReport;
    quRashodTip: TSmallintField;
    quRashodRN: TSmallintField;
    quRashodBarCode: TStringField;
    frxReport1: TfrxReport;
    quSelfPostAddress: TStringField;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    PrintAkziz:boolean;
    Kol:Currency;
    SummaNDS,SummaNakl, SummaTara :double;
    NamePriceWithNDS:string;
    PlaceCreation:string;
  public
    { Public declarations }
  end;

var
  fmPrintNaklRNal: TfmPrintNaklRNal;
  procedure PrintNaklRNakl(NaklNo:integer);
implementation

uses GetSpravka2, data, Utils, Math,IniFiles;

{$R *.DFM}

procedure PrintNaklRNakl(NaklNo:integer);
var lReturnPrint : Boolean;
    Ini:TIniFile;
begin
 Screen.Cursor:=crHourGlass;
 fmPrintNaklRNal:=TfmPrintNaklRNal.Create(Application);
 fmGetSpravka2:=TfmGetSpravka2.Create(Application);
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 fmPrintNaklRNal.PlaceCreation:=INI.ReadString('Options','PlaceCreation','');
 Ini.Free;

 try
 with fmPrintNaklRNal do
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
                    ' (2,:NaklNo,''Печать накладной'',:UserNo,12)');
     quWork.ParamByName('NaklNo').AsInteger := NaklNo;
     quWork.ParamByName('UserNo').AsInteger := Data.UserNo;
     quWork.ExecSQL;
   end;
   //---------------------------------------------------------------------

   if dmDataModule.PrintingMode = 0 then
    quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo
   else
    quSelfPost.ParamByName('PostNo').AsInteger:= dmDataModule.NaklRKassaSenderNo;
   quSelfPost.Open;

   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.ParamByName('ReceiverName').AsString:=dmDataModule.NaklRKassaReceiverName;
   quNaklR.Open;

   quPostContracts.Close;
   quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
   quPostContracts.Open;
   fmGetSpravka2.cbxDogovor.Items.Clear;
     while not quPostContracts.Eof do
       begin
//   fmGetSpravka2.edDogovor.Text:=format('%s № %s от %s',
//                                        [quNaklRDogovorName.AsString,
//                                         quNaklRDogovorNo.AsString,
//                                         quNaklRDateDogovor.AsString]);
       fmGetSpravka2.cbxDogovor.Items.Add(Format('%s № %s от %s',
                              [quPostContractsNameContract.AsString,
                               quPostContractsNomContract.AsString,
                               quPostContractsDateContract.AsString]));
          quPostContracts.Next;
       end;
    if fmGetSpravka2.cbxDogovor.Items.Count > 0 then fmGetSpravka2.cbxDogovor.Text := fmGetSpravka2.cbxDogovor.Items[0];

   //frxReport1.Title:='Расх. нак. '+quNaklRNameLong.AsString;

   fmGetSpravka2.ShowModal;

   fmPrintNaklRNal.PrintAkziz:=False;
   fmPrintNaklRNal.SummaNDS:=0;
   fmPrintNaklRNal.SummaNakl:=0;
   fmPrintNaklRNal.SummaTara:=0;

   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.Open;
   while not quRashod.Eof do
    begin
     if (quRashodPrintAkziz.AsInteger=1) then
     fmPrintNaklRNal.PrintAkziz:=True;
     fmPrintNaklRNal.Kol:=fmPrintNaklRNal.Kol+quRashodKol.AsFloat;
     fmPrintNaklRNal.SummaNDS:=fmPrintNaklRNal.SummaNDS+(quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat));
     fmPrintNaklRNal.SummaNakl:=fmPrintNaklRNal.SummaNakl+quRashodKol.AsFloat*quRashodPriceOut.AsFloat;
     fmPrintNaklRNal.quRashod.Next;
    end;
   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
{   if (quNaklRTipTara.AsInteger>=3) and (quNaklRBuh.AsInteger<>3) then
    begin
     NamePriceWithNDS:='Ціна ПДВ';
     quRashodTara.ParamByName('PercentNDS').AsFloat:=dmDataModule.PercentNDS
    end
   else
    begin}
     NamePriceWithNDS:='Ціна без ПДВ';
     quRashodTara.ParamByName('PercentNDS').AsFloat:=0;
//    end;
   quRashodTara.Open;
   while not quRashodTara.Eof do
    begin
     fmPrintNaklRNal.SummaTara:=fmPrintNaklRNal.SummaTara+quRashodTaraKol.AsFloat*quRashodTaraPrice.AsFloat;
     fmPrintNaklRNal.quRashodTara.Next;
    end;

   if fmGetSpravka2.cbTitle.Checked then
    begin
//     fmPrintNaklRNal.SummaNakl:=quNaklRSumma.AsCurrency;
 //    fmPrintNaklRNal.SummaNDS:=quNaklRSumma.AsCurrency/6;
    end;
//   fmPrintNaklRNal.SummaNakl:=fmPrintNaklRNal.SummaNakl+quNaklRSummaTara.AsCurrency;
   if dmDataModule.PrintingMode = 0 then
    frxReport1.LoadFromFile(PathFR3+'RashNakl0.fr3')
   else
    frxReport1.LoadFromFile(PathFR3+'RashNaklKassa0.fr3') ;
   frxReport1.PrepareReport(true);
   if not quRashodTara.IsEmpty then
    Begin
     frxReport1.LoadFromFile(PathFR3+'RashNakl1.fr3');
     frxReport1.PrepareReport(False);
    end;

   if dmDataModule.PrintingMode = 0 then
    frxReport1.LoadFromFile(PathFR3+'RashNakl3.fr3')
   else
    frxReport1.LoadFromFile(PathFR3+'RashNaklKassa3.fr3');
   frxReport1.PrepareReport(False);
   frxReport1.ShowPreparedReport;
   Screen.Cursor:=crDefault;
   //frxReport1.ShowReport;
   lReturnPrint := (not quRashodTara.IsEmpty) or (quNaklRSummaSaleTara.AsFloat > 0);
  end;
 finally
 Screen.Cursor:=crDefault;
 fmPrintNaklRNal.quNaklR.Close;
 fmPrintNaklRNal.quRashod.Close;
 fmPrintNaklRNal.quPostContracts.Close;

 fmGetSpravka2.Free;
 fmPrintNaklRNal.Free;
 end;
 if lReturnPrint then PrintNaklTaraReturn(NaklNo);
end;

procedure TfmPrintNaklRNal.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='FirmName' then
  begin
   ParValue:=quSelfPostNameLong.AsString;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='FirmData' then
  begin
   ParValue:=quSelfPostAddress.AsString;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='LicenseNo' then
  begin
   ParValue:='Лицензия '+ quSelfPostLicenseNo.AsString;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Spravka1' then
  begin
   ParValue:='Основание: '+fmGetSpravka2.cbxDogovor.Text;
   if (fmGetSpravka2.cbTitle.Checked) or (dmDataModule.PrintingMode = 2) then
    ParValue:='';
  end;

 if ParName='Spravka2' then
  begin
   ParValue:='Транспорт: '+fmGetSpravka2.edTransport.Text;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;


 if ParName='От кого:' then
  begin
   ParValue:='От кого:';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='NaklNomDate' then
  begin
   ParValue:='Расходная накладная № '+quNaklRNom.AsString+' от '+
              quNaklRDateNakl.AsString;
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

  if ParName='NameBank' then
   begin
    if quNaklRBuh.AsInteger=2 then
     ParValue:=''
    else
     ParValue:='*'
   end;

  if ParName='SummaReal' then
   begin
    ParValue:='';
    if fmGetSpravka2.cbTitle.Checked then
     begin
      ParValue:='Код № '+format('%d/%.2d',[Trunc(quNaklRSumma.AsFloat),
                                           Round(Frac(quNaklRSumma.AsFloat)*100)]);
     end;
   end;
///>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    if ParName='Summa' then
  ParValue:=RoundTo(SummaNakl+0.00000001,-2) +SummaTara;

 if ParName='SummaBreak' then
  if quNaklRSummaBreak.AsFloat>0 then
   ParValue:=format('Сумма боя %.2f',[quNaklRSummaBreak.AsFloat])
  else
   ParValue:='';

 if ParName='SummaTara' then
  begin
   ParValue:='';
{   if quNaklRSummaTara.AsCurrency> 0 then}
    if not quRashodTara.IsEmpty then
    ParValue:=format('Возвратная тара %.2n',[SummaTara]{[quNaklRSummaTara.AsCurrency]})
   else
    ParValue:='';
  end;

 if ParName='SummaWithOutNDS' then
  begin
   ParValue:=RoundTo(SummaNakl+0.00000001,-2)-RoundTo(SummaNDS,-2);
   //if quNaklRTipTara.AsInteger<>3 then
//   ParValue:=ParValue-quNaklRSummaTara.AsCurrency;
  end;

 if ParName='NDS' then
  ParValue:=RoundTo(SummaNDS,-2);

 if ParName='SummaString' then
  ParValue:=IntToString(Trunc(SummaNakl))+format('грн. %.2d коп',[Round(Frac(RoundTo(SummaNakl+0.00000001,-2))*100)]);

 if ParName='KolString' then
  ParValue:=format('%.2n (%s)',[Kol,IntToString(Trunc(Kol))]);

 if ParName='Отпустил' then
  begin
   ParValue:='Отпустил____________________';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Должность' then
  begin
    ParValue:='';
  end;

 if ParName='ФИО2' then
  begin
    ParValue:='';
  end;

 if ParName='Получил' then
  begin
   ParValue:='Получил____________________';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='фио' then
  begin
   ParValue:='/Ф.И.О/';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Akciz' then
  begin
   ParValue:='';
   if PrintAkziz then
    ParValue:='Акцизный сбор уплачен производителем';
  end;
 //>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  if ParName='NamePriceWithNDS' then
  ParValue:=NamePriceWithNDS;
 if ParName='linfin' then
  ParValue:=quRashod.RecordCount;

  {if ParName='DateNakl' then
  begin
   ParValue:=quNaklRDateNakl.AsVariant;
  end;  }

 if ParName='Служба' then
   ParValue:=quNaklRServiceName.AsString;

 if ParName='НомерНалоговой' then
   ParValue:='';

 if ParName='МестоСоставления' then
  ParValue:=fmPrintNaklRNal.PlaceCreation;

end;

procedure TfmPrintNaklRNal.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='Summa' then
  ParValue:=SummaNakl+SummaTara;

 if ParName='SummaBreak' then
  if quNaklRSummaBreak.AsFloat>0 then
   ParValue:=format('Сумма боя %.2f',[quNaklRSummaBreak.AsFloat])
  else
   ParValue:='';

 if ParName='SummaTara' then
  begin
   ParValue:='';
{   if quNaklRSummaTara.AsCurrency> 0 then}
    if not quRashodTara.IsEmpty then
    ParValue:=format('Возвратная тара %.2n',[SummaTara]{[quNaklRSummaTara.AsCurrency]})
   else
    ParValue:='';
  end;

 if ParName='SummaWithOutNDS' then
  begin
   ParValue:=SummaNakl-SummaNDS;
   //if quNaklRTipTara.AsInteger<>3 then
//   ParValue:=ParValue-quNaklRSummaTara.AsCurrency;
  end;

 if ParName='NDS' then
  ParValue:=SummaNDS;

 if ParName='SummaString' then
  ParValue:=IntToString(Trunc(SummaNakl))+format('грн. %.2d коп',[Round(Frac(SummaNakl)*100)]);

 if ParName='KolString' then
  ParValue:=format('%.2n (%s)',[Kol,IntToString(Trunc(Kol))]);

 if ParName='Отпустил' then
  begin
   ParValue:='Отпустил____________________';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Получил' then
  begin
   ParValue:='Получил____________________';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='фио' then
  begin
   ParValue:='/Ф.И.О/';
   if fmGetSpravka2.cbTitle.Checked then
    ParValue:='';
  end;

 if ParName='Akciz' then
  begin
   ParValue:='';
   if PrintAkziz then
    ParValue:='Акцизный сбор уплачен производителем';
  end;

end;

procedure TfmPrintNaklRNal.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='NamePriceWithNDS' then
  ParValue:=NamePriceWithNDS;
 if ParName='linfin' then
  ParValue:=quRashod.RecordCount;
end;

end.
