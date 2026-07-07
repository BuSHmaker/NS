unit Otchets0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, frxClass, frxDBSet, RxQuery, StrUtils, rxStrUtils;

type
  TfmOtchets = class(TForm)
    dsAsk: TDataSource;
    frxDBAsk: TfrxDBDataset;
    spSaleCompanyTovar: TStoredProc;
    dsSaleCompanyTovar: TDataSource;
    frxDBSaleCompanyTovar: TfrxDBDataset;
    spSaleCompanyTovarNameTovar: TStringField;
    spSaleCompanyTovarKol: TBCDField;
    spSaleCompanyTovarSumma: TBCDField;
    dsSaleCompany10: TDataSource;
    frxDBSaleCompany10: TfrxDBDataset;
    spSaleCompany10: TStoredProc;
    frxUDSSaleComp1: TfrxUserDataSet;
    quWork: TQuery;
    quMoves: TQuery;
    quNaklM: TQuery;
    quMovesMoveNo: TSmallintField;
    quMovesKol: TBCDField;
    quMovesPriceOut: TBCDField;
    quMovesNameTovar: TStringField;
    quNaklMNom: TStringField;
    quNaklMSummaOut: TBCDField;
    quNaklMDateNakl: TDateTimeField;
    quNaklMNameReceiver: TStringField;
    quNaklMNameSender: TStringField;
    dsMoves: TDataSource;
    frxDBMoves: TfrxDBDataset;
    spNotInVitrina: TStoredProc;
    spNotInVitrinaNameTovar: TStringField;
    spNotInVitrinaKol: TBCDField;
    dsNotInVitrina: TDataSource;
    frxReport7: TfrxReport;
    frxDBNotInVitrina: TfrxDBDataset;
    spSotrudKolPost: TStoredProc;
    dsSotrudKolPost: TDataSource;
    frxDBSotrudKolPost: TfrxDBDataset;
    spSotrudKolPostSotrudNo: TSmallintField;
    spSotrudKolPostSotrudName: TStringField;
    spSotrudKolPostKolPoint: TIntegerField;
    quCompany: TRxQuery;
    quCompanyCompanyName: TStringField;
    dsCompany: TDataSource;
    frxDBCompany: TfrxDBDataset;
    spSaleCompany20: TStoredProc;
    dsSaleCompany20: TDataSource;
    frxDBSaleCompany20: TfrxDBDataset;
    frxUserDataset2: TfrxUserDataset;
    quNaklRNotBlock: TQuery;
    dsNaklRNotBlock: TDataSource;
    quNaklRNotBlockNom: TIntegerField;
    quNaklRNotBlockDateNakl: TDateTimeField;
    quNaklRNotBlockSumma: TBCDField;
    quNaklRNotBlockName: TStringField;
    quNaklRNotBlockDateBegin: TDateTimeField;
    quNaklRNotBlockCarName: TStringField;
    frDBNaklRNotBlock: TfrxDBDataset;
    spDolgTaraPost: TStoredProc;
    spDolgTaraPostKolDolg: TBCDField;
    spDolgTaraPostPrice: TBCDField;
    spDolgTaraPostNameTara: TStringField;
    dsDolgTaraPost: TDataSource;
    frxDBDolgTaraPost: TfrxDBDataset;
    quPrihodCompany: TRxQuery;
    quPrihodCompanyCompanyName: TStringField;
    quPrihodCompanyNameTovar: TStringField;
    quPrihodCompanyKol: TBCDField;
    quPrihodCompanySumma: TBCDField;
    quPrihodCompanyKolPak: TBCDField;
    dsPrihodCompany: TDataSource;
    frxDBPrihodCompany: TfrxDBDataset;
    quPrihodCompanyLiters: TBCDField;
    quPostSotrud: TQuery;
    quPostSotrudPostNo: TSmallintField;
    quPostSotrudName: TStringField;
    dsPostSotrud: TDataSource;
    frxDBPostSotrud: TfrxDBDataset;
    quNaklMSpravka: TStringField;
    spSaleCompanyTovarLiters: TBCDField;
    spSaleCompanyTovarCompanyName: TStringField;
    spSotrudKolPostGroupSotrudName: TStringField;
    spSaleCompanyTovarKolPak: TBCDField;
    spNotInVitrinaMulyazh: TBooleanField;
    spSotrudKolPostGroupNo: TSmallintField;
    spSaleCompanyTovarSummaIn: TBCDField;
    quAsk: TRxQuery;
    quAskSotrudName: TStringField;
    quAskDateNakl: TDateTimeField;
    quAskNom: TIntegerField;
    quAskName: TStringField;
    quAskSpravka: TStringField;
    quAskTipName: TStringField;
    frxDBNaklM: TfrxDBDataset;
    frxReport10: TfrxReport;
    frxReport2: TfrxReport;
    frxReport3: TfrxReport;
    frxReport6: TfrxReport;
    frxReport11: TfrxReport;
    frxReport9: TfrxReport;
    frxReport1: TfrxReport;
    spSaleCompanyTovarWeight: TBCDField;
    frxReport5: TfrxReport;
    frxReport8: TfrxReport;
    frxReport4: TfrxReport;
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport4GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUDSSaleComp1First(Sender: TObject);
    procedure frxUDSSaleComp1Next(Sender: TObject);
    procedure frxUDSSaleComp1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport5GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUserDataset2First(Sender: TObject);
    procedure frxUserDataset2Next(Sender: TObject);
    procedure frxUserDataset2CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport8GetValue(const ParName: String;
      var ParValue: Variant);
    procedure dsPostSotrudDataChange(Sender: TObject; Field: TField);
    procedure frxReport9GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure spSotrudKolPostFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
  private
    { Private declarations }
    RepTitle:string;
    Coln:integer;
    SumAllSumma,SumAllKol:Currency;
  public
     GroupSotrud :string;
    { Public declarations }
  end;

