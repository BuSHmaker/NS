unit PrintNakl2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxDBSet, Db, DBTables, frxClass, StdCtrls;

type
  TfmPrintNakl2 = class(TForm)
    quPrihodTara: TQuery;
    dsPrihodTara: TDataSource;
    quPrihodTaraKol: TBCDField;
    quPrihodTaraPrice: TBCDField;
    quPrihodTaraNameTara: TStringField;
    frxDBPrihodTara: TfrxDBDataset;
    quNaklP: TQuery;
    quNaklPDateNakl: TDateTimeField;
    quNaklPNom: TIntegerField;
    quNaklPNameLong: TStringField;
    quNaklPSummaTara: TBCDField;
    quPrihodTaraPriceWithOutNDS: TFloatField;
    quPrihodTaraSummaWithOutNDS: TFloatField;
    quMyPost: TQuery;
    quMyPostNameLong: TStringField;
    quMyPostOKPO: TStringField;
    quMyPostCodeNDS: TStringField;
    quMyPostNoSvidNDS: TStringField;
    quMyPostAddress: TStringField;
    quMyPostPhone: TStringField;
    quNaklPCodeNDS: TStringField;
    quNaklPNoSvidNDS: TStringField;
    quNaklPAddress: TStringField;
    quNaklPPhone: TStringField;
    quLimitDolgTara: TQuery;
    dsLimitDolgTara: TDataSource;
    frxDBLimitDolgTara: TfrxDBDataset;
    quLimitDolgTaraPostNo: TSmallintField;
    quLimitDolgTaraName: TStringField;
    quLimitDolgTaraNameTara: TStringField;
    quLimitDolgTaraKol: TBCDField;
    quRashodBreak: TQuery;
    quRashodBreakKolBreak: TBCDField;
    quRashodBreakKolSub: TBCDField;
    quRashodBreakKolAdd: TBCDField;
    quRashodBreakPrice: TBCDField;
    quRashodBreakNameTovar: TStringField;
    quRashodBreakEdIzm: TStringField;
    dsRashodBreak: TDataSource;
    quRashodBreakTovarNo: TSmallintField;
    quNaklRBreak: TQuery;
    quNaklRBreakNom: TIntegerField;
    quNaklRBreakDateNakl: TDateTimeField;
    quNaklRBreakNameLong: TStringField;
    quNaklRBreakAddress: TStringField;
    quPostContracts: TQuery;
    quPostContractsNameContract: TStringField;
    quPostContractsNomContract: TStringField;
    quPostContractsDateContract: TDateTimeField;
    frxDBNaklP: TfrxDBDataset;
    frxDBMyPost: TfrxDBDataset;
    frxDBNaklRBreak: TfrxDBDataset;
    quPrihod: TQuery;
    dsPrihod: TDataSource;
    frxDBPrihodTovar: TfrxDBDataset;
    quPrihodKol: TBCDField;
    quPrihodPrice: TBCDField;
    quPrihodNameTovar: TStringField;
    quPrihodPriceWithOutNDS: TFloatField;
    quPrihodSummaWithOutNDS: TFloatField;
    quNaklPSumma: TBCDField;
    quLimitDolgTaraAddress: TStringField;
    quLimitDolgTaraAddressNo: TSmallintField;
    GroupBox1: TGroupBox;
    quNaklRRet: TQuery;
    quRashodRet: TQuery;
    quRashodTaraRet: TQuery;
    frxDBDataset1: TfrxDBDataset;
    frxDBDataset2: TfrxDBDataset;
    frxDBDataset3: TfrxDBDataset;
    quNaklRRetNom: TStringField;
    quNaklRRetDateNakl: TDateTimeField;
    quNaklRRetNameLong: TStringField;
    quRashodRetNameTovar: TStringField;
    quRashodRetKol: TBCDField;
    quRashodRetPriceOut: TBCDField;
    quRashodTaraRetNameTara: TStringField;
    quRashodTaraRetKol: TBCDField;
    quRashodTaraRetPrice: TBCDField;
    quNaklRRetSummaOut: TBCDField;
    quRashodRetVidName: TStringField;
    quRashodRetEdIzm: TStringField;
    quNaklRRetSummaRetTara: TBCDField;
    quNaklRRetSummaSaleTara: TBCDField;
    GroupBox2: TGroupBox;
    quNaklR: TQuery;
    quNaklRAddress: TStringField;
    quNaklRPhone: TStringField;
    quNaklRCodeNDS: TStringField;
    quNaklRNoSvidNDS: TStringField;
    quNaklRNameLong: TStringField;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quSelfPost: TQuery;
    quRashod: TQuery;
    quPostContracts2: TQuery;
    quNaklRDateNaklRet: TDateTimeField;
    quNaklRNomRet: TStringField;
    quRashodTaraRetEdIzm: TStringField;
    quRashodTaraRetTipTara: TSmallintField;
    quContracts: TQuery;
    quNaklRRetPostNo: TSmallintField;
    quContractsNameContract: TStringField;
    quContractsNomContract: TStringField;
    quContractsDateContract: TDateTimeField;
    frxReport2: TfrxReport;
    frxReport3: TfrxReport;
    quPostContracts2NameContract: TStringField;
    quPostContracts2NomContract: TStringField;
    quPostContracts2DateContract: TDateTimeField;
    quPostContracts2FullNameContract: TStringField;
    quWork: TQuery;
    quSelfPostAddress: TStringField;
    quSelfPostPhone: TStringField;
    quSelfPostCodeNDS: TStringField;
    quSelfPostNoSvidNDS: TStringField;
    quSelfPostNameLong: TStringField;
    quRashodDateNakl: TDateTimeField;
    quRashodKol: TBCDField;
    quRashodPrice: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodReason: TStringField;
    quRashodTip: TSmallintField;
    quRashodRasNo: TSmallintField;
    quNaklR2: TQuery;
    quRashod2: TQuery;
    quNaklR2Address: TStringField;
    quNaklR2Phone: TStringField;
    quNaklR2CodeNDS: TStringField;
    quNaklR2NoSvidNDS: TStringField;
    quNaklR2NameLong: TStringField;
    quNaklR2Nom: TIntegerField;
    quNaklR2DateNakl: TDateTimeField;
    quNaklR2DateNaklRet: TStringField;
    quNaklR2NomRet: TStringField;
    quRashod2DateNakl: TDateTimeField;
    quRashod2Reason: TStringField;
    quRashod2NameTovar: TStringField;
    quRashod2EdIzm: TStringField;
    quRashod2Kol: TBCDField;
    quRashod2Price: TBCDField;
    quRashod2PriceWithOutNDS: TFloatField;
    quRashod2Tip: TSmallintField;
    quRashod2RasNo: TSmallintField;
    quRashod2TipNDS: TSmallintField;
    quRashodRetPriceWithOutNDS: TFloatField;
    quRashodTaraRetPriceWithOutNDS: TFloatField;
    quRashodTipNDS: TSmallintField;
    quRashodCodeUKT: TStringField;
    quRashod2CodeUKT: TStringField;
    quRashodBreakPriceWithOutNDS: TFloatField;
    frxDBDataset4: TfrxDBDataset;
    frxReport4: TfrxReport;
    quRashodRetSeriesNumber: TStringField;
    quRashodRetInventoryNumber: TStringField;
    quNaklRRetAddress: TStringField;
    quNaklRRetAddress2: TStringField;
    quNaklRRetPhone: TStringField;
    quContracts_: TQuery;
    quContracts_NameContract: TStringField;
    quContracts_NomContract: TStringField;
    quContracts_DateContract: TDateTimeField;
    frxContracts_: TfrxDBDataset;
    frxReport1: TfrxReport;
    quNaklRRetMFO: TStringField;
    quNaklRRetOKPO: TStringField;
    quNaklRRetRS: TStringField;
    quMyPostMFO: TStringField;
    quMyPostRS: TStringField;
    frxReport5: TfrxReport;
    frxReport6: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quPrihodTaraCalcFields(DataSet: TDataSet);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quPrihodCalcFields(DataSet: TDataSet);
    procedure frxReport5GetValue(const VarName: String;
      var Value: Variant);
    procedure frxReport6GetValue(const VarName: String;
      var Value: Variant);
    procedure frxReport4GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
    CodNds:string [12];
    MyCodNds:string [12];
    SummaWithOutNDS,SummaOut:Currency;
    SummaWithOutNDST,SummaOutT,Kol:Currency;
    SumRet, SumRetNds, SumRetTara:double;
    SumRetWithOutNDS_0, SumRetWithOutNDS_No:double;
    formattedDateTime, FIO:string;

    SumNakl,SumNDS:double;
  public
    { Public declarations }
  end;

