unit OstatokAndSaleForDemand0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, DB, DBTables, Grids, DBGridEh, Menus, ComCtrls,
  ToolWin, StdCtrls, Mask, ToolEdit, DBSumLst, RxQuery, IUtils, cxGraphics,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCheckComboBox, AutoCalcZakaz0;

  CONST
  // Виды расходных накладных
    _VIDNAKLS           = '(1,3,5,6)';
  // Ширина колонок данных                  //перенесено в локальные переменные
{    _CW_FULL_FORMAT     = 35;
    _CWF_FULL_FORMAT    = 45;
    _CW_TRUNC_FORMAT    = 60;
    _CWF_TRUNC_FORMAT   = 75;
    _CW_TOVAR           = 280;
    _CW_COMPANY         = 120;
    _CW_KOL_PER_PAK     = 65;
    _CW_ALL_ZAKAZ       = 70;     }
  // Период по умолчанию
    _DELTA_PERIOD       = 14;
  // Тип полноты списка товара весь или только из спецификации
    _ALL_TOVAR          = 1;
    _SPECIFICATION_ONLY = 2;
 // Параметры обектов шапки тиулов грида
    _DATE_EDIT_WIDHT    = 100;
    _BUTTON_WIDHT       = 80;
    _EDIT_WIDHT         = 60;
 //   _BEGIN_OTSTUP       = _CW_TOVAR + _CW_COMPANY + _CW_KOL_PER_PAK + _CW_ALL_ZAKAZ + 18;
    _POINT_WIDHT        = 262;
    _COMPONENT_OTSTUP   = 3;
    _LABEL_WIDHT        = 6;
    _CARD_TEXT          = 'Карточка';
    _C_TEXT             = 'с';
    _PO_TEXT            = 'по';
    _PAK_TEXT           = 'ящ.';
    _WEIGHT_TEXT        = 'кг';
    _SUM_TEXT           = 'грн.';
 // Количество сортируемых колонок
    _MAX_SORTING_COLUMNS= 3;
