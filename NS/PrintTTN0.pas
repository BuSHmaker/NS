unit PrintTTN0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, frxClass, frxDBSet, IniFiles, RxQuery;

type
  TfmPrintTTN = class(TForm)
    quSetup: TRxQuery;
    quNaklR: TRxQuery;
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
    quNaklRNameBank: TStringField;
    quNaklRAddressFact: TStringField;
    quNaklRLicenseNo: TStringField;
    quNaklRLicenseDate: TDateTimeField;
    quNaklRLocked: TBooleanField;
    quNaklRDopNo: TStringField;
    quNaklRDateDop: TDateTimeField;
    quNaklRSummaTotal: TBCDField;
    quHodka: TRxQuery;
    quHodkaDriverName: TStringField;
    quHodkaCarName: TStringField;
    quHodkaExpeditorName: TStringField;
    quHodkaParkingAddress: TStringField;
    quGetPost: TRxQuery;
    quSetupSetupNo: TSmallintField;
    quSetupSetupName: TStringField;
    quSetupValueInt: TSmallintField;
    quSetupValueStr: TStringField;
    quSetupComment: TStringField;
    quSelf: TRxQuery;
    quRashod: TRxQuery;
    quRashodTipOrd: TSmallintField;
    quRashodTovarNo: TSmallintField;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodPriceWithOutNDS: TFloatField;
    quRashodNameTovar: TStringField;
    quRashodEdIzm: TStringField;
    quRashodLiters: TBCDField;
    quRashodKolPerPak: TBCDField;
    quRashodVidName: TStringField;
    quRashodSertificat: TStringField;
    quRashodCOLUMN12: TSmallintField;
    quRashodWeight: TBCDField;
    quRashodDateSertificat: TDateTimeField;
    quHodkaCarWeight: TIntegerField;
    quHodkaCarLength: TBCDField;
    quHodkaCarWidth: TBCDField;
    quHodkaCarHeight: TBCDField;
    quNaklRTipNDS: TSmallintField;
    quRashodNom: TIntegerField;
    quRashodDateNakl: TDateTimeField;
    quHodkaWeightOfAllGoodsInCar: TBCDField;
    quHodkaLoadCapacity: TBCDField;
    quHodkaCarrierName: TStringField;
    quHodkaCarrierOKPO: TStringField;
    procedure ReadSetup(dBaseName : String);
    procedure SetReportParam(pPathFr3:string);
  private
    { Private declarations }
    pCarrierName,pTTNText:string;
    pDay, pMonth, pYear:string;
    SummaNakl,Kol,SummaNDS,Weight,WeightFull,WeightCar, WeightOfAllGoodsInCar,LoadCapacity:double;
    Weight1,Weight2,Weight3 :double;
    TTN_1,TTN_2,TTN_3,PlaceCreation:string;
    CarrierNo, FirmNo, PrintStamp: integer;
    Shipper,Consignee: string;

  public
    { Public declarations }
  end;

var
  fmPrintTTN: TfmPrintTTN;
  procedure PrintNaklTTNew2(NaklNo:integer ; Base:string; PathFr3: string;FirstPage: boolean;LastPage: boolean);
  procedure PrintTTN_Alcogol(NaklNo:integer; Base:string; PathFr3: string;FirstPage: boolean; LastPage: boolean);
implementation

uses Utils, math, dataPrint;

{$R *.dfm}
procedure PrintNaklTTNew2(NaklNo:integer; Base:string; PathFr3: string;FirstPage: boolean; LastPage: boolean);
var
// Ini:TIniFile;
 Year,Month,Day:word;
 OldFormat : string;
 OldSeparator: char;
 DT1,DT2:TdateTime;
 TipPostCarrier,TipPostShipper,TipPostConsignee: string;