var
  fmPrintNakl2: TfmPrintNakl2;
  procedure PrintNaklPAsNaklRTara(NaklNo:integer);
  procedure PrintNaklPAsNaklRNaklogTara(NaklNo:integer);
  procedure PrintLimitDolgTara;
  procedure PrintActBreak(NaklNo:integer);
  procedure PrintNaklRRet(NaklNo:integer);
  procedure PrintNaklNDSRet(NaklR_NaklNo,NaklRRet_NaklNo:integer);
implementation

uses GetSpravka3, data, Utils, GetSpravka, Math, NaklNDS2011, DataPrint,SelectItem0;

{$R *.DFM}

procedure PrintNaklPAsNaklRTara(NaklNo:integer);
begin
  fmPrintNakl2:=TfmPrintNakl2.Create(Application);
  fmGetSpravka3:=TfmGetSpravka3.Create(Application);
  try
  with fmPrintNakl2 do
   begin
    quNaklP.ParamByName('NaklNo').AsInteger:=NaklNo;
    quNaklP.Open;
    quPrihodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
    quPrihodTara.Open;
    quPrihod.ParamByName('NaklNo').AsInteger:=NaklNo;
    quPrihod.Open;
    SummaWithOutNDS:=quNaklPSummaTara.AsCurrency/1.2;
    SummaOut:=quNaklPSummaTara.AsCurrency;

    SummaWithOutNDST:=quNaklPSumma.AsCurrency/1.2;
    SummaOutT:=quNaklPSumma.AsCurrency;


     quPostContracts.Close;
     quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
     quPostContracts.Open;
     fmGetSpravka3.cbxDogovor.Items.Clear;
     while not quPostContracts.Eof do
       begin
          fmGetSpravka3.cbxDogovor.Items.Add(Format('%s № %s от %s',
                              [quPostContractsNameContract.AsString,
                               quPostContractsNomContract.AsString,
                               quPostContractsDateContract.AsString]));
          quPostContracts.Next;
       end;
    if fmGetSpravka3.cbxDogovor.Items.Count > 0 then fmGetSpravka3.cbxDogovor.Text := fmGetSpravka3.cbxDogovor.Items[0];
    fmGetSpravka3.ShowModal;
    ChDir(ExtractFilePath(ParamStr(0)));
    if quPrihodTara.IsEmpty then
       frxReport1.LoadFromFile(PathFR3+'NaklPAsNaklRTovar0.fr3')
    else
       frxReport1.LoadFromFile(PathFR3+'NaklPAsNaklRTara0.fr3');
    frxReport1.ShowReport;
   end;
  finally
  fmPrintNakl2.quPrihodTara.Close;
  fmPrintNakl2.quPostContracts.Close;
  fmGetSpravka3.Free;
  fmPrintNakl2.Free;
  end;
