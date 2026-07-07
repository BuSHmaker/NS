unit ItogDiscountCardEx0;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGridEh, ActnList, ExtCtrls, ComCtrls, ImgList,
  ToolWin, StdCtrls, Buttons, Menus, DBGrids, RXDBCtrl, frxClass, 
  frxDBSet, Gauges, DbPrgrss ;
const
  CountColumnsInGroup = 1;
  FirstColumn = 2;
type

  TRetColnName = record
                   GroupNo   :SmallInt;
                   GroupName :string;
                   TipNo     :SmallInt;
                   TipName   :string;
                 end;
  TfmItogDiscountCardEx = class(TForm)
    spItogDiscountCardEx: TStoredProc;
    dsItogDiscountCardEx: TDataSource;
    ActionList: TActionList;
    aExit: TAction;
    PopupMenu: TPopupMenu;
    N1: TMenuItem;
    quGroup: TQuery;
    DBGridEh1: TDBGridEh;
    StatusBar1: TStatusBar;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    aPrint: TAction;
    N3: TMenuItem;
    frxDBItogDiscountCardEx: TfrxDBDataset;
    frxUserDataset1: TfrxUserDataset;
    quGroupDiscountGroupName: TStringField;
    quGroupSum: TQuery;
    quGroupSumDiscountGroupNo: TSmallintField;
    quGroupSumItemNo: TSmallintField;
    quGroupSumSumma: TBCDField;
    quGroupSumDiscountPercent: TBCDField;
    acGroup: TAction;
    spItogDiscountCardExAll: TStoredProc;
    dsItogDiscountCardExAll: TDataSource;
    spItogDiscountCardExAllDiscountCardName: TStringField;
    spItogDiscountCardExAllDiscountCardNo: TStringField;
    spItogDiscountCardExAllCardNo: TStringField;
    spItogDiscountCardExAllS: TBCDField;
    spItogDiscountCardExAllP: TBCDField;
    acNakl: TAction;
    N2: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    acCompare: TAction;
    ToolButton5: TToolButton;
    N6: TMenuItem;
    frxReport1: TfrxReport;
    procedure aExitExecute(Sender: TObject);
    procedure spItogDiscountCardExAfterOpen(DataSet: TDataSet);
    function GetColnName(FieldName:string):TRetColnName;
    procedure aPrintExecute(Sender: TObject);
    procedure frxUserDataset1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxUserDataset1First(Sender: TObject);
    procedure frxUserDataset1Next(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String; var ParValue: Variant);
    function CalcDiscountForCard(GroupNo: integer;Sum,SumGroup:Real) : Real;
    procedure ReadGroupInfo;
    procedure acGroupExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure acNaklExecute(Sender: TObject);
    procedure acCompareExecute(Sender: TObject);
  private
    { Private declarations }
  public
    Path,SearchString : string;
    Coln, CountColGroup, CountGField : integer;
    DateBegin, DateEnd : TDateTime;
    arGroupValue : array of Real;
    rDiscount, rSumma,rAllSum : Real;
    arGroupNo , sPField : array of integer;
    GroupSumPercent : array[1..20,1..2,1..20] of Real;
    { Public declarations }
  end;

var
  fmItogDiscountCardEx: TfmItogDiscountCardEx;
  procedure ItogDiscountCardEx;
implementation

uses  data, GetMonth0,GetDate0, EditItogDiscountCard0,
  ItogDiscountCardExGroup, CompareTwoMonths0;
{$R *.DFM}
procedure ItogDiscountCardEx;
var
 Period:TPeriodDate;
begin
 Period:=GetMonth;
 if Period[1]=0 then exit;
 fmItogDiscountCardEx:=TfmItogDiscountCardEx.Create(Application);
 try
 with fmItogDiscountCardEx do
  begin
   DateBegin := Period[1];
   DateEnd   := Period[2];
   fmItogDiscountCardEx.ReadGroupInfo;
   with spItogDiscountCardExAll do
      begin
       ParamByName('@DateBegin').AsDate:=DateBegin;
       ParamByName('@DateEnd').AsDate:=DateEnd;
       ParamByName('@TipSort').AsInteger:= 1;
       Open;
      end;
   Caption := Caption + ' с '+DateToStr(DateBegin)+ ' по '+DateToStr(DateEnd);
 //  ShowHeader;
//   LoadInGrid;
   ShowModal;
  end;
 finally
    fmItogDiscountCardEx.Free;
 end;
end;

procedure TfmItogDiscountCardEx.aExitExecute(Sender: TObject);
begin
  Close;
end;

function TfmItogDiscountCardEx.GetColnName(FieldName: string): TRetColnName;
var s1 : char;
    FirstIndex, LastIndex : integer;