begin
 fmPrintTTN:=TfmPrintTTN.Create(Application);
 try
 with fmPrintTTN do
  begin
   ReadSetup(Base);

   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.MacroByName('DataBaseName').AsString := Base;
   quNaklR.Open;
   if length(quNaklR.FieldByName('OKPO').AsString) >= 10  then
      TipPostConsignee:= ', код за ДРФО ' // Физ лица
   else
      TipPostConsignee:= ', код за ЄДРПОУ ';  // Юр лица
   Consignee:=quNaklR.FieldByName('NameLong').AsString+ TipPostConsignee+ quNaklR.FieldByName('OKPO').AsString;

   quHodka.ParamByName('NaklNo').AsInteger:=NaklNo;
   quHodka.MacroByName('DataBaseName').AsString := Base;
   quHodka.Open;
   WeightOfAllGoodsInCar := quHodkaWeightOfAllGoodsInCar.AsFloat;
   LoadCapacity          := quHodkaLoadCapacity.AsFloat;
   WeightCar             := quHodkaCarWeight.AsFloat;
  // ParkingAddress        := quHodkaParkingAddress.AsString;

   if quHodka.FieldByName('CarrierName').IsNull then
     begin
       quGetPost.Close;
       quGetPost.ParamByName('PostNo').AsInteger:=CarrierNo;
       quGetPost.MacroByName('DataBaseName').AsString := Base;
       quGetPost.Open;
       if (quGetPost.FieldByName('TipNDS').AsInteger = 4) or (quGetPost.FieldByName('TipNDS').AsInteger = 5) then
         TipPostCarrier:= ', код за ДРФО ' // Физ лица
       else
         TipPostCarrier:= ', код за ЄДРПОУ ';  // Юр лица
       pCarrierName:=quGetPost.FieldByName('NameLong').AsString;
       quGetPost.Close;
     end
   else
     pCarrierName:=quHodka.FieldByName('CarrierName').AsString + ', код за ЄДРПОУ ' + quHodka.FieldByName('CarrierOKPO').AsString;

   quSelf.ParamByName('PostNo').AsInteger:=FirmNo;
   quSelf.MacroByName('DataBaseName').AsString := Base;
   quSelf.Open;
   if (quSelf.FieldByName('TipNDS').AsInteger = 4) or (quSelf.FieldByName('TipNDS').AsInteger = 5) then
      TipPostShipper:= ', код за ДРФО ' // Физ лица
   else
      TipPostShipper:= ', код за ЄДРПОУ ';  // Юр лица
   Shipper:=quSelf.FieldByName('NameLong').AsString+ TipPostShipper+ quSelf.FieldByName('OKPO').AsString;

   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.MacroByName('DataBaseName').AsString := Base;
   quRashod.Open;

   Kol:=0;
   SummaNDS:=0;
   SummaNakl:=0;
   Weight:=0;
   quRashod.First;
   while not quRashod.Eof do
    begin
     Kol:=Kol+quRashodKol.AsFloat;
     Weight:=Weight+quRashodWeight.AsFloat;
     SummaNDS:=SummaNDS+(quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat));
     SummaNakl:=SummaNakl+(quRashodKol.AsFloat*quRashodPriceOut.AsFloat);
     quRashod.Next;
    end;

//   WeightCar:= quHodkaCarWeight.AsFloat;
   WeightFull:= Weight + WeightCar;

   // Веса для ТТН 2025
   Weight1:= LoadCapacity + WeightCar;
   Weight2:= WeightCar    + WeightOfAllGoodsInCar;
   Weight3:= WeightCar    + Weight;
   if Weight2 > Weight1 then Weight2 := Weight1;
   if Weight3 > Weight1 then Weight3 := Weight1;

   DecodeDate(quNaklRDateNakl.AsDateTime,Year,Month,Day);
   pDay   :=Format('%.2d',[Day]);
   pMonth :=MonthToStringUkr(Month,True);
   pYear  :=Format('%.2d',[Year]);

   OldFormat:=ShortDateFormat;
   OldSeparator:=DateSeparator;
   ShortDateFormat:='dd.mm.yyyy';
   DateSeparator:='.';
   DT1:=StrToDate('14.01.2014');
   DT2:=StrToDate('01.01.2025');

   SetReportParam(PathFr3);
   if Lastpage then
       dmPrint.frxReport1.Script.Variables['DuplexControl']     := False
   else dmPrint.frxReport1.Script.Variables['DuplexControl']     := True;
   if (quNaklRDateNakl.AsDateTime < DT1) then
    dmPrint.frxReport1.LoadFromFile(PathFR3+'TTN_2013.fr3',True);
   if (quNaklRDateNakl.AsDateTime >= DT1) and (quNaklRDateNakl.AsDateTime < DT2) then
    dmPrint.frxReport1.LoadFromFile(PathFR3+'TTN_2014.fr3',True);
   if (quNaklRDateNakl.AsDateTime >= DT2) then
    dmPrint.frxReport1.LoadFromFile(PathFR3+'TTN_2025.fr3',True);
   dmPrint.frxReport1.PrepareReport(FirstPage);

   if Lastpage then begin
    dmPrint.frxReport1.ShowPreparedReport;
    dmPrint.frxReport1.Clear;
   end;

   DateSeparator:=OldSeparator;
   ShortDateFormat:=OldFormat;

  end;
 finally
 fmPrintTTN.quNaklR.Close;
 fmPrintTTN.quHodka.Close;
 fmPrintTTN.quGetPost.Close;
 fmPrintTTN.quSelf.Close;
 fmPrintTTN.quSetup.Close;
 fmPrintTTN.quRashod.Close;
 fmPrintTTN.Free;
 end;
