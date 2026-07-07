unit Report0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxDBSet, frxClass, Db, DBTables, RxQuery;

type
  TfmReport = class(TForm)
    frxDBPlatP: TfrxDBDataset;
    quWork: TQuery;
    dsPlatP: TDataSource;
    quPlatR: TQuery;
    dsPlatR: TDataSource;
    frxDBPlatR: TfrxDBDataset;
    quPlatRDatePlat: TDateTimeField;
    quPlatRNom: TIntegerField;
    quPlatRSumma: TBCDField;
    quPlatRSpravka: TStringField;
    quPlatRNamePost: TStringField;
    quPlatPShort: TRxQuery;
    quPlatPShortDatePlat: TDateTimeField;
    quPlatPShortNom: TIntegerField;
    quPlatPShortSumma: TBCDField;
    quPlatPShortSpravka: TStringField;
    quPlatPShortNamePost: TStringField;
    dsPlatPShort: TDataSource;
    frxDBPlatPShort: TfrxDBDataset;
    quPlatRGroupPost: TQuery;
    dsPlatRGroupPost: TDataSource;
    frxDBPlatRGroupPost: TfrxDBDataset;
    quPlatRGroupPostSumma: TBCDField;
    quPlatRGroupPostNamePost: TStringField;
    quPlatP: TRxQuery;
    quPlatPDatePlat: TDateTimeField;
    quPlatPNom: TIntegerField;
    quPlatPSumma: TBCDField;
    quPlatPSpravka: TStringField;
    quPlatPNamePost: TStringField;
    quPlatGroupTipPlat: TQuery;
    frxDBPlatGroupTipPlat: TfrxDBDataset;
    dsPlatGroupTipPlat: TDataSource;
    dsPlatOnTip: TDataSource;
    frxDBPlatOnTip: TfrxDBDataset;
    quPlatOnTip: TRxQuery;
    SaveDialogForExcel: TSaveDialog;
    quPlatP1: TRxQuery;
    DateTimeField1: TDateTimeField;
    BCDField1: TBCDField;
    StringField1: TStringField;
    StringField2: TStringField;
    dsPlatP1: TDataSource;
    frxDBPlatP1: TfrxDBDataset;
    quPlatR1: TQuery;
    DateTimeField2: TDateTimeField;
    BCDField2: TBCDField;
    StringField3: TStringField;
    StringField4: TStringField;
    dsPlatR1: TDataSource;
    frxDBPlatR1: TfrxDBDataset;
    quPlatPFinCentreNo: TSmallintField;
    quPlatPFinCentreName: TStringField;
    quPlatRFinCentreNo: TSmallintField;
    quPlatRFinCentreName: TStringField;
    frxReport1: TfrxReport;
    quPlatGroupTipPlatSumma: TBCDField;
    quPlatGroupTipPlatTipName: TStringField;
    quPlatGroupTipPlatNamePost: TStringField;
    quPlatGroupTipPlatFinCentreNo: TSmallintField;
    quPlatGroupTipPlatFinCentreName: TStringField;
    frxReport3: TfrxReport;
    quPlatOnTipSumma: TBCDField;
    quPlatOnTipTipName: TStringField;
    quPlatOnTipNamePost: TStringField;
    quPlatOnTipSpravka: TStringField;
    quPlatOnTipFinCentreNo: TSmallintField;
    quPlatOnTipFinCentreName: TStringField;
    quPlatRGroupPostFinCentreNo: TSmallintField;
    quPlatRGroupPostFinCentreName: TStringField;
    frxReport2: TfrxReport;
    frxReport4: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    DateBegin,DateEnd:TDate;
    RepTitle:string;
    OstBegin,OstEnd:currency;
  public
    { Public declarations }
  end;

var
  fmReport: TfmReport;
  procedure OtchetKASSA;
  procedure OtchetTipPlatSpravka;
  procedure OtchetKASSAShort;
  procedure OtchetGroupPost;
  procedure OtchetKASSATara;
  procedure OtchetTipPlat;
  procedure OtchetKASSAToExcel;
  procedure OtchetKASSAProblem;
implementation

uses GetDate0, Data, SelTipPlat, IUtils, GetParamForOtchetKassa0;

{$R *.DFM}

