unit otchets8;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  frxDBSet, frxClass, StdCtrls, DBTables, RxQuery, frxDMPExport,
  frxExportRTF, frxExportTXT, frxExportXLS, ZReport, ZRCtrls;

type
  TfmOtchet8 = class(TForm)
    quNaklR1: TQuery;
    quNaklR1Nom: TIntegerField;
    quNaklR1DateNakl: TDateTimeField;
    quNaklR1NameLong: TStringField;
    quNaklR1ServiceName: TStringField;
    quNaklR1Buh: TSmallintField;
    quNaklR1Summa: TBCDField;
    quNaklR1Address: TStringField;
    quNaklR1SummaDolg: TBCDField;
    quNaklR1SummaTara: TBCDField;
    quNaklR1AddTaraAuto: TBooleanField;
    quRashod1: TQuery;
    quRashod1NameTovar: TStringField;
    quRashod1EdIzm: TStringField;
    quRashod1IsTara: TBooleanField;
    quRashod1VidName: TStringField;
    quRashod1CompanyName: TStringField;
    quRashod1Kol: TBCDField;
    quRashod1PriceOut: TBCDField;
    quRashod1TovarNo: TSmallintField;
    quRashod1SkladNo: TSmallintField;
    quRashod1SkladName: TStringField;
    quRashod1KolPerPak: TBCDField;
    quRashod1BarCode: TStringField;
    quRashod1Weight: TBCDField;
    GroupBox1: TGroupBox;
    quRashodTara1: TQuery;
    quRashodTara1Kol: TBCDField;
    quRashodTara1Price: TBCDField;
    quRashodTara1NameTara: TStringField;
    frDBdsRashod: TfrxDBDataset;
    frDBdsRashodTara: TfrxDBDataset;
    dsRashod: TDataSource;
    dsRashodTara: TDataSource;
    quRashod1NameTara: TStringField;
    quRashodTara1GR: TIntegerField;
    frxDBquNaklR: TfrxDBDataset;
    quNaklR1PointNo: TSmallintField;
    frxDotMatrixExport1: TfrxDotMatrixExport;
    GroupBox2: TGroupBox;
    quRashod: TRxQuery;
    quNaklR: TRxQuery;
    quRashodTara: TRxQuery;
    quRashodKol: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodNameTovar: TStringField;
    quRashodVidName: TStringField;
    quRashodEdIzm: TStringField;
    quRashodCompanyName: TStringField;
    quRashodKolPerPak: TBCDField;
    quRashodTovarNo: TSmallintField;
    quRashodNameTara: TStringField;
    quRashodBarCode: TStringField;
    quRashodWeight: TBCDField;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRBuh: TSmallintField;
    quNaklRSumma: TBCDField;
    quNaklRNameLong: TStringField;
    quNaklRServiceName: TStringField;
    quNaklRAddress: TStringField;
    quNaklRSummaDolg: TBCDField;
    quNaklRSummaTara: TBCDField;
    quNaklRAddTaraAuto: TBooleanField;
    quRashodTaraKol: TBCDField;
    quRashodTaraPrice: TBCDField;
    quRashodTaraNameTara: TStringField;
    quRashodTaraGR: TIntegerField;
    quRashodExpDate: TDateTimeField;
    quWork: TRxQuery;
    spRequirementHeader: TStoredProc;
    spRequirementTovar: TStoredProc;
    spRequirementTara: TStoredProc;
    spRequirementHeaderPointNo: TSmallintField;
    spRequirementHeaderPointName: TStringField;
    spRequirementHeaderNaklNo: TIntegerField;
    spRequirementHeaderNom: TIntegerField;
    spRequirementHeaderDateNakl: TDateTimeField;
    spRequirementHeaderSumma: TBCDField;
    spRequirementHeaderNameLong: TStringField;
    spRequirementHeaderAddress: TStringField;
    spRequirementTovarPointNo: TSmallintField;
    spRequirementTovarPointName: TStringField;
    spRequirementTovarSkladNo: TSmallintField;
    spRequirementTovarSkladName: TStringField;
    spRequirementTovarTovarNo: TSmallintField;
    spRequirementTovarKol: TBCDField;
    spRequirementTovarPriceOut: TBCDField;
    spRequirementTovarNameTovar: TStringField;
    spRequirementTovarNameTara: TStringField;
    spRequirementTovarVidName: TStringField;
    spRequirementTovarEdIzm: TStringField;
    spRequirementTovarCompanyName: TStringField;
    spRequirementTovarKolPerPak: TBCDField;
    spRequirementTovarBarCode: TStringField;
    spRequirementTovarWeight: TBCDField;
    spRequirementTovarExpDate: TDateTimeField;
    spRequirementTaraKol: TBCDField;
    spRequirementTaraPrice: TBCDField;
    spRequirementTaraNameTara: TStringField;
    spRequirementTaraGR: TIntegerField;
    frxDBDSRequirementTara: TfrxDBDataset;
    frxDBDSRequirementTovar: TfrxDBDataset;
    frxDBDSRequirementHeader: TfrxDBDataset;
    zrReqHeader: TZReport;
    ZRComposite1: TZRComposite;
    zrReqTovar: TZReport;
    zrReqTara: TZReport;
    zrvNom: TZRField;
    zrvDateNakl: TZRField;
    zrvNameLong: TZRField;
    zrvSumma: TZRField;
    zrvAddress: TZRField;
    zrvPointName: TZRField;
    zrvTotal: TZRAggregator;
    zrReqHeaderDetail: TZRBand;
    zrReqHeaderDetailFooter: TZRBand;
    zrReqHeaderDetailHeader: TZRBand;
    ZRLabel1: TZRLabel;
    ZRLabel2: TZRLabel;
    ZRLabel3: TZRLabel;
    ZRLabel4: TZRLabel;
    ZRLabel5: TZRLabel;
    ZRLabel6: TZRLabel;
    ZRLabel7: TZRLabel;
    ZRLabel8: TZRLabel;
    ZRLabel9: TZRLabel;
    ZRLabel10: TZRLabel;
    ZRLabel11: TZRLabel;
    ZRLabel12: TZRLabel;
    ZRLabel13: TZRLabel;
    zrReqTovarHeader: TZRBand;
    zrReqTovarFooter: TZRBand;
    zrReqTovarDetail: TZRBand;
    zrvPointName0: TZRField;
    zrvSkladName: TZRField;
    zrvTovarNo: TZRField;
    zrvNameTovar: TZRField;
    zrvNameTara: TZRField;
    zrvCompanyName: TZRField;
    zrvKol: TZRField;
    zrvExpDate: TZRField;
    zrvSkaldPoint: TZRExpression;
    zrvTotal0: TZRAggregator;
    zrvKolPerPak: TZRField;
    ZRLabel23: TZRLabel;
    ZRLabel24: TZRLabel;
    ZRLabel25: TZRLabel;
    ZRLabel26: TZRLabel;
    ZRLabel27: TZRLabel;
    ZRLabel28: TZRLabel;
    zrvKolPak: TZRExpression;
    zrvNameTovarTara: TZRExpression;
    zrvAllKolPak: TZRExpression;
    ZRLabel29: TZRLabel;
    zrReqTaraDetail: TZRBand;
    zrReqTaraHeader: TZRBand;
    zrvKol0: TZRField;
    zrvPrice: TZRField;
    zrvNameTara0: TZRField;
    ZRLabel30: TZRLabel;
    ZRLabel31: TZRLabel;
    ZRLabel32: TZRLabel;
    ZRLabel33: TZRLabel;
    ZRLabel34: TZRLabel;
    ZRLabel35: TZRLabel;
    zrvSummaAll: TZRExpression;
    quRashodPlaceDisl: TStringField;
    spRequirementTovar2: TStoredProc;
    frxDBDSRequirementTovar2: TfrxDBDataset;
    frxReportRequirement: TfrxReport;
    spRequirementTovar2PointNo: TSmallintField;
    spRequirementTovar2PointName: TStringField;
    spRequirementTovar2TovarNo: TSmallintField;
    spRequirementTovar2Kol: TBCDField;
    spRequirementTovar2PriceOut: TBCDField;
    spRequirementTovar2NameTovar: TStringField;
    spRequirementTovar2NameTara: TStringField;
    spRequirementTovar2VidName: TStringField;
    spRequirementTovar2EdIzm: TStringField;
    spRequirementTovar2CompanyName: TStringField;
    spRequirementTovar2KolPerPak: TBCDField;
    spRequirementTovar2BarCode: TStringField;
    spRequirementTovar2Weight: TBCDField;
    spRequirementTovar2ExpDate: TDateTimeField;
    spRequirementTovar2PlaceDisl: TStringField;
    spRequirementTovar2Volume: TFloatField;
    ZRLabel21: TZRLabel;
    ZRLabel36: TZRLabel;
    zrvBarCode: TZRField;
    zrvPlaceDisl: TZRField;
    zrReqTovarColumnHeader: TZRBand;
    ZRLabel38: TZRLabel;
    ZRLabel37: TZRLabel;
    ZRLabel39: TZRLabel;
    ZRLabel40: TZRLabel;
    ZRLabel41: TZRLabel;
    ZRLabel42: TZRLabel;
    ZRLabel43: TZRLabel;
    ZRLabel44: TZRLabel;
    ZRLabel14: TZRLabel;
    ZRLDate: TZRLabel;
    ZRLHodkaNo: TZRLabel;
    ZRLAuto: TZRLabel;
    ZRLKolNaklHodka: TZRLabel;
    ZRLKolNakl: TZRLabel;
    ZRLAllWeight: TZRLabel;
    ZRLAllVolume: TZRLabel;
    zrvAllWeight: TZRExpression;
    ZRLabel15: TZRLabel;
    ZRLabel16: TZRLabel;
    zrvAllVolume: TZRExpression;
    ZRLabel17: TZRLabel;
    frxReportRequirement2: TfrxReport;
    frxReportCheck: TfrxReport;
    procedure frxReportCheckGetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReportRequirementGetValue(const VarName: String;
      var Value: Variant);
    procedure ZRComposite1AddReports(Sender: TObject);
    procedure zrvSkaldPointGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvKolPakGetValue(Sender: TZRVariable; var Value: Variant);
    procedure zrvNameTovarTaraGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvAllKolPakGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvSummaAllGetValue(Sender: TZRVariable; var Value: Variant);
    procedure frxReportRequirement2GetValue(const VarName: String;
      var Value: Variant);
    procedure zrvAllWeightGetValue(Sender: TZRVariable;
      var Value: Variant);
    procedure zrvAllVolumeGetValue(Sender: TZRVariable;
      var Value: Variant);
  private
    { Private declarations }
  public
     RepTitle :string;
     NaklNoms : string;
     nPointNo : integer;
    { Public declarations }
  end;