end;



procedure PrintTTN_Alcogol(NaklNo:integer; Base:string; PathFr3: string;FirstPage: boolean; LastPage: boolean);
var
 Year,Month,Day:word;

begin
 fmPrintTTN:=TfmPrintTTN.Create(Application);
 try
 with fmPrintTTN do
  begin
   ReadSetup(Base);

   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklR.MacroByName('DataBaseName').AsString := Base;
   quNaklR.Open;
   quHodka.ParamByName('NaklNo').AsInteger:=NaklNo;
   quHodka.MacroByName('DataBaseName').AsString := Base;
   quHodka.Open;

   if quHodka.FieldByName('CarrierName').IsNull then
     begin
       quGetPost.Close;
       quGetPost.ParamByName('PostNo').AsInteger:=CarrierNo;
       quGetPost.MacroByName('DataBaseName').AsString := Base;
       quGetPost.Open;
       pCarrierName:=quGetPost.FieldByName('NameLong').AsString;
       quGetPost.Close;
     end
   else
     pCarrierName:=quHodka.FieldByName('CarrierName').AsString + ', код за ЄДРПОУ ' + quHodka.FieldByName('CarrierOKPO').AsString;

   quSelf.ParamByName('PostNo').AsInteger:=FirmNo;
   quSelf.MacroByName('DataBaseName').AsString := Base;
   quSelf.Open;

   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
   quRashod.MacroByName('DataBaseName').AsString := Base;
   quRashod.Open;
   Kol:=0;
   SummaNDS:=0;
   SummaNakl:=0;
   Weight:=0;
   quRashod.First;
   while not quRashod.Eof do
    begin
     Kol:=Kol+quRashodKol.AsFloat;
     Weight:=Weight+quRashodWeight.AsFloat;
     SummaNDS:=SummaNDS+(quRashodKol.AsFloat*(quRashodPriceOut.AsFloat-quRashodPriceWithOutNDS.AsFloat));
     SummaNakl:=SummaNakl+(quRashodKol.AsFloat*quRashodPriceOut.AsFloat);
     quRashod.Next;
    end;

   WeightCar:= quHodkaCarWeight.AsFloat;
   WeightFull:= Weight + WeightCar;

   DecodeDate(quNaklRDateNakl.AsDateTime,Year,Month,Day);
   pDay   :=Format('%.2d',[Day]);
   pMonth :=MonthToStringUkr(Month,True);
   pYear  :=Format('%.2d',[Year]);

   SetReportParam(PathFR3);
   if Lastpage then
       dmPrint.frxReport1.Script.Variables['DuplexControl']     := False
   else dmPrint.frxReport1.Script.Variables['DuplexControl']     := True;

   dmPrint.frxReport1.LoadFromFile(PathFR3+'TTN_Alcogol.fr3',True);
   dmPrint.frxReport1.PrepareReport(FirstPage);

   if Lastpage then begin
    dmPrint.frxReport1.ShowPreparedReport;
    dmPrint.frxReport1.Clear;
   end;
  end;
 finally
 fmPrintTTN.quSetup.Close;
 fmPrintTTN.quNaklR.Close;
 fmPrintTTN.quHodka.Close;
 fmPrintTTN.quSelf.Close;
 fmPrintTTN.quRashod.Close;
 fmPrintTTN.quGetPost.Close;
 fmPrintTTN.Free;
 end;
end;

procedure TfmPrintTTN.ReadSetup(dBaseName: string);
begin
 FirmNo:=0;
 CarrierNo:=0;
 quSetup.Close;
 quSetup.MacroByName('DataBaseName').AsString := dBaseName;
 quSetup.Open;
 quSetup.First;
 while not quSetup.Eof do begin
  if (quSetupSetupName.AsString = 'FirmNo') then FirmNo := quSetupValueInt.AsInteger;
  if (quSetupSetupName.AsString = 'TTN_1')  then TTN_1:= quSetupValueStr.AsString;
  if (quSetupSetupName.AsString = 'TTN_2')  then TTN_2:=quSetupValueStr.AsString;
  if (quSetupSetupName.AsString = 'TTN_3')  then TTN_3:=quSetupValueStr.AsString;
  if (quSetupSetupName.AsString = 'TTNText')then pTTNText:= quSetupValueStr.AsString;
  if (quSetupSetupName.AsString = 'CarrierNo')    then CarrierNo:=quSetupValueInt.AsInteger;
  if (quSetupSetupName.AsString = 'PrintStamp')   then PrintStamp:= quSetupValueInt.AsInteger;
  if (quSetupSetupName.AsString = 'PlaceCreation')then PlaceCreation:=quSetupValueStr.AsString;

  quSetup.Next;
 end;
 quSetup.Close;
 if  FirmNo =0 then FirmNo:= 1;
 if  CarrierNo =0 then CarrierNo:= FirmNo;