type PSumCompany=^TSumCompany;
     TSumCompany = record
      CompanyNo:integer;
      SummaKol :double;
      Summa    :double;
end;

type PSumPeriod=^TSumPeriod;
     TSumPeriod = record
      NamePeriod:string;
      SummaKol  :double;
      Summa     :double;
end;

var
  fmOtchets: TfmOtchets;
  ListSum:TList;
  P:PSumCompany;
  procedure Asks;
  procedure SaleCompanyTovar;
  procedure SaleCompany10;
  procedure PrintNaklM(NaklNo:integer);
  procedure NotInVitrina;
  procedure SotrudKolPost;
  procedure SaleCompany20;
  procedure DolgTaraSotrud;
  procedure NotLockNaklR;
  procedure PrihodTovarCompany;
implementation

uses GetDate0, Company0, SelectCompany0, Sotrud, SelectVidNakl0, data,
  SelectSotrud0, SelTip,SelectGroupSotrud0,SelectItem0;

{$R *.DFM}

function ReplaceStr(const S, Srch, Replace: string): string;
var
  I: Integer;
  Source: string;
begin
  Source := S;
  Result := '';
  repeat
    I := Pos(Srch, Source);
    if I > 0 then begin
      Result := Result + Copy(Source, 1, I - 1) + Replace;
      Source := Copy(Source, I + Length(Srch), MaxInt);
    end
    else Result := Result + Source;
  until I <= 0;
end;

procedure Asks;
var Sotruds, Buh : string;
          Period : TPeriodDate;
begin
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   Period:=ZapDate(4);
   if Period[1]=0 then exit;
   Sotruds := SelectSotrud;
   if Sotruds = '' then Exit;
   Buh := SelectTip(True);
   if Buh = '' then Exit;
   quAsk.Close;
   quAsk.MacroByName('Sotruds').AsString := Sotruds;
   quAsk.MacroByName('Buh').AsString := Buh;
   quAsk.ParamByName('BeginDate').AsDate := Period[1];
   quAsk.ParamByName('EndDate').AsDate := Period[2];
   quAsk.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'Asks0.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmOtchets.quAsk.Close;
 fmOtchets.Free;
 end;
end;