// --------------------------------------
type
  TRetColnName = record
                  TipNo : integer;
                  PointNo : integer;
                  Title : string;
                 end;
  TItemPoint = class
                 PointNo          : integer;
                 OrderNo          : integer;
                 DateBegin        : TDate;
                 DateEnd          : TDate;
                 Pak              : double;
                 Sum              : double;
                 Weight           : double;
                 Volume           : double;
                 Palet            : double;
                 ColBegin         : integer;
                 ColEnd           : integer;
                 DBGridEh         : TDBGridEh;
                 clColor          : TColor;
                 constructor Create(iPointNo, iOrderNo : integer);
                 procedure IniItem(_DBGridEh:TDBGridEh);
                 procedure IniFooter;
                 procedure IniColBeginColEnd;
                 procedure SaveDateItem;
                 procedure ShowItem;
                 procedure ShowFooterItem;
                 function  CutPrefix(Title:string):string;
                 procedure ReadDateItem;
                 procedure ReadValues;
                 function InputDate : Boolean;
                 destructor Destroy; override;
               end;
  TListPoints = class
                 ItemsPoints : Tlist;
                 DBGridEh : TDBGridEh;
                 AllSum   : TItemPoint;
                 constructor Create(dbDBGridEh : TDBGridEh);
                 procedure ReCreate;
                 procedure AddItemPoint(PointNo : integer);
                 procedure ReadValuesItem(PointNo : integer);
                 function  GetParPointNo(PointNo : integer):integer;
                 procedure IniItems;
                 procedure ShowAll;
                 procedure ReCalcAndShowAllSum;
                 function InputDateForAllPoint:Boolean;
                 procedure SaveDate;
                 procedure ReadDate;
                 function  GetItem(PointNo : integer) : TItemPoint;
                 destructor Destroy; override;
                end;
  TfmOstatokAndSaleForDemand = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    spOstatokAndSaleForDemand: TStoredProc;
    dsOstatokAndSaleForDemand: TDataSource;
    acExit: TAction;
    acRefresh: TAction;
    acChanceTip: TAction;
    upOstatokAndSaleForDemand: TUpdateSQL;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    DBGridEh1: TDBGridEh;
    ToolButton4: TToolButton;
    acChanceFormat: TAction;
    quDemandRDate: TQuery;
    quDemandRDateNaklNo: TIntegerField;
    quDemandRDatePointNo: TSmallintField;
    quDemandRDateDateBeginSelect: TDateTimeField;
    quDemandRDateDateEndSelect: TDateTimeField;
    upDemandRDate: TUpdateSQL;
    acCard: TAction;
    ToolButton5: TToolButton;
    DBSumList1: TDBSumList;
    ToolButton6: TToolButton;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    acAutoZakazX: TAction;
    quColTovar: TRxQuery;
    quColTovarKol: TBCDField;
    N151: TMenuItem;
    ToolButton7: TToolButton;
    acSetPeriod: TAction;
    N7: TMenuItem;
    ToolButton8: TToolButton;
    acSetAllPeriods: TAction;
    N8: TMenuItem;
    CoolBar2: TCoolBar;
    cxChCBVidNaklR: TcxCheckComboBox;
    acPrint: TAction;
    ToolButton9: TToolButton;
    quPointsAutoZak: TRxQuery;
    quPointsAutoZakPointNo: TSmallintField;
    quPointsAutoZakPointName: TStringField;
    quPointsAutoZakDataBaseName: TStringField;
    procedure acExitExecute(Sender: TObject);
    procedure spOstatokAndSaleForDemandBeforePost(DataSet: TDataSet);
    procedure acRefreshExecute(Sender: TObject);
    procedure RefreshDate;
    procedure spOstatokAndSaleForDemandAfterOpen(DataSet: TDataSet);
    procedure acChanceTipExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure quDemandRDateBeforePost(DataSet: TDataSet);
    procedure acChanceFormatExecute(Sender: TObject);
    procedure spOstatokAndSaleForDemandCalcFields(DataSet: TDataSet);
    procedure DBGridEh1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure acCardExecute(Sender: TObject);
    procedure ActionList1Change(Sender: TObject);
    procedure acAutoZakazXExecute(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure acSetPeriodExecute(Sender: TObject);
    procedure acSetAllPeriodsExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure spOstatokAndSaleForDemandAfterPost(DataSet: TDataSet);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure acPrintExecute(Sender: TObject);
    procedure CalcZakaz;
    procedure SaveZakaz(pZakaz: integer);    
    procedure spOstatokAndSaleForDemandAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
    LoadInterface, OpenFlag, ParSaved   : Boolean;
    CurrentColumn             : integer;
    _CW_FULL_FORMAT : integer;
    _CWF_FULL_FORMAT: integer;
    _CW_TRUNC_FORMAT: integer;
    _CWF_TRUNC_FORMAT: integer;
    _CW_TOVAR        : integer;
    _CW_COMPANY      : integer;
    _CW_KOL_PER_PAK  : integer;
    _CW_ALL_ZAKAZ    : integer;
    _BEGIN_OTSTUP    : integer;

    AutoZakaz : TAutoZakaz;
    dBegin,dEnd : TDate;
    xKoef, KolPerPakTrunc : Double;
    BaseName, sPointNo : string;
    
    function CalcZakazForTovar(DateBegin,DateEnd : TDate;Koef:Real; BarCode: string;BaseName: string):integer;
    function GetColnName(FieldName: string; OnlyHeaderTitle : Boolean): TRetColnName;
    procedure CreateCalcFields;
    procedure OnChanceField;

  public
    { Public declarations }
    qcVidNaklR                     : TDBCheckComboBox;
    SearchString, VidNakls, Points : string;
    ListPoints                     : TListPoints;
    PLists                         : Tlist;
    Tip, TipFormat, NaklNo, IndexAllSum : integer;
    procedure SortOnColumn(ColumnNo: integer);
    function  GetTipColn(FieldName: string): integer;
  end;
var
  fmOstatokAndSaleForDemand: TfmOstatokAndSaleForDemand;
 function GetPointNoFromFieldName(FieldName:string):integer;
 procedure OstatokAndSaleForDemand(sPoints: string; iNaklNo: integer);

implementation

uses Data0, EditDemand0, Kart, LastPrihod0,
  GetDate0, Demand0, PrintUniversalUnit,SelectPoints0,Math;

{$R *.dfm}
procedure OstatokAndSaleForDemand(sPoints : string; iNaklNo : integer);
begin
 fmOstatokAndSaleForDemand := TfmOstatokAndSaleForDemand.Create(Application);
 try
   with fmOstatokAndSaleForDemand do
   begin
    _CW_FULL_FORMAT     := 35;
    _CWF_FULL_FORMAT    := 45;
    _CW_TRUNC_FORMAT    := 60;
    _CWF_TRUNC_FORMAT   := 75;
    _CW_TOVAR           := 280;
    _CW_COMPANY         := 120;
    _CW_KOL_PER_PAK     := 65;
    _CW_ALL_ZAKAZ       := 70;
     if (screen.Width / screen.Height) > 1.34 then
      begin
       _CW_FULL_FORMAT     := _CW_FULL_FORMAT  +10;
       _CWF_FULL_FORMAT    := _CWF_FULL_FORMAT +10;
       _CW_TRUNC_FORMAT    := _CW_TRUNC_FORMAT +10;
       _CWF_TRUNC_FORMAT   := _CWF_TRUNC_FORMAT+10;
       _CW_TOVAR           := 370;
       _CW_ALL_ZAKAZ       := _CW_ALL_ZAKAZ+ 7;
       font.Name:= 'Microsoft Sans Serif';
      end;
    _BEGIN_OTSTUP      := _CW_TOVAR + _CW_COMPANY + _CW_KOL_PER_PAK + _CW_ALL_ZAKAZ + 18;


     VidNakls := _VIDNAKLS;
     Points := sPoints;
     PLists := GetListFromString(sPoints);
     Tip := _SPECIFICATION_ONLY;
     NaklNo := iNaklNo;
     quDemandRDate.Close;
     quDemandRDate.ParamByName('NaklNo').AsInteger :=NaklNo;
     quDemandRDate.Open;
     if fmDemand.ServiceNo = 5 then acChanceTip.Execute
                               else acRefresh.Execute;
     ShowModal;
     ListPoints.SaveDate;
   end;
 finally
   FreeListItems(fmOstatokAndSaleForDemand.PLists);
   fmOstatokAndSaleForDemand.quDemandRDate.Close;
   fmOstatokAndSaleForDemand.Free;
 end;
end;
procedure TfmOstatokAndSaleForDemand.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmOstatokAndSaleForDemand.SortOnColumn(ColumnNo: integer);
begin
  SetSortingInDBGridEhSP(spOstatokAndSaleForDemand, DBGridEh1, ColumnNo,'BarCode', spOstatokAndSaleForDemand.FieldByName('BarCode').AsString);
end;

procedure TfmOstatokAndSaleForDemand.spOstatokAndSaleForDemandBeforePost(
  DataSet: TDataSet);
Var FindRec : Boolean;
    PointNo : integer;
begin
//if not ((fmDemand.ServiceNo = 5) and ParSaved) then
OnChanceField;
PointNo := StrToInt(Copy(DBGridEh1.Columns[TStringGrid(DBGridEh1).Col-1].FieldName,2,Length(DBGridEh1.Columns[TStringGrid(DBGridEh1).Col-1].FieldName)-1));
if (fmDemand.ServiceNo = 5) then
  if not ParSaved then PointNo := ListPoints.GetParPointNo(PointNo);
with fmEditDemand do
 begin
  spSelectDemandTovar.cancel;
  FindRec := spSelectDemandTovar.Locate('PointNo;BarCode',VarArrayOf([PointNo,spOstatokAndSaleForDemand.FieldByName('BarCode').AsString]),[]);
  if spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(PointNo)).asInteger > 0 then
    begin
     if FindRec then spSelectDemandTovar.Edit
                else spSelectDemandTovar.Append;
        spSelectDemandTovarPointNo.AsFloat := PointNo;
        spSelectDemandTovarBarCode.AsString := spOstatokAndSaleForDemand.FieldByName('BarCode').AsString;
        spSelectDemandTovarCompanyName.AsString := spOstatokAndSaleForDemand.FieldByName('CompanyName').AsString;
        spSelectDemandTovarNameTovar.AsString := spOstatokAndSaleForDemand.FieldByName('NameTovar').AsString;
        spSelectDemandTovarWeight.AsCurrency := spOstatokAndSaleForDemand.FieldByName('Weight').AsCurrency;
        spSelectDemandTovarVolume.AsFloat := spOstatokAndSaleForDemand.FieldByName('Volume').AsFloat;
        spSelectDemandTovarKolPerPak.AsCurrency := spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency;
        spSelectDemandTovarKolPakOnTray.AsCurrency := spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsCurrency;
        spSelectDemandTovarPrice.AsCurrency := spOstatokAndSaleForDemand.FieldByName('LastPriceIn').AsCurrency;
        spSelectDemandTovarKol.AsFloat := spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(PointNo)).AsFloat;
      spSelectDemandTovar.Post;
      SaveSumDemandR(PointNo);
    end else if FindRec and (spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(PointNo)).asInteger=0) then
     begin
      spSelectDemandTovar.Delete;
      SaveSumDemandR(PointNo);
     end;
 end;
 ListPoints.ReadValuesItem(PointNo);

end;

procedure TfmOstatokAndSaleForDemand.acRefreshExecute(Sender: TObject);
begin
 RefreshDate;
end;

