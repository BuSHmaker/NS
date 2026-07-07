unit Otchets0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, frxClass, frxDBSet, DBTables, RxQuery, IniFiles, StdCtrls;
type
  TfmOtchets = class(TForm)
    spActSverki: TStoredProc;
    spActSverkiPointNo: TSmallintField;
    spActSverkiDateDoc: TDateTimeField;
    spActSverkiNomDoc: TStringField;
    spActSverkiNameTipDoc: TStringField;
    spActSverkiPointName: TStringField;
    dsActSverki: TDataSource;
    frxDBDataset1: TfrxDBDataset;
    spActSverkiSummaPrih: TBCDField;
    spActSverkiSummaRash: TBCDField;
    spGetSaldoPost: TStoredProc;
    spGetSaldoPostSumma: TBCDField;
    dsReestrNaklR: TDataSource;
    frDSNaklR: TfrxDBDataset;
    quWork: TQuery;
    dsNaklRBreak: TDataSource;
    frxDBDataset4: TfrxDBDataset;
    dsNaklP: TDataSource;
    frDsNaklP: TfrxDBDataset;
    quPost: TQuery;
    frDSPost: TfrxDBDataset;
    quSelfPost: TQuery;
    frDSSelfPost: TfrxDBDataset;
    spCrossSummaNaklR: TStoredProc;
    frxDSRealizaciya: TfrxDBDataset;
    frUDSRealizacija: TfrxUserDataSet;
    spKorrVozvr: TStoredProc;
    frUDSKorrVozvr: TfrxUserDataSet;
    frDSKorrVozvr: TfrxDBDataset;
    frKorrVGozvr: TfrxReport;
    spReestrNaklR: TStoredProc;
    spReestrNaklRPointNo: TSmallintField;
    spReestrNaklRDateNakl: TDateTimeField;
    spReestrNaklRNamePost: TStringField;
    spReestrNaklRVidNaklName: TStringField;
    spReestrNaklRSummaTara: TBCDField;
    spReestrNaklRVidNaklNo: TSmallintField;
    spReestrNaklRSummaOut: TBCDField;
    spReestrNaklRPointName: TStringField;
    spReestrNaklRBreak: TStoredProc;
    spReestrNaklRBreakPointNo: TSmallintField;
    spReestrNaklRBreakDateNakl: TDateTimeField;
    spReestrNaklRBreakSummaOut: TBCDField;
    spReestrNaklRBreakNamePost: TStringField;
    spReestrNaklRBreakVidNaklNo: TSmallintField;
    spReestrNaklRBreakVidnaklName: TStringField;
    spReestrNaklRBreakPointName: TStringField;
    spReestrNaklRBreakSummaCorrect: TBCDField;
    spReestrNaklRSummaSaleBox: TBCDField;
    spReestrNaklP: TStoredProc;
    spReestrNaklPNom: TStringField;
    spReestrNaklPDateNakl: TDateTimeField;
    spReestrNaklPSummaIn: TBCDField;
    spReestrNaklPNamePost: TStringField;
    spReestrNaklPPointName: TStringField;
    spReestrNaklPVidNaklName: TStringField;
    spReestrNaklPVidNaklNo: TSmallintField;
    frxReport4: TfrxReport;
    spReestrNaklRNom: TStringField;
    spReestrNaklRBreakNom: TStringField;
    frxReport3: TfrxReport;
    frxReport1: TfrxReport;
    frRealizacija: TfrxReport;
    spReestrNalog: TStoredProc;
    dsReestrNalog: TDataSource;
    frxDBReestrNalog: TfrxDBDataset;
    spReestrNalogPointName: TStringField;
    spReestrNalogNalogNom: TIntegerField;
    spReestrNalogDateReestr: TDateTimeField;
    spReestrNalogSumma: TBCDField;
    spReestrNalogSummaNDS: TBCDField;
    spReestrNalogTip: TStringField;
    spReestrNalogNamePost: TStringField;
    frxReport5: TfrxReport;
    spReportAlcogol: TStoredProc;
    dsReportAlcogol: TDataSource;
    frxDBReportAlcogol: TfrxDBDataset;
    GroupBox1: TGroupBox;
    spReportAlcogol2: TStoredProc;
    dsReportAlcogol2: TDataSource;
    frxDBReportAlcogol2: TfrxDBDataset;
    frxReport2: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frUDSRealizacijaCheckEOF(Sender: TObject; var Eof: Boolean);
    procedure frUDSRealizacijaFirst(Sender: TObject);
    procedure frUDSRealizacijaNext(Sender: TObject);
    procedure frRealizacijaGetValue(const VarName: String;
      var Value: Variant);
    procedure frUDSKorrVozvrCheckEOF(Sender: TObject; var Eof: Boolean);
    procedure frUDSKorrVozvrFirst(Sender: TObject);
    procedure frUDSKorrVozvrNext(Sender: TObject);
    procedure frKorrVGozvrGetValue(const VarName: String;
      var Value: Variant);
    procedure spReestrNaklRFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure spReestrNaklRBreakFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure frxReport5GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
    RepTitle,NamePoints:string;

    SaldoIn,SaldoOut,summItogo,SummItogo2:Currency;
    pColn:integer;
  public
     DateBegin,DateEnd:TDate;
    { Public declarations }
  end;