procedure OtchetKASSATara;
var
 Period:TPeriodDate;
 Year,Month,Day:word;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 fmReport:=TfmReport.Create(Application);
 try
 with fmReport do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   if DateBegin=DateEnd then
    RepTitle:='Отчет об оплате тары по кассе за '+DateToStr(DateBegin)
   else
    RepTitle:='Отчет об оплате тары по кассе за период с '+DateToStr(DateBegin)+' по '+DateToStr(DateEnd);
   DecodeDate(Period[1],Year,Month,Day);

   dmDataModule.spRecountKassa.ParamByName('@DateBegin').AsDate:=EncodeDate(Year,Month,1);
   if Month=12 then
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year+1,1,1)-1
   else
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year,Month+1,1)-1;
   dmDataModule.spRecountKassa.ExecProc;

   quPlatP.ParamByName('DateBegin').AsDate:=Period[1];
   quPlatP.ParamByName('DateEnd').AsDate:=Period[2];
   quPlatP.MacroByName('_where').AsString :=  '(PlatPNS.TipPlat = 5)';
   quPlatP.MacroByName('_where2').AsString :=  '0<>0';
   quPlatP.Open;
   frxReport1.LoadFromFile(PathFR3+'OtchetKassa2.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmReport.quPlatR.Close;
 fmReport.quPlatP.Close;
 fmReport.Free;
 end;
end;

procedure OtchetKASSAProblem;
var
 Period:TPeriodDate;
 Year,Month,Day:word;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 fmReport:=TfmReport.Create(Application);
 try
 with fmReport do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   if DateBegin=DateEnd then
    RepTitle:='Отчет по дублям в кассе за '+DateToStr(DateBegin)
   else
    RepTitle:='Отчет по дублям в кассе за период с '+DateToStr(DateBegin)+' по '+DateToStr(DateEnd);
   DecodeDate(Period[1],Year,Month,Day);

   dmDataModule.spRecountKassa.ParamByName('@DateBegin').AsDate:=EncodeDate(Year,Month,1);
   if Month=12 then
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year+1,1,1)-1
   else
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year,Month+1,1)-1;
   dmDataModule.spRecountKassa.ExecProc;

   quPlatP1.ParamByName('DateBegin').AsDate:=Period[1];
   quPlatP1.ParamByName('DateEnd').AsDate:=Period[2];
   quPlatP1.Open;
   quPlatR1.ParamByName('DateBegin').AsDate:=Period[1];
   quPlatR1.ParamByName('DateEnd').AsDate:=Period[2];
   quPlatR1.Open;
   frxReport1.LoadFromFile(PathFR3+'OtchetKassa3.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmReport.quPlatR1.Close;
 fmReport.quPlatP1.Close;
 fmReport.Free;
 end;
end;


procedure OtchetKASSA;
var
 Year,Month,Day:word;
 ParamForOtchetKassa:TParamForOtchetKassa;
begin
 ParamForOtchetKassa:=GetParamForOtchetKassa;
 if ParamForOtchetKassa.DateBegin=0 then exit;

 fmReport:=TfmReport.Create(Application);
 try
 with fmReport do
  begin
   DateBegin:=ParamForOtchetKassa.DateBegin;
   DateEnd:=ParamForOtchetKassa.DateEnd;
   if DateBegin=DateEnd  then
      RepTitle:='Отчет по кассе за '+DateToStr(DateBegin)
   else
      RepTitle:='Отчет по кассе за период с '+DateToStr(DateBegin)+' по '+DateToStr(DateEnd);
   DecodeDate(DateBegin, Year, Month, Day);

   dmDataModule.spRecountKassa.ParamByName('@DateBegin').AsDate:=EncodeDate(Year,Month,1);
   if Month=12 then
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year+1,1,1)-1
   else
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year,Month+1,1)-1;

   dmDataModule.spRecountKassa.ExecProc;
   quPlatP.ParamByName('DateBegin').AsDate:=DateBegin;
   quPlatP.ParamByName('DateEnd').AsDate:=DateEnd;
   quPlatP.Open;
   quPlatR.ParamByName('DateBegin').AsDate:=DateBegin;
   quPlatR.ParamByName('DateEnd').AsDate:=DateEnd;
   quPlatR.Open;

   if ParamForOtchetKassa.FinCentreNo<>0 then
    begin
     quPlatR.Filter:='FinCentreNo='+IntToStr(ParamForOtchetKassa.FinCentreNo);
     quPlatR.Filtered:=True;
     quPlatP.Filter:='FinCentreNo='+IntToStr(ParamForOtchetKassa.FinCentreNo);
     quPlatP.Filtered:=True;
     //Остатки на конец начало
     quWork.SQL.Clear;
     quWork.SQL.Add('select SummaOst from ItogiByFinCentre where DateItog=:DateItog and FinCentreNo=:FinCentreNo');
     quWork.ParamByName('DateItog').AsDate:=DateBegin-1;
     quWork.ParamByName('FinCentreNo').AsSmallInt:=ParamForOtchetKassa.FinCentreNo;
     quWork.Open;
     OstBegin:=quWork.FieldByName('SummaOst').AsCurrency;
     quWork.Close;

     quWork.ParamByName('DateItog').AsDate:=DateEnd;
     quWork.ParamByName('FinCentreNo').AsSmallInt:=ParamForOtchetKassa.FinCentreNo;
     quWork.Open;
     OstEnd:=quWork.FieldByName('SummaOst').AsCurrency;
     quWork.Close;

    end
   else
    begin
     //Остатки на конец начало
     quWork.SQL.Clear;
     quWork.SQL.Add('select SUM(SummaOst) SummaOst from ItogiByFinCentre where DateItog=:DateItog');
     quWork.ParamByName('DateItog').AsDate:=DateBegin-1;
     quWork.Open;
     OstBegin:=quWork.FieldByName('SummaOst').AsCurrency;
     quWork.Close;

     quWork.ParamByName('DateItog').AsDate:=DateEnd;
     quWork.Open;
     OstEnd:=quWork.FieldByName('SummaOst').AsCurrency;
     quWork.Close;
    end;

   frxReport1.LoadFromFile(PathFR3+'OtchetKassa0.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmReport.quPlatR.Close;
 fmReport.quPlatP.Close;
 fmReport.Free;
 end;
end;
procedure OtchetKASSAToExcel;
var
 Year,Month,Day:word;
 Excel : TExcel;
 i,nRow:integer;
 SumP, SumR : Real;
 CurrentFolder: string;
 ParamForOtchetKassa:TParamForOtchetKassa;
begin
 ParamForOtchetKassa:=GetParamForOtchetKassa;
 if ParamForOtchetKassa.DateBegin=0 then exit;

 fmReport:=TfmReport.Create(Application);
 try
 with fmReport do
  begin
   DateBegin:=ParamForOtchetKassa.DateBegin;
   DateEnd:=ParamForOtchetKassa.DateEnd;
   if DateBegin=DateEnd then
    RepTitle:='Отчет по кассе за '+DateToStr(DateBegin)
   else
    RepTitle:='Отчет по кассе за период с '+DateToStr(DateBegin)+' по '+DateToStr(DateEnd);
   DecodeDate(DateBegin,Year,Month,Day);

   dmDataModule.spRecountKassa.ParamByName('@DateBegin').AsDate:=EncodeDate(Year,Month,1);
   if Month=12 then
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year+1,1,1)-1
   else
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year,Month+1,1)-1;
   dmDataModule.spRecountKassa.ExecProc;

   quPlatP.ParamByName('DateBegin').AsDate:=DateBegin;
   quPlatP.ParamByName('DateEnd').AsDate:=DateEnd;
   quPlatP.Open;
   quPlatR.ParamByName('DateBegin').AsDate:=DateBegin;
   quPlatR.ParamByName('DateEnd').AsDate:=DateEnd;
   quPlatR.Open;

   if ParamForOtchetKassa.FinCentreNo<>0 then
    begin
     quPlatR.Filter:='FinCentreNo='+IntToStr(ParamForOtchetKassa.FinCentreNo);
     quPlatR.Filtered:=True;
     quPlatP.Filter:='FinCentreNo='+IntToStr(ParamForOtchetKassa.FinCentreNo);
     quPlatP.Filtered:=True;
    end;


  GetDir(0,CurrentFolder);
  SaveDialogForExcel.FileName := RepTitle +'.xls';
  if SaveDialogForExcel.Execute then
      begin
        Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
        with Excel do
        begin
         i:=1;
         NameSheet(1,'Отчет по кассе');
         Header(i,5, RepTitle);
         nRow := 3;

         // Приходы

         BoldRow(i, nRow);
         quWork.SQL.Clear;
         quWork.SQL.Add('select SummaOst from Itogi where DateItog=:DateItog');
         quWork.ParamByName('DateItog').AsDate:=DateBegin-1;
         quWork.Open;
         InsertCell(i, 1, nRow,'Остаток на начало: '+ Format('%8.2f',[quWork.FieldByName('SummaOst').AsCurrency]));
         quWork.Close;
         nRow := nRow+1;
         BoldRow(i, nRow);
         InsertCell(i, 1, nRow,'ПРИХОДЫ ');
         nRow := nRow+1;
         HeaderColRow(i, 1, 1,7,  '№',nRow);
         HeaderColRow(i, 2, 1,12, 'Дата',nRow);
         HeaderColRow(i, 3, 1,35, 'Плательщик',nRow);
         HeaderColRow(i, 4, 1,10, 'Сумма',nRow);
         HeaderColRow(i, 5, 1,45, 'Справка',nRow);
         nRow := nRow+1;
         with quPlatP do
           begin
             First;
             SumP := 0;
             while not EOF do
                begin
                  SumP := SumP + quPlatPSumma.AsFloat;
                  InsertCell(i, 1, nRow,quPlatPNom.AsString );
                  InsertCell(i, 2, nRow,quPlatPDatePlat.AsString );
                  InsertCell(i, 3, nRow,quPlatPNamePost.AsString );
                  InsertCell(i, 4, nRow,ReplaceStr(quPlatPSumma.AsString,',','.'));
                  InsertCell(i, 5, nRow,quPlatPSpravka.AsString);
                  nRow := nRow+1;
                  Next;
               end;
            BoldRow(i, nRow);
            InsertCell(i, 3, nRow,'ИТОГО:');
            InsertCell(i, 4, nRow,ReplaceStr(Format('%8.2f',[SumP]),',','.'));
            nRow := nRow+1;
           end;

      //Расходы

         nRow := nRow+1;
         BoldRow(i, nRow);
         InsertCell(i, 1, nRow,'РАСХОДЫ ');
         nRow := nRow+1;
         HeaderColRow(i, 1, 1,7,  '№',nRow);
         HeaderColRow(i, 2, 1,12, 'Дата',nRow);
         HeaderColRow(i, 3, 1,35, 'Получатель',nRow);
         HeaderColRow(i, 4, 1,10, 'Сумма',nRow);
         HeaderColRow(i, 5, 1,45, 'Справка',nRow);
         nRow := nRow+1;
         with quPlatR do
           begin
             First;
             SumR := 0;
             while not EOF do
                begin
                  SumR := SumR + quPlatRSumma.AsFloat;
                  InsertCell(i, 1, nRow,quPlatRNom.AsString );
                  InsertCell(i, 2, nRow,quPlatRDatePlat.AsString );
                  InsertCell(i, 3, nRow,quPlatRNamePost.AsString );
                  InsertCell(i, 4, nRow,ReplaceStr(quPlatRSumma.AsString,',','.'));
                  InsertCell(i, 5, nRow,quPlatRSpravka.AsString);
                  nRow := nRow+1;
                  Next;
               end;
            BoldRow(i, nRow);
            InsertCell(i, 3, nRow,'ИТОГО:');
            InsertCell(i, 4, nRow,ReplaceStr(Format('%8.2f',[SumR]),',','.'));
            nRow := nRow+1;

            BoldRow(i, nRow);
            InsertCell(i, 3, nRow,'САЛЬДО:');
            InsertCell(i, 4, nRow,ReplaceStr(Format('%8.2f',[SumP-SumR]),',','.'));
            nRow := nRow+2;
            BoldRow(i, nRow);
            quWork.SQL.Clear;
            quWork.SQL.Add('select SummaOst from Itogi where DateItog=:DateItog');
            quWork.ParamByName('DateItog').AsDate:=DateEnd;
            quWork.Open;

            InsertCell(i, 1, nRow,'Остаток на конец: '+ Format('%8.2f',[quWork.FieldByName('SummaOst').AsCurrency]));
            quWork.Close;
           end;
         Show;
         Save;
      //   frxReport1.LoadFromFile('OtchetKassa0.frf');
         Excel.Free;
        end;
     end;
   end
 finally
   CurrentFolder := ExtractFilePath(ParamStr(0));
   ChDir(CurrentFolder);
   fmReport.quPlatR.Close;
   fmReport.quPlatP.Close;
   fmReport.Free;
 end;