procedure TfmOstatokAndSaleForDemand.spOstatokAndSaleForDemandAfterOpen(
  DataSet: TDataSet);
var
 i:integer;
 Col:TColumnEh;
 ColnName:TRetColnName;
begin
 if OpenFlag then Exit;
 DBGridEh1.FrozenCols:=0;
 DBGridEh1.Columns.Clear;
 for i := 0 to spOstatokAndSaleForDemand.FieldCount-1 do
  begin
  if (spOstatokAndSaleForDemand.Fields[i].FieldName ='BarCode') or
     (spOstatokAndSaleForDemand.Fields[i].FieldName ='Weight') or
     (spOstatokAndSaleForDemand.Fields[i].FieldName ='Volume') or
     (spOstatokAndSaleForDemand.Fields[i].FieldName ='AllZakaz') or
     (spOstatokAndSaleForDemand.Fields[i].FieldName ='KolPakOnTray') or
     (spOstatokAndSaleForDemand.Fields[i].FieldName ='LastPriceIn') or
     (spOstatokAndSaleForDemand.Fields[i].FieldName ='KolLogisticOnSklad') or
     (spOstatokAndSaleForDemand.Fields[i].FieldName ='KolPakOnRow')
       then Continue;
  ColnName:=GetColnName(spOstatokAndSaleForDemand.Fields[i].FieldName, False);
//  if (ColnName.PointNo <> -1) AND (TipFormat = 1) AND (ColnName.TipNo IN [3,5,6,13,14]) then Continue;   // 17.04.2020
  if (ColnName.PointNo <> -1) AND (TipFormat = 1) AND (ColnName.TipNo IN [3,5,6,13,4]) then Continue;      // 17.04.2020
  if (ColnName.PointNo <> -1)  AND (ColnName.TipNo IN [8,9,10,11]) then Continue;
  Col:=DBGridEh1.Columns.Add;
  Col.Field := spOstatokAndSaleForDemand.Fields[i];
   if Col.Field.FieldName = 'NameTovar' then
    begin
     Col.Width         := _CW_TOVAR;
     Col.Title.Caption := 'Наименование';
     Col.Title.TitleButton := True;
     Col.ReadOnly := True;
     spOstatokAndSaleForDemand.Fields[i].Origin := '#Tmp2.NameTovar';
    end
    else
    if Col.Field.FieldName='CompanyName' then
    begin
     Col.Width:=_CW_COMPANY;
     Col.Title.Caption:= 'Производитель';
     Col.Title.TitleButton := True;
     Col.ReadOnly := True;
     spOstatokAndSaleForDemand.Fields[i].Origin := '#Tmp2.CompanyName';
    end
    else
   { if ((Col.Field.FieldName='KolNorma') or (Col.Field.FieldName='KolMaxOnSklad'))  then
    begin
      Col.DisplayFormat:='0.##'
    end
    else   }
    if Col.Field.FieldName='KolPerPak' then
    begin
     Col.Width:=_CW_KOL_PER_PAK;
     Col.Title.Caption:= 'Количество в упаковке';
     Col.Title.TitleButton := True;
     Col.ReadOnly := True;
     spOstatokAndSaleForDemand.Fields[i].Origin := '#Tmp2.KolPerPak';
     Col:=DBGridEh1.Columns.Add;
     Col.Field := spOstatokAndSaleForDemand.FieldByName('AllZakaz');
     Col.Width:=_CW_ALL_ZAKAZ;
     IndexAllSum :=  Col.Index;
     Col.Title.Caption:= 'Заказ всего ящиков';
     Col.Title.TitleButton := False;
     Col.ReadOnly := True;
     if not LoadInterface then ListPoints := TListPoints.Create(DBGridEh1);
    end
    else
    begin
     Col.Title.Caption := ColnName.Title;
     if TipFormat = 2 then
        Col.Title.Orientation :=  tohVertical;
     if TipFormat = 2 then Col.Width:= _CW_FULL_FORMAT
                      else Col.Width:= _CW_TRUNC_FORMAT;
     if ColnName.TipNo = 1 then
                          if TipFormat = 2 then Col.Width:= _CWF_FULL_FORMAT
                                           else Col.Width:= _CWF_TRUNC_FORMAT;
     TFloatField(Col.Field).DisplayFormat:='0.###';
     if (ColnName.TipNo = 7) then
       begin
         Col.Color := cl3DLight;
         Col.ReadOnly := False;
//         spOstatokAndSaleForDemand.FieldByName(Col.FieldName).OnChange := OnChanceField;
         if not LoadInterface then  ListPoints.AddItemPoint(ColnName.PointNo);
       end
       else Col.ReadOnly := True;
     if (ColnName.TipNo = 12) or (ColnName.TipNo = 15) then
       begin
         Col.Color := cl3DLight;
         Col.ReadOnly := False;
         Col.DisplayFormat := '0.###';
//         spOstatokAndSaleForDemand.FieldByName(Col.FieldName).OnChange := OnChanceField;
       end;
    end;
  end;
  LoadInterface := True;
  try
    if DBGridEh1.Columns.Count > 4 then  DBGridEh1.FrozenCols:=4;
  except
  end;
end;
function TfmOstatokAndSaleForDemand.GetColnName(FieldName: string; OnlyHeaderTitle : Boolean): TRetColnName;
begin
 Result.TipNo:=GetTipColn(FieldName);
 Result.PointNo := -1;
 if Result.TipNo <> -1 then
  begin
   Result.PointNo := StrToIntDef(Copy(FieldName,2,Length(FieldName)-1),-1);
   Result.Title := GetPointName(Result.PointNo);
   if not OnlyHeaderTitle then
    begin
      Result.Title := ' | '+ Result.Title;
      case  Result.TipNo of
       1: Result.Title := Result.Title+'|Остаток на текущую дату'; //K
       2: Result.Title := Result.Title+'|Продажи';//R
       3: Result.Title := Result.Title+'|Приходы';//P
       4: Result.Title := Result.Title+'|Заказ покупателей';//Z
       5: Result.Title := Result.Title+'|Неоприходованные закупки';//I
       6: Result.Title := Result.Title+'|Дней на остатках';//D
       7: Result.Title := Result.Title+'|Закупка';//G
       12: Result.Title := Result.Title+'|Закупка в ящиках';//Q
       13: Result.Title := Result.Title+'|Норма';//M
       14: Result.Title := Result.Title+'|Макс. кол-во';//N
       15: Result.Title := Result.Title+'|Закупка в поддонах';//O
      end;
    end;
  end;