var
  fmOtchets: TfmOtchets;
  procedure ActSverki(OKPO:String);
  procedure ReestrNaklR;
  procedure ReestrNaklP;
  procedure ReestrNalog;
  procedure realizaciya;
  Procedure KorrVozvr;
  procedure ReportAlcogol;  
 Const Fcolumn:integer=1;
       Fcolumn2:integer=1;
implementation

uses SelectPoints0, SelectPost0, SelectPeriod0, Data0, SelectVidNakl0,
  SelectItem0, SelTip, DBGridExportToExcel, UActSverki0;

{$R *.DFM}



procedure ActSverki(OKPO:String);
var
 Points,Buhs:string;
 RetPost:TRetPost;
 RetPeriod:TRetPeriod;
 i, tip:integer;
begin
 if OKPO='' then
  begin 
   RetPost:=SelectPost;
  end
 else
  begin
   RetPost.OKPO:=OKPO;
   dmDataModule.quGetPost.ParamByName('OKPO').AsString:=OKPO;
   dmDataModule.quGetPost.Open;
   RetPost.NamePost:=dmDataModule.quGetPost.FieldByName('NamePost').AsString;
   dmDataModule.quGetPost.Close;
  end;
 if RetPost.OKPO='' then exit;

 RetPeriod:=SelectPeriod(-1,-1);
 if RetPeriod.DateBegin=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 i:=SelectItem('Акт сверки',['Бухгалтерский','Складской']);
 if i=-1 then exit;

 case i of
  0:Buhs:='(1,2,4)';
  1:Buhs:='(1,2,3)';
 end;

 Tip:=SelectItem('Акт сверки',['Без учета прочих платежей','С учетом прочих платежей']);
 if Tip=-1 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   DateBegin:=RetPeriod.DateBegin;
   DateEnd:=RetPeriod.DateEnd;

   quPost.ParamByName('OKPO').AsString:=RetPost.OKPO;
   quPost.Open;
   quSelfPost.ParamByName('OKPO').AsString:=dmDataModule.FirmOKPO;
   quSelfPost.Open;

   spGetSaldoPost.ParamByName('@DateSaldo').AsDate:=RetPeriod.DateBegin;
   spGetSaldoPost.ParamByName('@OKPO').AsString:=RetPost.OKPO;
   spGetSaldoPost.ParamByName('@Points').AsString:=Points;
   spGetSaldoPost.ParamByName('@Buhs').AsString:=Buhs;
   spGetSaldoPost.ParamByName('@Tip').AsInteger:=Tip;
   spGetSaldoPost.Open;
   SaldoIn:=spGetSaldoPostSumma.AsCurrency;
   spGetSaldoPost.Close;

   spGetSaldoPost.ParamByName('@DateSaldo').AsDate:=RetPeriod.DateEnd+1;
   spGetSaldoPost.ParamByName('@OKPO').AsString:=RetPost.OKPO;
   spGetSaldoPost.ParamByName('@Points').AsString:=Points;
   spGetSaldoPost.ParamByName('@Buhs').AsString:=Buhs;
   spGetSaldoPost.ParamByName('@Tip').AsInteger:=Tip;
   spGetSaldoPost.Open;
   SaldoOut:=spGetSaldoPostSumma.AsCurrency;
   spGetSaldoPost.Close;

   RepTitle:='Отчет по '+RetPost.NamePost+' за '+DateToStr(RetPeriod.DateBegin)+' - '+DateToStr(RetPeriod.DateEnd);
   spActSverki.ParamByName('@DateBegin').AsDate:=RetPeriod.DateBegin;
   spActSverki.ParamByName('@DateEnd').AsDate:=RetPeriod.DateEnd;
   spActSverki.ParamByName('@OKPO').AsString:=RetPost.OKPO;
   spActSverki.ParamByName('@Points').AsString:=Points;
   spActSverki.ParamByName('@Buhs').AsString:=Buhs;
   spActSverki.ParamByName('@Tip').AsInteger:=Tip;
   spActSverki.Open;

   frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'ActSverki0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets.spActSverki.Close;
 fmOtchets.quPost.Close;
 fmOtchets.quSelfPost.Close;
 fmOtchets.Free;
 end;