begin
 Result.GroupNo:=0;
 Result.GroupName:='';
 Result.TipName:='';
 s1 := FieldName[1];
 if (s1='G') then
 begin
   FirstIndex := 2;
   LastIndex  := 9;
   Result.GroupNo:=StrToInt(Copy(FieldName,FirstIndex,LastIndex));
   quGroup.ParamByName('DateBegin').AsDate:=DateBegin;
   quGroup.ParamByName('DiscountGroupNo').AsInteger:=Result.GroupNo;
   quGroup.Open;
   Result.GroupName:=quGroupDiscountGroupName.AsString;
   quGroup.Close;
   Result.TipName:='Сумма';
   Result.TipNo := 1;
  end;
end;

procedure TfmItogDiscountCardEx.spItogDiscountCardExAfterOpen(DataSet: TDataSet);
{var
 i, CountField :integer;
 Col,col1:TColumnEh;
 ColnName:TRetColnName;
 NewField : TField;}
begin
{ DBGridEh.FrozenCols:=0;
 CountGField := 0;
 CountField := spItogDiscountCardEx.FieldCount;
 for i:=0  to CountField-1 do
  begin
   with spItogDiscountCardEx do
    begin
      Col:=DBGridEh.Columns.Add;
      Col.Field:=Fields[i];
    end;
   if Col.Field.FieldName='DiscountCardName' then
    begin
     Col.Width:=250;
     Col.Title.Caption:='Владелец карточки';
    end
    else
   if Col.Field.FieldName='DiscountCardNo' then
    begin
     Col.Width:=90;
     Col.Title.Caption:='Штрих-код';
    end
    else
     begin
       ColnName:=GetColnName(Col.Field.FieldName);
       case ColnName.TipNo of
          1: begin
               Col.Width:=50;
               TFloatField(Col.Field).DisplayFormat:='0.00';
               Col1 := DBGridEh.Columns.Add;
               Col1.Title.Caption:=ColnName.GroupName+'| Скидка';
               CountGField := CountGField +1;
             end;
          2: begin
               Col.Width:=50;
               TFloatField(Col.Field).DisplayFormat:='0.00';
             end;
          3:
       end;
       if ColnName.GroupNo<>0 then
      begin
       spItogDiscountCardEx.Fields[i].DisplayLabel := ColnName.GroupName;
       Col.Title.Caption:=ColnName.GroupName+'|'+ColnName.TipName;

       if ColnName.TipNo=3 then
        begin
         Col.ReadOnly:=False;
        end
       else
        Col.ReadOnly:=False;
      end;
     end;
  end;}
end;

procedure TfmItogDiscountCardEx.aPrintExecute(Sender: TObject);
var i : integer;
begin
with spItogDiscountCardEx do
   begin
     Close;
       ParamByName('@DateBegin').AsDate:=DateBegin;
       ParamByName('@DateEnd').AsDate:=DateEnd;
     Open;
   end;
   rDiscount := 0;
   rSumma := 0;
   CountColGroup := Round((spItogDiscountCardEx.FieldCount-FirstColumn)/CountColumnsInGroup);
   SetLength(arGroupValue,spItogDiscountCardEx.FieldCount);
   for i:= 0 to spItogDiscountCardEx.FieldCount-1 do arGroupValue[i] := 0;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'ItogDiscountCardEx0.fr3');
   frxReport1.ShowReport;
   spItogDiscountCardEx.Close;
end;

procedure TfmItogDiscountCardEx.frxUserDataset1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
EOF := (Coln=spItogDiscountCardEx.FieldCount);
end;

procedure TfmItogDiscountCardEx.frxUserDataset1First(Sender: TObject);
begin
Coln:= FirstColumn;//Начальная колонка с данными
end;

procedure TfmItogDiscountCardEx.frxUserDataset1Next(Sender: TObject);
begin
 Inc(Coln,CountColumnsInGroup);
end;

procedure TfmItogDiscountCardEx.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
  var sum : Real;
      i:integer;
      ColnName:TRetColnName;
begin
 if ParName='CARDNO' then
      begin
        ParValue:=Copy(spItogDiscountCardEx.FieldByName('DiscountCardNo').AsString,8,5);
        rAllSum :=0;
        with spItogDiscountCardEx do
        for i:= FirstColumn  to Fields.Count-1 do rAllSum := rAllSum + Fields.Fields[i].AsFloat;
      end;
 if ParName='SUMMA' then
      begin
        sum := spItogDiscountCardEx.Fields[Coln].AsFloat;
        if sum > 0 then ParValue:= Format('%8.2f',[sum]) else ParValue:=  '';
        rSumma := rSumma + sum;
      end;
 if ParName='DISCOUNT' then
    begin
    sum := CalcDiscountForCard(StrToInt(Copy(spItogDiscountCardEx.Fields[Coln].FieldName,2,9)),rAllSum,spItogDiscountCardEx.Fields[Coln].AsFloat);
      if sum > 0 then ParValue:=Format('%8.2f',[sum]) else ParValue:= '';
      rDiscount := rDiscount + sum;
    end;
 if ParName='SUM_DISCOUNT' then
     begin
      if rDiscount > 0 then ParValue:=Format('%8.2f',[rDiscount]) else ParValue:='';
      rDiscount := 0;
     end;
 if ParName='SUM_SUMMA' then
     begin
      if rSumma > 0 then ParValue:=Format('%8.2f',[rSumma]) else ParValue:='';
      rSumma := 0;
     end;
 if ParName='NameColn' then
    begin
     ColnName:=GetColnName(spItogDiscountCardEx.Fields[Coln].FieldName);
     ParValue:=ColnName.GroupName;
    end;

 if ParName='RepTitle' then
  ParValue:=fmItogDiscountCardEx.Caption;