end;
function TfmOstatokAndSaleForDemand.GetTipColn(FieldName: string): integer;
var str : char;
begin
 str := FieldName[1];
 Case Str of
   'K': Result := 1;
   'R': Result := 2;
   'P': Result := 3;
   'Z': Result := 4;
   'I': Result := 5;
   'D': Result := 6;
   'G': Result := 7;
   'W': Result := 8;     // не используется
   'Y': Result := 9;     // не используется
   'S': Result := 10;    // не используется
   'E': Result := 11;    // поле NotBuy
   'Q': Result := 12;
   'M': Result := 13;
   'N': Result := 14;
   'O': Result := 15
   else Result := -1;
  end;
end;



procedure TfmOstatokAndSaleForDemand.acChanceTipExecute(Sender: TObject);
begin
  if Tip = _ALL_TOVAR then
     begin
       acChanceTip.ImageIndex := 23; // Весь товар
       acChanceTip.Hint := 'Весь список товаров';
       acChanceTip.Caption := 'Весь товар';
       Tip := _SPECIFICATION_ONLY;
     end
     else
     begin
       acChanceTip.ImageIndex := 8; // Спецификации
       acChanceTip.Hint := 'Товары только из спецификации';
       acChanceTip.Caption := 'Спецификации';
       Tip := _ALL_TOVAR;
     end;
  acRefresh.Execute;
end;

{ TListPoints }

procedure TListPoints.AddItemPoint(PointNo: integer);
begin
  ItemsPoints.Add(TItemPoint.Create(PointNo, ItemsPoints.Count));
end;

constructor TListPoints.Create(dbDBGridEh : TDBGridEh);
begin
 DBGridEh := dbDBGridEh;
 ItemsPoints :=  Tlist.Create;
 AllSum := TItemPoint.Create(0,0);
end;

destructor TListPoints.Destroy;
begin
  ItemsPoints.Free;
  inherited;
end;

function TListPoints.GetItem(PointNo: integer): TItemPoint;
var i : integer;
    ItemPoint : TItemPoint;
begin
  Result := ItemsPoints[0];
  for i:= 0 to ItemsPoints.Count-1 do
    begin
     ItemPoint := ItemsPoints[i];
     if ItemPoint.PointNo = PointNo then Result := ItemPoint;
    end;
end;

function TListPoints.GetParPointNo(PointNo: integer): integer;
var i : integer;
    ItemPoint : TItemPoint;
begin
  Result:=-1;
  for i:= 0 to ItemsPoints.Count-1 do
    begin
     ItemPoint := ItemsPoints[i];
     if ItemPoint.PointNo <> PointNo then Result := ItemPoint.PointNo;
    end;
end;

procedure TListPoints.IniItems;
var i : integer;
    ItemPoint : TItemPoint;
begin
  for i:= 0 to ItemsPoints.Count-1 do
    begin
     ItemPoint := ItemsPoints[i];
     ItemPoint.IniItem(DBGridEh);
    end;
 AllSum.ColEnd := fmOstatokAndSaleForDemand.IndexAllSum;
 AllSum.DBGridEh := DBGridEh;
 AllSum.clColor := clSkyBlue;
 AllSum.IniFooter;
 ReCalcAndShowAllSum;
end;

function TListPoints.InputDateForAllPoint:Boolean;
var PeriodDate : TPeriodDate;
    i : integer;
    ItemPoint : TItemPoint;
begin
  PeriodDate := ZapDateDef(4,TItemPoint(ItemsPoints[0]).DateBegin,TItemPoint(ItemsPoints[0]).DateEnd);
  if PeriodDate[1] <> 0 then
     begin
      for i:= 0 to ItemsPoints.Count-1 do
        begin
         ItemPoint := ItemsPoints[i];
         ItemPoint.DateBegin := PeriodDate[1];
         ItemPoint.DateEnd := PeriodDate[2];
         ItemPoint.ShowItem;
        end;
       Result:= True;
     end else Result:= False;
end;

procedure TListPoints.ReadDate;
var i : integer;
    ItemPoint : TItemPoint;
begin
  for i:= 0 to ItemsPoints.Count-1 do
    begin
     ItemPoint := ItemsPoints[i];
     ItemPoint.ReadDateItem;
    end;
end;

procedure TListPoints.ReadValuesItem(PointNo: integer);
var i : integer;
    ItemPoint : TItemPoint;
begin
  for i:= 0 to ItemsPoints.Count-1 do
    begin
     ItemPoint := ItemsPoints[i];
     if ItemPoint.PointNo = PointNo then ItemPoint.ReadValues;
    end;
 ReCalcAndShowAllSum;
end;

procedure TListPoints.ReCalcAndShowAllSum;
var i : integer;
    ItemPoint : TItemPoint;
begin
  AllSum.Pak := 0;
  AllSum.Sum := 0;
  AllSum.Weight := 0;
  AllSum.Volume := 0;
  AllSum.Palet  :=0;
  for i:= 0 to ItemsPoints.Count-1 do
    begin
     ItemPoint := ItemsPoints[i];
     AllSum.Pak := AllSum.Pak + ItemPoint.Pak;
     AllSum.Sum := AllSum.Sum + ItemPoint.Sum;
     AllSum.Weight := AllSum.Weight + ItemPoint.Weight;
     AllSum.Volume := AllSum.Volume + ItemPoint.Volume;
     AllSum.Palet  := AllSum.Palet + ItemPoint.Palet;
    end;
  AllSum.ShowFooterItem;
end;

procedure TListPoints.ReCreate;
begin
  ItemsPoints.Destroy;
end;


procedure TListPoints.SaveDate;
var i : integer;
    ItemPoint : TItemPoint;
begin
  for i:= 0 to ItemsPoints.Count-1 do
    begin
     ItemPoint := ItemsPoints[i];
     ItemPoint.SaveDateItem;
    end;
end;

procedure TListPoints.ShowAll;
var i : integer;
    ItemPoint : TItemPoint;
begin
  for i:= 0 to ItemsPoints.Count-1 do
    begin
     ItemPoint := ItemsPoints[i];
     ItemPoint.ShowItem;
    end;
  ReCalcAndShowAllSum;
end;

{ TItemPoint }


constructor TItemPoint.Create(iPointNo, iOrderNo: integer);
begin
 PointNo := iPointNo;
 OrderNo := iOrderNo;
 clColor := clYellow;
end;

function TItemPoint.CutPrefix(Title: string): string;
var nPos, nLen : integer;
    sTitle : string;
begin
  sTitle := Title;
  nPos := Pos('|',sTitle)+1;
  nLen := Length(sTitle);
  Result := Copy(sTitle, nPos,nLen);
end;

destructor TItemPoint.Destroy;
begin
 inherited;
end;

procedure TItemPoint.IniColBeginColEnd;
var i : integer;
begin
  ColBegin := -1;
  ColEnd := -1;
  for i:= 0 to DBGridEh.Columns.Count-1 do
    begin
      if GetPointNoFromFieldName(DBGridEh.Columns[i].FieldName) = PointNo then
        begin
          if ColBegin = -1 then ColBegin := i;
        end
        else if (ColBegin <> -1) and (ColEnd = -1) then ColEnd := i-1;
    end;
  if (ColEnd = -1) then ColEnd := DBGridEh.Columns.Count-1;