end;

procedure TfmPrintNakl2.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='Spravka' then
  ParValue:=fmGetSpravka3.cbxDogovor.Text;

 if ParName='FirmName' then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select NameLong from Post where PostNo=:PostNo');
   dmDataModule.quWork.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quWork.Open;
   ParValue:=dmDataModule.quWork.Fields[0].AsString;
   dmDataModule.quWork.Close;
  end;

 if ParName='SummaStr' then
  begin
   ParValue:=IntToString(Trunc(quNaklPSummaTara.AsCurrency))+' грн. '+
    format('%.2d коп.',[Round(Frac(quNaklPSummaTara.AsCurrency)*100)]);
  end;
 if ParName='SummaStrT' then
  begin
   ParValue:=IntToString(Trunc(quNaklPSumma.AsCurrency))+' грн. '+
    format('%.2d коп.',[Round(Frac(quNaklPSumma.AsCurrency)*100)]);
  end;


 if ParName='SummaWithOutNDS' then
  ParValue:=SummaWithOutNDS;

 if ParName='SummaOut' then
  begin
   ParValue:=SummaOut;
  end;
 if ParName='SummaNDS' then
  begin
   ParValue:=SummaOut-SummaWithOutNDS;
  end;
   if ParName='SummaWithOutNDST' then
  ParValue:=SummaWithOutNDST;

 if ParName='SummaOutT' then
  begin
   ParValue:=SummaOutT;
  end;
 if ParName='SummaNDST' then
  begin
   ParValue:=SummaOutT-SummaWithOutNDST;
  end;


end;

procedure PrintNaklPAsNaklRNaklogTara(NaklNo:integer);
begin
  fmPrintNakl2:=TfmPrintNakl2.Create(Application);
  fmGetSpravka:=TfmGetSpravka.Create(Application);
  try
  with fmPrintNakl2 do
   begin
    quNaklP.ParamByName('NaklNo').AsInteger:=NaklNo;
    quNaklP.Open;

    quMyPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
    quMyPost.Open;

    CodNds:=quNaklPCodeNds.AsString;
    while Length(CodNds)<12 do CodNds:=' '+CodNds;

    MyCodNds:=quMyPostCodeNds.AsString;
    while Length(MyCodNds)<12 do MyCodNds:=' '+MyCodNds;

    quPrihodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
    quPrihodTara.Open;

    SummaOut:=quNaklPSummaTara.AsCurrency;
    SummaWithOutNDS:=quNaklPSummaTara.AsCurrency/1.2;


    // Надо ли писать что-то о договоре

     quPostContracts.Close;
     quPostContracts.ParamByName('NaklNo').AsInteger:=NaklNo;
     quPostContracts.Open;
     fmGetSpravka.cbxDogovor.Items.Clear;
     while not quPostContracts.Eof do
       begin
          fmGetSpravka.cbxDogovor.Items.Add(Format('%s № %s от %s',
                              [quPostContractsNameContract.AsString,
                               quPostContractsNomContract.AsString,
                               quPostContractsDateContract.AsString]));
          quPostContracts.Next;
       end;
    if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.Text := fmGetSpravka.cbxDogovor.Items[0];

    fmGetSpravka.ShowModal;
    ChDir(ExtractFilePath(ParamStr(0)));
    frxReport2.LoadFromFile(PathFR3+'NalogNaklTara0.fr3');
    frxReport2.ShowReport;
   end;
  finally
  fmPrintNakl2.quPostContracts.Close;
  fmPrintNakl2.quPrihodTara.Close;
  fmGetSpravka.Free;
  fmPrintNakl2.Free;

  end;