var
  fmOtchet8: TfmOtchet8;
  AllSum, KolPak, AllWeight,AllVolume : Double;
  CarName: string;
  DateHodka: TDateTime;
  NomHodka, KolNaklHodka, KolNaklInLoad: integer;
procedure PrintCheckSkladFRF(NaklNo, PointNo:integer; NotPrintDos : Boolean);
procedure PrintRequirementSkladFRF(  Nakls:string; VidPrint : Byte);
procedure PrintRequirementSkladFRF_New( Nakls:string; VidPrint : Byte; HodkaNo: integer);

implementation

uses data0, GetDate0, hodka0;

{$R *.DFM}

procedure PrintRequirementSkladFRF( Nakls:string; VidPrint : Byte);
//var DatabaseName : string;
begin
 Screen.Cursor:=crHourGlass;
 fmOtchet8:=TfmOtchet8.Create(Application);
 try
 with fmOtchet8 do
  begin
   spRequirementHeader.ParamByName('@PointAndNakl').AsString :=Nakls;
   spRequirementHeader.Open;
   spRequirementTovar.ParamByName('@PointAndNakl').AsString :=Nakls;
   spRequirementTovar.Open;
   spRequirementTara.ParamByName('@PointAndNakl').AsString :=Nakls;
   spRequirementTara.Open;
   KolPak := 0;
   AllWeight := 0;
   spRequirementTovar.First;
   while not spRequirementTovar.Eof do
    begin
      if spRequirementTovarKolPerPak.AsFloat <> 0 then
      KolPak := KolPak + spRequirementTovarKol.AsFloat / spRequirementTovarKolPerPak.AsFloat;
      AllWeight := AllWeight +  spRequirementTovarKol.AsFloat * spRequirementTovarWeight.AsFloat;
      spRequirementTovar.Next;
    end;
   spRequirementTovar.First;
   NaklNoms := ' № № ';
   AllSum := 0;
   while not spRequirementHeader.Eof do
    begin
      if NaklNoms <> ' № № ' then NaklNoms := NaklNoms + ', ';
      NaklNoms := NaklNoms + spRequirementHeaderNom.asString;
      AllSum := AllSum + spRequirementHeaderSumma.AsCurrency;
      spRequirementHeader.Next;
    end;
   spRequirementHeader.First;

   ChDir(ExtractFilePath(ParamStr(0)));
   case VidPrint of    //
     0: begin
          frxReportRequirement.DotMatrixReport := False;
          frxReportRequirement.LoadFromFile('Requirement0.fr3');
          frxReportRequirement.PrepareReport;
          frxReportRequirement.LoadFromFile('Requirement1.fr3');
          frxReportRequirement.PrepareReport(False);
          frxReportRequirement.LoadFromFile('Requirement0.fr3');
          frxReportRequirement.PrepareReport(False);
          frxReportRequirement.LoadFromFile('Requirement2.fr3');
          frxReportRequirement.PrepareReport(False);
          Screen.Cursor:=crDefault;
          frxReportRequirement.ShowPreparedReport;
        end;
     1: begin
          frxReportRequirement.DotMatrixReport := True;
          frxReportRequirement.LoadFromFile('RequirementDOS0.fr3');
          frxReportRequirement.PrepareReport;
          frxReportRequirement.LoadFromFile('RequirementDOS1.fr3');
          frxReportRequirement.PrepareReport(False);
          frxReportRequirement.LoadFromFile('RequirementDOS0.fr3');
          frxReportRequirement.PrepareReport(False);
          frxReportRequirement.LoadFromFile('RequirementDOS2.fr3');
          frxReportRequirement.PrepareReport(False);
          Screen.Cursor:=crDefault;
          frxReportRequirement.ShowPreparedReport;
        end;
     2: begin
          Screen.Cursor:=crDefault;
          ZRComposite1.Preview;
        end;
   end;    // case
  end;
 finally
 Screen.Cursor:=crDefault;
 with fmOtchet8 do
  begin
    spRequirementHeader.Close;
    spRequirementTara.Close;
    spRequirementTovar.Close;
  end;
 fmOtchet8.Free;
 end;