end;

procedure TfmOtchets.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
var
 Ini:TIniFile;
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='DateBegin' then
  begin
   ParValue:=fmActSverki0.DateTimePicker1.Date;
  end;

 if ParName='DateEnd' then
  begin
   ParValue:=fmActSverki0.DateTimePicker2.Date;
  end;

 if ParName='SummaPrih' then
  begin
   if spActSverkiSummaPrih.AsCurrency<>0 then
    ParValue:=format('%.2n',[spActSverkiSummaPrih.AsCurrency])
   else
    ParValue:='';
  end;

 if ParName='SummaRash' then
  begin
   if spActSverkiSummaRash.AsCurrency<>0 then
    ParValue:=format('%.2n',[spActSverkiSummaRash.AsCurrency])
   else
    ParValue:='';
  end;

 if ParName='SaldoIn' then
  begin
   ParValue:=fmActSverki0.SaldoIn;
  end;

 if ParName='SaldoOut' then
  begin
   ParValue:=ABS(fmActSverki0.SaldoOut);
  end;

 if ParName='VPolzu' then
  begin
   ParValue:='';
   if fmActSverki0.SaldoOut>0 then
    ParValue:='в пользу '+quSelfPost.FieldByName('NameLong').AsString;
   if fmActSverki0.SaldoOut<0 then
    ParValue:='в пользу '+quPost.FieldByName('NameLong').AsString;
  end;

 if ParName='Glavbuh' then
  begin
   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   try
   ParValue:=Ini.ReadString('ActSverki','GlavBuh','');
   if ParValue<>'' then
    ParValue:='/'+ParValue+'/';
   finally
   Ini.Free;
   end;
  end;

 if ParName='Direktor' then
  begin
   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   try
   ParValue:=Ini.ReadString('ActSverki','Direktor','');
   if ParValue<>'' then
    ParValue:='/'+ParValue+'/';
   finally
   Ini.Free;
   end;
  end;
end;


procedure ReestrNaklR;
var
 RetPeriod:TRetPeriod;
 Points,VidNakls,Buhs:string;
 Ini:TIniFile;
 i:integer;