end;

procedure TfmPrintNakl2.quPrihodTaraCalcFields(DataSet: TDataSet);
begin
 quPrihodTaraSummaWithOutNDS.AsFloat:=quPrihodTaraKol.AsFloat*quPrihodTaraPriceWithOutNDS.AsFloat;
end;

procedure TfmPrintNakl2.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 //Для налоговой
 if ParName='Spravka' then
  ParValue:=fmGetSpravka.cbxDogovor.Text;

 if Copy(ParName,1,7)='CodeNDS' then
  begin
   ParValue:=CodNds[StrToInt(Copy(ParName,8,2))];
  end;

 if Copy(ParName,1,9)='MyCodeNDS' then
  begin
   ParValue:=MyCodNds[StrToInt(Copy(ParName,10,2))];
  end;


 if ParName='FormaOplat' then
  ParValue:=fmGetSpravka.cbForma.Text;

 if ParName='SummaWithOutNDS' then
  ParValue:=SummaWithOutNDS;

 if ParName='SummaOut' then
  ParValue:=SummaOut;
end;

procedure PrintLimitDolgTara;
begin
 fmPrintNakl2:=TfmPrintNakl2.Create(Application);
 try
 with fmPrintNakl2 do
  begin
   quLimitDolgTara.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport3.LoadFromFile(PathFR3+'LimitDolgTara0.fr3');
   frxReport3.ShowReport;
  end;
 finally
 fmPrintNakl2.quLimitDolgTara.Close;
 fmPrintNakl2.Free;
 end;
end;

procedure PrintActBreak(NaklNo:integer);
begin
 fmPrintNakl2:=TfmPrintNakl2.Create(Application);
 try
 with fmPrintNakl2 do
  begin
   quMyPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quMyPost.Open;
   SumNDS:=0; SumNakl:=0;
   quNaklRBreak.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklRBreak.Open;
   quRashodBreak.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashodBreak.Open;

   quRashodBreak.First;
   while not quRashodBreak.Eof do
    begin
     SumNDS:=SumNDS+((quRashodBreakKolBreak.AsFloat+quRashodBreakKolSub.AsFloat-quRashodBreakKolAdd.AsFloat)*(quRashodBreakPrice.AsFloat-quRashodBreakPriceWithOutNDS.AsFloat));
     SumNakl:=SumNakl+((quRashodBreakKolBreak.AsFloat+quRashodBreakKolSub.AsFloat-quRashodBreakKolAdd.AsFloat)*quRashodBreakPrice.AsFloat);
     quRashodBreak.Next;
    end;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport4.LoadFromFile(PathFR3+'ActBreak.fr3');
   frxReport4.ShowReport;
  end;
 finally
 fmPrintNakl2.quMyPost.Close;
 fmPrintNakl2.quNaklRBreak.Close;
 fmPrintNakl2.quRashodBreak.Close;
 fmPrintNakl2.Free;
 end;
end;

procedure TfmPrintNakl2.quPrihodCalcFields(DataSet: TDataSet);
begin
 quPrihodSummaWithOutNDS.AsFloat:=quPrihodKol.AsFloat*quPrihodPriceWithOutNDS.AsFloat;
end;

procedure PrintNaklRRet(NaklNo:integer);
var
  i: integer;
