unit Otchets5;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, frxDBSet, frxClass, StdCtrls, DBTables, RxQuery, GetDate0;

type
  TfmOtchets5 = class(TForm)
    quProfitOnColnPrice: TRxQuery;
    GroupBox1: TGroupBox;
    dsProfitOnColnPrice: TDataSource;
    frxDBProfitOnColnPrice: TfrxDBDataset;
    quProfitOnColnPriceNaklNo: TIntegerField;
    quProfitOnColnPriceName: TStringField;
    quProfitOnColnPriceDateNakl: TDateTimeField;
    quProfitOnColnPriceNom: TIntegerField;
    quProfitOnColnPriceSumma: TBCDField;
    quProfitOnColnPriceColnPriceName: TStringField;
    GroupBox2: TGroupBox;
    frxDBProfitOnColnPricePost: TfrxDBDataset;
    dsProfitOnColnPricePost: TDataSource;
    quProfitOnColnPricePost: TRxQuery;
    quProfitOnColnPricePostName: TStringField;
    quProfitOnColnPricePostColnPriceName: TStringField;
    quProfitOnGroupSotruds: TRxQuery;
    dsquProfitOnGroupSotruds: TDataSource;
    frxDBProfitOnGroupSotruds: TfrxDBDataset;
    GroupBox3: TGroupBox;
    quProfitOnGroupSotrudsSotrudName: TStringField;
    quProfitOnGroupSotrudsGroupSotrudName: TStringField;
    quProfitOnTovarAndSotruds: TRxQuery;
    dsProfitOnTovarAndSotruds: TDataSource;
    frxDBProfitOnTovarAndSotruds: TfrxDBDataset;
    GroupBox4: TGroupBox;
    quProfitOnTovarAndSotrudsSotrudName: TStringField;
    quProfitOnTovarAndSotrudsCompanyName: TStringField;
    quProfitOnTovarAndSotrudsNameTovar: TStringField;
    quProfitOnTovarAndSotrudsSumKol: TBCDField;
    quProfitOnGroupSotrudsNacenka: TBCDField;
    quProfitOnGroupSotrudsSumProfit: TBCDField;
    quProfitOnTovarAndSotrudsSumProfit: TBCDField;
    quProfitOnTovarAndSotrudsSumIn: TBCDField;
    quProfitOnTovarAndSotrudsNacenka: TBCDField;
    quProfitOnColnPriceNacenka: TBCDField;
    quProfitOnColnPriceSumProfit: TBCDField;
    quProfitOnColnPricePostSumProfit: TBCDField;
    quProfitOnColnPricePostNacenka: TBCDField;
    quProfitOnGroupSotrudsSumKol: TBCDField;
    quProfitOnGroupSotrudsSumOut: TBCDField;
    quProfitOnGroupSotrudsSumIn: TBCDField;
    quProfitOnGroupSotrudsGroupSotrudNo: TSmallintField;
    quProfitOnTovarAndSotrudsSumOut: TBCDField;
    quProfitOnColnPriceSumOut: TBCDField;
    quProfitOnColnPriceSumIn: TBCDField;
    quProfitOnColnPricePostSumOut: TBCDField;
    quProfitOnColnPricePostSumIn: TBCDField;
    frxReport4: TfrxReport;
    frxReport1: TfrxReport;
    GroupBox5: TGroupBox;
    quProfitOnPost: TRxQuery;
    frxDBProfitOnPost: TfrxDBDataset;
    dsProfitOnPost: TDataSource;
    quProfitOnPostCompanyName: TStringField;
    quProfitOnPostNameTovar: TStringField;
    quProfitOnPostSumOut: TBCDField;
    quProfitOnPostSumIn: TBCDField;
    quProfitOnPostLiters: TBCDField;
    quProfitOnPostWeight: TBCDField;
    quProfitOnPostKolInPak: TBCDField;
    quProfitOnPostKol: TBCDField;
    quProfitOnPostSumProfit: TCurrencyField;
    quProfitOnPostNacenka: TCurrencyField;
    frxReport5: TfrxReport;
    GroupBox6: TGroupBox;
    spProfitOnGroupPost: TStoredProc;
    dsProfitOnGroupPost: TDataSource;
    frxDBProfitOnGroupPost: TfrxDBDataset;
    spProfitOnGroupPostGroupPostName: TStringField;
    spProfitOnGroupPostCompanyName: TStringField;
    spProfitOnGroupPostKolGift: TBCDField;
    spProfitOnGroupPostKolSale: TBCDField;
    spProfitOnGroupPostSumGift: TBCDField;
    spProfitOnGroupPostSumSale: TBCDField;
    spProfitOnGroupPostSumSaleIn: TBCDField;
    spProfitOnGroupPostProfit: TBCDField;
    frxReport2: TfrxReport;
    spProfitOnGroupPostNameTovar: TStringField;
    spProfitOnGroupPostPercent: TCurrencyField;
    frxReport6: TfrxReport;
    quProfitOnGroupSotrudsSumInPr: TBCDField;
    frxReport3: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport4GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quProfitOnGroupSotrudsCalcFields(DataSet: TDataSet);
    procedure quProfitOnTovarAndSotrudsCalcFields(DataSet: TDataSet);
    procedure quProfitOnColnPriceCalcFields(DataSet: TDataSet);
    procedure quProfitOnColnPricePostCalcFields(DataSet: TDataSet);
    procedure frxReport5GetValue(const VarName: String;
      var Value: Variant);
    procedure quProfitOnPostCalcFields(DataSet: TDataSet);
    procedure frxReport6GetValue(const VarName: String;
      var Value: Variant);
    procedure spProfitOnGroupPostCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
  RepTitle : string;
    { Public declarations }
  end;