procedure TfmOtchets.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure SaleCompanyTovar;
var
 Period:TPeriodDate;
 Companyes,Vidnakl,Sotruds:string;
  i: integer;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Companyes:=SelectCompany;
 if Companyes='' then exit;

 Vidnakl:=SelectVidNakl;
 if Vidnakl='' then exit;

 if data.UsersGroups <> '' then
  begin
   Sotruds:=SelectSotrud;
   if Sotruds='' then exit;
  end
 else
  begin
   i:=SelectItem('Выбор',['Без выбора ТП','С выбором ТП']);
    if i=1 then
     begin
      Sotruds:=SelectSotrud;
      if Sotruds='' then exit;
     end
    else
     Sotruds:='-1';
  end;

 //ShowMessage(Sotruds);

 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   RepTitle:='Отпущено за '+DateToStr(Period[1])+'-'+DateToStr(Period[2]);
   spSaleCompanyTovar.ParamByName('@DateBegin').AsDate:=Period[1];
   spSaleCompanyTovar.ParamByName('@DateEnd').AsDate:=Period[2];
   spSaleCompanyTovar.ParamByName('@Companyes').AsMemo :=Companyes;
   spSaleCompanyTovar.ParamByName('@Vidnakl').AsString:=VidNakl;
   spSaleCompanyTovar.ParamByName('@Sotruds').AsMemo:=Sotruds;
   spSaleCompanyTovar.Open;
   quCompany.MacroByName('Companyes').AsMemo:=Companyes;
   quCompany.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport4.LoadFromFile(PathFR3+'SaleCompanyTovar0.fr3');
   Screen.Cursor:=crDefault;
   frxReport4.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets.spSaleCompanyTovar.Close;
 fmOtchets.quCompany.Close;
 fmOtchets.Free;
 end;
end;

procedure TfmOtchets.frxReport4GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

end;

procedure SaleCompany10;
var
 Period:TPeriodDate;
 Companyes,GroupSotruds,VidNakl:string;
 i:integer;
begin
 Companyes:=SelectCompany;
 if Companyes='' then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 GroupSotruds := SelectGroupSotrud;
 if GroupSotruds='' then exit;

 Screen.Cursor:=crHourGlass;
 ListSum:=TList.Create;
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   RepTitle:='    '+DateToStr(Period[1])+'-'+DateToStr(Period[2]);
   spSaleCompany10.ParamByName('@Companyes').AsMemo:=Companyes;
   spSaleCompany10.ParamByName('@DateBegin').AsDate:=Period[1];
   spSaleCompany10.ParamByName('@DateEnd').AsDate:=Period[2];
   spSaleCompany10.ParamByName('@GroupSotruds').AsString:=GroupSotruds;
   spSaleCompany10.ParamByName('@Vidnakl').AsString:=VidNakl;
   spSaleCompany10.Open;
   i:=2;
   repeat
    New(P);
    P^.CompanyNo:=StrToInt(Trim(Copy(spSaleCompany10.Fields[i].FieldName,3,5)));;
    P^.Summa:=0;
    P^.SummaKol:=0;
    ListSum.Add(P);
    Inc(i,2);
   until i>=spSaleCompany10.FieldCount;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport5.LoadFromFile(PathFR3+'SotrudSaleCompany1.fr3');
   Screen.Cursor:=crDefault;
   frxReport5.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 for i:=0 to ListSum.Count-1 do
  FreeMem(PSumCompany(ListSum.Items[i]));

 fmOtchets.spSaleCompany10.Close;
 fmOtchets.Free;
 end;
end;

procedure TfmOtchets.frxUDSSaleComp1First(Sender: TObject);
begin
 Coln:=3;
end;

procedure TfmOtchets.frxUDSSaleComp1Next(Sender: TObject);
begin
 Inc(Coln,2);
end;

procedure TfmOtchets.frxUDSSaleComp1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln>=spSaleCompany10.FieldCount);
end;

procedure TfmOtchets.frxReport5GetValue(const ParName: String;
  var ParValue: Variant);
