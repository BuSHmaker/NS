unit Otchets0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, frxClass,  frxDBSet, Grids, DBGrids, RxQuery, frxExportPDF,
  frxExportRTF, frxExportXML, frxExportTXT, frxExportHTML, frxExportXLS,
  frxDMPExport;

type
  TfmOtchets = class(TForm)
    quHodkaM: TQuery;
    quHodkaMHodkaNo: TIntegerField;
    quHodkaMNom: TIntegerField;
    quHodkaMCarName: TStringField;
    quHodkaMCarNo: TSmallintField;
    quHodkaMDateHodka: TDateTimeField;
    quHodkaMDateBegin: TDateTimeField;
    quHodkaMDateEnd: TDateTimeField;
    quHodkaMSpravka: TStringField;
    quHodkaMName: TStringField;
    dsHodkaM: TDataSource;
    frxDBDataset1: TfrxDBDataset;
    quHodkaMNaklNom: TIntegerField;
    quRashod: TRxQuery;
    quRashodTovarNo: TSmallintField;
    quRashodNameTovar: TStringField;
    quRashodKol: TBCDField;
    dsRashod: TDataSource;
    frxDBDataset2: TfrxDBDataset;
    quRashodCompanyName: TStringField;
    quNaklR: TRxQuery;
    dsNaklR: TDataSource;
    quNaklRName: TStringField;
    frxDBDataset3: TfrxDBDataset;
    quNaklR2: TRxQuery;
    quNaklR2Name: TStringField;
    dsNaklR2: TDataSource;
    frxDBDataset4: TfrxDBDataset;
    quWork: TQuery;
    quHodkaMExpeditorName: TStringField;
    quNaklR2Phone: TStringField;
    quNaklR2PostNo: TSmallintField;
    quHodkaM2: TQuery;
    quHodkaM2Nom: TIntegerField;
    quHodkaM2CarName: TStringField;
    quHodkaM2ExpeditorName: TStringField;
    quNaklRasTara: TQuery;
    dsNaklRasTara: TDataSource;
    frxDBDataset5: TfrxDBDataset;
    quNaklRasTaraPostNo: TSmallintField;
    quNaklRasTaraNom: TStringField;
    quNaklRasTaraKol: TBCDField;
    quNaklRasTaraNameTara: TStringField;
    quNaklRasTaraName: TStringField;
    quNaklRasTaraItog: TQuery;
    frxDBDataset6: TfrxDBDataset;
    dsNaklRasTaraItog: TDataSource;
    quNaklRasTaraItogNameTara: TStringField;
    quNaklRasTaraItogKol: TBCDField;
    quNaklR2CategorName: TStringField;
    quNaklR2Address: TStringField;
    quNaklRAddress: TStringField;
    quNaklR2AddressNo: TSmallintField;
    quNaklR2WorkTime: TStringField;
    quRashodWeight: TBCDField;
    quNaklR2Weight: TBCDField;
    spDolgTaraPost: TStoredProc;
    spDolgTaraPostKolDolg: TBCDField;
    spDolgTaraPostPrice: TBCDField;
    spDolgTaraPostNameTara: TStringField;
    dsDolgTaraPost: TDataSource;
    frxDBDataset7: TfrxDBDataset;
    quNaklRPosts: TRxQuery;
    quNaklRPostsPostNoFirst: TSmallintField;
    quNaklRPostsName: TStringField;
    frxDBDataset8: TfrxDBDataset;
    dsNaklRPosts: TDataSource;
    quHodkaM2DateHodka: TDateTimeField;
    quLimitDolgTara: TQuery;
    quLimitDolgTaraNameTara: TStringField;
    quLimitDolgTaraKol: TBCDField;
    dsLimitDolgTara: TDataSource;
    frxDBDataset9: TfrxDBDataset;
    quRashodKolPerPak: TBCDField;
    quHodkaMKolPak: TBCDField;
    quNaklR2KolPak: TBCDField;
    quHodkaM2DriverName: TStringField;
    quNaklR2K: TIntegerField;
    quNaklRasTaraTipDoc: TSmallintField;
    quNaklRasTaraNaklNo_: TIntegerField;
    quNaklRasTaraGroupField: TStringField;
    quNaklR2S: TBCDField;
    frxDotMatrixExport1: TfrxDotMatrixExport;
    frxDBDataset10: TfrxDBDataset;
    frxDBDataset11: TfrxDBDataset;
    quHodkaMShortName: TStringField;
    quNaklR2ShortName: TStringField;
    quRashodPointNo: TSmallintField;
    quBottle: TQuery;
    quBottleNameTara: TStringField;
    quNaklR2PointNo: TSmallintField;
    quNaklRs: TQuery;
    quNaklRsNom: TIntegerField;
    quNaklRsTipName: TStringField;
    quNaklRsNaklNo: TIntegerField;
    quNaklRTaras: TRxQuery;
    frxReport4: TfrxReport;
    quNaklR2OrderNo: TSmallintField;
    quRashodShortName: TStringField;
    frxReport3: TfrxReport;
    frxReport1: TfrxReport;
    frxReport2: TfrxReport;
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure dsNaklRPostsDataChange(Sender: TObject; Field: TField);
    procedure spDolgTaraPostFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure quNaklRasTaraCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    KolPak:double;
    RepTitle:string;
    prvHodkaNo:integer;
  public
    { Public declarations }
  end;

