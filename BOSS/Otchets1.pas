unit Otchets1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, DB, DBTables, RxQuery, frxDBSet, StdCtrls;

type
  TfmOtchets1 = class(TForm)
    GroupBox1: TGroupBox;
    frxDBDemandProblem: TfrxDBDataset;
    spDemandProblem: TStoredProc;
    spDemandProblemName: TStringField;
    spDemandProblemPointNo: TSmallintField;
    spDemandProblemPointName: TStringField;
    spDemandProblemOKPO: TStringField;
    spDemandProblemNom: TIntegerField;
    spDemandProblemDateNakl: TDateTimeField;
    spDemandProblemDateTimeBegin: TDateTimeField;
    spDemandProblemDateTimeFact: TDateTimeField;
    spDemandProblemDateTimeEnd: TDateTimeField;
    spDemandProblemK: TBCDField;
    spDemandProblemKBreak: TBCDField;
    spDemandProblemSBreak: TBCDField;
    spDemandProblemSIn: TBCDField;
    spDemandProblemS: TBCDField;
    spDemandProblemKIn: TBCDField;
    spDemandProblemKolAdd: TBCDField;
    spDemandProblemKolSub: TBCDField;
    spDemandProblemSSub: TBCDField;
    spDemandProblemSAdd: TBCDField;
    GroupBox2: TGroupBox;
    frxDBDemandTovarProblem: TfrxDBDataset;
    spDemandTovarProblem: TStoredProc;
    spDemandTovarProblemName: TStringField;
    spDemandTovarProblemPointNo: TSmallintField;
    spDemandTovarProblemPointName: TStringField;
    spDemandTovarProblemOKPO: TStringField;
    spDemandTovarProblemNom: TIntegerField;
    spDemandTovarProblemDateNakl: TDateTimeField;
    spDemandTovarProblemDateTimeBegin: TDateTimeField;
    spDemandTovarProblemDateTimeFact: TDateTimeField;
    spDemandTovarProblemDateTimeEnd: TDateTimeField;
    spDemandTovarProblemK: TBCDField;
    spDemandTovarProblemKBreak: TBCDField;
    spDemandTovarProblemSBreak: TBCDField;
    spDemandTovarProblemSIn: TBCDField;
    spDemandTovarProblemS: TBCDField;
    spDemandTovarProblemKIn: TBCDField;
    spDemandTovarProblemKolAdd: TBCDField;
    spDemandTovarProblemKolSub: TBCDField;
    spDemandTovarProblemSSub: TBCDField;
    spDemandTovarProblemSAdd: TBCDField;
    spDemandTovarProblemNameTovar: TStringField;
    spDemandTovarProblemNaklNo: TIntegerField;
    frxReport1: TfrxReport;
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    RepTitle : string;
    { Public declarations }
  end;

var
  fmOtchets1: TfmOtchets1;

procedure OtchetDemand;
procedure OtchetDemandTovar;
implementation

uses Data0, GetDate0, SelectPost1, SelectPoints0;

{$R *.dfm}

procedure OtchetDemand;
var Post : TRecPost;
    Period:TPeriodDate;
    Points : string;
begin
 Period:=ZapDate(2);
 if Period[1] = 0 then exit;

 Post:=SelectPostWithOKPO('(1)');
 if Post.OKPO='-1' then exit;

 Points := SelectPoints;
 if Points = '' then Exit;

 fmOtchets1:= TfmOtchets1.Create(Application);
  try
    with fmOtchets1 do
      begin
        spDemandProblem.Close;
        RepTitle:='Отчет по дисциплине поставок за';
        if Period[1] = Period[2] then RepTitle:= RepTitle+ DateToStr(Period[1]) + ' г.'
        else RepTitle:= RepTitle+ ' период с ' +DateToStr(Period[1])+' по '+DateToStr(Period[2])+ ' г.';
        spDemandProblem.ParamByName('@DateBegin').AsDate  := Period[1];
        spDemandProblem.ParamByName('@DateEnd').AsDate  := Period[2];
        spDemandProblem.ParamByName('@Points').AsString  := Points;
        spDemandProblem.ParamByName('@OKPOs').AsString  := '('''+Post.OKPO+''')';
        spDemandProblem.ParamByName('@OrderBy').AsString  := '#OKPO.Name, Points.PointName,  #Tmp.DateNakl';
        spDemandProblem.Open;
        frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'DemandProblem0.fr3');
        frxReport1.ShowReport;
      end;
  finally
  fmOtchets1.spDemandProblem.Close;
  fmOtchets1.Free;
  end;
end;

procedure TfmOtchets1.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
   if VarName= 'RepTitle' then Value:=RepTitle;
end;


procedure OtchetDemandTovar;
var Post : TRecPost;
    Period:TPeriodDate;
    Points : string;
begin
 Period:=ZapDate(2);
 if Period[1] = 0 then exit;

 Post:=SelectPostWithOKPO('(1)');
 if Post.OKPO='-1' then exit;

 Points := SelectPoints;
 if Points = '' then Exit;

 fmOtchets1:= TfmOtchets1.Create(Application);
  try
    with fmOtchets1 do
      begin
        spDemandTovarProblem.Close;
        RepTitle:='Отчет по дисциплине поставок по товарам за ';
        if Period[1] = Period[2] then RepTitle:= RepTitle+ DateToStr(Period[1]) + ' г.'
        else RepTitle:= RepTitle+ ' период с ' +DateToStr(Period[1])+' по '+DateToStr(Period[2])+ ' г.';
        spDemandTovarProblem.ParamByName('@DateBegin').AsDate  := Period[1];
        spDemandTovarProblem.ParamByName('@DateEnd').AsDate    := Period[2];
        spDemandTovarProblem.ParamByName('@Points').AsString  := Points;
        spDemandTovarProblem.ParamByName('@OKPOs').AsString    := '('''+Post.OKPO+''')';
        spDemandTovarProblem.ParamByName('@OrderBy').AsString  := ' #OKPO.Name, Points.PointName, #Tmp.DateNakl, #Tmp.NameTovar';
        spDemandTovarProblem.Open;
        frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'DemandProblem1.fr3');
        frxReport1.ShowReport;
      end;
  finally
  fmOtchets1.spDemandTovarProblem.Close;
  fmOtchets1.Free;
  end;
end;

end.