end;

procedure PrintRequirementSkladFRF_New( Nakls:string; VidPrint : Byte; HodkaNo: integer);
var
 i:word;
 str1, str2, str3, str4: string;
begin
 Screen.Cursor:=crHourGlass;
 fmOtchet8:=TfmOtchet8.Create(Application);
 try
 with fmOtchet8 do
  begin
{   spRequirementHeader.ParamByName('@PointAndNakl').AsString :=Nakls;
   spRequirementHeader.Open;  }
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT CarName, DateHodka, Nom, Count(HodkaD.NaklNo) KolNakl '+
                  'FROM HodkaM, HodkaD, Cars '+
                  'WHERE HodkaM.HodkaNo = :HodkaNo '+
                  ' and  HodkaM.HodkaNo = HodkaD.HodkaNo '+
                  ' and  HodkaM.CarNo = Cars.CarNo '+
                  'GROUP BY CarName, DateHodka, Nom');
   quWork.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quWork.Open;
   CarName      :=  quWork.FieldByName('CarName').AsString;
   DateHodka    :=  quWork.FieldByName('DateHodka').AsDateTime;
   NomHodka     :=  quWork.FieldByName('Nom').AsInteger;
   KolNaklHodka :=  quWork.FieldByName('KolNakl').AsInteger;

   quWork.Close;
   if pos('-1',Nakls) <> 0 then
    KolNaklInLoad:=KolNaklHodka
   else begin
    KolNaklInLoad:=1;
    For i:=0 to length(Nakls) do
     if Nakls[i]=';' then inc(KolNaklInLoad);
   end;

   str1:='';
   str2:='';
   str3:='';
   str4:='';

   if length(Nakls) <= 250 then
    str1:=Nakls;
   if (length(Nakls) > 250) and (length(Nakls) <= 500) then begin
    str1:= copy(Nakls,1,250);
    str2:= copy(Nakls,251,length(Nakls)-250);
   end;
   if (length(Nakls) > 500) and (length(Nakls) <= 750) then begin
    str1:= copy(Nakls,1,250);
    str2:= copy(Nakls,251,250);
    str3:= copy(Nakls,501,length(Nakls)-500);
   end;