end;

procedure TItemPoint.IniFooter;
var ColumnFooterEh : TColumnFooterEh;
begin
  DBGridEh.Columns[ColEnd-1].Footers.Clear;
  ColumnFooterEh := DBGridEh.Columns[ColEnd-1].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Value := 'Ящиков:';
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;

  ColumnFooterEh := DBGridEh.Columns[ColEnd-1].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Value := 'Вес:';
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;

  ColumnFooterEh := DBGridEh.Columns[ColEnd-1].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Value := 'Сумма:';
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;
//------------
  ColumnFooterEh := DBGridEh.Columns[ColEnd-1].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Value := 'Объем:';
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;
//------------
  ColumnFooterEh := DBGridEh.Columns[ColEnd-1].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Value := 'Палет:';
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;


  DBGridEh.Columns[ColEnd].Footers.Clear;
  ColumnFooterEh := DBGridEh.Columns[ColEnd].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;

  ColumnFooterEh := DBGridEh.Columns[ColEnd].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;

  ColumnFooterEh := DBGridEh.Columns[ColEnd].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;

  ColumnFooterEh := DBGridEh.Columns[ColEnd].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;

  ColumnFooterEh := DBGridEh.Columns[ColEnd].Footers.Add;
  ColumnFooterEh.ValueType := fvtStaticText;
  ColumnFooterEh.Font.Style := [fsBold];
  ColumnFooterEh.Color := clColor;

end;

procedure TItemPoint.IniItem(_DBGridEh:TDBGridEh);
begin
  DBGridEh := _DBGridEh;
  IniColBeginColEnd;
  IniFooter;
  ReadValues;
  ReadDateItem;
  ShowItem;
end;

procedure TfmOstatokAndSaleForDemand.FormCreate(Sender: TObject);
begin
  ListPoints := TListPoints.Create(DBGridEh1);
  LoadInterface := False;
  ParSaved := True;
  OpenFlag := False;
  CurrentColumn := 1;
  qcVidNaklR := TDBCheckComboBox.Create(cxChCBVidNaklR,TDataSet(dmDataModule.quVidNaklR),'VidNaklNo','VidNaklName',1, False);
  qcVidNaklR.SetDefaultCheck(_VIDNAKLS);
  TipFormat := 1; // сокращенный формат ввода закупок
end;

procedure TfmOstatokAndSaleForDemand.DBGridEh1DblClick(Sender: TObject);
var
 PointNo : integer;
begin
  begin
   PointNo := StrToIntDef(Copy(DBGridEh1.SelectedField.FieldName,2,Length(DBGridEh1.SelectedField.FieldName)-1),-1);
   if PointNo <> -1 then
    LastPrihod(PointNo, spOstatokAndSaleForDemand.FieldByName('BarCode').AsString);
  end
end;

function TItemPoint.InputDate : Boolean;
var PeriodDate : TPeriodDate;
begin
  PeriodDate := ZapDateDef(4,DateBegin,DateEnd);
  if PeriodDate[1] <> 0 then
     begin
      DateBegin := PeriodDate[1];
      DateEnd   := PeriodDate[2];
      ShowItem;
      Result := True;
    end else Result := False;
end;

procedure TItemPoint.ReadDateItem;
begin
 with fmOstatokAndSaleForDemand do
   begin
     if quDemandRDate.Locate('PointNo',PointNo,[] ) then
       begin
        if not quDemandRDateDateBeginSelect.IsNull
               then DateBegin := quDemandRDateDateBeginSelect.AsDateTime
               else DateBegin := GetDateFromSQL - _DELTA_PERIOD;
        if not quDemandRDateDateEndSelect.IsNull
               then DateEnd := quDemandRDateDateEndSelect.AsDateTime
               else DateEnd := GetDateFromSQL;
         ShowItem;
       end;
   end;
end;

procedure TItemPoint.ReadValues;
var RPointItog : TRPointItog;
begin
  RPointItog := fmEditDemand.ReadPointItog(PointNo);
  Pak    := RPointItog.Pak;
  Weight := RPointItog.Weight;
  Sum    := RPointItog.Summa;
  Volume := RPointItog.Volume;
  Palet  := RPointItog.Palet;
  ShowItem;
end;


procedure TItemPoint.SaveDateItem;
begin
 with fmOstatokAndSaleForDemand do
   begin
     quDemandRDate.Locate('PointNo',PointNo,[] );
     quDemandRDate.Edit;
       quDemandRDateDateBeginSelect.AsDateTime := DateBegin;
       quDemandRDateDateEndSelect.AsDateTime := DateEnd;
     quDemandRDate.Post;
   end;
end;

procedure TfmOstatokAndSaleForDemand.quDemandRDateBeforePost(
  DataSet: TDataSet);
begin
   if quDemandRDate.State = dsEdit then upDemandRDate.Apply(ukModify)
end;

procedure TfmOstatokAndSaleForDemand.acChanceFormatExecute(
  Sender: TObject);
begin
  if TipFormat = 1 then
    begin
      TipFormat := 2;
      acChanceFormat.Caption := 'Сокращенный';
      acChanceFormat.Hint := 'Сокращенный формат просмотра';
      acChanceFormat.ImageIndex := 12;
    end
    else
    begin
      TipFormat := 1;
      acChanceFormat.Caption := 'Полный';
      acChanceFormat.Hint := 'Полный формат просмотра';
      acChanceFormat.ImageIndex := 7;
    end;
  acRefresh.Execute;
end;

procedure TfmOstatokAndSaleForDemand.CreateCalcFields;
var
  f: TField;
  i: integer;
begin
  for i := 0 to spOstatokAndSaleForDemand.FieldDefs.Count - 1 do
    spOstatokAndSaleForDemand.FieldDefs.Items[i].CreateField(spOstatokAndSaleForDemand);
  f := TCurrencyField.Create(spOstatokAndSaleForDemand);
  f.Name := 'spOstatokAndSaleForDemandAllZakaz';
  f.FieldName := 'AllZakaz';
  f.DisplayLabel := 'AllZakaz';
  TCurrencyField(f).DisplayFormat := '0.00#';
  f.Calculated := True;
  f.DataSet := spOstatokAndSaleForDemand;
end;

