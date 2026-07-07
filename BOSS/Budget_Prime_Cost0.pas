unit Budget_Prime_Cost0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, DB, DBTables, Grids, DBGridEh, Mask,
  ToolEdit, RXSpin, ComCtrls, ToolWin, ActnList, ExtCtrls, RXSwitch,
  RxMemDS, Buttons, TeEngine, Series, TeeProcs, Spin, frxClass, frxDBSet, IUtils;

Const
  CountColumnsInGroup = 4;
  FirstColumn = 10;
  CountCalcField = 72;
  CountGroup = 4;
type
  TRetColnName = record
                  TipNo : integer;
                  Title : string;
                 end;
type
  TfmBudget_Prime_Cost = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    spBudget_Prime_Cost: TStoredProc;
    cbeOrganization: TComboEdit;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    ActionList1: TActionList;
    AcExec: TAction;
    AcExit: TAction;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    DBGridEh1: TDBGridEh;
    DBGridEh2: TDBGridEh;
    dsBudget_Sale: TDataSource;
    StatusBar1: TStatusBar;
    ProgressBar1: TProgressBar;
    spYear: TSpinEdit;
    ToolButton4: TToolButton;
    acShowDetail: TAction;
    ToolButton5: TToolButton;
    frxDBDataset1: TfrxDBDataset;
    Memo1: TMemo;
    Print: TAction;
    ToolButton7: TToolButton;
    clbPlace: TCheckListBox;
    ToolButton6: TToolButton;
    ToolButton10: TToolButton;
    clbOrganization: TCheckListBox;
    mdBudget_Prime_Cost: TRxMemoryData;
    dsmdBudget_Sale: TDataSource;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    ToolBar3: TToolBar;
    ToolButton8: TToolButton;
    cbePlace: TComboEdit;
    cbeVidNaklR: TComboEdit;
    clbVidNaklR: TCheckListBox;
    frxUserDataSet1: TfrxUserDataSet;
    frxReport1: TfrxReport;
    procedure FormShow(Sender: TObject);
    procedure AcExecExecute(Sender: TObject);
    procedure AcExitExecute(Sender: TObject);
    procedure acShowDetailExecute(Sender: TObject);
    procedure PrintExecute(Sender: TObject);
    procedure spBudget_Prime_CostAfterOpen(DataSet: TDataSet);
    function GetColnName(FieldName: string; OnlyHeaderTitle : Boolean): TRetColnName;
    function GetTipColn(FieldName: string): integer;
    procedure DBGridEh2SumListAfterRecalcAll(Sender: TObject);
    procedure mdBudget_Prime_CostAfterOpen(DataSet: TDataSet);
    procedure DBGridEh1SumListAfterRecalcAll(Sender: TObject);
    procedure frxUserDataSet1CheckEOF(Sender: TObject; var Eof: Boolean);
    procedure frxUserDataSet1First(Sender: TObject);
    procedure frxUserDataSet1Next(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure ReadGroupSum(VarName : string;var  Value: Variant);

{    procedure SumGroupValue(Index : integer; Value : Double);
    procedure ZeroGroupValue;
    function GetGroupValue(Index : integer; IndexGroup : integer): Double;
 }
  private
    Points:string;

    { Private declarations }
    procedure ReadPoints;
  public
    Coln : integer;
    GroupValues :TGroupValues;
  {  arGroupValue : array[1..CountGroup,1..CountCalcField] of Double;}

    clTocbeVidNaklR, clTocbeOrganization, clTocbePlace  : TCheckListToComboEdit;
    { Public declarations }
 end;

var
  fmBudget_Prime_Cost: TfmBudget_Prime_Cost;
  Procedure Budget_Prime_Cost;
implementation

uses Data0, SelectVidNakl0, EditPlanCompany0, PrintUniversalUnit, Utils;

{$R *.dfm}
Procedure Budget_Prime_Cost;
Begin
Try
 fmBudget_Prime_Cost:=TfmBudget_Prime_Cost.Create(Application);
 with fmBudget_Prime_Cost do
 begin
  GroupValues := TGroupValues.Create(CountGroup,CountCalcField, FirstColumn);
  clTocbePlace  := TCheckListToComboEdit.Create(cbePlace,clbPlace, fmBudget_Prime_Cost,
                   225,dmDataModule.quPlace,'PlaceNo','PlaceName');
  clTocbeOrganization := TCheckListToComboEdit.Create(cbeOrganization,clbOrganization, fmBudget_Prime_Cost,
                   225,dmDataModule.quOrganization,'OrganizationNo','OrganizationName');
  clTocbeVidNaklR := TCheckListToComboEdit.Create(cbeVidNaklR,clbVidNaklR, fmBudget_Prime_Cost,
                   150,dmDataModule.quVidNaklR,'VidNaklNo','VidNaklName');
 end;
 fmBudget_Prime_Cost.ShowModal;
finally
 fmBudget_Prime_Cost.Free;
end
end;

procedure TfmBudget_Prime_Cost.FormShow(Sender: TObject);
Var
    y,m,d:word;
begin
 DecodeDate(Date(),y,m,d);
 spYear.Value:=Y;
 fmBudget_Prime_Cost.WindowState:=wsMaximized;
end;

procedure TfmBudget_Prime_Cost.AcExecExecute(Sender: TObject);
var
 PointNo,i : integer;
 ColnName: TRetColnName;
begin
 spBudget_Prime_Cost.Close;

 ReadPoints;
 if Points = '' then exit;

 if clTocbeVidNaklR.Value='' then exit;

 StatusBar1.Panels.Items[0].Text:='Выполнение запроса...';
 Application.ProcessMessages;
 spBudget_Prime_Cost.ParamByName('@VidNakl').AsString:=clTocbeVidNaklR.Value;
 spBudget_Prime_Cost.ParamByName('@Year').AsSmallInt:=spYear.Value;
 spBudget_Prime_Cost.ParamByName('@Points').AsString:=Points;
 spBudget_Prime_Cost.Open;
 mdBudget_Prime_Cost.Close;
 mdBudget_Prime_Cost.CopyStructure(spBudget_Prime_Cost);
 PointNo := -1;
 mdBudget_Prime_Cost.Open;
 while not spBudget_Prime_Cost.Eof do
   begin
     if PointNo = spBudget_Prime_Cost.FieldByName('PointNo').AsInteger then
     begin
       mdBudget_Prime_Cost.Edit;
       for i:= 0 to mdBudget_Prime_Cost.FieldCount-1 do
         begin
           ColnName := GetColnName(mdBudget_Prime_Cost.Fields[i].FieldName, False);
           if ColnName.TipNo <> -1 then
            begin
            if (ColnName.TipNo mod 4) <> 0 then
              mdBudget_Prime_Cost.Fields[i].Value := mdBudget_Prime_Cost.Fields[i].Value + spBudget_Prime_Cost.Fields[i].Value
             else
              begin
//               if mdBudget_Sale.Fields[i-3].Value <> 0 then
//                  mdBudget_Sale.Fields[i].Value := 100 * mdBudget_Sale.Fields[i-1].Value / mdBudget_Sale.Fields[i-3].Value;
              end;
            end;
         end;
     end
     else
     begin
       mdBudget_Prime_Cost.Append;
       for i:= 0 to mdBudget_Prime_Cost.FieldCount-1 do
           mdBudget_Prime_Cost.Fields[i].Value := spBudget_Prime_Cost.Fields[i].Value;
       PointNo := spBudget_Prime_Cost.FieldByName('PointNo').AsInteger;
     end;
     mdBudget_Prime_Cost.Post;
     spBudget_Prime_Cost.Next;
   end;
 DBGridEh1SumListAfterRecalcAll(nil);
 DBGridEh2SumListAfterRecalcAll(nil);
end;

procedure TfmBudget_Prime_Cost.AcExitExecute(Sender: TObject);
begin
  fmBudget_Prime_Cost.Close;
end;

procedure TfmBudget_Prime_Cost.acShowDetailExecute(Sender: TObject);
begin

  // EditPlanCompany;
end;

procedure TfmBudget_Prime_Cost.PrintExecute(Sender: TObject);
begin
 GroupValues.Ini;
 if not spBudget_Prime_Cost.IsEmpty then
   begin
     frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+ 'Budget_Sale0.fr3');
     frxReport1.ShowReport;
   end;

 // PrintToFr3(DBGridEh1,'Бюджет продаж ', 'за '+spYear.Text+'год.'+'{'+cbePlace.Text+'}')
