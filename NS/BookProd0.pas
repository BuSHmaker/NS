unit BookProd0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, frxDBSet, DBTables, frxClass, RxQuery ;

type
  TfmBookProd = class(TForm)
    quWork: TQuery;
    dsReestrNaklM: TDataSource;
    quReestrNaklM: TRxQuery;
    quReestrNaklMReestrNo: TIntegerField;
    quReestrNaklMNalogNom: TStringField;
    quReestrNaklMPostNo: TSmallintField;
    quReestrNaklMName: TStringField;
    quReestrNaklMTipDocNo: TSmallintField;
    quReestrNaklMCodeNDS: TStringField;
    frxDBReestrNaklM: TfrxDBDataset;
    quReestrNaklMNameLong: TStringField;
    quReestrNaklMNotPlatNDS: TSmallintField;
    quReestrNaklMDateReestr: TDateTimeField;
    quReestrNaklMSumma: TBCDField;
    quReestrNaklMSummaNDS: TBCDField;
    frxReport3: TfrxReport;
//    frxReport1: TfrxReport;
    quReestrNaklMIsExport: TBooleanField;
    quReestrNaklMIsCorrect: TBooleanField;
    quReestrNaklMTipNDS: TSmallintField;
    frxReport2: TfrxReport;
    frxReport4: TfrxReport;
    frxReport1: TfrxReport;
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2BeginDoc(Sender: TfrxReportComponent);
    procedure frxReport4GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    DateBegin,DateEnd:TDate;
    FirmName,INN, AddressFirm, SVIDOCTVO :string;
    AllSumma_6,AllSumma_7,AllSumma_15,AllSumma_16,AllSumma_17,AllSumma_18,
    AllSumma_19,AllSumma_20,AllSumma_21,AllSumma_14:double;
  public
    { Public declarations }
  end;

var
  fmBookProd: TfmBookProd;
  procedure BookProdNew;
  procedure PrintReestNalogNakl;
implementation

uses GetDate0, Data;

{$R *.DFM}


procedure BookProdNew;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmBookProd:=TfmBookProd.Create(Application);
 try
 with fmBookProd do
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   FirmName:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   INN := dmDataModule.quGetPost.FieldByName('CodeNDS').AsString;
   AddressFirm:= dmDataModule.quGetPost.FieldByName('Address').AsString;
   SVIDOCTVO:= dmDataModule.quGetPost.FieldByName('NoSvidNDS').AsString;
   dmDataModule.quGetPost.Close;

   DateBegin:=Period[1];
   DateEnd:=Period[2];
   quReestrNaklM.ParamByName('DateBegin').AsDate:=Period[1];
   quReestrNaklM.ParamByName('DateEnd').AsDate:=Period[2];
   quReestrNaklM.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport2.LoadFromFile(PathFR3+'BookProdNew0.fr3');
   frxReport3.LoadFromFile(PathFR3+'BookProdNew1.fr3');
//   frxReport1.Reports.Add(frxReport2);
//   frxReport1.Reports.Add(frxReport3);
   frxReport2.ShowReport(true);
   frxReport3.ShowReport(true);
   Screen.Cursor:=crDefault;
   //frxReport2.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmBookProd.quReestrNaklM.Close;
 fmBookProd.Free;
 end;
end;

