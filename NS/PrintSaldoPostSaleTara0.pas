unit PrintSaldoPostSaleTara0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, frxDBSet, DB, DBTables, RxQuery;

type
  TfmPrintSaldoPostSaleTara = class(TForm)
    quSaldoPostSaleTara: TRxQuery;
    frxDBDSSaldoPostSaleTara: TfrxDBDataset;
    quSaldoPostSaleTaraAddress: TStringField;
    quSaldoPostSaleTaraNameTara: TStringField;
    quSaldoPostSaleTaraKolP: TBCDField;
    quSaldoPostSaleTaraSumP: TBCDField;
    quSaldoPostSaleTaraKolR: TBCDField;
    quSaldoPostSaleTaraSumR: TBCDField;
    quSaldoPostSaleTaraKolSaldo: TFloatField;
    quSaldoPostSaleTaraSumSaldo: TFloatField;
    quSaldoPostSaleAllTara: TRxQuery;
    quSaldoPostSaleAllTaraKolSaldo: TFloatField;
    quSaldoPostSaleAllTaraSumSaldo: TFloatField;
    frxDBDSSaldoPostSaleAllTara: TfrxDBDataset;
    quSaldoPostSaleAllTaraNameTara: TStringField;
    quSaldoPostSaleAllTaraKolP: TBCDField;
    quSaldoPostSaleAllTaraSumP: TBCDField;
    quSaldoPostSaleAllTaraKolR: TBCDField;
    quSaldoPostSaleAllTaraSumR: TBCDField;
    frxReport1: TfrxReport;
    procedure quSaldoPostSaleTaraCalcFields(DataSet: TDataSet);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure quSaldoPostSaleAllTaraCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    RepTitle : string;
    { Public declarations }
  end;

var
  fmPrintSaldoPostSaleTara: TfmPrintSaldoPostSaleTara;

procedure PrintSaldoPostSaleTara(Tip:integer);
implementation

uses SelectPosts0, GetDate0, SelTip, data;

{$R *.dfm}

procedure PrintSaldoPostSaleTara(Tip:integer);
var Buh    : string;
    Period : TPeriodDate;
    RPost  : TRPost;
begin
 fmPrintSaldoPostSaleTara:=TfmPrintSaldoPostSaleTara.Create(Application);
 try
 with fmPrintSaldoPostSaleTara do
  begin
   if Tip = 1 then
     begin
      RPost := SelectPost;
      if RPost.PostNo =-1 then Exit;
     end;

   Period:=ZapDate(4);
   if Period[1]=0 then exit;

   Buh := SelectTip(True);
   if Buh = '' then Exit;

   RepTitle := 'Отчет по продаже/закупке тары ';

   quSaldoPostSaleAllTara.Close;
   if Tip = 1 then
     begin
      RepTitle := RepTitle + ' по '+ RPost.Name;
      quSaldoPostSaleTara.Close;
      quSaldoPostSaleTara.MacroByName('Buhs').AsString    := Buh;
      quSaldoPostSaleTara.ParamByName('DateBegin').AsDate := Period[1];
      quSaldoPostSaleTara.ParamByName('DateEnd').AsDate   := Period[2];
      quSaldoPostSaleTara.ParamByName('PostNo').AsInteger := RPost.PostNo;
      quSaldoPostSaleTara.Open;
      quSaldoPostSaleAllTara.MacroByName('PostsP').AsString    := 'NaklP.PostNo    = '+IntToStr(RPost.PostNo)+ ' ';
      quSaldoPostSaleAllTara.MacroByName('PostsR').AsString    := 'NaklR.PostNo    = '+IntToStr(RPost.PostNo)+ ' ';
     end;

   quSaldoPostSaleAllTara.MacroByName('Buhs').AsString    := Buh;
   quSaldoPostSaleAllTara.Prepare;
   quSaldoPostSaleAllTara.ParamByName('DateBegin').AsDate := Period[1];
   quSaldoPostSaleAllTara.ParamByName('DateEnd').AsDate   := Period[2];
   quSaldoPostSaleAllTara.Open;

   if Period[1] = Period[2] then RepTitle := RepTitle + ' за ' + DateToStr(Period[1])
                            else RepTitle := RepTitle + ' c ' + DateToStr(Period[1]) +
                                                        ' по ' + DateToStr(Period[2]);
  Case Tip of
   1: frxReport1.LoadFromFile(PathFR3+'PrintSaldoPostSaleTara0.fr3');
   2: frxReport1.LoadFromFile(PathFR3+'PrintSaldoPostSaleTara1.fr3');
  end;
   frxReport1.ShowReport;
  end;
 finally
 fmPrintSaldoPostSaleTara.quSaldoPostSaleTara.Close;
 fmPrintSaldoPostSaleTara.quSaldoPostSaleAllTara.Close;
 fmPrintSaldoPostSaleTara.Free;
 end;
end;

procedure TfmPrintSaldoPostSaleTara.quSaldoPostSaleTaraCalcFields(
  DataSet: TDataSet);
begin
   quSaldoPostSaleTaraKolSaldo.AsFloat := quSaldoPostSaleTaraKolR.AsFloat-
                                          quSaldoPostSaleTaraKolP.AsFloat;
   quSaldoPostSaleTaraSumSaldo.AsFloat := quSaldoPostSaleTaraSumR.AsFloat-
                                          quSaldoPostSaleTaraSumP.AsFloat;
end;

procedure TfmPrintSaldoPostSaleTara.frxReport1GetValue(
  const VarName: String; var Value: Variant);
begin
 if VarName = 'RepTitle' then Value := RepTitle;
end;

procedure TfmPrintSaldoPostSaleTara.quSaldoPostSaleAllTaraCalcFields(
  DataSet: TDataSet);
begin
   quSaldoPostSaleAllTaraKolSaldo.AsFloat := quSaldoPostSaleAllTaraKolR.AsFloat
                                             - quSaldoPostSaleAllTaraKolP.AsFloat;
   quSaldoPostSaleAllTaraSumSaldo.AsFloat := quSaldoPostSaleAllTaraSumR.AsFloat
                                             - quSaldoPostSaleAllTaraSumP.AsFloat;

end;

end.