end;

procedure TfmBudget_Prime_Cost.ReadPoints;
begin
  Points := '';
  if (clTocbePlace.Value <> '') and (clTocbeOrganization.Value <> '') then
  with dmDataModule do
   begin
     quPoints.Close;
     quPoints.MacroByName('_where').AsString :=
          ' (OrganizationNo IN '+clTocbeOrganization.Value+') and'+
          ' (PlaceNo IN '+clTocbePlace.Value+')';
     quPoints.Prepare;
     quPoints.Open;
     while not quPoints.Eof do
       begin
         if Points <> '' then Points := Points + ',';
         Points := Points + quPointsPointNo.AsString;
         quPoints.Next;
       end;
     if Points <> '' then Points := '('+Points + ')';
     quPoints.Close;
   end;
end;

procedure TfmBudget_Prime_Cost.spBudget_Prime_CostAfterOpen(DataSet: TDataSet);
var
 i:integer;
 Col:TColumnEh;
 ColnName:TRetColnName;
begin
 DBGridEh2.FrozenCols:=0;
 for i := 0 to spBudget_Prime_Cost.FieldCount-1 do
  begin
  if (spBudget_Prime_Cost.Fields[i].FieldName ='PointNo') or
     (spBudget_Prime_Cost.Fields[i].FieldName ='OrganizationNo') or
     (spBudget_Prime_Cost.Fields[i].FieldName ='PlaceGroupNo') or
     (spBudget_Prime_Cost.Fields[i].FieldName ='PlaceNo') or
     (spBudget_Prime_Cost.Fields[i].FieldName ='CompanyNo') or
     (spBudget_Prime_Cost.Fields[i].FieldName ='PointName') or
     (spBudget_Prime_Cost.Fields[i].FieldName ='PlaceGroupName') then Continue;
  Col:=DBGridEh2.Columns.Add;
  Col.Field:=spBudget_Prime_Cost.Fields[i];
   if Col.Field.FieldName='OrganizationName' then
    begin
     Col.Width:=80;
     Col.Title.Caption:= 'Организация';
    end
    else
    if Col.Field.FieldName='PlaceName' then
    begin
     Col.Width:=80;
     Col.Title.Caption:= 'Город';
    end
    else
    if Col.Field.FieldName='CompanyName' then
    begin
     Col.Width:=120;
     Col.Title.Caption:= 'Производитель';
    end
    else
    begin
     ColnName:=GetColnName(Col.Field.FieldName, False);
     if ColnName.TipNo = 16 then
       Col.Title.Caption := ColnName.Title;
     Col.Title.Caption := ColnName.Title;
     TFloatField(Col.Field).DisplayFormat:='0.00';
     if (ColnName.TipNo mod 4) <> 0 then
       begin
        Col.Footer.FieldName := Col.Field.FieldName;
        Col.Footer.ValueType := fvtSum;
        Col.Width:=70;
       end
{       else
       begin
        Col.Footer.ValueType := fvtStaticText;
        Col.Width:=50;
       end};
    end;
  end;
  try
    DBGridEh2.FrozenCols:=3;
  except
  end;