var
 j:integer;
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;

 if ParName='CellKol' then
  begin
   ParValue:=spSaleCompany10.Fields[Coln].AsFloat;
   for j:=0 to ListSum.Count-1 do
    begin
     if PSumCompany(ListSum[j])^.CompanyNo=StrToInt(Trim(Copy(spSaleCompany10.Fields[Coln].FieldName,3,5))) then
      begin
       PSumCompany(ListSum[j])^.SummaKol:=PSumCompany(ListSum[j])^.SummaKol+spSaleCompany10.Fields[Coln].AsFloat;
       PSumCompany(ListSum[j])^.Summa:=PSumCompany(ListSum[j])^.Summa+spSaleCompany10.Fields[Coln-1].AsFloat;
       break;
      end
    end;
  end;

 if ParName='CellSumma' then
  begin
   ParValue:=spSaleCompany10.Fields[Coln-1].AsFloat;
  end;

 if ParName='SumKol' then
  begin
   ParValue:=0;
   for j:=0 to ListSum.Count-1 do
    begin
     if PSumCompany(ListSum[j])^.CompanyNo=StrToInt(Trim(Copy(spSaleCompany10.Fields[Coln].FieldName,3,5))) then
      begin
       ParValue:=PSumCompany(ListSum[j])^.SummaKol;
       break;
      end;
    end;
  end;

 if ParName='SumSumma' then
  begin
   ParValue:=0;
   for j:=0 to ListSum.Count-1 do
    begin
     if PSumCompany(ListSum[j])^.CompanyNo=StrToInt(Trim(Copy(spSaleCompany10.Fields[Coln].FieldName,3,5))) then
      begin
       ParValue:=PSumCompany(ListSum[j])^.Summa;
       break;
      end;
    end;
  end;

 if ParName='RowKol' then
  begin
   ParValue:=0;
   j:=3;
   repeat
    ParValue:=ParValue+spSaleCompany10.Fields[j].AsFloat;
    Inc(j,2);
   until j>=spSaleCompany10.FieldCount;
  end;

 if ParName='RowSumma' then
  begin
   ParValue:=0;
   j:=2;
   repeat
    ParValue:=ParValue+spSaleCompany10.Fields[j].AsFloat;
    Inc(j,2);
   until j>=spSaleCompany10.FieldCount;
  end;

 if ParName='AllSummaKol' then
  begin
   ParValue:=0;
   for j:=0 to ListSum.Count-1 do
    ParValue:=ParValue+PSumCompany(ListSum[j])^.SummaKol;
  end;

 if ParName='AllSummaSumma' then
  begin
   ParValue:=0;
   for j:=0 to ListSum.Count-1 do
    ParValue:=ParValue+PSumCompany(ListSum[j])^.Summa;
  end;

 if ParName='CompanyName' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select CompanyName from Company where CompanyNo=:CompanyNo');
   quWork.ParamByName('CompanyNo').AsString:=Copy(spSaleCompany10.Fields[Coln].FieldName,3,5);
   quWork.Open;
   ParValue:=quWork.FieldByName('CompanyName').AsString;
   quWork.Close;
  end;
end;

procedure PrintNaklM(NaklNo:integer);
begin
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   quMoves.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklM.ParamByName('NaklNo').AsInteger:=NaklNo;
   quMoves.Open;
   quNaklM.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport6.LoadFromFile(PathFR3+'NaklM0.fr3');
   frxReport6.ShowReport;
  end;
 finally
 fmOtchets.quMoves.Close;
 fmOtchets.quNaklM.Close;
 fmOtchets.Free;
 end;
end;

procedure NotInVitrina;
begin
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   spNotInVitrina.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'NotInVitrina.fr3');
   frxReport1.ShowReport;
  end;
 finally
 fmOtchets.spNotInVitrina.Close;
 fmOtchets.Free;
 end;
end;

procedure SotrudKolPost;
var
 Period:TPeriodDate;
 Companyes :string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Companyes:=SelectCompany;
 if Companyes='' then exit;

 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   RepTitle:=DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   spSotrudKolPost.ParamByName('@Companyes').AsMemo:=Companyes;
   spSotrudKolPost.ParamByName('@DateBegin').AsDate:=Period[1];
   spSotrudKolPost.ParamByName('@DateEnd').AsDate:=Period[2];


    GroupSotrud:= GetGroupSotrudDefault;
    spSotrudKolPost.Open;

{   if GroupSotrud <> '' then
      begin
         spSotrudKolPost.Filter := ' GroupNo IN  '+GroupSotrud;
         spSotrudKolPost.Filtered := True;
      end;}
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport2.LoadFromFile(PathFR3+'SotrudKolPost0.fr3');
   frxReport2.ShowReport;
  end;
 finally
 fmOtchets.spSotrudKolPost.Close;
 fmOtchets.Free;
 end;
end;

procedure TfmOtchets.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;


procedure SaleCompany20;
var
 Period:TPeriodDate;
 Companyes,VidNakl,GroupSotruds:string;
 KolDay:string;
 PP:PSumPeriod;
 i:integer;