procedure TfmOstatokAndSaleForDemand.spOstatokAndSaleForDemandCalcFields(DataSet: TDataSet);
var i : integer;
begin
  if not OpenFlag then
    begin
      spOstatokAndSaleForDemand.FieldByName('AllZakaz').AsCurrency := 0;
      for i := 0 to spOstatokAndSaleForDemand.Fields.Count - 1 do
        begin
           if GetTipColn(spOstatokAndSaleForDemand.Fields[i].FieldName) = 7 then
             begin
              spOstatokAndSaleForDemand.FieldByName('AllZakaz').AsCurrency :=
                spOstatokAndSaleForDemand.FieldByName('AllZakaz').AsCurrency +
                 spOstatokAndSaleForDemand.Fields[i].AsCurrency;
             end;
        end;
      if spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency <> 0 then
          spOstatokAndSaleForDemand.FieldByName('AllZakaz').AsCurrency :=
           spOstatokAndSaleForDemand.FieldByName('AllZakaz').AsCurrency /
             spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency
         else spOstatokAndSaleForDemand.FieldByName('AllZakaz').AsCurrency := 0;
    end;
end;

procedure TfmOstatokAndSaleForDemand.DBGridEh1GetCellParams(
  Sender: TObject; Column: TColumnEh; AFont: TFont; var Background: TColor;
  State: TGridDrawState);
  var sPointNo : string;
begin
  sPointNo := Copy(Column.FieldName,2,Length(Column.FieldName)-1);
 if StrToIntDef(sPointNo,-1) <> -1 then
  begin
    if not spOstatokAndSaleForDemand.FieldByName('E'+sPointNo).IsNull then
     begin
       if spOstatokAndSaleForDemand.FieldByName('E'+sPointNo).AsBoolean then
          AFont.Color:=clRed;
     end  else Background := clGray;
    // -- 17.04.2020
    if  (spOstatokAndSaleForDemand.FieldByName('G'+sPointNo).AsInteger + spOstatokAndSaleForDemand.FieldByName('K'+sPointNo).AsInteger > spOstatokAndSaleForDemand.FieldByName('N'+sPointNo).asInteger) then
     if Column.FieldName = 'N'+sPointNo  then AFont.Color:=clBlue;
    // -- 17.04.2020
  end;
end;

procedure TfmOstatokAndSaleForDemand.acCardExecute(Sender: TObject);
var PointNo : integer;
    DateBegin, DateEnd : TDateTime;
    ItemPoint : TItemPoint;
begin
 PointNo := StrToIntDef(Copy(DBGridEh1.SelectedField.FieldName,2,Length(DBGridEh1.SelectedField.FieldName)-1),-1);
 if PointNo <> -1 then
  begin
    ItemPoint := ListPoints.GetItem(Pointno);
    DateBegin := ItemPoint.DateBegin;
    DateEnd   := ItemPoint.DateEnd;
    KartTovarPeriod(PointNo, spOstatokAndSaleForDemand.FieldByName('BarCode').asString,DateBegin, DateEnd);
  end;
end;

procedure TfmOstatokAndSaleForDemand.ActionList1Change(Sender: TObject);
var RetColnName : TRetColnName;
begin
  RetColnName := TRetColnName(GetColnName(DBGridEh1.SelectedField.FieldName, True));
  acCard.Enabled := not spOstatokAndSaleForDemand.FieldByName('E'+IntToStr(RetColnName.PointNo)).IsNull;
end;

procedure TfmOstatokAndSaleForDemand.acAutoZakazXExecute(Sender: TObject);
var  i, cc,  PointNo : integer;
//    dBegin,dEnd : TDate;
//    xKoef, KolPerPakTrunc : Double;
//    AutoZakaz : TAutoZakaz;
    ListPointsAZ: TList;
    RPoints:TRPoints;
    PointName: string;
begin
// if DBGridEh1.SelectedRows.Count>0 then
//    begin
    ListPointsAZ:= SelectPointsList(' PointNo in '+ Points);
    if ListPointsAZ.Count = 0 then
     begin
      ShowMessage('Не выбран ни один филиал');
      exit;
     end;

//    sPointNo := Copy(DBGridEh1.SelectedField.FieldName,2,Length(DBGridEh1.SelectedField.FieldName)-1);
//    PointNo := StrToIntDef(sPointNo,-1);
//    if PointNo = -1 then Exit;
//    BaseName := GetPointBase(PointNo);
    AutoZakaz := SelectOptionAutoZakaz(GetPointName(PointNo));
    if AutoZakaz.Period <> -1 then
     for cc:=0 to ListPointsAZ.Count - 1 do
      begin
        RPoints:= ListPointsAZ[cc];
        PointNo := RPoints.PointNo;
        sPointNo := IntToStr(PointNo);
        BaseName := GetPointBase(PointNo);
        dBegin := ListPoints.GetItem(PointNo).DateBegin;
        dEnd   := ListPoints.GetItem(PointNo).DateEnd;
        if AutoZakaz.Period > 0  then
         begin
          if dEnd > dBegin then dBegin := dEnd - Round((dEnd - dBegin + 1)*AutoZakaz.Period)
                           else dBegin := dEnd - AutoZakaz.Period;
         end;
        xKoef := 1.5;
        case AutoZakaz.RuleNo of
          0 : xKoef := 1.5;
          1 : xKoef := 2.0;
          2 : xKoef := 2.5;
          3 : xKoef := 3.0;
        end;

       DBGridEh1.SelectedField := DBGridEh1.DataSource.DataSet.FieldByName('G'+sPointNo) ;  // !!! переместить курсор в гриде в колонку Заказ текущего филиала
       if DBGridEh1.SelectedRows.Count>0 then
        begin
          for i:=0 to DBGridEh1.SelectedRows.Count-1 do
          begin
            DBGridEh1.DataSource.DataSet.GotoBookmark(pointer(DBGridEh1.SelectedRows.Items[i]));
            CalcZakaz;
          end;
          DBGridEh1.DataSource.DataSet.GotoBookmark(pointer(DBGridEh1.SelectedRows.Items[0]))
        end
       else
        begin
         with DBGridEh1.DataSource.DataSet do
          begin
           DisableControls;
           First;
           while not eof do
            begin
             CalcZakaz;
             next;
            end;
           EnableControls;
          end;
        end;
      end; // ListPointsAZ.Count - 1 do
    //end;
end;

procedure TfmOstatokAndSaleForDemand.CalcZakaz;
var
 Zakaz,Rashod:integer;