var
  fmOtchets: TfmOtchets;
  procedure OtchetDay;
  procedure PrintLoadCar(HodkaNo:integer;ListNakl:TStringList);
  procedure PrintLoadCarShort(HodkaNo:integer);

implementation

uses GetDate0, SelectItem0, Data0;

{$R *.DFM}

procedure OtchetDay;
var
 Period:TPeriodDate;
begin

 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
    quHodkaM.ParamByName('DateBegin').AsDate:=Period[1];
    quHodkaM.ParamByName('DateEnd').AsDate:=Period[2];
    quHodkaM.Open;
    frxReport1.LoadFromFile('Otchet0.fr3');
    frxReport1.ShowReport;
  end;
 finally
 fmOtchets.quHodkaM.Close;
 fmOtchets.Free;
 end;
end;

procedure PrintLoadCar(HodkaNo:integer;ListNakl:TStringList);
var
 TmpStr:string;
 i:integer;
begin
 fmOtchets:=TfmOtchets.Create(Application);
 try
 with fmOtchets do
  begin
   TmpStr:='';
   for i:=0 to ListNakl.Count-1 do
    TmpStr:=TmpStr+ListNakl[i]+',';
   if Length(TmpStr)>0 then
    TmpStr:=Copy(TmpStr,1,Length(TmpStr)-1);
   TmpStr:='('+TmpStr+')';
   KolPak:=0;
//   quRashod.MacroByName('_Nakls').AsString:='(select NaklNo from NaklR NR where (NR.NaklNo IN '+
//                                             TmpStr+') and (NR.PointNo = Rashod.PointNo))';
 //  quNaklR.MacroByName('_Nakls').AsString:='(select NaklNo from NaklR NR where (NR.NaklNo IN '+
 //                                            TmpStr+') and (NR.PointNo = Post.PointNo) )';;

   quRashod.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quRashod.Open;
   quNaklR.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quNaklR.Open;

   quHodkaM2.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quHodkaM2.Open;

   frxReport2.LoadFromFile('LoadCar0.fr3');
   frxReport2.ShowReport;
  end;
 finally
 fmOtchets.quHodkaM2.Close;
 fmOtchets.quNaklR.Close;
 fmOtchets.quRashod.Close;
 fmOtchets.Free;
 end;

end;