procedure TfmBookProd.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:=' нига обл≥ку продаж за ';
   if DateBegin=DateEnd then
    ParValue:=ParValue+DateToStr(DateBegin)
   else
    ParValue:=ParValue+'пер≥од з '+DateToStr(DateBegin)+' по '+DateToStr(DateEnd);
  end;

 if ParName='FirmName' then
  ParValue:=FirmName;
 if ParName='INN' then
  ParValue:=INN;
 if ParName='SVIDOCTVO' then
  ParValue:=SVIDOCTVO;
 if ParName='AddressFirm' then
  ParValue:=AddressFirm;
 if ParName='FormaPlat' then
  begin
   if (quReestrNaklMTipNDS.AsInteger <> 1 ) and
      (quReestrNaklMTipNDS.AsInteger <> 2 ) then
    ParValue:='нал.'
   else
    ParValue:='б.н.';
  end;


 if ParName='Summa_6' then
  begin
   ParValue:='';
   if (not quReestrNaklMIsCorrect.AsBoolean) then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSumma.AsFloat]);
     AllSumma_6:=AllSumma_6+quReestrNaklMSumma.AsFloat;
    end;
  end;

 if ParName='Summa_7' then
  begin
   ParValue:='';
   if (not quReestrNaklMIsCorrect.AsBoolean) and
      (quReestrNaklMIsExport.AsBoolean) then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSumma.AsFloat]);
     AllSumma_7:=AllSumma_7+quReestrNaklMSumma.AsFloat;
    end;
  end;

 if ParName='Summa_14' then
  begin
   ParValue:='';
   if quReestrNaklMIsExport.AsBoolean then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSumma.AsFloat]);
     AllSumma_14:=AllSumma_14+quReestrNaklMSumma.AsFloat;
    end;
  end;

 if ParName='Summa_15' then
  begin
   ParValue:='';
   if (not quReestrNaklMIsCorrect.AsBoolean) and
      (not quReestrNaklMIsExport.AsBoolean) then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSumma.AsFloat]);
     AllSumma_15:=AllSumma_15+quReestrNaklMSumma.AsFloat;
    end;
  end;

 if ParName='Summa_16' then
  begin
   ParValue:='';
   if ((quReestrNaklMTipNDS.AsInteger = 1 ) or
      (quReestrNaklMTipNDS.AsInteger = 2 )) and
      (not quReestrNaklMIsCorrect.AsBoolean) and
      (not quReestrNaklMIsExport.AsBoolean) then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSumma.AsFloat-quReestrNaklMSummaNDS.AsFloat]);
     AllSumma_16:=AllSumma_16+quReestrNaklMSumma.AsFloat-quReestrNaklMSummaNDS.AsFloat;
    end;
  end;

 if ParName='Summa_17' then
  begin
   ParValue:='';
   if ((quReestrNaklMTipNDS.AsInteger = 1 ) or
      (quReestrNaklMTipNDS.AsInteger = 2 )) and
      (not quReestrNaklMIsCorrect.AsBoolean) and
      (not quReestrNaklMIsExport.AsBoolean) then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSummaNDS.AsFloat]);
     AllSumma_17:=AllSumma_17+quReestrNaklMSummaNDS.AsFloat;
    end;
  end;

 if ParName='Summa_18' then
  begin
   ParValue:='';
   if (quReestrNaklMTipNDS.AsInteger <>1) and
      (quReestrNaklMTipNDS.AsInteger <>2) and
      (not quReestrNaklMIsCorrect.AsBoolean) and
      (not quReestrNaklMIsExport.AsBoolean) then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSumma.AsFloat-quReestrNaklMSummaNDS.AsFloat]);
     AllSumma_18:=AllSumma_18+quReestrNaklMSumma.AsFloat-quReestrNaklMSummaNDS.AsFloat;
    end;
  end;

 if ParName='Summa_19' then
  begin
   ParValue:='';
   if (quReestrNaklMTipNDS.AsInteger <> 1 ) and
      (quReestrNaklMTipNDS.AsInteger <> 2 ) and
      (not quReestrNaklMIsCorrect.AsBoolean) then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSummaNDS.AsFloat]);
     AllSumma_19:=AllSumma_19+quReestrNaklMSummaNDS.AsFloat;
    end;
  end;

 if ParName='Summa_20' then
  begin
   ParValue:='';
    if (quReestrNaklMIsCorrect.AsBoolean) and
       (not quReestrNaklMIsExport.AsBoolean) then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSumma.AsFloat/1.2]);
     AllSumma_20:=AllSumma_20+quReestrNaklMSumma.AsFloat/1.2;
    end;
  end;

 if ParName='Summa_21' then
  begin
   ParValue:='';
    if (quReestrNaklMIsCorrect.AsBoolean) and
       (not quReestrNaklMIsExport.AsBoolean) then
    begin
     ParValue:=format('%.2f',[quReestrNaklMSummaNDS.AsFloat]);
     AllSumma_21:=AllSumma_21+quReestrNaklMSummaNDS.AsFloat;
    end;
  end;


 if ParName='AllSumma_6' then
  begin
   ParValue:=AllSumma_6
  end;

 if ParName='AllSumma_7' then
  begin
   ParValue:=AllSumma_7
  end;

 if ParName='AllSumma_14' then
  begin
   ParValue:=AllSumma_14
  end;

 if ParName='AllSumma_15' then
  begin
   ParValue:=AllSumma_15
  end;

 if ParName='AllSumma_16' then
  begin
   ParValue:=AllSumma_16
  end;

 if ParName='AllSumma_17' then
  begin
   ParValue:=AllSumma_17
  end;

 if ParName='AllSumma_18' then
  begin
   ParValue:=AllSumma_18
  end;

 if ParName='AllSumma_19' then
  begin
   ParValue:=AllSumma_19
  end;

 if ParName='AllSumma_20' then
  begin
   ParValue:=AllSumma_20
  end;

 if ParName='AllSumma_21' then
  begin
   ParValue:=AllSumma_21
  end;

end;

procedure TfmBookProd.frxReport2BeginDoc;
begin
 AllSumma_6:=0;
 AllSumma_14:=0;
 AllSumma_15:=0;
 AllSumma_16:=0;
 AllSumma_17:=0;
 AllSumma_18:=0;
 AllSumma_19:=0;
 AllSumma_20:=0;
 AllSumma_21:=0;
end;

procedure PrintReestNalogNakl;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmBookProd:=TfmBookProd.Create(Application);
 try
 with fmBookProd do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   quReestrNaklM.ParamByName('DateBegin').AsDate:=Period[1];
   quReestrNaklM.ParamByName('DateEnd').AsDate:=Period[2];
   quReestrNaklM.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport4.LoadFromFile(PathFR3+'ReestrNalogNakl0.fr3');
   frxReport1.LoadFromFile(PathFR3+'ReestrNalogNakl1.fr3');
//   frxReport1.Reports.Add(frxReport4);
//   frxReport1.Reports.Add(frxReport1);
   Screen.Cursor:=crDefault;
   frxReport4.ShowReport(true);
   frxReport1.ShowReport(false);
  end;
 finally
 fmBookProd.quReestrNaklM.Close;
 fmBookProd.Free;
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmBookProd.frxReport4GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='FirmName' then
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='NoSvidNDS' then
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NoSvidNDS').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='CodeNDS' then
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('CodeNDS').AsString;
   dmDataModule.quGetPost.Close;
  end;
end;

end.
