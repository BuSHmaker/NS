unit OtchetTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, frxDBSet, frxClass;

type
  TfmOtchetTara = class(TForm)
    quNaklP: TQuery;
    dsNaklP: TDataSource;
    quNaklPNom: TIntegerField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPSummaTara: TBCDField;
    quNaklPName: TStringField;
    quNaklPOtdelNoTara: TSmallintField;
    frxDBNaklP: TfrxDBDataset;
    quNaklR: TQuery;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRName: TStringField;
    dsNaklR: TDataSource;
    frxDBNaklR: TfrxDBDataset;
    quNaklRSummaTara: TBCDField;
    quNaklRasTara: TQuery;
    dsNaklRasTara: TDataSource;
    frxDBNaklRasTara: TfrxDBDataset;
    quNaklRasTaraNom: TStringField;
    quNaklRasTaraDateNakl: TDateTimeField;
    quNaklRasTaraSumma: TBCDField;
    quNaklRasTaraName: TStringField;
    quNaklMTara: TQuery;
    dsNaklMTara: TDataSource;
    frxDBNaklMTara: TfrxDBDataset;
    quNaklMTaraNom: TIntegerField;
    quNaklMTaraSumma: TBCDField;
    quNaklMTaraDateNakl: TDateTimeField;
    quNaklMTaraOtdelNoIn: TSmallintField;
    quNaklMTaraOtdelNoOut: TSmallintField;
    quNaklMTaraNameOtdelIn: TStringField;
    quNaklMTaraNameOtdelOut: TStringField;
    quAddTaraAuto: TQuery;
    quAddTaraAutoNaklNo: TIntegerField;
    quAddTaraAutoDateNakl: TDateTimeField;
    quAddTaraAutoNom: TIntegerField;
    quAddTaraAutoName: TStringField;
    quAddTaraAutoKol: TBCDField;
    quAddTaraAutoPrice: TBCDField;
    quAddTaraAutoNameTara: TStringField;
    dsAddTaraAuto: TDataSource;
    frxDBAddTaraAuto: TfrxDBDataset;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    RepTitle:string;
  public
    { Public declarations }
  end;

var
  fmOtchetTara: TfmOtchetTara;
  procedure OtchetNaklPNaklRTara;
  procedure OtchetTaraVozvratNaMeste;

implementation

uses GetDate0, SelectItem0, data;

{$R *.DFM}
procedure OtchetNaklPNaklRTara;
var
 Period:TPeriodDate;
 OtdelNo:integer;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 OtdelNo:=SelectItem('Склад',['Склад №1','Склад №2','Склад №3']);
 if OtdelNo=-1 then exit;

 OtdelNo:=OtdelNo+1;


 Screen.Cursor:=crHourGlass;
 fmOtchetTara:=TfmOtchetTara.Create(Application);
 try
 with fmOtchetTara do
  begin
   RepTitle:='Отчет по тарным накладным '+DateToStr(Period[1])+' - '+DateToStr(Period[2])+' Склад '+IntToStr(OtdelNo);
   quNaklP.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklP.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklP.ParamByName('OtdelNo').AsInteger:=OtdelNo;
   quNaklP.Open;

   quNaklR.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklR.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklR.ParamByName('OtdelNo').AsInteger:=OtdelNo;
   quNaklR.Open;

   quNaklRasTara.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklRasTara.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklRasTara.ParamByName('OtdelNo').AsInteger:=OtdelNo;
   quNaklRasTara.Open;

   quNaklMTara.ParamByName('DateBegin').AsDate:=Period[1];
   quNaklMTara.ParamByName('DateEnd').AsDate:=Period[2];
   quNaklMTara.ParamByName('OtdelNo').AsInteger:=OtdelNo;
   quNaklMTara.Open;

   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'OtchetTara0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 fmOtchetTara.quNaklP.Close;
 fmOtchetTara.quNaklR.Close;
 fmOtchetTara.quNaklRasTara.Close;
 fmOtchetTara.quNaklMTara.Close;
 fmOtchetTara.Free;
 end;
end;

procedure TfmOtchetTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  begin
   ParValue:=RepTitle;
  end;
end;


procedure OtchetTaraVozvratNaMeste;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOtchetTara:=TfmOtchetTara.Create(Application);
 try
 with fmOtchetTara do
  begin
   quAddTaraAuto.ParamByName('DateBegin').AsDate:=Period[1];
   quAddTaraAuto.ParamByName('DateEnd').AsDate:=Period[2];
   quAddTaraAuto.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'OtchetTara1.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 fmOtchetTara.quAddTaraAuto.Close;
 fmOtchetTara.Free;
 end;
end;

end.