begin
  with DBGridEh1.DataSource.DataSet do
   begin
    if spOstatokAndSaleForDemand.FieldByName('E'+sPointNo).AsBoolean then // обнулить заказ для товаров с пометкой "временно не продается"
     begin
      SaveZakaz(0);
      exit;
     end;
    if (spOstatokAndSaleForDemand.FieldByName('N'+sPointNo).asInteger > 0)
        and (spOstatokAndSaleForDemand.FieldByName('K'+sPointNo).AsInteger > spOstatokAndSaleForDemand.FieldByName('N'+sPointNo).asInteger) then
     begin
      SaveZakaz(0);
      exit; // не считать, если остаток больше максимального количества
     end;
        
    if AutoZakaz.Period > 1
      then Rashod := CalcZakazForTovar(dBegin,dEnd,AutoZakaz.Period,spOstatokAndSaleForDemand.FieldByName('BarCode').AsString, BaseName)
      else Rashod := spOstatokAndSaleForDemand.FieldByName('R'+sPointNo).AsInteger;
    Zakaz := Round(Rashod*xKoef-spOstatokAndSaleForDemand.FieldByName('K'+sPointNo).AsInteger);
    if Zakaz < 0 Then Zakaz:=0;

    // Если (Заказ +Остаток) < Нормы минимум
    if  spOstatokAndSaleForDemand.FieldByName('M'+sPointNo).asInteger > 0 then
     if  (spOstatokAndSaleForDemand.FieldByName('M'+sPointNo).asInteger < spOstatokAndSaleForDemand.FieldByName('N'+sPointNo).asInteger) or (spOstatokAndSaleForDemand.FieldByName('N'+sPointNo).asInteger = 0) then
      if (Zakaz + spOstatokAndSaleForDemand.FieldByName('K'+sPointNo).AsInteger < spOstatokAndSaleForDemand.FieldByName('M'+sPointNo).asInteger) then
       begin
        Zakaz:= spOstatokAndSaleForDemand.FieldByName('M'+sPointNo).asInteger -  spOstatokAndSaleForDemand.FieldByName('K'+sPointNo).AsInteger;
        if Zakaz < 0 Then Zakaz:=0;
       end;

    // Если (Заказ + Остаток) > Нормы максимум
    if  spOstatokAndSaleForDemand.FieldByName('N'+sPointNo).asInteger > 0 then
     if (Zakaz + spOstatokAndSaleForDemand.FieldByName('K'+sPointNo).AsInteger > spOstatokAndSaleForDemand.FieldByName('N'+sPointNo).asInteger) then
      begin
       Zakaz:= spOstatokAndSaleForDemand.FieldByName('N'+sPointNo).asInteger -  spOstatokAndSaleForDemand.FieldByName('K'+sPointNo).AsInteger;
       if Zakaz < 0 Then Zakaz:=0;
      end;

    KolPerPakTrunc := 0;
    if Zakaz > 0 then
     case AutoZakaz.TruncationNo of
       1: KolPerPakTrunc := spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsFloat;
       2: KolPerPakTrunc := spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsFloat*spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsFloat;
       3: KolPerPakTrunc := spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsFloat*spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsFloat/2;
       4: KolPerPakTrunc := spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsFloat*spOstatokAndSaleForDemand.FieldByName('KolPakOnRow').AsFloat;
       5: KolPerPakTrunc := spOstatokAndSaleForDemand.FieldByName('KolLogisticOnSklad').AsFloat;
     end;
    if (KolPerPakTrunc > 0) then
      Zakaz := Round(Ceil(Zakaz / KolPerPakTrunc)*KolPerPakTrunc);
    SaveZakaz(Zakaz);
   end;
end;

procedure TfmOstatokAndSaleForDemand.SaveZakaz(pZakaz: integer);
begin
 with DBGridEh1.DataSource.DataSet do
   begin
    if pZakaz > 0 then
       begin
         Edit;
         spOstatokAndSaleForDemand.FieldByName('G'+sPointNo).AsInteger := pZakaz;
         if spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency <> 0  then
           begin
            spOstatokAndSaleForDemand.FieldByName('Q'+sPointNo).AsCurrency :=
            spOstatokAndSaleForDemand.FieldByName('G'+sPointNo).AsCurrency /
            spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency;
           end;
         Post;
       end
     else
      if spOstatokAndSaleForDemand.FieldByName('G'+sPointNo).AsInteger > 0 then
       begin
         Edit;
         spOstatokAndSaleForDemand.FieldByName('G'+sPointNo).AsInteger := 0;
         Post;
       end;
 end;
end;

function TfmOstatokAndSaleForDemand.CalcZakazForTovar(DateBegin,DateEnd : TDate;Koef:Real; BarCode: string;BaseName: string):integer;
var Tovar : TTovar;
begin
 Tovar := GetTovar(BaseName, BarCode);
 with quColTovar do
  begin
   Close;
    MacroByName('Base').AsString := BaseName;
    MacroByName('VidNakl').AsString :=_VIDNAKLS;
    ParamByName('TovarNo').AsInteger := Tovar.No;
    ParamByName('DateBegin').AsDate := DateBegin;
    ParamByName('DateEnd').AsDate := DateEnd;
   Open;
    Result := Round(quColTovarKol.AsInteger/Koef);
   Close;
  end;
end;



procedure TfmOstatokAndSaleForDemand.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmOstatokAndSaleForDemand.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
 SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, False);
end;

function GetPointNoFromFieldName(FieldName:string): integer;
begin
  Result := StrToIntDef(Copy(FieldName,2,Length(FieldName)-1),-1);
end;

procedure TItemPoint.ShowFooterItem;
begin
 if DBGridEh.Columns[ColEnd].Footers.Count =5 then
  begin
   DBGridEh.Columns[ColEnd].Footers[0].Value := format('%.2f',[Pak]);
   DBGridEh.Columns[ColEnd].Footers[1].Value := format('%.1f',[Weight]);
   DBGridEh.Columns[ColEnd].Footers[2].Value := format('%.2f',[Sum]);
   DBGridEh.Columns[ColEnd].Footers[3].Value := format('%.3f',[Volume]);
   DBGridEh.Columns[ColEnd].Footers[4].Value := format('%.2f',[Palet]);
  end;
end;

procedure TItemPoint.ShowItem;
var i : integer;
    sTitle,  sPrefix : string;
begin
  sPrefix := format('c %s по %s № %d (%d дн.)',[DateToStr(DateBegin),DateToStr(DateEnd),PointNo,Round(DateEnd-DateBegin+1)])+'|';
  for i:= ColBegin to ColEnd do
    begin
      sTitle := CutPrefix(DBGridEh.Columns[i].Title.Caption);
      sTitle := sPrefix + sTitle;
      DBGridEh.Columns[i].Title.Caption := sTitle;
    end;
 ShowFooterItem;
end;

procedure TfmOstatokAndSaleForDemand.acSetPeriodExecute(Sender: TObject);
begin
 if ListPoints.GetItem(GetPointNoFromFieldName(DBGridEh1.SelectedField.FieldName)).InputDate then
 if Application.MessageBox('Обновить данные с новым диапазоном дат?','Обновление',MB_YESNO)=ID_YES then RefreshDate;
end;

procedure TfmOstatokAndSaleForDemand.acSetAllPeriodsExecute(
  Sender: TObject);
begin
  if ListPoints.InputDateForAllPoint then
  if Application.MessageBox('Обновить данные с новым диапазоном дат?','Обновление',MB_YESNO)=ID_YES then RefreshDate;
end;