begin
 fmGetSpravka3:=TfmGetSpravka3.Create(Application);
 fmPrintNakl2:=TfmPrintNakl2.Create(Application);

 i:=SelectItem('Печать',['Обычная','Оборудование','Акт возврата оборудования Карлсберг']);
 try
 with fmPrintNakl2 do
  begin
   if ((i=0) or (i=1)) then
    begin
     quNaklRRet.ParamByName('NaklNo').AsInteger:=NaklNo;
     quNaklRRet.Open;
     quRashodRet.ParamByName('NaklNo').AsInteger:=NaklNo;
     quRashodRet.Open;
     quRashodTaraRet.ParamByName('NaklNo').AsInteger:=NaklNo;
     quRashodTaraRet.Open;
     quMyPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
     quMyPost.Open;
     quContracts.ParamByName('PostNo').AsInteger:=quNaklRRetPostNo.AsInteger;
     quContracts.Open;

     fmGetSpravka3.cbxDogovor.Items.Clear;
     while not quContracts.Eof do
      begin
       fmGetSpravka3.cbxDogovor.Items.Add(Format('%s № %s от %s',
                                [quContractsNameContract.AsString,
                                 quContractsNomContract.AsString,
                                 quContractsDateContract.AsString]));
       quContracts.Next;
      end;
      if fmGetSpravka3.cbxDogovor.Items.Count > 0 then
       fmGetSpravka3.cbxDogovor.ItemIndex:=0;

     fmGetSpravka3.ShowModal;

     Kol:=0;
     SumRetNDS:=0;
     SumRettara:=0;
     quRashodRet.First;
     while not quRashodRet.Eof do
      begin
       Kol:=Kol+quRashodRetKol.AsCurrency;
       SumRetNDS:= SumRetNDS + (quRashodRetPriceOut.Asfloat -quRashodRetPriceWithOutNDS.AsFloat)*quRashodRetKol.AsFloat;
       quRashodRet.Next;
      end;
     quRashodTaraRet.First;
     while not quRashodTaraRet.Eof do
      begin
       Kol:=Kol+quRashodTaraRetKol.AsCurrency;
       SumRetTara:= quRashodTaraRetPrice.AsFloat *quRashodTaraRetKol.AsFloat;
    //   if (quRashodTaraRetTipTara.AsInteger = 3) then
    //     SumRetNDS:= SumRetNDS + (quRashodTaraRetPrice.AsFloat - quRashodTaraRetPriceWithOutNDS.AsFloat)*quRashodTaraRetKol.AsFloat;
       quRashodTaraRet.Next;
      end;

     SummaOut:=quNaklRRetSummaOut.AsCurrency;

     if (i=0) then
       frxReport5.LoadFromFile(Data.PathFR3+'NaklRRet0.fr3',True);
     if (i=1) then
       frxReport5.LoadFromFile(Data.PathFR3+'NaklRRet1.fr3',True);

     frxReport5.ShowReport();
    end;
   if i=2 then
    begin
     quNaklRRet.ParamByName('NaklNo').AsInteger:=NaklNo;
     quNaklRRet.Open;
     quMyPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
     quMyPost.Open;
     quContracts_.ParamByName('NaklNo').AsInteger:=NaklNo;
     quContracts_.Open;
     quRashodRet.ParamByName('NaklNo').AsInteger:=NaklNo;
     quRashodRet.Open;

     frxReport6.LoadFromFile(Data.PathFR3+'ActCarlsbergRet0.fr3',True);
     frxReport6.ShowReport();

    end;
  end;
 finally
 fmPrintNakl2.quNaklRRet.Close;
 fmPrintNakl2.quRashodRet.Close;
 fmPrintNakl2.quRashodTaraRet.Close;
 fmPrintNakl2.quMyPost.Close;
 fmPrintNakl2.quContracts.Close;
 fmPrintNakl2.quContracts_.Close;
 fmPrintNakl2.Free;
 fmGetSpravka3.Free;
 end;
end;

procedure TfmPrintNakl2.frxReport5GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='PrintTitle' then
  begin
   if quRashodTaraRet.RecordCount > 0  then
    Value:=true
   else
   Value:=false
  end;

 if VarName='SummaStr' then
  begin
   Value:=IntToStringUkr(Trunc(quNaklRRetSummaOut.AsCurrency))+' грн. '+
    format('%.2d коп.',[Round(Frac(quNaklRRetSummaOut.AsCurrency)*100)]);
  end;

 if VarName='SummaWithOutNDS' then
  begin
   Value:=quNaklRRetSummaOut.AsCurrency - RoundTo(SumRetNDS,-2) - SumRetTara;
  end;

 if VarName='NDS' then
  begin
   Value:= RoundTo(SumRetNDS,-2);
  end;
 if VarName='Osnovanie' then
  begin
   Value:=fmGetSpravka3.cbxDogovor.Text;
  end;

  if VarName='KolStr' then
   Value:=format('Кількість одиниць %f ( %s)',[Kol,IntToStringUkr(Trunc(Kol))]);
end;

