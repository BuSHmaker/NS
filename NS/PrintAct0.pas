unit PrintAct0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxDBSet, frxClass, Db, DBTables, RxQuery;

type
  TfmPrintAct = class(TForm)
    quActTovarD: TRxQuery;
    dsActTovarD: TDataSource;
    frxDBActTovarD: TfrxDBDataset;
    quActTovarM: TQuery;
    quActTovarMDateAct: TDateTimeField;
    quActTovarMNom: TStringField;
    quActTovarMSpravka: TStringField;
    quActTovarMSkladName: TStringField;
    quSelfPost: TQuery;
    quSelfPostNameLong: TStringField;
    quSelfPostSurName: TStringField;
    quSelfPostFirstName: TStringField;
    quSelfPostPatronymic: TStringField;
    quSelfPostDirector: TStringField;
    quWork: TQuery;
    quActTovarMSummaWithOutNDS: TFloatField;
    quActTovarMSummaIn: TBCDField;
    quActTovarMTip: TSmallintField;
    quActTovarMNameTip: TStringField;
    frxDBSelfPost: TfrxDBDataset;
    frxDBActTovarM: TfrxDBDataset;
    quSelfPostOKPO: TStringField;
    quActTovarDKol: TBCDField;
    quActTovarDPriceIn: TBCDField;
    quActTovarDPriceOut: TBCDField;
    quActTovarDPriceInWithOutNDS: TFloatField;
    quActTovarDEdIzm: TStringField;
    quActTovarDVidName: TStringField;
    quActTovarDNameTovar: TStringField;
    quActTovarDTip: TSmallintField;
    quActTovarDDetailNo: TSmallintField;
    frxReport1: TfrxReport;
    procedure quSelfPostCalcFields(DataSet: TDataSet);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quActTovarMCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    Kol:Currency;
  public
    { Public declarations }
  end;

var
  fmPrintAct: TfmPrintAct;
  procedure PrintActTovar(ActNo:integer);
implementation

uses data, Utils;

{$R *.DFM}
procedure PrintActTovar(ActNo:integer);
begin
 Screen.Cursor:=crHourGlass;
 fmPrintAct:=TfmPrintAct.Create(Application);
 try
 with fmPrintAct do
  begin
   quActTovarD.ParamByName('ActNo').AsInteger:=ActNo;
   quActTovarM.ParamByName('ActNo').AsInteger:=ActNo;
   quSelfPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   quActTovarM.Open;
   quActTovarD.Open;
   Kol:=0;
   while not quActTovarD.Eof do
    begin
     Kol:=Kol+quActTovarDKol.AsCurrency;
     quActTovarD.Next;
    end;
   quSelfPost.Open;
   frxReport1.LoadFromFile(PathFR3+'ActSpis1.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmPrintAct.quActTovarM.Close;
 fmPrintAct.quActTovarD.Close;
 fmPrintAct.quSelfPost.Close;
 fmPrintAct.Free;
 end;
end;

procedure TfmPrintAct.quSelfPostCalcFields(DataSet: TDataSet);
begin
 quSelfPostDirector.AsString:=quSelfPostSurName.AsString;
 if length(quSelfPostFirstName.AsString)>0 then
  quSelfPostDirector.AsString:=quSelfPostDirector.AsString+' '+Copy(quSelfPostFirstName.AsString,1,1)+'.';
 if length(quSelfPostPatronymic.AsString)>0 then
  quSelfPostDirector.AsString:=quSelfPostDirector.AsString+' '+Copy(quSelfPostPatronymic.AsString,1,1)+'.';
end;

procedure TfmPrintAct.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='SummaString' then
  ParValue:=format('%s грн %.2d коп.',[IntToString(Trunc(quActTovarMSummaIn.AsCurrency)),
                              Round(Frac(quActTovarMSummaIn.AsCurrency)*100)]);

 if ParName='KolString' then
  ParValue:=IntToString(Trunc(Kol));
end;

procedure TfmPrintAct.quActTovarMCalcFields(DataSet: TDataSet);
begin
 if quActTovarMTip.AsInteger=1 then
  quActTovarMNameTip.AsString:='Акт оприходования излишков'
 else
  quActTovarMNameTip.AsString:='Акт списания';
end;

end.
