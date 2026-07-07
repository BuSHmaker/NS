unit Budget_Profit0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, frxClass, frxDBSet, DBTables;

CONST
  CountColumnsInGroup = 4;
  FirstColumn = 6;
type
  TfmProfit = class(TForm)
    spBudget_Show_Profit: TStoredProc;
    frxDBspBudget_Show_Profit: TfrxDBDataset;
    frxUserDataSet1: TfrxUserDataSet;
    frxReport1: TfrxReport;
    procedure spBudget_Show_ProfitCalcFields(DataSet: TDataSet);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure frxUserDataSet1CheckEOF(Sender: TObject; var Eof: Boolean);
    procedure frxUserDataSet1First(Sender: TObject);
    procedure frxUserDataSet1Next(Sender: TObject);
    function NameColumn(NameField:string):string;
    function NumberCreater(Num:string):string;
  private
    { Private declarations }
  public
     Coln : integer;
     CountColGroup:integer;
     DateBegin , DateEnd : TDateTime;
     arGroupValue : array of Double;
     BigNum : string;
     SmallNum : integer;
    { Public declarations }
  end;

var
  fmProfit: TfmProfit;
procedure Budget_Profit;
implementation

uses GetDate0, SelectPoints0, Data0, SelectItem0;

{$R *.dfm}
procedure Budget_Profit;
var Period : TPeriodDate;
    Points : string;
    TipReport : integer;
begin
 Period :=  ZapDate(3);
 if Period[1] = 0 then Exit;
 Points := SelectPoints;
 if Points = '' then Exit;
 TipReport := SelectItem('Выберите формат отчета',['Полный','Сокращенный']);
 if TipReport = -1 then Exit;

 fmProfit:= TfmProfit.Create(Application);
 try
  with fmProfit do
  begin
    DateBegin := Period[1];
    DateEnd   := Period[2];
    spBudget_Show_Profit.close;
    spBudget_Show_Profit.ParamByName('@DateBegin').AsDate :=DateBegin;
    spBudget_Show_Profit.ParamByName('@DateEnd').AsDate :=DateEnd;
    spBudget_Show_Profit.ParamByName('@Points').AsString :=Points;
    spBudget_Show_Profit.Open;
     case TipReport of
      0: if spBudget_Show_Profit.FieldCount > FirstColumn + CountColumnsInGroup+3  then
               frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+ 'Budget_Profit2.fr3')
          else frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+ 'Budget_Profit3.fr3');
      1: if spBudget_Show_Profit.FieldCount > FirstColumn + CountColumnsInGroup+3  then frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+ 'Budget_Profit1.fr3')
          else frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+ 'Budget_Profit0.fr3');
     end;
    frxReport1.ShowReport;
  end;
 finally
    fmProfit.spBudget_Show_Profit.close;
  fmProfit.Free;
 end;

end;
procedure TfmProfit.spBudget_Show_ProfitCalcFields(DataSet: TDataSet);
begin
{  spBudget_Show_ProfitOtkl.AsCurrency := spBudget_Show_ProfitSummaFact.AsCurrency - spBudget_Show_ProfitSummaPlan.AsCurrency;
  if spBudget_Show_ProfitSummaPlan.AsCurrency <> 0 then
    spBudget_Show_ProfitPercent.AsCurrency := 100 * spBudget_Show_ProfitSummaFact.AsCurrency / spBudget_Show_ProfitSummaPlan.AsCurrency
    else spBudget_Show_ProfitPercent.AsCurrency := 0;}
end;

procedure TfmProfit.frxReport1GetValue(const VarName: String;
  var Value: Variant);
  var sum : Real;
      i:integer;
begin
  if VarName = 'RepTitle' then Value := 'Отчет по прибыли за период с ' +
         DateToStr(DateBegin)+' по '+ DateToStr(DateEnd);

 if VarName='Num' then
      Value:=NumberCreater(spBudget_Show_Profit.Fields[0].AsString);

 if VarName='Name' then
  Value:=spBudget_Show_Profit.Fields[1].AsString;

 if VarName='ArticleId' then
  begin
    if spBudget_Show_Profit.Fields[spBudget_Show_Profit.Fields.Count-2].AsInteger <> -1
    then Value:=spBudget_Show_Profit.Fields[spBudget_Show_Profit.Fields.Count-2].AsString
    else Value:='0';
  end;
 if VarName='NameAll' then
    begin
    if spBudget_Show_Profit.FieldCount < FirstColumn + CountColumnsInGroup+3 then
      Value:=NameColumn(spBudget_Show_Profit.Fields[FirstColumn+1].FieldName)
      else Value:='Всего';
    end;
 if VarName='PA' then
  Value:=spBudget_Show_Profit.Fields[2].AsFloat;

 if VarName='FA' then
  Value:=spBudget_Show_Profit.Fields[3].AsFloat;

 if VarName='OA' then
  Value:=spBudget_Show_Profit.Fields[4].AsFloat;

 if VarName='RA' then
  Value:=spBudget_Show_Profit.Fields[5].AsFloat;

 if VarName='P' then
  Value:=spBudget_Show_Profit.Fields[Coln].AsFloat;

 if VarName='F' then
  Value:=spBudget_Show_Profit.Fields[Coln+1].AsFloat;

 if VarName='O' then
  Value:=spBudget_Show_Profit.Fields[Coln+2].AsFloat;

 if VarName='R' then
  Value:=spBudget_Show_Profit.Fields[Coln+3].AsFloat;

 if VarName='NameColn' then
    Value:=NameColumn(spBudget_Show_Profit.Fields[Coln].FieldName);
end;

procedure TfmProfit.frxUserDataSet1CheckEOF(Sender: TObject;
  var Eof: Boolean);
begin
 EOF := (Coln=(spBudget_Show_Profit.FieldCount-2))
end;

procedure TfmProfit.frxUserDataSet1First(Sender: TObject);
begin
 Coln:= FirstColumn;
end;

procedure TfmProfit.frxUserDataSet1Next(Sender: TObject);
begin
  Inc(Coln,CountColumnsInGroup);
end;

function TfmProfit.NameColumn(NameField: string): string;
begin
  with dmDataModule do
    begin
      quPoints.MacroByName('_where').AsString := 'PointNo = '+Copy(NameField,3,Length(NameField)-2);
      quPoints.Prepare;
      quPoints.Open;
      Result := quPoints.FieldByName('PointName').AsString;
      quPoints.Close;
    end;
end;

function TfmProfit.NumberCreater(Num: string): string;
begin
  if Num <> '' then
     begin
       BigNum := Num;
       Result := BigNum;
       SmallNum:=0;
     end
     else
     begin
       SmallNum := SmallNum + 1;
       Result :=  BigNum + IntToStr(SmallNum)+'.';
     end;
end;

end.