begin
 RetPeriod:=SelectPeriod(-1,-1);
 if RetPeriod.DateBegin=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;

 Buhs:=SelectTip;
 if Buhs='' then exit;


 i:=SelectItem('Сортировка',['По дате','По покупателям']);
 if i=-1 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 try
 with fmOtchets do
  begin
   DateBegin:=RetPeriod.DateBegin;
   DateEnd:=RetPeriod.DateEnd;
   RepTitle:='Реестр расходных накладных за ';
   if DateBegin=DateEnd then
    begin
     RepTitle:=RepTitle+DateToStr(DateBegin)
    end
   else
    begin
     RepTitle:=RepTitle+DateToStr(DateBegin)+' - '+DateToStr(DateEnd);
    end;

   quWork.SQL.Clear;
   quWork.SQL.Add('select PointName from Points where PointNo in '+Points);
   quWork.Open;
   while not quWork.Eof do
    begin
     NamePoints:=NamePoints+quWork.FieldByName('PointName').AsString+',';
     quWork.Next;
    end;
   NamePoints[Length(NamePoints)]:=' ';
   case i of
    0:begin
       spReestrNaklR.ParamByName('@orderby').AsString:='VidNaklR.VidNaklNo,Points.PointNo,DateNakl,Nom';
       spReestrNaklRBreak.ParamByName('@orderby').AsString:='VidNaklR.VidNaklNo,Points.PointNo,DateNakl,Nom';
       frxReport3.LoadFromFile(ExtractFilePath(Application.ExeName)+'ReestrNakl0.fr3');
      end;
    1:begin
       spReestrNaklR.ParamByName('@orderby').AsString:='VidNaklR.VidNaklNo,Points.PointNo,NamePost,DateNakl,Nom';
       spReestrNaklRBreak.ParamByName('@orderby').AsString:='VidNaklR.VidNaklNo,Points.PointNo,NamePost,DateNakl,Nom';
       frxReport3.LoadFromFile(ExtractFilePath(Application.ExeName)+'ReestrNakl1.fr3');
      end;
   end;
   quWork.Close;

   spReestrNaklR.ParamByName('@Points').AsString:=Points;
   spReestrNaklR.ParamByName('@Vidnakls').AsString:=VidNakls;
   spReestrNaklR.ParamByName('@Buhs').AsString:=Buhs;
   spReestrNaklR.ParamByName('@DateBegin').AsDate:=DateBegin;
   spReestrNaklR.ParamByName('@DateEnd').AsDate:=DateEnd;
   spReestrNaklR.Open;

   spReestrNaklRBreak.ParamByName('@Points').AsString:=Points;
   spReestrNaklRBreak.ParamByName('@Vidnakls').AsString:=VidNakls;
   spReestrNaklRBreak.ParamByName('@Buhs').AsString:=Buhs;
   spReestrNaklRBreak.ParamByName('@DateBegin').AsDate:=DateBegin;
   spReestrNaklRBreak.ParamByName('@DateEnd').AsDate:=DateEnd;
   spReestrNaklRBreak.Open;

   Screen.Cursor:=crDefault;
   frxReport3.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets.spReestrNaklR.Close;
 fmOtchets.spReestrNaklRBreak.Close;
 Ini.Free;
 fmOtchets.Free;
 end;

end;

procedure TfmOtchets.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='Points' then
  ParValue:=NamePoints;
end;


procedure ReestrNaklP;
var
 RetPeriod:TRetPeriod;
 Points,VidNakls,Buhs:string;
begin
 RetPeriod:=SelectPeriod(-1,-1);
 if RetPeriod.DateBegin=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 VidNakls:=SelectVidNakl(1);
 if VidNakls='' then exit;

 Buhs:=SelectTip;
 if Buhs='' then exit;


 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   DateBegin:=RetPeriod.DateBegin;
   DateEnd:=RetPeriod.DateEnd;
   RepTitle:='Реестр приходных накладных за ';
   if DateBegin=DateEnd then
    begin
     RepTitle:=RepTitle+DateToStr(DateBegin)
    end
   else
    begin
     RepTitle:=RepTitle+DateToStr(DateBegin)+' - '+DateToStr(DateEnd);
    end;

   quWork.SQL.Clear;
   quWork.SQL.Add('select PointName from Points where PointNo in '+Points);
   quWork.Open;
   while not quWork.Eof do
    begin
     NamePoints:=NamePoints+quWork.FieldByName('PointName').AsString+',';
     quWork.Next;
    end;
   NamePoints[Length(NamePoints)]:=' ';
   frxReport4.LoadFromFile(ExtractFilePath(Application.ExeName)+'ReestrNaklP0.fr3');
   quWork.Close;

   spReestrNaklP.ParamByName('@Points').AsString:=Points;
   spReestrNaklP.ParamByName('@Vidnakls').AsString:=Vidnakls;
   spReestrNaklP.ParamByName('@DateBegin').AsDate:=DateBegin;
   spReestrNaklP.ParamByName('@DateEnd').AsDate:=DateEnd;
   spReestrNaklP.ParamByName('@Buhs').AsString:=Buhs;
   spReestrNaklP.Open;

   Screen.Cursor:=crDefault;
   frxReport4.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets.spReestrNaklP.Close;
 fmOtchets.Free;
 end;