{   ShowMessage(IntToStr(length(str1)));
   ShowMessage(IntToStr(length(str2)));
   ShowMessage(IntToStr(length(str3)));

   if (Nakls = (str1+str2+str3)) then ShowMessage('=')
   else ShowMessage('<>');

   ShowMessage(IntToStr(Length(Nakls)));
   ShowMessage(IntToStr(Length(str1+str2+str3)));
 }
   spRequirementTovar2.ParamByName('@PointAndNakl1').AsString :=str1;
   spRequirementTovar2.ParamByName('@PointAndNakl2').AsString :=str2;
   spRequirementTovar2.ParamByName('@PointAndNakl3').AsString :=str3;
   spRequirementTovar2.Open;
   spRequirementTara.ParamByName('@PointAndNakl1').AsString :=str1;
   spRequirementTara.ParamByName('@PointAndNakl2').AsString :=str2;
   spRequirementTara.ParamByName('@PointAndNakl3').AsString :=str3;
   spRequirementTara.Open;
   KolPak := 0;
   AllWeight := 0;
   AllVolume:=0;
   spRequirementTovar2.First;
   while not spRequirementTovar2.Eof do
    begin
      if spRequirementTovar2KolPerPak.AsFloat <> 0 then begin
       KolPak := KolPak + spRequirementTovar2Kol.AsFloat / spRequirementTovar2KolPerPak.AsFloat;
       AllVolume := AllVolume +  spRequirementTovar2Kol.AsFloat * spRequirementTovar2Volume.AsFloat/ spRequirementTovar2KolPerPak.AsFloat;
      end;
      AllWeight := AllWeight +  spRequirementTovar2Kol.AsFloat * spRequirementTovar2Weight.AsFloat;
      spRequirementTovar2.Next;
    end;
   spRequirementTovar2.First;
   NaklNoms := ' № № ';
   AllSum := 0;
{   while not spRequirementHeader.Eof do
    begin
      if NaklNoms <> ' № № ' then NaklNoms := NaklNoms + ', ';
      NaklNoms := NaklNoms + spRequirementHeaderNom.asString;
      AllSum := AllSum + spRequirementHeaderSumma.AsCurrency;
      spRequirementHeader.Next;
    end;
   spRequirementHeader.First;   }

   ChDir(ExtractFilePath(ParamStr(0)));
   case VidPrint of    //
     0: begin
          frxReportRequirement2.DotMatrixReport := False;
          frxReportRequirement2.LoadFromFile('Requirement1_1.fr3');
          frxReportRequirement2.PrepareReport;
          frxReportRequirement2.LoadFromFile('Requirement2.fr3');
          frxReportRequirement2.PrepareReport(False);
          Screen.Cursor:=crDefault;
          frxReportRequirement2.ShowPreparedReport;
        end;
     1: begin
          frxReportRequirement.LoadFromFile('RequirementDOS0.fr3');
          frxReportRequirement.PrepareReport;
          frxReportRequirement.LoadFromFile('RequirementDOS1.fr3');
          frxReportRequirement.PrepareReport(False);
          frxReportRequirement.LoadFromFile('RequirementDOS0.fr3');
          frxReportRequirement.PrepareReport(False);
          frxReportRequirement.LoadFromFile('RequirementDOS2.fr3');
          frxReportRequirement.PrepareReport(False);
          Screen.Cursor:=crDefault;
          frxReportRequirement.ShowPreparedReport;
        end;
     2: begin
          Screen.Cursor:=crDefault;
          ZRLDate.Caption := DateTimeToStr(Data0.GetDateTime);
          ZRLHodkaNo.Caption:= '№ '+IntToStr(NomHodka);
          ZRLAuto.Caption:= CarName+' от '+DateTimeToStr(DateHodka);
          ZRLKolNaklHodka.Caption:='Всего накладных в ходке: '+IntToStr(KolNaklHodka);
          ZRLKolNakl.Caption:='('+IntToStr(KolNaklInLoad)+' накл.)';
          ZRComposite1.Preview;
        end;
   end;    // case
  end;
 finally
 Screen.Cursor:=crDefault;
 with fmOtchet8 do
  begin
    spRequirementHeader.Close;
    spRequirementTara.Close;
    spRequirementTovar2.Close;
  end;
 fmOtchet8.Free;
 end;