var
  fmOtchets5: TfmOtchets5;
  Period:TPeriodDate;

procedure ProfitOnPostROnColnPrice;
procedure ProfitOnPost;
procedure ProfitOnNaklROnColnPrice;
procedure ProfitOnGroupSotruds;
procedure ProfitOnTovarAndSotrud;
procedure ProfitOnGroupPost;
implementation

uses  SelService0, SelectColnPrice, SelectGroupSotrud0, SelectSotrud0,
  SelTip, data, post,SelectVidNakl0,GroupPost0,SelectItem0;

{$R *.DFM}
procedure ProfitOnTovarAndSotrud;
var
 Sotruds : string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Sotruds:=SelectSotrud;
 if Sotruds='' then exit;

  Screen.Cursor:=crHourGlass;
 fmOtchets5:=TfmOtchets5.Create(Application);
 try
 with fmOtchets5 do
  begin
   with quProfitOnTovarAndSotruds do
     begin
       ParamByName('DateBegin').AsDate :=Period[1];
       ParamByName('DateEnd').AsDate :=Period[2];
       MacroByName('_where').AsString := ' Sotrud.SotrudNo IN '+ Sotruds;
       Prepare;
       Open;
     end;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport4.LoadFromFile(PathFR3+'ProfitOnTovarAndSotrud.fr3');
     Screen.Cursor:=crDefault;
     frxReport4.ShowReport;
  end;
 finally
 fmOtchets5.quProfitOnTovarAndSotruds.Close;
 fmOtchets5.Free;
 end;
end;

procedure ProfitOnGroupSotruds;
var
 GroupSotrud : string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 GroupSotrud:=SelectGroupSotrud;
 if GroupSotrud='' then exit;

  Screen.Cursor:=crHourGlass;
 fmOtchets5:=TfmOtchets5.Create(Application);
 try
 with fmOtchets5 do
  begin
   with quProfitOnGroupSotruds do
     begin
       ParamByName('DateBegin').AsDate :=Period[1];
       ParamByName('DateEnd').AsDate :=Period[2];
       MacroByName('_where').AsString := ' Sotrud.GroupNo IN '+ GroupSotrud;
       Prepare;
       Open;
     end;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport3.LoadFromFile(PathFR3+'ProfitOnGroupSotruds.fr3');
     Screen.Cursor:=crDefault;
     frxReport3.ShowReport;
  end;
 finally
 fmOtchets5.quProfitOnGroupSotruds.Close;
 fmOtchets5.Free;
 end;
end;

procedure ProfitOnPost;
var
  RetPost:TRetPost;
  VidNakl: string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Vidnakl:=SelectVidNakl;
 if Vidnakl='' then exit;

 RetPost:=EditPost(True,True);
 if RetPost.PostNo=0 then exit;

  Screen.Cursor:=crHourGlass;
 fmOtchets5:=TfmOtchets5.Create(Application);
 try
 with fmOtchets5 do
  begin
   with quProfitOnPost do
     begin
       RepTitle := 'Прибыли от продаж по '+RetPost.NamePost+' за ';
       ParamByName('DateBegin').AsDate :=Period[1];
       ParamByName('DateEnd').AsDate :=Period[2];
       ParamByName('PostNo').AsInteger :=RetPost.PostNo;
       MacroByName('_where').AsString := ' NaklR.VidNaklNo in '+VidNakl;

       Prepare;
       Open;
     end;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport5.LoadFromFile(PathFR3+'ProfitOnPost.fr3');
     Screen.Cursor:=crDefault;
     frxReport5.ShowReport;
  end;
 finally
 fmOtchets5.quProfitOnColnPricePost.Close;
 fmOtchets5.Free;
 end;