end;

procedure Realizaciya;
var
 RetPeriod:TRetPeriod;
 VidNakls,Buhs:string;
 Ini:TIniFile;
begin
 RetPeriod:=SelectPeriod(-1,-1);
 if RetPeriod.DateBegin=0 then exit;

 Buhs:=SelectTip;
 if Buhs='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 try
  with fmOtchets do
  begin
   spCrossSummaNaklR.ParamByName('@Buhs').AsString:=Buhs;
   spCrossSummaNaklR.ParamByName('@DateBegin').AsDateTime:=RetPeriod.DateBegin;
   spCrossSummaNaklR.ParamByName('@DateEnd').AsDateTime:=RetPeriod.DateEnd;
   spCrossSummaNaklR.ParamByName('@VidNakls').AsString:=VidNakls;
   spCrossSummaNaklR.Open;
   frRealizacija.LoadFromFile(ExtractFilePath(Application.ExeName)+'realizaciya.fr3');
   frRealizacija.ShowReport;
  end;
 finally
  Screen.Cursor:=crDefault;
  Ini.Free;
  fmOtchets.Free;
 end;
end;
procedure TfmOtchets.frUDSRealizacijaCheckEOF(Sender: TObject;
  var Eof: Boolean);
begin
 EOF:=(pColn=spCrossSummaNaklR.FieldCount);
end;

procedure TfmOtchets.frUDSRealizacijaFirst(Sender: TObject);
begin
 pColn:=Fcolumn;
end;

procedure TfmOtchets.frUDSRealizacijaNext(Sender: TObject);
begin
Inc(pColn);
end;

procedure TfmOtchets.frRealizacijaGetValue(const VarName: String;
  var Value: Variant);
Var i:integer;
    sum:Currency;
begin
 if VarName='cell' then
  begin
   if spCrossSummaNaklR.Fields[pColn].AsInteger=0 then
      Value:='' else
      Value:=currtostrf(spCrossSummaNaklR.Fields[pColn].AsCurrency,ffFixed,2);
  end;

 if VarName='PointName' then
 Begin
  quWork.SQL.Text:='select PointName from Points where PointNo=:PointNo';
  quWork.ParamByName('PointNo').AsInteger:=strtoint(copy(spCrossSummaNaklR.Fields[pColn].FieldName,3,length(spCrossSummaNaklR.Fields[pColn].FieldName)));
  quWork.Open;
  Value:=quWork.fieldByName('PointName').AsString;
 end;

 if VarName='ItogoRow'
 then
 begin
  sum:=0;
  for i:=FColumn to spCrossSummaNaklR.FieldCount-1 do
   sum:=sum+spCrossSummaNaklR.Fields[i].AsCurrency;
  if sum=0 then Value:='' else
  Value:=currtostrf(sum,ffFixed,2);
  SummItogo:=SummItogo+sum;
 end;

 if VarName='ItogoCol'
 then
 Begin
  sum:=0;
  spCrossSummaNaklR.First;
  while not(spCrossSummaNaklR.Eof) do
  Begin
   sum:=sum+spCrossSummaNaklR.Fields[pColn].AsCurrency;
   spCrossSummaNaklR.Next;
  end;
  if sum=0 then Value:='' else
   Value:=currtostrf(sum,ffFixed,2);
 end;

 if VarName='Itogo'
 then
  if summItogo=0 then Value:='' else
   Value:=currtostrf(summItogo,ffFixed,2);

 if VarName='title2'
 then
  Value:='c '+ DatetoStr(spCrossSummaNaklR.ParamByName('@DateBegin').AsDateTime)+' по '+
               DatetoStr(spCrossSummaNaklR.ParamByName('@DateEnd').AsDateTime)
end;