end;

procedure PrintCheckSkladFRF(NaklNo, PointNo:integer; NotPrintDos : Boolean);
var DataBaseName : string;
    Preview : Boolean;
begin
 if not PrePrintNaklR(NaklNo, PointNo) then Exit;
 Screen.Cursor:=crHourGlass;
 fmOtchet8:=TfmOtchet8.Create(Application);
 try
 with fmOtchet8 do
  begin
   nPointNo:=PointNo;
   Preview := True;//(Application.MessageBox('Просмотреть?', 'Печать', MB_YESNO) = ID_YES);
   quWork.SQL.Clear;
   quWork.SQL.Add('select  DataBaseName from points  where PointNo=:PointNo');
   quWork.ParamByName('PointNo').AsInteger:=PointNo;
   quWork.Open;
   DataBaseName := quWork.FieldByName('DataBaseName').AsString;
   quWork.SQL.Clear;
   quWork.SQL.Add('update '+DataBaseName+'.dbo.NaklR set Closed=1, PrintCondition=1  where NaklNo=:NaklNo ');
   quWork.ParamByName('NaklNo').AsInteger:=NaklNo;
   quWork.ExecSQL;

   quNaklR.Close;
   quNaklR.MacroByName('DataBaseName').Asstring:=DataBaseName;
   quNaklR.Prepare;
   quNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