begin
 Companyes:=SelectCompany;
 if Companyes='' then exit;

 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 VidNakl:=SelectVidNakl;
 if VidNakl='' then exit;

 GroupSotruds := SelectGroupSotrud;
 if GroupSotruds='' then exit;

 KolDay:='7';
 if not InputQuery('','Введите длительность промежутка (дней)',KolDay) then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 try
 ListSum:=TList.Create;
 with fmOtchets do
  begin
   RepTitle:='    '+DateToStr(Period[1])+'-'+DateToStr(Period[2]);
   quCompany.MacroByName('Companyes').AsString:=Companyes;
   quCompany.Open;

   spSaleCompany20.ParamByName('@Companyes').AsString:=Companyes;
   spSaleCompany20.ParamByName('@DateBegin').AsDate:=Period[1];
   spSaleCompany20.ParamByName('@DateEnd').AsDate:=Period[2];
   spSaleCompany20.ParamByName('@KolDay').AsString:=KolDay;
   spSaleCompany20.ParamByName('@GroupSotruds').AsString:=GroupSotruds;
   spSaleCompany20.ParamByName('@Vidnakl').AsString:=VidNakl;
   spSaleCompany20.Open;
   i:=2;
   repeat
    New(PP);
    PP^.NamePeriod:=spSaleCompany20.Fields[i].FieldName;
    PP^.Summa:=0;
    PP^.SummaKol:=0;
    ListSum.Add(PP);
    Inc(i,2);
   until i>=spSaleCompany20.FieldCount;
   ChDir(ExtractFilePath(ParamStr(0)));
   SumAllSumma:=0;
   SumAllKol:=0;
   frxReport8.LoadFromFile(PathFR3+'SaleCompany20.fr3');
   Screen.Cursor:=crDefault;
   frxReport8.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 for i:=0 to ListSum.Count-1 do
  FreeMem(PSumPeriod(ListSum.Items[i]));
 ListSum.Free;

 fmOtchets.spSaleCompany20.Close;
 fmOtchets.quCompany.Close;
 fmOtchets.Free;
 end;
end;

procedure TfmOtchets.frxUserDataset2First(Sender: TObject);
begin
 Coln:=2;
end;

procedure TfmOtchets.frxUserDataset2Next(Sender: TObject);
begin
 Inc(Coln,2);
end;

procedure TfmOtchets.frxUserDataset2CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(Coln>=spSaleCompany20.FieldCount);
end;

procedure TfmOtchets.frxReport8GetValue(const ParName: String;
  var ParValue: Variant);
var
 i:integer;
begin
 if ParName='CellKol' then
  begin
   ParValue:=spSaleCompany20.Fields[Coln+1].AsCurrency;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSumPeriod(ListSum[i]).NamePeriod=spSaleCompany20.Fields[Coln].FieldName then
      begin
       PSumPeriod(ListSum[i]).SummaKol:=PSumPeriod(ListSum[i]).SummaKol+spSaleCompany20.Fields[Coln+1].AsCurrency;
       PSumPeriod(ListSum[i]).Summa:=PSumPeriod(ListSum[i]).Summa+spSaleCompany20.Fields[Coln].AsCurrency;
       break;
      end
    end;
  end;

 if ParName='CellSumma' then
  begin
   ParValue:=spSaleCompany20.Fields[Coln].AsCurrency;
  end;

 if ParName='HeadCell' then
  begin
   ParValue:=spSaleCompany20.Fields[Coln].FieldName;
   ParValue:=Copy(spSaleCompany20.Fields[Coln].FieldName,4,Pos('E',spSaleCompany20.Fields[Coln].FieldName)-4);
   ParValue:=DateToStr(StrToDate(ReplaceStr(ParValue,'_',SysUtils.DateSeparator)));
   ParValue:=ParValue+'-'+DateToStr(StrToDate(ReplaceStr(Copy(spSaleCompany20.Fields[Coln].FieldName,Pos('E',spSaleCompany20.Fields[Coln].FieldName)+1,10),'_',SysUtils.DateSeparator)));
  end;

 if ParName='SumKol' then
  begin
   ParValue:=0;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSumPeriod(ListSum[i]).NamePeriod=spSaleCompany20.Fields[Coln].FieldName then
      begin
       ParValue:=PSumPeriod(ListSum[i]).SummaKol;
       break;
      end
    end;
  end;

 if ParName='SumSumma' then
  begin
   ParValue:=0;
   for i:=0 to ListSum.Count-1 do
    begin
     if PSumPeriod(ListSum[i]).NamePeriod=spSaleCompany20.Fields[Coln].FieldName then
      begin
       ParValue:=PSumPeriod(ListSum[i]).Summa;
       break;
      end
    end;
  end;

 if ParName='SumRowKol' then
  begin
   ParValue:=0;
   i:=3;
   repeat
    ParValue:=ParValue+spSaleCompany20.Fields[i].AsFloat;
    Inc(i,2);
   until i>=spSaleCompany20.FieldCount;
   SumAllKol:=SumAllKol+ParValue;
  end;

 if ParName='SumRowSumma' then
  begin
   ParValue:=0;
   ParValue:=0;
   i:=2;
   repeat
    ParValue:=ParValue+spSaleCompany20.Fields[i].AsFloat;
    Inc(i,2);
   until i>=spSaleCompany20.FieldCount;
   SumAllSumma:=SumAllSumma+ParValue;
  end;

 if ParName='SumAllSumma' then
  begin
   ParValue:=SumAllSumma;
  end;

 if ParName='SumAllKol' then
  begin
   ParValue:=SumAllKol;
  end;