end;

function TfmBudget_Prime_Cost.GetColnName(FieldName: string; OnlyHeaderTitle : Boolean): TRetColnName;
var TipHeader : integer;
begin
 Result.TipNo:=GetTipColn(FieldName);
 if Result.TipNo <> -1 then
  begin
     case Result.TipNo of
      1,2,3,4     : Result.Title := MonthToString(StrToInt(Copy(FieldName,6,2)),False);
      5,6,7,8     : Result.Title := QuarterToString(StrToInt(Copy(FieldName,6,2)),False);
      9,10,11,12  : Result.Title := IntToStr(spYear.Value-1)+' год';
      13,14,15,16 : Result.Title := spYear.Text+' год';
     end;
   if not OnlyHeaderTitle then
    begin
     TipHeader := Result.TipNo mod 4;
      case  TipHeader of
       0: Result.Title := Result.Title+'|% от плана';
       1: Result.Title := Result.Title+'|план';
       2: Result.Title := Result.Title+'';
       3: Result.Title := Result.Title+'|откл.';
      end;
    end;
  end;
end;

function TfmBudget_Prime_Cost.GetTipColn(FieldName: string): integer;
var str : string;
begin
 Result := -1;
 str := Copy(FieldName,1,5);
// if (Str ='PlanM') then Result := 1;
 if (Str ='FactM') then Result := 2;
{ if (Str ='DiffM') then Result := 3;
 if (Str='PercM') then Result := 4;
 if (Str='PlanQ') then Result := 5;}
 if (Str='FactQ') then Result := 6;
{ if (Str='DiffQ') then Result := 7;
 if (Str='PercQ') then Result := 8;

 if FieldName = 'PlanPrevYear' then Result := 9;}
 if FieldName = 'FactPrevYear' then Result := 10;
{ if FieldName = 'DiffPrevYear' then Result := 11;
 if FieldName = 'PercentDiffPrevYear' then Result := 12;
 if FieldName = 'PlanYear' then Result := 13;}
 if FieldName = 'FactYear' then Result := 14;
{ if FieldName = 'DiffYear' then Result := 15;
 if FieldName = 'PercentDiffYear' then  Result := 16;}