end;

procedure ProfitOnPostROnColnPrice;
var
 Services, ColnPrices : string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Services:=SelectService;
 if Services='' then exit;

 ColnPrices:=SelColnPrice(dmDataModule.quColnPrice);
 if ColnPrices='' then exit;
  Screen.Cursor:=crHourGlass;
 fmOtchets5:=TfmOtchets5.Create(Application);
 try
 with fmOtchets5 do
  begin
   with quProfitOnColnPricePost do
     begin
       ParamByName('DateBegin').AsDate :=Period[1];
       ParamByName('DateEnd').AsDate :=Period[2];
       MacroByName('_where').AsString := ' Rashod.ColnPrice IN '+ ColnPrices+
        ' and NaklR.ServiceNo in '+Services;
       Prepare;
       Open;
     end;
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport2.LoadFromFile(PathFR3+'ProfitOnColnPricePost.fr3');
     Screen.Cursor:=crDefault;
     frxReport2.ShowReport;
  end;
 finally
 fmOtchets5.quProfitOnColnPricePost.Close;
 fmOtchets5.Free;
 end;
end;

procedure ProfitOnNaklROnColnPrice;
var
 Services, ColnPrices : string;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Services:=SelectService;
 if Services='' then exit;

 ColnPrices:=SelColnPrice(dmDataModule.quColnPrice);
 if ColnPrices='' then exit;
  Screen.Cursor:=crHourGlass;
 fmOtchets5:=TfmOtchets5.Create(Application);
 try
 with fmOtchets5 do
  begin
   with quProfitOnColnPrice do
     begin
       ParamByName('DateBegin').AsDate :=Period[1];
       ParamByName('DateEnd').AsDate :=Period[2];
       MacroByName('_where').AsString := ' Rashod.ColnPrice IN '+ ColnPrices+
        ' and NaklR.ServiceNo in '+Services;
       Prepare;
       Open;
     end;
     ChDir(ExtractFilePath(ParamStr(0)));
     if Period[1]=Period[2] then frxReport1.LoadFromFile(PathFR3+'ProfitOnColnPrice1.fr3')
                            else frxReport1.LoadFromFile(PathFR3+'ProfitOnColnPrice0.fr3');
     Screen.Cursor:=crDefault;
     frxReport1.ShowReport;
  end;
 finally
 fmOtchets5.quProfitOnColnPrice.Close;
 fmOtchets5.Free;
 end;
end;

procedure TfmOtchets5.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
   if Period[1]<>Period[2] then ParValue:='Прибыли от продаж по накладным за период c '+ DateToStr(Period[1])+ ' по '+ DateToStr(Period[2])
                           else ParValue:='Прибыли от продаж по накладным за '+ DateToStr(Period[1]);
end;

procedure TfmOtchets5.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
   if Period[1]<>Period[2] then ParValue:='Прибыли от продаж по партнерам за период c '+ DateToStr(Period[1])+ ' по '+ DateToStr(Period[2])
                           else ParValue:='Прибыли от продаж по партнерам за '+ DateToStr(Period[1]);

end;

procedure TfmOtchets5.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
   if Period[1]<>Period[2] then ParValue:='Прибыли от продаж по группам менеджеров за период c '+ DateToStr(Period[1])+ ' по '+ DateToStr(Period[2])
                           else ParValue:='Прибыли от продаж по группам менеджеров за '+ DateToStr(Period[1]);
end;

procedure TfmOtchets5.frxReport4GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
   if Period[1]<>Period[2] then ParValue:='Прибыли от продаж по товарам за период c '+ DateToStr(Period[1])+ ' по '+ DateToStr(Period[2])
                           else ParValue:='Прибыли от продаж по товарам за '+ DateToStr(Period[1]);

end;

procedure TfmOtchets5.quProfitOnGroupSotrudsCalcFields(DataSet: TDataSet);
begin
 if quProfitOnGroupSotrudsSumIn.AsCurrency<>0 then
  quProfitOnGroupSotrudsNacenka.AsCurrency:=((quProfitOnGroupSotrudsSumOut.AsCurrency/quProfitOnGroupSotrudsSumIn.AsCurrency)-1)*100;
 quProfitOnGroupSotrudsSumProfit.AsCurrency:=quProfitOnGroupSotrudsSumOut.AsCurrency-quProfitOnGroupSotrudsSumIn.AsCurrency;
end;

procedure TfmOtchets5.quProfitOnTovarAndSotrudsCalcFields(
  DataSet: TDataSet);