end;

procedure TfmReport.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle'  then
  ParValue:=RepTitle;

 if ParName='OstBegin' then
  begin
   ParValue:=OstBegin;
  end;

 if ParName='OstEnd' then
  begin
   ParValue:=OstEnd;
  end;
end;

procedure OtchetKASSAShort;
var
 ParamForOtchetKassa:TParamForOtchetKassa;
 Year,Month,Day:word;
begin
 ParamForOtchetKassa:=GetParamForOtchetKassa;
 if ParamForOtchetKassa.DateBegin=0 then exit;

 fmReport:=TfmReport.Create(Application);
 try
 with fmReport do
  begin
   DateBegin:=ParamForOtchetKassa.DateBegin;
   DateEnd:=ParamForOtchetKassa.DateEnd;
   if DateBegin=DateEnd then
    RepTitle:='Отчет по кассе за '+DateToStr(DateBegin)
   else
    RepTitle:='Отчет по кассе за период с '+DateToStr(DateBegin)+' по '+DateToStr(DateEnd);
   DecodeDate(DateBegin,Year,Month,Day);

   dmDataModule.spRecountKassa.ParamByName('@DateBegin').AsDate:=EncodeDate(Year,Month,1);
   if Month=12 then
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year+1,1,1)-1
   else
    dmDataModule.spRecountKassa.ParamByName('@DateEnd').AsDate:=EncodeDate(Year,Month+1,1)-1;
   dmDataModule.spRecountKassa.ExecProc;

   quPlatPShort.ParamByName('DateBegin').AsDate:=DateBegin;
   quPlatPShort.ParamByName('DateEnd').AsDate:=DateEnd;

   quPlatR.ParamByName('DateBegin').AsDate:=DateBegin;
   quPlatR.ParamByName('DateEnd').AsDate:=DateEnd;
   quPlatR.Open;
   if ParamForOtchetKassa.FinCentreNo<>0 then
    begin
     quPlatR.Filter:='FinCentreNo='+IntToStr(ParamForOtchetKassa.FinCentreNo);
     quPlatR.Filtered:=True;
     quPlatPShort.MacroByName('_where').AsString:='FinCentreNo='+IntToStr(ParamForOtchetKassa.FinCentreNo);
     //Остатки на конец начало
     quWork.SQL.Clear;
     quWork.SQL.Add('select SummaOst from ItogiByFinCentre where DateItog=:DateItog and FinCentreNo=:FinCentreNo');
     quWork.ParamByName('DateItog').AsDate:=DateBegin-1;
     quWork.ParamByName('FinCentreNo').AsSmallInt:=ParamForOtchetKassa.FinCentreNo;
     quWork.Open;
     OstBegin:=quWork.FieldByName('SummaOst').AsCurrency;
     quWork.Close;

     quWork.ParamByName('DateItog').AsDate:=DateEnd;
     quWork.ParamByName('FinCentreNo').AsSmallInt:=ParamForOtchetKassa.FinCentreNo;
     quWork.Open;
     OstEnd:=quWork.FieldByName('SummaOst').AsCurrency;
     quWork.Close;
    end
   else
    begin
     //Остатки на конец начало
     quWork.SQL.Clear;
     quWork.SQL.Add('select SUM(SummaOst) SummaOst from ItogiByFinCentre where DateItog=:DateItog');
     quWork.ParamByName('DateItog').AsDate:=DateBegin-1;
     quWork.Open;
     OstBegin:=quWork.FieldByName('SummaOst').AsCurrency;
     quWork.Close;

     quWork.ParamByName('DateItog').AsDate:=DateEnd;
     quWork.Open;
     OstEnd:=quWork.FieldByName('SummaOst').AsCurrency;
     quWork.Close;
    end;
   quPlatPShort.Open;
   frxReport1.LoadFromFile(PathFR3+'OtchetKassaShort0.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmReport.quPlatR.Close;
 fmReport.quPlatPShort.Close;
 fmReport.Free;
 end;
end;

procedure OtchetGroupPost;
var
 ParamForOtchetKassa:TParamForOtchetKassa;
begin
 ParamForOtchetKassa:=GetParamForOtchetKassa;
 if ParamForOtchetKassa.DateBegin=0 then exit;

 fmReport:=TfmReport.Create(Application);
 try
 with fmReport do
  begin
   DateBegin:=ParamForOtchetKassa.DateBegin;
   DateEnd:=ParamForOtchetKassa.DateEnd;
   if DateBegin=DateEnd then
    RepTitle:='Отчет по кассе за '+DateToStr(DateBegin)
   else
    RepTitle:='Отчет по кассе за период с '+DateToStr(DateBegin)+' по '+DateToStr(DateEnd);
   quPlatRGroupPost.ParamByName('DateBegin').AsDate:=DateBegin;
   quPlatRGroupPost.ParamByName('DateEnd').AsDate:=DateEnd;
   quPlatRGroupPost.Open;
   if ParamForOtchetKassa.FinCentreNo<>0 then
    begin
     quPlatRGroupPost.Filter:='FinCentreNo='+IntToStr(ParamForOtchetKassa.FinCentreNo);
     quPlatRGroupPost.Filtered:=True;
    end;
   frxReport2.LoadFromFile(PathFR3+'OtchetGroupPost0.fr3');
   frxReport2.ShowReport;
  end;
 finally
 fmReport.quPlatRGroupPost.Close;
 fmReport.Free;
 end;
end;

procedure OtchetTipPlat;
var
 ParamForOtchetKassa:TParamForOtchetKassa;
begin
 ParamForOtchetKassa:=GetParamForOtchetKassa;
 if ParamForOtchetKassa.DateBegin=0 then exit;

 fmReport:=TfmReport.Create(Application);
 try
 with fmReport do
  begin
   DateBegin:=ParamForOtchetKassa.DateBegin;
   DateEnd:=ParamForOtchetKassa.DateEnd;
   if DateBegin=DateEnd then
    RepTitle:='Отчет по типам расходов за '+DateToStr(DateBegin)
   else
    RepTitle:='Отчет по типам расходов за период с '+DateToStr(DateBegin)+' по '+DateToStr(DateEnd);
   quPlatGroupTipPlat.ParamByName('DateBegin').AsDate:=DateBegin;
   quPlatGroupTipPlat.ParamByName('DateEnd').AsDate:=DateEnd;
   quPlatGroupTipPlat.Open;
   if ParamForOtchetKassa.FinCentreNo<>0 then
    begin
     quPlatGroupTipPlat.Filter:='FinCentreNo='+IntToStr(ParamForOtchetKassa.FinCentreNo);
     quPlatGroupTipPlat.Filtered:=True;
    end;
   frxReport2.LoadFromFile(PathFR3+'OtchetGroupTipPlat.fr3');
   frxReport2.ShowReport;
  end;
 finally
 fmReport.quPlatRGroupPost.Close;
 fmReport.Free;
 end;
end;

procedure OtchetTipPlatSpravka;
var
 ParamForOtchetKassa:TParamForOtchetKassa;
 SelTips : string;
begin
 ParamForOtchetKassa:=GetParamForOtchetKassa;
 if ParamForOtchetKassa.DateBegin=0 then exit;

 SelTips := SelectTipPlatP;
 if SelTips = '' then Exit;

 fmReport:=TfmReport.Create(Application);
 try
 with fmReport do
  begin
   DateBegin:=ParamForOtchetKassa.DateBegin;
   DateEnd:=ParamForOtchetKassa.DateEnd;
   if DateBegin=DateEnd then
    RepTitle:='Отчет по типам расходов c расшифровкой за '+DateToStr(DateBegin)
   else
    RepTitle:='Отчет по типам расходов c расшифровкой за период с '+DateToStr(DateBegin)+' по '+DateToStr(DateEnd);
   quPlatOnTip.ParamByName('DateBegin').AsDate:=DateBegin;
   quPlatOnTip.ParamByName('DateEnd').AsDate:=DateEnd;
   quPlatOnTip.MacroByName('_where').AsString:='PlatRKassa.TipNo IN '+ SelTips;
   quPlatOnTip.Open;
   if ParamForOtchetKassa.FinCentreNo<>0 then
    begin
     quPlatOnTip.Filter:='FinCentreNo='+IntToStr(ParamForOtchetKassa.FinCentreNo);
     quPlatOnTip.Filtered:=True;
    end;
   frxReport4.LoadFromFile(PathFR3+'OtchetGroupPost1.fr3');
   frxReport4.ShowReport;
  end;
 finally
 fmReport.quPlatOnTip.Close;
 fmReport.Free;
 end;
end;

procedure TfmReport.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure TfmReport.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
    if ParName='RepTitle' then
    ParValue:=RepTitle;
end;

end.