Procedure KorrVozvr;
var
 RetPeriod:TRetPeriod;
 VidNakls,Buhs:string;
 Ini:TIniFile;
begin
 RetPeriod:=SelectPeriod(-1,-1);
 if RetPeriod.DateBegin=0 then exit;

 Buhs:=SelectTip;
 if Buhs='' then exit;

 VidNakls:=SelectVidNakl(2);
 if VidNakls='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 try
  with fmOtchets do
  begin
   spKorrVozvr.ParamByName('@Buhs').AsString:=Buhs;
   spKorrVozvr.ParamByName('@DateBegin').AsDateTime:=RetPeriod.DateBegin;
   spKorrVozvr.ParamByName('@DateEnd').AsDateTime:=RetPeriod.DateEnd;
   spKorrVozvr.ParamByName('@VidNakls').AsString:=VidNakls;
   spKorrVozvr.Open;
   frKorrVGozvr.LoadFromFile(ExtractFilePath(Application.ExeName)+'KorrVozvr.fr3');
   //DBGridExportToExcel.SendtoExcel(nil,dbGridEh1,nil);
   //ShowMessage('11');
   frKorrVGozvr.ShowReport;
  end;
 finally
  Screen.Cursor:=crDefault;
  Ini.Free;
  fmOtchets.Free;
 end;
end;

procedure TfmOtchets.frUDSKorrVozvrCheckEOF(Sender: TObject;
  var Eof: Boolean);
begin
 EOF:=(pColn=spKorrVozvr.FieldCount);
end;

procedure TfmOtchets.frUDSKorrVozvrFirst(Sender: TObject);
begin
 pColn:=Fcolumn2;
end;

procedure TfmOtchets.frUDSKorrVozvrNext(Sender: TObject);
begin
 Inc(pColn,2);
end;


procedure TfmOtchets.frKorrVGozvrGetValue(const VarName: String;
  var Value: Variant);
Var i:integer;
    sum:Currency;
begin
 if VarName='cell' then
  begin
   if spKorrVozvr.Fields[pColn].AsInteger=0 then
      Value:='' else
      Value:=currtostrf(spKorrVozvr.Fields[pColn].AsCurrency,ffFixed,2);
  end;
  if VarName='cell2' then
  begin
   if spKorrVozvr.Fields[pColn+1].AsInteger=0 then
      Value:='' else
      Value:=currtostrf(spKorrVozvr.Fields[pColn+1].AsCurrency,ffFixed,2);
  end;

 if VarName='PointName' then
 Begin
  quWork.SQL.Text:='select PointName from Points where PointNo=:PointNo';
  quWork.ParamByName('PointNo').AsInteger:=strtoint(copy(spKorrVozvr.Fields[pColn].FieldName,3,length(spKorrVozvr.Fields[pColn].FieldName)));
  quWork.Open;
  Value:=quWork.fieldByName('PointName').AsString;
 end;

 if VarName='ItogoRow'
 then
 begin
  sum:=0;
  for i:=FColumn to spKorrVozvr.FieldCount-1 do
  if (i mod 2) <> 0 then
  sum:=sum+spKorrVozvr.Fields[i].AsCurrency;
  if sum=0 then Value:='' else
  Value:=currtostrf(sum,ffFixed,2);
  SummItogo:=SummItogo+sum;
 end;

  if VarName='ItogoRow2'
 then
 begin
  sum:=0;
  for i:=FColumn to spKorrVozvr.FieldCount-1 do
  if (i mod 2) = 0
  then sum:=sum+spKorrVozvr.Fields[i].AsCurrency;
  if sum=0 then Value:='' else
  Value:=currtostrf(sum,ffFixed,2);
  SummItogo2:=SummItogo2+sum;
 end;

 if VarName='ItogoCol'
 then
 Begin
  sum:=0;
  spKorrVozvr.First;
  while not(spKorrVozvr.Eof) do
  Begin
   sum:=sum+spKorrVozvr.Fields[pColn].AsCurrency;
   spKorrVozvr.Next;
  end;
  if sum=0 then Value:='' else
   Value:=currtostrf(sum,ffFixed,2);
 end;

 if VarName='ItogoCol2'
 then
 Begin
  sum:=0;
  spKorrVozvr.First;
  while not(spKorrVozvr.Eof) do
  Begin
   sum:=sum+spKorrVozvr.Fields[pColn+1].AsCurrency;
   spKorrVozvr.Next;
  end;
  if sum=0 then Value:='' else
   Value:=currtostrf(sum,ffFixed,2);
 end;

 if VarName='Itogo'
 then
  if summItogo=0 then Value:='' else
   Value:=currtostrf(summItogo,ffFixed,2);

 if VarName='Itogo2'
 then
  if summItogo2=0 then Value:='' else
   Value:=currtostrf(summItogo2,ffFixed,2);

 if VarName='title2'
 then
  Value:='c '+ DatetoStr(spKorrVozvr.ParamByName('@DateBegin').AsDateTime)+' по '+
               DatetoStr(spKorrVozvr.ParamByName('@DateEnd').AsDateTime)