begin
 if quProfitOnTovarAndSotrudsSumIn.AsCurrency<>0 then
  quProfitOnTovarAndSotrudsNacenka.AsCurrency:=((quProfitOnTovarAndSotrudsSumOut.AsCurrency/quProfitOnTovarAndSotrudsSumIn.AsCurrency)-1)*100;
 quProfitOnTovarAndSotrudsSumProfit.AsCurrency:=quProfitOnTovarAndSotrudsSumOut.AsCurrency-quProfitOnTovarAndSotrudsSumIn.AsCurrency;
end;

procedure TfmOtchets5.quProfitOnColnPriceCalcFields(DataSet: TDataSet);
begin
 if quProfitOnColnPriceSumIn.AsCurrency<>0 then
  quProfitOnColnPriceNacenka.AsCurrency:=((quProfitOnColnPriceSumOut.AsCurrency/quProfitOnColnPriceSumIn.AsCurrency)-1)*100;
 quProfitOnColnPriceSumProfit.AsCurrency:=quProfitOnColnPriceSumOut.AsCurrency-quProfitOnColnPriceSumIn.AsCurrency;
end;

procedure TfmOtchets5.quProfitOnColnPricePostCalcFields(DataSet: TDataSet);
begin
 if quProfitOnColnPricePostSumIn.AsCurrency<>0 then
  quProfitOnColnPricePostNacenka.AsCurrency:=((quProfitOnColnPricePostSumOut.AsCurrency/quProfitOnColnPricePostSumIn.AsCurrency)-1)*100;
 quProfitOnColnPricePostSumProfit.AsCurrency:=quProfitOnColnPricePostSumOut.AsCurrency-quProfitOnColnPricePostSumIn.AsCurrency;
end;

procedure TfmOtchets5.frxReport5GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName ='RepTitle' then
   if Period[1]<>Period[2] then Value:=RepTitle + ' период c '+ DateToStr(Period[1])+ ' по '+ DateToStr(Period[2])
                           else Value:=RepTitle + DateToStr(Period[1]);

end;

procedure TfmOtchets5.quProfitOnPostCalcFields(DataSet: TDataSet);
begin
 if quProfitOnPostSumIn.AsCurrency<>0 then
  quProfitOnPostNacenka.AsCurrency:=((quProfitOnPostSumOut.AsCurrency/quProfitOnPostSumIn.AsCurrency)-1)*100;
 quProfitOnPostSumProfit.AsCurrency:=quProfitOnPostSumOut.AsCurrency-quProfitOnPostSumIn.AsCurrency;
end;

procedure ProfitOnGroupPost;
var
 SelGroupPost,Buhs:string;
 i:integer;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Buhs:=SelectTip(data.CodeAccess<=2);
 if Buhs='' then exit;

 SelGroupPost:= GroupPost();
 if SelGroupPost = '' then
  begin
   ShowMessage('Не была выбрана ни одна группа');
   exit;
  end;

 i:=SelectItem('Отчет',['По брендам','По товарам']);

 Screen.Cursor:=crHourGlass;
 fmOtchets5:=TfmOtchets5.Create(Application);
 try
 with fmOtchets5 do
  begin
   with spProfitOnGroupPost do
     begin
       ParamByName('@DateBegin').AsDate :=Period[1];
       ParamByName('@DateEnd').AsDate :=Period[2];
       ParamByName('@Buhs').AsString :=Buhs;
       ParamByName('@GroupPost').AsString := SelGroupPost;
       ParamByName('@Tip').AsInteger :=i;

       Prepare;
       Open;
     end;
     ChDir(ExtractFilePath(ParamStr(0)));
     if i=0 then frxReport6.LoadFromFile(PathFR3+'ProfitOnGroupPost0.fr3');
     if i=1 then frxReport6.LoadFromFile(PathFR3+'ProfitOnGroupPost1.fr3');
     Screen.Cursor:=crDefault;
     frxReport6.ShowReport;
  end;
 finally
 fmOtchets5.spProfitOnGroupPost.Close;
 fmOtchets5.Free;
 end;   
end;


procedure TfmOtchets5.frxReport6GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName ='RepTitle' then
   if Period[1]<>Period[2] then Value:='Прибыль по группам партнеров за период c '+ DateToStr(Period[1])+ ' по '+ DateToStr(Period[2])
                           else Value:='Прибыль по группам партнеров за ' + DateToStr(Period[1]);
end;

procedure TfmOtchets5.spProfitOnGroupPostCalcFields(DataSet: TDataSet);
begin
 if spProfitOnGroupPostSumSaleIn.AsCurrency <> 0 then
  spProfitOnGroupPostPercent.AsCurrency:= spProfitOnGroupPostSumSale.AsCurrency/spProfitOnGroupPostSumSaleIn.AsCurrency*100-100;
end;

end.