// ******************************************************************************
// Печать корректировок
// ******************************************************************************
procedure PrintNaklNDSRet(NaklR_NaklNo,NaklRRet_NaklNo:integer);
const Digit: set of Char=['1'..'9', '0'];
Var
 i: integer;
 TmpStr: string;
 DT1,DT2,DT3:TDateTime;
begin
 fmGetSpravka:=TfmGetSpravka.Create(Application);
 fmPrintNakl2:=TfmPrintNakl2.Create(Application);

 GetDatesForNalog(DT1,DT2,DT3);

 try
 with fmPrintNakl2 do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.Open;
   FIO:=quWork.FieldByName('FIO').AsString;
   quWork.Close;

   if NaklRRet_NaklNo >= 0 then    //корректировка к возвратной накладной
    begin
     quNaklR.ParamByName('NaklR_NaklNo').AsInteger:=NaklR_NaklNo;
     quNaklR.ParamByName('NaklRRet_NaklNo').AsInteger:=NaklRRet_NaklNo;
     quRashod.ParamByName('NaklR_NaklNo').AsInteger:=NaklR_NaklNo;
     quRashod.ParamByName('NaklRRet_NaklNo').AsInteger:=NaklRRet_NaklNo;
    end
   else //корректировка к расходной накладной с боем, недовозом, излишками
    begin
     quNaklR.SQL := quNaklR2.SQL;
     quRashod.SQL := quRashod2.SQL;
     quNaklR.ParamByName('NaklR_NaklNo').AsInteger:=NaklR_NaklNo;
     quRashod.ParamByName('NaklR_NaklNo').AsInteger:=NaklR_NaklNo;
    end;

   quNaklR.Open;

   if (quNaklRDateNaklRet.AsDateTime >= DT1) then
    quRashod.ParamByName('Tip').Asinteger:=2012
   else
    quRashod.ParamByName('Tip').Asinteger:=2011;

   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;

   quSelfPost.Open;
   quRashod.Open;

   SumRet:=0;
   SumRetNDS:=0;
   SumRetWithOutNDS_0 :=0;
   SumRetWithOutNDS_No:=0;

   quRashod.First;
    while not quRashod.Eof do
    begin
     SumRet:=SumRet+(quRashodKol.AsFloat*quRashodPrice.AsFloat);
     case quRashodTipNDS.AsInteger of
      2: SumRetWithOutNDS_0 :=SumRetWithOutNDS_0 + quRashodPrice.AsFloat*quRashodKol.AsFloat; // тип НДС равен 0%
      3: SumRetWithOutNDS_No:=SumRetWithOutNDS_No+ quRashodPrice.AsFloat*quRashodKol.AsFloat; // тип НДС равен БезНДС
     else
      SumRetNDS:= SumRetNDS+(quRashodPrice.AsFloat-quRashodPriceWithOutNDS.AsFloat)*quRashodKol.AsFloat;
     end;
     quRashod.Next;
    end;


   quPostContracts2.Close;
   quPostContracts2.ParamByName('NaklNo').AsInteger:=NaklR_NaklNo;
   quPostContracts2.Open;
   quPostContracts2.First;
   fmGetSpravka.cbxDogovor.Items.Clear;
   while not quPostContracts2.Eof do
    begin
     fmGetSpravka.cbxDogovor.Items.Add(quPostContracts2FullNameContract.AsString);
     quPostContracts2.Next;
   end;
   if fmGetSpravka.cbxDogovor.Items.Count > 0 then fmGetSpravka.cbxDogovor.ItemIndex := 0;
   fmGetSpravka.ShowModal;

   with dmPrint do
    begin
     frxDBData1.DataSet := quRashod;