//   quNaklR.ParamByName('PointNo').AsInteger:=PointNo;
   quNaklR.Open;
   quRashod.Close;
   quRashod.MacroByName('DataBaseName').Asstring:=DataBaseName;
   quRashod.Prepare;
   quRashod.ParamByName('NaklNo').AsInteger:=NaklNo;
//   quRashod.ParamByName('PointNo').AsInteger:=PointNo;
   quRashod.Open;
   quRashodTara.Close;
   quRashodTara.MacroByName('DataBaseName').Asstring:=DataBaseName;
   quRashodTara.Prepare;
   quRashodTara.ParamByName('NaklNo').AsInteger:=NaklNo;
//   quRashodTara.ParamByName('PointNo').AsInteger:=PointNo;
   quRashodTara.Open;
   KolPak := 0;
   AllWeight := 0;
   quRashod.First;
   while not quRashod.Eof do
    begin
      if quRashodKolPerPak.AsFloat <> 0 then
      KolPak := KolPak + quRashodKol.AsFloat / quRashodKolPerPak.AsFloat;
      AllWeight := AllWeight +  quRashodKol.AsFloat * quRashodWeight.AsFloat;
      quRashod.Next;
    end;
   quRashod.First;
   ChDir(ExtractFilePath(ParamStr(0)));
   if NotPrintDos then frxReportCheck.LoadFromFile('CheckSklad0.fr3')
                  else frxReportCheck.LoadFromFile('CheckSklad1.fr3');
   Screen.Cursor:=crDefault;
   if Preview then frxReportCheck.ShowReport
              else frxReportCheck.Print;
  end;
 finally
 Screen.Cursor:=crDefault;
 with fmOtchet8 do
  begin
    quRashod.Close;
    quRashodTara.Close;
    quNaklR.Close;
  end;
 fmOtchet8.Free;
 end;
end;