end;

procedure DolgTaraSotrud;
var
 RetSotrud:TRetSotrud;
begin
 RetSotrud:=EditSotrud(True);
 if RetSotrud.SotrudNo=-1 then exit;

 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   fmOtchets.SumAllSumma:=0;
   RepTitle:=RetSotrud.SotrudName;
   quPostSotrud.ParamByName('SotrudNo').AsSmallInt:=RetSotrud.SotrudNo;
   quPostSotrud.Open;
   spDolgTaraPost.ParamByName('@DateBegin').AsDate:=Date();
   spDolgTaraPost.ParamByName('@DateEnd').AsDate:=Date();
   spDolgTaraPost.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport9.LoadFromFile(PathFR3+'DolgTaraSotrud0.fr3');
   frxReport9.ShowReport;
  end;
 finally
 fmOtchets.spDolgTaraPost.Close;
 fmOtchets.quPostSotrud.Close;
 fmOtchets.Free;
 end;
end;

procedure TfmOtchets.dsPostSotrudDataChange(Sender: TObject;
  Field: TField);
begin
 if quPostSotrud.Active then
  begin
   spDolgTaraPost.Close;
   spDolgTaraPost.ParamByName('@PostNo').AsInteger:=quPostSotrudPostNo.AsInteger;
   spDolgTaraPost.Open;
  end;
end;

procedure TfmOtchets.frxReport9GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:=RepTitle;
  end;

 if ParName='mmm' then
  begin
   ParValue:='';
   SumAllSumma:=SumAllSumma+spDolgTaraPostPrice.AsCurrency*spDolgTaraPostKolDolg.AsCurrency;
  end;

 if ParName='SummaAll' then
  ParValue:=SumAllSumma;
end;

procedure NotLockNaklR;
begin
 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   quNaklRNotBlock.Open;
   Screen.Cursor:=crDefault;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport10.LoadFromFile(PathFR3+'NotLockNaklR0.fr3');
   frxReport10.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets.quNaklRNotBlock.Close;
 fmOtchets.Free;
 end;
end;


procedure PrihodTovarCompany;
var
 Period:TPeriodDate;
 Companyes,Tip:string;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Companyes:=SelectCompany;
 if Companyes='' then exit;

 Tip:=SelectTip(data.CodeAccess<3);

 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   RepTitle:='Получено за '+DateToStr(Period[1])+'-'+DateToStr(Period[2]);
   quPrihodCompany.ParamByName('DateBegin').AsDate:=Period[1];
   quPrihodCompany.ParamByName('DateEnd').AsDate:=Period[2];
   quPrihodCompany.MacroByName('Companyes').AsString:=Companyes;
   quPrihodCompany.MacroByName('Tip').AsString:=Tip;
   quPrihodCompany.Open;
   quCompany.MacroByName('Companyes').AsString:=Companyes;
   quCompany.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport11.LoadFromFile(PathFR3+'PrihodTovarCompany0.fr3');
   Screen.Cursor:=crDefault;
   frxReport11.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOtchets.quPrihodCompany.Close;
 fmOtchets.quCompany.Close;
 fmOtchets.Free;
 end;
end;




procedure TfmOtchets.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
if ParName = 'Mulyazh' then
  if spNotInVitrinaMulyazh.asBoolean then ParValue := 'X' else  ParValue :='';

end;

procedure TfmOtchets.spSotrudKolPostFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  if GroupSotrud <> ''
    then Accept :=  IsWordPresent(spSotrudKolPostGroupNo.AsString, GroupSotrud, [',',')','(']);
end;

end.