procedure TfmOtchets.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='KolPak'  then
  begin
   ParValue:='';
   if quRashodKolPerPak.AsCurrency>0 then
    begin
     ParValue:=IntToStr(Trunc(quRashodKol.AsFloat/quRashodKolPerPak.AsFloat));
     if Frac(quRashodKol.AsFloat/quRashodKolPerPak.AsFloat)>0 then
      ParValue:=ParValue+'+('+FloatToStr(quRashodKol.AsCurrency-Trunc(quRashodKol.AsCurrency/quRashodKolPerPak.AsCurrency)*quRashodKolPerPak.AsCurrency)+')';
      KolPak := KolPak+quRashodKol.AsFloat/quRashodKolPerPak.AsFloat;
    end;
  end;

 if ParName='KolAllPak' then
  begin
   ParValue:=Integer(Round(KolPak));
   KolPak:=0;
  end;
 if ParName='ShortName' then
  begin
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('select ShortName from points where PointNo = :PointNo');
   quWork.ParamByName('PointNo').AsInteger:=quRashodPointNo.asInteger;
   quWork.Open;
   ParValue:=quWork.FieldByName('ShortName').asString;
   quWork.Close;
  end;
end;

procedure PrintLoadCarShort(HodkaNo:integer);
var i : integer;
begin
 fmOtchets:=TfmOtchets.Create(Application);
 try
 fmOtchets.prvHodkaNo:=HodkaNo;
 with fmOtchets do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Cars.CarName                 '+
                  'from HodkaM,Cars                    '+
                  'where (HodkaM.HodkaNo=:HodkaNo) and '+
                  '      (HodkaM.CarNo=Cars.CarNo)     ');
   quWork.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quWork.Open;
   RepTitle:=quWork.FieldByName('CarName').AsString;
   quWork.Close;
   i:=SelectItem('Сортировать',[' По получателю',' По номеру'],1);
   Case i of
        0: quNaklR2.MacroByName('_orderby').AsString := ' Post.Name,AddressPost.Address ';
        1: quNaklR2.MacroByName('_orderby').AsString := ' HodkaD.OrderNo '
   ELSE exit;
   end;

   quNaklR2.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quNaklR2.Open;

   quHodkaM2.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quHodkaM2.Open;

   quNaklRPosts.ParamByName('HodkaNo').AsInteger:=HodkaNo;
   quNaklRPosts.Open;
   data0.ReadBottle;

   frxReport3.LoadFromFile('LoadCar1.fr3');
   frxReport3.ShowReport;
  end;
 finally

 fmOtchets.quNaklRasTaraItog.Close;
 fmOtchets.quNaklRasTara.Close;
 fmOtchets.quHodkaM2.Close;
 fmOtchets.quNaklR2.Close;
 fmOtchets.spDolgTaraPost.Filtered:=False;
 fmOtchets.spDolgTaraPost.Close;
 fmOtchets.quNaklRPosts.Close;
 fmOtchets.quLimitDolgTara.Close;
 data0.BottleList.Free;
 fmOtchets.Free;
 end;

end;

procedure TfmOtchets.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
  var NaklNos : string;