procedure TfmOtchet8.frxReportCheckGetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName = 'NaklNoms' then     ParValue := NaklNoms;
 if ParName = 'KolPak' then
 begin
    ParValue:='';
    if quRashodKolPerPak.AsCurrency>0 then
    begin
     ParValue:=IntToStr(Trunc(Round(10000*quRashodKol.AsFloat/quRashodKolPerPak.AsFloat)/10000));
     if Frac(Round(10000*quRashodKol.AsFloat/quRashodKolPerPak.AsFloat)/10000)>0 then
      ParValue:=ParValue+'+('+FloatToStr(quRashodKol.AsCurrency-Trunc(quRashodKol.AsCurrency/quRashodKolPerPak.AsCurrency)*quRashodKolPerPak.AsCurrency)+')';
    end;
 end;
 if ParName = 'Stars' then
 begin
   ParValue:='';
   case quNaklRBuh.AsInteger of
    1:ParValue:='*';
    2:ParValue:='';
    3:ParValue:='**';
   end;
 end;
 if ParName = 'CurrentDateTime' then
     ParValue:=DateTimeToStr(data0.GetDateTime);

 if ParName = 'PointName' then
    begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select PointName from points where PointNo = :PointNo');
     quWork.ParamByName('PointNo').AsInteger:= nPointNo;
     quWork.Open;
     ParValue:=quWork.FieldByName('PointName').asString;
     quWork.Close;
    end;

    if ParName = 'Address' then ParValue:=quNaklRAddress.AsString;
    if ParName = 'ServiceName' then ParValue:=quNaklRServiceName.AsString;
    if ParName = 'Nom' then ParValue:=quNaklRNom.AsString;
    if ParName = 'DateNakl' then ParValue:=quNaklRDateNakl.AsDateTime;
    if ParName = 'NameLong' then ParValue:=quNaklRNameLong.AsString;
    if ParName = 'Summa' then ParValue:=quNaklRSumma.AsFloat;
    if ParName = 'SummaDolg' then ParValue:=quNaklRSummaDolg.AsFloat;
    if ParName = 'CarName' then ParValue:= fmHodki.quHodkaMCarName.AsString;
    if ParName = 'DateHodka' then ParValue:=fmHodki.quHodkaMDateHodka.AsDateTime;
    if ParName = 'OrderNo' then ParValue:=fmHodki.quHodkaDOrderNo.AsInteger;
    if ParName = 'HodkaNom' then ParValue:=fmHodki.quHodkaMNom.AsInteger;

 if ParName = 'TovarTara' then
    begin
     ParValue:=quRashodNameTovar.AsString;
     if quRashodNameTara.AsString <> '' then ParValue:=ParValue+ CHR(13)+' ('+quRashodNameTara.AsString+')';
    end;

 if ParName = 'AllKolPak' then  ParValue:=KolPak;

 if ParName = 'AllWeight' then  ParValue:=AllWeight;

end;

procedure TfmOtchet8.frxReportRequirementGetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName = 'NaklNoms' then     Value := NaklNoms;
 if VarName = 'KolPak' then
 begin
    Value:='';
    if spRequirementTovarKolPerPak.AsCurrency>0 then
    begin
     Value:=IntToStr(Trunc(Round(10000*spRequirementTovarKol.AsFloat/spRequirementTovarKolPerPak.AsFloat)/10000));
     if Frac(Round(10000*spRequirementTovarKol.AsFloat/spRequirementTovarKolPerPak.AsFloat)/10000)>0 then
      Value:=Value+'+('+FloatToStr(spRequirementTovarKol.AsCurrency-Trunc(spRequirementTovarKol.AsCurrency/spRequirementTovarKolPerPak.AsCurrency)*spRequirementTovarKolPerPak.AsCurrency)+')';
    end;
 end;
 if VarName = 'CurrentDateTime' then
     Value:=DateTimeToStr(data0.GetDateTime);

 if VarName = 'PointName' then
    begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select PointName from points where PointNo = :PointNo');
     quWork.ParamByName('PointNo').AsInteger:= nPointNo;
     quWork.Open;
     Value:=quWork.FieldByName('PointName').asString;
     quWork.Close;
    end;


 if VarName = 'TovarTara' then
    begin
     Value:=spRequirementTovarNameTovar.AsString;
     if spRequirementTovarNameTara.AsString <> '' then Value:=Value+ CHR(13)+' ('+spRequirementTovarNameTara.AsString+')';
    end;

 if VarName = 'AllKolPak' then  Value:=KolPak;

 if VarName = 'AllWeight' then  Value:=AllWeight;