end;

procedure TfmOtchets.spReestrNaklRFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=spReestrNaklRSummaOut.AsCurrency<>0;
end;

procedure TfmOtchets.spReestrNaklRBreakFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=spReestrNaklRBreakSummaCorrect.AsCurrency<>0;
end;

procedure ReestrNalog;
var
 RetPeriod:TRetPeriod;
 Points:string;
begin
 RetPeriod:=SelectPeriod(-1,-1);
 if RetPeriod.DateBegin=0 then exit;

 Points:=SelectPoints;
 if Points='' then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);

 try
 with fmOtchets do
  begin
   DateBegin:=RetPeriod.DateBegin;
   DateEnd:=RetPeriod.DateEnd;
   RepTitle:='Реестр налоговых накладных за ';
   if DateBegin=DateEnd then
    begin
     RepTitle:=RepTitle+DateToStr(DateBegin)
    end
   else
    begin
     RepTitle:=RepTitle+DateToStr(DateBegin)+' - '+DateToStr(DateEnd);
    end;


   spReestrNalog.ParamByName('@Points').AsString:=Points;
   spReestrNalog.ParamByName('@DateBegin').AsDate:=DateBegin;
   spReestrNalog.ParamByName('@DateEnd').AsDate:=DateEnd;
   spReestrNalog.Open;


   Screen.Cursor:=crDefault;
   frxReport5.LoadFromFile(ExtractFilePath(Application.ExeName)+'ReestrNalog.fr3');
   frxReport5.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets.spReestrNalog.Close;
 fmOtchets.Free;
 end;

end;

procedure TfmOtchets.frxReport5GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName = 'Title' then
  Value:=  RepTitle;
end;

procedure ReportAlcogol;
var
 RetPeriod:TRetPeriod;
begin
 RetPeriod:=SelectPeriod(-1,-1);
 if RetPeriod.DateBegin=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   DateBegin:=RetPeriod.DateBegin;
   DateEnd:=RetPeriod.DateEnd;
   RepTitle:='Отчет по алкоголю за ';
   if DateBegin=DateEnd then
    begin
     RepTitle:=RepTitle+DateToStr(DateBegin)
    end
   else
    begin
     RepTitle:=RepTitle+DateToStr(DateBegin)+' - '+DateToStr(DateEnd);
    end;

   spReportAlcogol.ParamByName('@DateBegin').AsDate:=DateBegin;
   spReportAlcogol.ParamByName('@DateEnd').AsDate:=DateEnd;
   spReportAlcogol.ParamByName('@TipRep').AsInteger:=1;
   spReportAlcogol.Open;

   spReportAlcogol2.ParamByName('@DateBegin').AsDate:=DateBegin;
   spReportAlcogol2.ParamByName('@DateEnd').AsDate:=DateEnd;
   spReportAlcogol2.ParamByName('@TipRep').AsInteger:=2;
   spReportAlcogol2.Open;
   
   Screen.Cursor:=crDefault;
   frxReport2.LoadFromFile(ExtractFilePath(Application.ExeName)+'ReportAlcogol0.fr3');
   frxReport2.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets.spReportAlcogol.Close;
 fmOtchets.spReportAlcogol2.Close;
 fmOtchets.Free;
 end;
end;

end.