begin
 if ParName='CarName' then  ParValue:=quHodkaM2CarName.AsString;

 if ParName='Nom' then  ParValue:=quHodkaM2Nom.AsString;

  if ParName='DriverName' then  ParValue:=quHodkaM2DriverName.AsString;

  if ParName='DateHodka' then  ParValue:=quHodkaM2DateHodka.AsDateTime;

  if ParName='ExpeditorName' then  ParValue:=quHodkaM2ExpeditorName.AsString;

  if ParName='B0' then  ParValue:=data0.GetNameBottle(0);
  if ParName='B1' then  ParValue:=data0.GetNameBottle(1);
  if ParName='B2' then  ParValue:=data0.GetNameBottle(2);
  if ParName='B3' then  ParValue:=data0.GetNameBottle(3);
  if ParName='B4' then  ParValue:=data0.GetNameBottle(4);
  if ParName='B5' then  ParValue:=data0.GetNameBottle(5);
  if ParName='B6' then  ParValue:=data0.GetNameBottle(6);
  if ParName='B7' then  ParValue:=data0.GetNameBottle(7);
  if ParName='B8' then  ParValue:=data0.GetNameBottle(8);
  if ParName='B9' then  ParValue:=data0.GetNameBottle(9);
  if ParName='B10' then  ParValue:=data0.GetNameBottle(10);
  if ParName='B11' then  ParValue:=data0.GetNameBottle(11);
  if ParName='B12' then  ParValue:=data0.GetNameBottle(12);
  if ParName='B13' then  ParValue:=data0.GetNameBottle(13);
  if ParName='B14' then  ParValue:=data0.GetNameBottle(14);
  if ParName='B15' then  ParValue:=data0.GetNameBottle(15);
  if ParName='B16' then  ParValue:=data0.GetNameBottle(16);
  if ParName='K' then  if quNaklR2K.AsInteger <> 0 then ParValue:=Format('%d', [quNaklR2K.AsInteger]) else ParValue:='';
  if ParName='S' then  if quNaklR2S.AsFloat <> 0 then ParValue:=Format('%8.2f', [quNaklR2S.AsFloat]) else ParValue:='';

 if ParName='NomNakls' then
  begin
   quNaklRs.Close;

   quNaklRs.ParamByName('PostNo').AsInteger:=quNaklR2PostNo.AsInteger;
   quNaklRs.ParamByName('AddressNo').AsInteger:=quNaklR2AddressNo.AsInteger;
   quNaklRs.ParamByName('PointNo').AsInteger:=quNaklR2PointNo.AsInteger;
   quNaklRs.ParamByName('HodkaNo').AsInteger:=fmOtchets.prvHodkaNo;
   ParValue:='';
   NaklNos := '';
   quNaklRs.Open;
   while not quNaklRs.EOF do
    begin
   //  if ParValue<>'' then ParValue:=ParValue+#13;
     ParValue:=ParValue+quNaklRs.FieldByName('Nom').AsString+Copy(quNaklRs.FieldByName('TipName').AsString,1,2)+#13;
     if NaklNos <> '' then NaklNos := NaklNos + ',';
     NaklNos := NaklNos + quNaklRs.FieldByName('NaklNo').AsString;
     quNaklRs.Next;
    end;
   quNaklRs.Close;
    if NaklNos <> '' then
        begin
          quNaklRTaras.ParamByName('PointNo').AsInteger:=quNaklR2PointNo.AsInteger;
          quNaklRTaras.MacroByName('_NaklNos').AsString := '('+NaklNos+')';
          quNaklRTaras.Open;
             while not quNaklRTaras.EOF do
              begin
 //              if ParValue<>'' then ParValue:=ParValue+#13;
               ParValue:=ParValue+' тара '+quNaklRTaras.FieldByName('Nom').AsString+#13;
               quNaklRTaras.Next;
              end;
          quNaklRTaras.Close;
        end;
  end;
end;

procedure TfmOtchets.dsNaklRPostsDataChange(Sender: TObject;
  Field: TField);
begin
 spDolgTaraPost.Filtered:=False;
 spDolgTaraPost.Close;
 spDolgTaraPost.ParamByName('@PostNo').AsSmallInt:=quNaklRPostsPostNoFirst.AsInteger;
 spDolgTaraPost.Open;
 spDolgTaraPost.Filtered:=True;
end;

procedure TfmOtchets.spDolgTaraPostFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=(spDolgTaraPostKolDolg.AsFloat<>0);
end;

procedure TfmOtchets.quNaklRasTaraCalcFields(DataSet: TDataSet);
begin
 quNaklRasTaraGroupField.AsString:=format('%d_%d',[quNaklRasTaraTipDoc.AsInteger,quNaklRasTaraNaklNo_.Asinteger]);
end;


end.