procedure TfmOstatokAndSaleForDemand.FormShow(Sender: TObject);
begin
 Caption := fmDemand.spSelectListDemandName.AsString+' № '+fmDemand.spSelectListDemandNom.AsString+' от '+ fmDemand.spSelectListDemandDateNakl.AsString;
 if fmDemand.ServiceNo = 5 then Caption := Caption+ ' (внутреннее перемещение)';
end;

procedure TfmOstatokAndSaleForDemand.OnChanceField;
var RetColnName : TRetColnName;
begin
  RetColnName := TRetColnName(GetColnName(DBGridEh1.SelectedField.FieldName, True));
  if RetColnName.TipNo = 7 then
    begin
     if spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency <> 0  then
       begin
        spOstatokAndSaleForDemand.FieldByName('Q'+IntToStr(RetColnName.PointNo)).AsCurrency :=
        spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(RetColnName.PointNo)).AsCurrency /
        spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency;
       end;
     if (spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency <> 0) and (spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsCurrency <> 0)  then
       begin
        spOstatokAndSaleForDemand.FieldByName('O'+IntToStr(RetColnName.PointNo)).AsCurrency :=
        spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(RetColnName.PointNo)).AsCurrency /
        spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency / spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsCurrency;
       end;
    end;
  if RetColnName.TipNo = 12 then
    begin
      spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(RetColnName.PointNo)).AsCurrency :=
      spOstatokAndSaleForDemand.FieldByName('Q'+IntToStr(RetColnName.PointNo)).AsCurrency *
      spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency;

      if (spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency <> 0) and (spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsCurrency <> 0)  then
        begin
         spOstatokAndSaleForDemand.FieldByName('O'+IntToStr(RetColnName.PointNo)).AsCurrency :=
         spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(RetColnName.PointNo)).AsCurrency /
         spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency / spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsCurrency;
        end;
    end;
  if RetColnName.TipNo = 15 then
    begin
     spOstatokAndSaleForDemand.FieldByName('Q'+IntToStr(RetColnName.PointNo)).AsCurrency :=
     spOstatokAndSaleForDemand.FieldByName('O'+IntToStr(RetColnName.PointNo)).AsCurrency *
     spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsCurrency;

     spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(RetColnName.PointNo)).AsCurrency :=
     spOstatokAndSaleForDemand.FieldByName('O'+IntToStr(RetColnName.PointNo)).AsCurrency *
     spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency *spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsCurrency ;

    end;

end;

procedure TfmOstatokAndSaleForDemand.RefreshDate;
var Orderby : string;
begin
 if (DBGridEh1.Columns.Count > CurrentColumn) AND (CurrentColumn < _MAX_SORTING_COLUMNS) then
  begin
   OrderBy := spOstatokAndSaleForDemand.FieldByName(DBGridEh1.Columns[CurrentColumn].FieldName).Origin;
   if DBGridEh1.Columns[CurrentColumn].FieldName='CompanyName' then
    OrderBy := ' #Tmp2.CompanyName,NameTovar ';
  end
 else
  begin
   OrderBy := ' #Tmp2.CompanyName,NameTovar ';
  end;


 spOstatokAndSaleForDemand.Close;
 spOstatokAndSaleForDemand.ParamByName('@DateBeginDef').AsDate  := GetDateFromSQL - _DELTA_PERIOD;
 spOstatokAndSaleForDemand.ParamByName('@DateEndDef').AsDate    := GetDateFromSQL;
 spOstatokAndSaleForDemand.ParamByName('@NaklNo').AsInteger  := NaklNo;
 spOstatokAndSaleForDemand.ParamByName('@OrderBy').AsString  := Orderby;
 spOstatokAndSaleForDemand.ParamByName('@Where').AsString    := '0=0';
 spOstatokAndSaleForDemand.ParamByName('@Tip').AsInteger     := Tip;
 spOstatokAndSaleForDemand.ParamByName('@TipFormat').AsInteger := TipFormat;
 spOstatokAndSaleForDemand.ParamByName('@ServiceNo').AsInteger := fmDemand.ServiceNo;
 spOstatokAndSaleForDemand.ParamByName('@VidNakls').AsString := qcVidNaklR.GetMarkResult;
 if LoadInterface then ListPoints.SaveDate;
 if not LoadInterface then
   begin
    OpenFlag := True;
    spOstatokAndSaleForDemand.Open;
    spOstatokAndSaleForDemand.Close;
    CreateCalcFields;
    OpenFlag := False;
   end;
 spOstatokAndSaleForDemand.Open;
 ListPoints.IniItems;
end;

procedure TfmOstatokAndSaleForDemand.spOstatokAndSaleForDemandAfterPost(
  DataSet: TDataSet);
var RetColnName : TRetColnName;
    ParPointNo : integer;
begin
 if fmDemand.ServiceNo = 5 then
   begin
   if ParSaved then
     begin
      RetColnName := TRetColnName(GetColnName(DBGridEh1.SelectedField.FieldName, True));
      ParPointNo := ListPoints.GetParPointNo(RetColnName.PointNo);
      if spOstatokAndSaleForDemand.State <> dsEdit then spOstatokAndSaleForDemand.Edit;
      spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(ParPointNo)).AsCurrency :=
      spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(RetColnName.PointNo)).AsCurrency;
      if spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency <> 0  then
        begin
        spOstatokAndSaleForDemand.FieldByName('Q'+IntToStr(ParPointNo)).AsCurrency :=
        spOstatokAndSaleForDemand.FieldByName('G'+IntToStr(RetColnName.PointNo)).AsCurrency /
        spOstatokAndSaleForDemand.FieldByName('KolPerPak').AsCurrency;
       end;
      ParSaved := False;
      spOstatokAndSaleForDemand.Post;
     end
     else ParSaved := True;
   end;
end;

procedure TfmOstatokAndSaleForDemand.DBGridEh1TitleBtnClick(
  Sender: TObject; ACol: Integer; Column: TColumnEh);
begin
 if ACol < _MAX_SORTING_COLUMNS then
  begin
    CurrentColumn := ACol;
    RefreshDate;
  end;
end;

procedure TfmOstatokAndSaleForDemand.acPrintExecute(Sender: TObject);
begin
 PrintToFr3(DBGridEh1,Caption,'');
end;



procedure TfmOstatokAndSaleForDemand.spOstatokAndSaleForDemandAfterScroll(
  DataSet: TDataSet);
var RetColnName : TRetColnName;
begin
 RetColnName := TRetColnName(GetColnName(DBGridEh1.SelectedField.FieldName, True));
 if RetColnName.PointNo > 0  then
  spOstatokAndSaleForDemand.FieldByName('O'+IntToStr(RetColnName.PointNo)).ReadOnly := (spOstatokAndSaleForDemand.FieldByName('KolPakOnTray').AsCurrency <= 0 )   ;
end;

end.