end;

procedure TfmBudget_Prime_Cost.DBGridEh2SumListAfterRecalcAll(Sender: TObject);
var i : integer;
     d : double;
begin
 for i := 0 to DBGridEh2.Columns.Count-1 do
   begin
    if DBGridEh2.Columns.Items[i].Footer.ValueType = fvtStaticText then
     if DBGridEh2.Columns.Items[i-3].Footer.SumValue <> 0 then
       begin
        d:= 100*DBGridEh2.Columns.Items[i-1].Footer.SumValue / DBGridEh2.Columns.Items[i-3].Footer.SumValue;
        DBGridEh2.Columns.Items[i].Footer.Value := Format('%8.2f',[d]);
       end;
   end;
end;

procedure TfmBudget_Prime_Cost.mdBudget_Prime_CostAfterOpen(DataSet: TDataSet);
var
 i:integer;
 Col:TColumnEh;
 ColnName:TRetColnName;
 PrevYear : string;
begin
 PrevYear := IntToStr(spYear.Value-1);
 DBGridEh1.FrozenCols:=0;
 for i := 0 to mdBudget_Prime_Cost.FieldCount-1 do
  begin
  if (mdBudget_Prime_Cost.Fields[i].FieldName ='PointNo') or
     (mdBudget_Prime_Cost.Fields[i].FieldName ='OrganizationNo') or
     (mdBudget_Prime_Cost.Fields[i].FieldName ='PlaceGroupNo') or
     (mdBudget_Prime_Cost.Fields[i].FieldName ='PlaceNo') or
     (mdBudget_Prime_Cost.Fields[i].FieldName ='CompanyNo') or
     (mdBudget_Prime_Cost.Fields[i].FieldName ='CompanyName') or
     (mdBudget_Prime_Cost.Fields[i].FieldName ='OrganizationName') or
     (mdBudget_Prime_Cost.Fields[i].FieldName ='PlaceName') or
     (mdBudget_Prime_Cost.Fields[i].FieldName ='PlaceGroupName') then Continue;

  Col:=DBGridEh1.Columns.Add;
  Col.Field:=mdBudget_Prime_Cost.Fields[i];
   if Col.Field.FieldName='PointName' then
    begin
     Col.Width:=80;
     Col.Title.Caption:= 'Организация';
    end
    else
    begin
     ColnName:=GetColnName(Col.Field.FieldName,False);
     Col.Title.Caption := ColnName.Title;
     TFloatField(Col.Field).DisplayFormat:='0.00';
     if (ColnName.TipNo mod 4) <> 0 then
       begin
        Col.Footer.FieldName := Col.Field.FieldName;
        Col.Footer.ValueType := fvtSum;
        Col.Width:=70;
       end
       else
       begin
        Col.Footer.ValueType := fvtStaticText;
        Col.Width:=50;
       end;
    end;
  end;
  try
    DBGridEh1.FrozenCols:=1;
  except
  end;