end;

procedure TfmItogDiscountCardEx.ReadGroupInfo;
var i,j,l : integer;
begin
 for i := 1 to 20 do for j:= 1 to 2 do for l:= 1 to 20 do GroupSumPercent[i,j,l]:=10000000;
 quGroupSum.Close;
    quGroupSum.ParamByName('DateBegin').asDate := DateBegin;
 quGroupSum.Open;
 i := quGroupSumDiscountGroupNo.AsInteger;
 l := 0;
 j := 0;
 SetLength(arGroupNo,j+1);
 arGroupNo[j] := i;
  while not quGroupSum.EOF do
    begin
      if i <> quGroupSumDiscountGroupNo.AsInteger then
        begin
          i := quGroupSumDiscountGroupNo.AsInteger;
          j:=j+1;
          SetLength(arGroupNo,j+1);
          arGroupNo[j] := i;
          l := 0;
        end;
      l:=l+1;
      GroupSumPercent[quGroupSumDiscountGroupNo.AsInteger,1,l] := quGroupSumSumma.AsFloat;
      GroupSumPercent[quGroupSumDiscountGroupNo.AsInteger,2,l] := quGroupSumDiscountPercent.AsFloat;
      quGroupSum.Next;
    end;
 quGroupSum.Close;
end;

function TfmItogDiscountCardEx.CalcDiscountForCard(GroupNo: integer;
  Sum,SumGroup: Real): Real;
  var i: integer;
      lNotExit : boolean;
      rPercent: Real;
      //, rSum : Real;
begin
  lNotExit := True;
  i:=1;
//  rSum := GroupSumPercent[GroupNo,1,i];
  rPercent := GroupSumPercent[GroupNo,2,i];
 while lNotExit do
    begin
     if GroupSumPercent[GroupNo,1,i] > Sum then
         begin
           lNotExit := False;
           if i = 1 then rPercent := 0
                    else rPercent := GroupSumPercent[GroupNo,2,i-1];
         end;
     i:=i+1;
    end;
  Result := SumGroup * rPercent/100;
end;

procedure TfmItogDiscountCardEx.acGroupExecute(Sender: TObject);
var RParamForDiscountCard:TRParamForDiscountCard;
begin
 RParamForDiscountCard.CardNo := spItogDiscountCardExAllCardNo.AsString;
 RParamForDiscountCard.BarCodeNo := spItogDiscountCardExAllDiscountCardNo.AsString;
 RParamForDiscountCard.Name := spItogDiscountCardExAllDiscountCardName.AsString;
 pItogDiscountCardExGroup(RParamForDiscountCard);
end;

procedure TfmItogDiscountCardEx.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
  var CardNo : string;
begin
with spItogDiscountCardExAll do
 begin
   Screen.Cursor:=crHourGlass;
   CardNo := spItogDiscountCardExAllCardNo.AsString;
   Close;
     ParamByName('@DateBegin').AsDate:=DateBegin;
     ParamByName('@DateEnd').AsDate:=DateEnd;
     ParamByName('@TipSort').AsInteger:=ACol+1;
   Open;
   Locate('CardNo',CardNo,[]);
   Screen.Cursor:=crDefault;
 end;
end;

procedure TfmItogDiscountCardEx.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN: acGroup.Execute;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmItogDiscountCardEx.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
//var Found:boolean;
begin
 if (Key in Data.SearchSet) then
  begin
   SearchString:=SearchString + Key;
   Key:=Chr(0);
   try
     //Found:=
     DBGridEh1.DataSource.DataSet.Locate(DBGridEh1.Columns[DBGridEh1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
     //Found:=False;
     SearchString:='';
   end;
//   if RxDBGrid1.Columns[1].Field.DataType=ftString then
//    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  SearchString:='';
end;

procedure TfmItogDiscountCardEx.acNaklExecute(Sender: TObject);
begin
EditItogDiscountCard(spItogDiscountCardExAllDiscountCardNo.AsString,
                      DateBegin,
                      DateEnd);

end;

procedure TfmItogDiscountCardEx.acCompareExecute(Sender: TObject);
var RParamForDiscountCard:TRParamForDiscountCard;
begin
 RParamForDiscountCard.CardNo := spItogDiscountCardExAllCardNo.AsString;
 RParamForDiscountCard.BarCodeNo := spItogDiscountCardExAllDiscountCardNo.AsString;
 RParamForDiscountCard.Name := spItogDiscountCardExAllDiscountCardName.AsString;
 CompareTwoMonths(RParamForDiscountCard);
end;

end.