end;

procedure TfmPrintTTN.SetReportParam(pPathFR3:string);
begin
   dmPrint.frxDBDataset1.DataSet := quNaklR;
   dmPrint.frxDBDataset2.DataSet := quHodka;
   dmPrint.frxDBDataset3.DataSet := quSelf;
   dmPrint.frxDBDataset4.DataSet := quRashod;

   dmPrint.frxReport1.Variables.Clear;
   dmPrint.frxReport1.Script.Variables['SummaStr']:=IntToStringUkr(Trunc(Round(quNaklRSummaTotal.AsCurrency*100)/100))+
                        format('грн. %.2d коп',[Round(Frac(Round(quNaklRSummaTotal.AsCurrency*100)/100)*100)]);
   dmPrint.frxReport1.Script.Variables['CarrierName']:= pCarrierName;
   dmPrint.frxReport1.Script.Variables['TTNText']:= pTTNText;
   dmPrint.frxReport1.Script.Variables['Day']    := pDay;
   dmPrint.frxReport1.Script.Variables['Month']  := pMonth;
   dmPrint.frxReport1.Script.Variables['Year']   := pYear;
   dmPrint.frxReport1.Script.Variables['Summa']  := RoundTo(SummaNakl +0.00000001,-2);
   dmPrint.frxReport1.Script.Variables['NDS']    := RoundTo(SummaNDS,-2);
   dmPrint.frxReport1.Script.Variables['SummaString']   := IntToStringUkr(Trunc(RoundTo(SummaNakl +0.00000001,-2)))+format('грн. %.2d коп',[Round(Frac(RoundTo(SummaNakl+0.00000001,-2))*100)]);
   dmPrint.frxReport1.Script.Variables['SummaNDSString']:= IntToStringUkr(Trunc(RoundTo(SummaNDS,-2)))+format('грн. %.2d коп',[Round(Frac(RoundTo(SummaNDS,-2))*100)]);
   dmPrint.frxReport1.Script.Variables['KolString']     := format('%.2n (%s)',[Kol,IntToStringUkr(Trunc(Kol))]);
   dmPrint.frxReport1.Script.Variables['Kol']           := RoundTo(Kol,-3);

   // для ТТН 2014
   dmPrint.frxReport1.Script.Variables['WeightString']  := IntToStringUkr2(Trunc(RoundTo(Weight,0)))+ ' кг';
   dmPrint.frxReport1.Script.Variables['Weight']        := RoundTo(Weight/1000,-3) ;
   dmPrint.frxReport1.Script.Variables['WeightFull']    := FloatToStr(RoundTo(WeightFull,0)) ;
   dmPrint.frxReport1.Script.Variables['WeightCar']     := RoundTo(WeightCar,0) ;
   // для ТТН 2025
   dmPrint.frxReport1.Script.Variables['Weight1'] := RoundTo(Weight1/1000,-2) ;
   dmPrint.frxReport1.Script.Variables['Weight2'] := RoundTo(Weight2/1000,-2) ;
   dmPrint.frxReport1.Script.Variables['Weight3'] := RoundTo(Weight3/1000,-2) ;

   dmPrint.frxReport1.Script.Variables['Nakl']          := 'Видаткова накладна № '+IntToStr(quNaklRNom.AsInteger)+ ' від '+quNaklRDateNakl.AsString;
   dmPrint.frxReport1.Script.Variables['BuhName']       := TTN_1;
   dmPrint.frxReport1.Script.Variables['ResolutionName']:= TTN_2;
   dmPrint.frxReport1.Script.Variables['HandOverName']  := TTN_3;
   dmPrint.frxReport1.Script.Variables['PathStamp']     := pPathFR3;
   dmPrint.frxReport1.Script.Variables['PrintStamp']    := PrintStamp;
   dmPrint.frxReport1.Script.Variables['PlaceCreation'] := PlaceCreation;
   dmPrint.frxReport1.Script.Variables['ShipperName']   := Shipper;
   dmPrint.frxReport1.Script.Variables['ConsigneeName'] := Consignee;
   dmPrint.frxReport1.Script.Variables['ParkingAddress']:= quHodkaParkingAddress.AsString;

end;
end.