end;

procedure TfmBudget_Prime_Cost.DBGridEh1SumListAfterRecalcAll(Sender: TObject);
var i : integer;
    d : double;
begin
 for i := 0 to DBGridEh1.Columns.Count-1 do
   begin
    if DBGridEh1.Columns.Items[i].Footer.ValueType = fvtStaticText then
     if DBGridEh1.Columns.Items[i-3].Footer.SumValue <> 0 then
       begin
        d:= 100*DBGridEh1.Columns.Items[i-1].Footer.SumValue / DBGridEh1.Columns.Items[i-3].Footer.SumValue;
        DBGridEh1.Columns.Items[i].Footer.Value := Format('%8.2f',[d]);
       end;
   end;
end;

procedure TfmBudget_Prime_Cost.frxUserDataSet1CheckEOF(Sender: TObject;
  var Eof: Boolean);
begin
EOF := (Coln=spBudget_Prime_Cost.FieldCount);
end;

procedure TfmBudget_Prime_Cost.frxUserDataSet1First(Sender: TObject);
begin
 Coln:= FirstColumn;//Начальная колонка с данными
end;

procedure TfmBudget_Prime_Cost.frxUserDataSet1Next(Sender: TObject);
begin
 Inc(Coln,CountColumnsInGroup);
end;

procedure TfmBudget_Prime_Cost.frxReport1GetValue(const VarName: String;
  var Value: Variant);
  var  ColnName:TRetColnName;
begin
if VarName='RepTitle' then
   Value:='Бюджет продаж за '+spYear.Text+'год';

 if VarName='P' then
    Value:=Format('%8.2f',[GroupValues.SumIn(Coln,spBudget_Prime_Cost.Fields[Coln].AsFloat)]);
 if VarName='F' then
    Value:=Format('%8.2f',[GroupValues.SumIn(Coln+1,spBudget_Prime_Cost.Fields[Coln+1].AsFloat)]);
 if VarName='D' then
    Value:=Format('%8.2f',[GroupValues.SumIn(Coln+2,spBudget_Prime_Cost.Fields[Coln+2].AsFloat)]);
 if VarName='C' then
     Value:=Format('%8.2f',[spBudget_Prime_Cost.Fields[Coln+3].AsFloat]);
 if VarName='ColumnTitle' then
    begin
     ColnName:=GetColnName(spBudget_Prime_Cost.Fields[Coln].FieldName,True);
     Value:= ColnName.Title;
    end;
  // Чтение групповых сумм P - план, F - факт, D - отклонение, C - процент
  ReadGroupSum(VarName, Value);
end;
procedure TfmBudget_Prime_Cost.ReadGroupSum(VarName : string;var  Value: Variant);
var Col, IndexGroup : integer;
    TipValue : string;
    D : Double;
begin
  Col := Coln;
  TipValue := Copy(VarName,1,1);
  if TipValue = 'P' then Col := Coln;
  if TipValue = 'F' then Col := Coln+1;
  if TipValue = 'D' then Col := Coln+2;
  if TipValue = 'C' then Col := Coln+3;
  IndexGroup := StrToIntDef(Copy(VarName,2,Length(VarName)),-999);
  if  (IndexGroup <> -999) then
   begin
    if (TipValue = 'P') then
     if GroupValues.arGroupValue[IndexGroup-1, Coln-FirstColumn] <> 0 then
        begin
          D := 100* GroupValues.arGroupValue[IndexGroup-1, Coln+2-FirstColumn] / GroupValues.arGroupValue[IndexGroup-1, Coln-FirstColumn];
          GroupValues.arGroupValue[IndexGroup-1, Coln+3-FirstColumn] := D;
        end;
    if ((TipValue = 'P') OR (TipValue = 'F') OR (TipValue = 'D')OR (TipValue = 'C'))
     then
       Value := Format('%8.2f',[GroupValues.GetValue(Col,IndexGroup )])
     else Value := '';
   end;
end;

end.