end;

procedure TfmOtchet8.ZRComposite1AddReports(Sender: TObject);
begin
 ZRComposite1.Reports.Add(zrReqHeader);
 ZRComposite1.Reports.Add(zrReqTovar);
 ZRComposite1.Reports.Add(zrReqHeader);
 ZRComposite1.Reports.Add(zrReqTara);
end;

procedure TfmOtchet8.zrvSkaldPointGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
  Value :=  spRequirementTovarPointNo.AsInteger*100+spRequirementTovarSkladNo.AsInteger;
end;

procedure TfmOtchet8.zrvKolPakGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:='';
 if spRequirementTovar2KolPerPak.AsCurrency>0 then
  begin
   Value:=IntToStr(Trunc(Round(10000*spRequirementTovar2Kol.AsFloat/spRequirementTovar2KolPerPak.AsFloat)/10000));
   if Frac(Round(10000*spRequirementTovar2Kol.AsFloat/spRequirementTovar2KolPerPak.AsFloat)/10000)>0 then
    begin
     Value:=Value+'+('+FloatToStr(spRequirementTovar2Kol.AsCurrency-Trunc(spRequirementTovar2Kol.AsCurrency/spRequirementTovar2KolPerPak.AsCurrency)*spRequirementTovar2KolPerPak.AsCurrency)+')';
    end;
  end;
end;

procedure TfmOtchet8.zrvNameTovarTaraGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
  Value := spRequirementTovar2NameTovar.AsString;
  if spRequirementTovar2NameTara.AsString <> '' then
    Value := Value + ' ('+spRequirementTovar2NameTara.AsString+')';
end;

procedure TfmOtchet8.zrvAllKolPakGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
  Value := KolPak;
end;

procedure TfmOtchet8.zrvSummaAllGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value := AllSum;
end;

procedure TfmOtchet8.frxReportRequirement2GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName = 'NaklNoms' then     Value := NaklNoms;
 if VarName = 'KolPak' then
 begin
    Value:='';
    if spRequirementTovar2KolPerPak.AsCurrency>0 then
    begin
     Value:=IntToStr(Trunc(Round(10000*spRequirementTovar2Kol.AsFloat/spRequirementTovar2KolPerPak.AsFloat)/10000));
     if Frac(Round(10000*spRequirementTovar2Kol.AsFloat/spRequirementTovar2KolPerPak.AsFloat)/10000)>0 then
      Value:=Value+'+('+FloatToStr(spRequirementTovar2Kol.AsCurrency-Trunc(spRequirementTovar2Kol.AsCurrency/spRequirementTovar2KolPerPak.AsCurrency)*spRequirementTovar2KolPerPak.AsCurrency)+')';
    end;
 end;
 if VarName = 'CurrentDateTime' then
     Value:=DateTimeToStr(data0.GetDateTime);



 if VarName = 'TovarTara' then
    begin
     Value:=spRequirementTovar2NameTovar.AsString;
     if spRequirementTovar2NameTara.AsString <> '' then Value:=Value+ {CHR(13)+}' ('+spRequirementTovar2NameTara.AsString+')';
    end;

 if VarName = 'AllKolPak' then  Value:=KolPak;
 if VarName = 'AllWeight' then  Value:=AllWeight;
 if VarName = 'AllVolume' then  Value:=AllVolume;
 if VarName = 'CarName' then  Value:=CarName;
 if VarName = 'DateHodka' then  Value:=DateHodka;
 if VarName = 'NomHodka' then  Value:=NomHodka;
 if VarName = 'KolNaklHodka' then  Value:=KolNaklHodka;
 if VarName = 'KolNaklInLoad' then  Value:=KolNaklInLoad;

end;

procedure TfmOtchet8.zrvAllWeightGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:= AllWeight;
end;

procedure TfmOtchet8.zrvAllVolumeGetValue(Sender: TZRVariable;
  var Value: Variant);
begin
 Value:= AllVolume;
end;

end.