//     frxReport1.LoadFromFile(Data.PathFR3+'NaklRRetNDS2011.fr3',True);
     if (quNaklRDateNaklRet.AsDateTime >= DT1) then
       frxReport1.LoadFromFile(Data.PathFR3+'NaklRRetNDS2012.fr3',True)
     else
       frxReport1.LoadFromFile(Data.PathFR3+'NaklRRetNDS2011.fr3',True);

     frxReport1.Variables.Clear;
     frxReport1.Script.Variables['SumRet']:= RoundTo(SumRet+0.00000001,-2);
     frxReport1.Script.Variables['SumRetNDS']:= RoundTo(SumRetNDS,-2);
     frxReport1.Script.Variables['SumRetWithOutNDS']:= RoundTo(SumRet+0.00000001,-2) -RoundTo(SumRetNDS,-2);

     frxReport1.Script.Variables['SumRetWithOutNDS_0'] := RoundTo(SumRetWithOutNDS_0,-2);
     frxReport1.Script.Variables['SumRetWithOutNDS_No']:= RoundTo(SumRetWithOutNDS_No,-2);
     frxReport1.Script.Variables['SumRetWithOutNDS_20']:= RoundTo(RoundTo(SumRet+0.00000001,-2) -RoundTo(SumRetNDS,-2) - RoundTo(SumRetWithOutNDS_0,-2) -RoundTo(SumRetWithOutNDS_No,-2),-2);

     frxReport1.Script.Variables['NomNakl']:= PadLeft(quNaklRNom.AsString,7,' ');
     DateTimeToString(formattedDateTime, 'ddmmyyyy', quNaklRDateNakl.AsDateTime);
     frxReport1.Script.Variables['DateNakl']:=formattedDateTime;
     DateTimeToString(formattedDateTime, 'dd.mm.yyyy', quNaklRDateNakl.AsDateTime);
     frxReport1.Script.Variables['DateNakl2']:=formattedDateTime;
     frxReport1.Script.Variables['FIO']:=FIO;

     if NaklRRet_NaklNo >= 0 then
      begin
       for i:= 1 to length( quNaklRNomRet.AsString) do
        if (quNaklRNomRet.AsString[i] in Digit) then TmpStr:= TmpStr + quNaklRNomRet.AsString[i];

        frxReport1.Script.Variables['NomKorr']:= Copy(TmpStr+ PadLeft('',8-length(TmpStr+quNaklRNom.AsString),'0')+ quNaklRNom.AsString,1,8);
      end
     else
      begin
        frxReport1.Script.Variables['NomKorr']:= PadLeft(quNaklRNom.AsString,8,' ');
      end;
     DateTimeToString(formattedDateTime, 'dd.mm.yyyy', quNaklRDateNaklRet.AsDateTime);
     frxReport1.Script.Variables['DateKorr']:=formattedDateTime;

     frxReport1.Script.Variables['SelfName']:=quSelfPostNameLong.AsString;
     frxReport1.Script.Variables['SelfAddress']:=quSelfPostAddress.AsString;
     frxReport1.Script.Variables['SelfCodeNDS']:= PadLeft(quSelfPostCodeNDS.AsString,12,' ');
     frxReport1.Script.Variables['SelfNoSvidNDS']:=PadLeft(quSelfPostNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['SelfPhone']:=PadLeft(quSelfPostPhone.AsString,10,' ');

     frxReport1.Script.Variables['CustomerName']:=quNaklRNameLong.AsString;
     frxReport1.Script.Variables['CustomerAddress']:=quNaklRAddress.AsString;
     frxReport1.Script.Variables['CustomerCodeNDS']:=PadLeft(quNaklRCodeNDS.AsString,12,' ');
     frxReport1.Script.Variables['CustomerNoSvidNDS']:=PadLeft(quNaklRNoSvidNDS.AsString,10,' ');
     frxReport1.Script.Variables['CustomerPhone']:=PadLeft(quNaklRPhone.AsString,10,' ');

     frxReport1.Script.Variables['VidDogovor']:= fmGetSpravka.cbVid.Text;
     frxReport1.Script.Variables['FormOplat']:= fmGetSpravka.cbForma.Text;

     frxReport1.Script.Variables['NomContract']:= PadLeft('',10,' ');
     frxReport1.Script.Variables['DateContract']:= PadLeft('',8,' ');

     if ((Trim(quNaklRCodeNDS.AsString) <> '0') and (Trim(quNaklRCodeNDS.AsString) <> '')) then
      begin
       frxReport1.Script.Variables['Znak1']:= 'X';
       frxReport1.Script.Variables['Znak2']:= '';
       frxReport1.Script.Variables['Znak2_1']:= '';
       frxReport1.Script.Variables['Znak2_2']:= '';
      end
     else
      begin
       frxReport1.Script.Variables['Znak1']:= '';
       frxReport1.Script.Variables['Znak2']:= 'X';
       frxReport1.Script.Variables['Znak2_1']:= '0';
       frxReport1.Script.Variables['Znak2_2']:= '2';
      end;

     if (quNaklRDateNaklRet.AsDateTime >= StrToDate('01.01.2012')) then
      begin

       quWork.SQL.Clear;
       if NaklRRet_NaklNo >= 0 then    //корректировка к возвратной накладной
        begin
         quWork.SQL.Add('select * from NaklRRet, RashodRet,Tovar,VidTov '+
                        'where NaklRRet.NaklNo = RashodRet.NaklNo '+
                        ' and  RashodRet.TovarNo = Tovar.TovarNo '+
                        ' and  Tovar.VidNo = VidTov.VidNo '+
                        ' and  (VidTov.PrintAkziz = 1 or VidTov.IsImport=1) '+
                        ' and  RashodRet.NaklNo=:NaklRRet_NaklNo '+
                        ' and  RashodRet.Rashod_NaklNo=:NaklR_NaklNo');
         quWork.ParamByName('NaklR_NaklNo').AsInteger:=NaklR_NaklNo;
         quWork.ParamByName('NaklRRet_NaklNo').AsInteger:=NaklRRet_NaklNo;
        end
       else  //корректировка к расходной накладной с боем, недовозом, излишками
        begin
         quWork.SQL.Add('select * from Rashod,Tovar,VidTov '+
                        'where Rashod.TovarNo = Tovar.TovarNo '+
                        ' and  Tovar.VidNo = VidTov.VidNo '+
                        ' and  (VidTov.PrintAkziz = 1 or VidTov.IsImport=1) '+
                        ' and  Rashod.NaklNo=:NaklR_NaklNo '+
                        ' and  ISNULL(KolBreak,0)+ ISNULL(KolSub,0)+ ISNULL(KolAdd,0) <> 0 ');
         quWork.ParamByName('NaklR_NaklNo').AsInteger:=NaklR_NaklNo;

        end;

       quWork.Open;
       if (quWork.IsEmpty) then
         frxReport1.Script.Variables['erpn']:= ''
       else
        if ((Trim(quNaklRCodeNDS.AsString) <> '0') and (Trim(quNaklRCodeNDS.AsString) <> '')) then
          frxReport1.Script.Variables['erpn']:= 'X'
        else
          frxReport1.Script.Variables['erpn']:= ''  ;
       quWork.close;
      end
     else
      frxReport1.Script.Variables['erpn']:= ''  ;

     quPostContracts2.First;
     while not quPostContracts2.Eof do
     begin
       if quPostContracts2.FieldByName('FullNameContract').AsString = fmGetSpravka.cbxDogovor.Text then
        begin
         frxReport1.Script.Variables['NomContract']:= PadLeft(quPostContracts2NomContract.AsString,10,' ');
         DateTimeToString(formattedDateTime, 'ddmmyyyy', quPostContracts2DateContract.AsDateTime);
         frxReport1.Script.Variables['DateContract']:= formattedDateTime;
         quPostContracts2.Last;
        end;
       quPostContracts2.Next;
     end;


     frxReport1.ShowReport();
    end;
  end;

 finally
  fmPrintNakl2.quPostContracts2.Close;
  fmPrintNakl2.quNaklR.Close;
  fmPrintNakl2.quSelfPost.Close;
  fmPrintNakl2.quRashod.Close;
  fmGetSpravka.Free;
  fmPrintNakl2.Free;
 end;
end;


procedure TfmPrintNakl2.frxReport6GetValue(const VarName: String;
  var Value: Variant);
var
 s:string;
 sCodeNDS:string[12];
 i:integer;
begin
 if VarName='NalogNakl' then
  begin
   //Value:=fmGetSpravka.cbxDogovor.Text;
   s:=fmGetSpravka.cbxDogovor.Text;
   if (Pos('договор',s)>0) and
      (Pos('договором',s)=0) then
    begin
     Insert('ом',s,Pos('договор',s)+Length('договор'));
    end;
   Value:=format('вiд %s № %s за %s',[quNaklRDateNakl.AsString,
                                      quNaklRNom.AsString,
                                      s]);
  end;

 if VarName='Dogovor' then
  begin
   Value:=fmGetSpravka.cbxDogovor.Text;
  end;

 if VarName='Forma' then
  begin
   Value:=fmGetSpravka.cbForma.Text;
  end;

 if VarName='Nom' then
  begin
   Value:=quNaklRNomRet.AsString+'/'+quNaklRNom.AsString;
  end;

 if Pos('SelfCodeNDS',VarName)>0 then
  begin
   i:=StrToInt(Copy(VarName,Length('SelfCodeNDS')+1,2));
   sCodeNDS:=quSelfPostCodeNDS.AsString;
   while Length(sCodeNDS)<12 do
    sCodeNDS:=' '+sCodeNDS;
   Value:=sCodeNDS[i];
  end;

 if Pos('PostCodeNDS',VarName)>0 then
  begin
   i:=StrToInt(Copy(VarName,Length('PostCodeNDS')+1,2));
   sCodeNDS:=quNaklRCodeNDS.AsString;
   while Length(sCodeNDS)<12 do
    sCodeNDS:=' '+sCodeNDS;
   Value:=sCodeNDS[i];
  end;
end;

procedure TfmPrintNakl2.frxReport4GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='FirmName' then
  begin
   Value:=quMyPostNameLong.AsString;
  end;

 if VarName='Summa' then
  Value:=RoundTo(SumNakl +0.00000001,-2);

 if VarName='SummaWithOutNDS' then
   Value:=RoundTo(SumNakl+0.00000001,-2)-RoundTo(SumNDS,-2);

 if VarName='NDS' then
  Value:=RoundTo(SumNDS,-2);


end;

end.
