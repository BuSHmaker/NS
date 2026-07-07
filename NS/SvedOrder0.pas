{$A8,B-,C+,D+,E-,F-,G+,H+,I+,J-,K-,L+,M-,N+,O+,P+,Q-,R-,S-,T-,U-,V+,W-,X+,Y+,Z1}
{$MINSTACKSIZE $00004000}
{$MAXSTACKSIZE $00100000}
{$IMAGEBASE $00400000}
{$APPTYPE GUI}
{$WARN SYMBOL_DEPRECATED ON}
{$WARN SYMBOL_LIBRARY ON}
{$WARN SYMBOL_PLATFORM ON}
{$WARN UNIT_LIBRARY ON}
{$WARN UNIT_PLATFORM ON}
{$WARN UNIT_DEPRECATED ON}
{$WARN HRESULT_COMPAT ON}
{$WARN HIDING_MEMBER ON}
{$WARN HIDDEN_VIRTUAL ON}
{$WARN GARBAGE ON}
{$WARN BOUNDS_ERROR ON}
{$WARN ZERO_NIL_COMPAT ON}
{$WARN STRING_CONST_TRUNCED ON}
{$WARN FOR_LOOP_VAR_VARPAR ON}
{$WARN TYPED_CONST_VARPAR ON}
{$WARN ASG_TO_TYPED_CONST ON}
{$WARN CASE_LABEL_RANGE ON}
{$WARN FOR_VARIABLE ON}
{$WARN CONSTRUCTING_ABSTRACT ON}
{$WARN COMPARISON_FALSE ON}
{$WARN COMPARISON_TRUE ON}
{$WARN COMPARING_SIGNED_UNSIGNED ON}
{$WARN COMBINING_SIGNED_UNSIGNED ON}
{$WARN UNSUPPORTED_CONSTRUCT ON}
{$WARN FILE_OPEN ON}
{$WARN FILE_OPEN_UNITSRC ON}
{$WARN BAD_GLOBAL_SYMBOL ON}
{$WARN DUPLICATE_CTOR_DTOR ON}
{$WARN INVALID_DIRECTIVE ON}
{$WARN PACKAGE_NO_LINK ON}
{$WARN PACKAGED_THREADVAR ON}
{$WARN IMPLICIT_IMPORT ON}
{$WARN HPPEMIT_IGNORED ON}
{$WARN NO_RETVAL ON}
{$WARN USE_BEFORE_DEF ON}
{$WARN FOR_LOOP_VAR_UNDEF ON}
{$WARN UNIT_NAME_MISMATCH ON}
{$WARN NO_CFG_FILE_FOUND ON}
{$WARN MESSAGE_DIRECTIVE ON}
{$WARN IMPLICIT_VARIANTS ON}
{$WARN UNICODE_TO_LOCALE ON}
{$WARN LOCALE_TO_UNICODE ON}
{$WARN IMAGEBASE_MULTIPLE ON}
{$WARN SUSPICIOUS_TYPECAST ON}
{$WARN PRIVATE_PROPACCESSOR ON}
{$WARN UNSAFE_TYPE OFF}
{$WARN UNSAFE_CODE OFF}
{$WARN UNSAFE_CAST OFF}
unit SvedOrder0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, ExtCtrls, Grids, DBGrids, RXDBCtrl,
  ActnList, ImgList, ComCtrls, ToolWin, frxClass, frxDBSet;

type
   TOrder = class(TObject)
         Nom : String;
         DateOrder : TDate;
         NaklNo : integer;
         LockMessage : string;
         Lock : Boolean;
         Constructor Create(dNom : String; dDateOrder : TDate; dNaklno : integer);
         function GetLockMessage:string;
    end;
   TOrders =  class(TObject)
         ListOrder : TList;
         DateOrder : TDate;
         constructor Create(dDateOrder:TDate);
         procedure   CheckLockAllOrders(lShow : Boolean);
         function    CheckLockOrder(NaklNo:integer):Boolean;
         destructor  Destroy; override;
    end;

  TfmSvedOrder = class(TForm)
    dsSvedOrder: TDataSource;
    RxDBGrid1: TRxDBGrid;
    spSvedOrder: TStoredProc;
    spSvedOrderTovarNo: TSmallintField;
    spSvedOrderKolOrder: TBCDField;
    spSvedOrderKolOst: TBCDField;
    spSvedOrderKolRas: TBCDField;
    spSvedOrderNameTovar: TStringField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ImageList1: TImageList;
    ActionList1: TActionList;
    acToNakl: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    acExit: TAction;
    quOrderM: TQuery;
    quOrderMNaklNo: TIntegerField;
    quOrderMName: TStringField;
    quOrderMCategorName: TStringField;
    ToolButton4: TToolButton;
    acAuto: TAction;
    spSvodOrderTovar: TStoredProc;
    spSvedOrderKolOrderB: TBCDField;
    spSvedOrderKolRasB: TBCDField;
    StatusBar1: TStatusBar;
    ProgressBar1: TProgressBar;
    quOrderMNom: TStringField;
    quOrderMDateNakl: TDateTimeField;
    acCheckOrders: TAction;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    acPrint: TAction;
    ToolButton7: TToolButton;
    frxDBDataset1: TfrxDBDataset;
    frxReport1: TfrxReport;
    quWork: TQuery;
    spDeficitTovarOnOrder: TStoredProc;
    quOrderMIsReady: TBooleanField;
    quOrderMTipNo: TSmallintField;
    spSvedOrderKolDiff: TBCDField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure spSvedOrderBeforeClose(DataSet: TDataSet);
    procedure spSvedOrderAfterOpen(DataSet: TDataSet);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure acExitExecute(Sender: TObject);
    procedure acToNaklExecute(Sender: TObject);
    procedure acAutoExecute(Sender: TObject);
    procedure acCheckOrdersExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
    DateOrder:TDate;
    TovarNo:SmallInt;
    SearchString:string;
    SvedMode:integer;
  public
    { Public declarations }
    procedure LockOrder;
  end;

var
  fmSvedOrder: TfmSvedOrder;
   Orders : TOrders;
  procedure SvedOrder;

implementation

uses GetDate0, SvodOrderTovar0, data, MakeNaklRFromOrder0;

{$R *.DFM}
procedure SvedOrder;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(1);
 if Period[1]=0 then exit;


 fmSvedOrder:=TfmSvedOrder.Create(Application);
 try
 fmSvedOrder.SvedMode:=0;
 fmSvedOrder.quWork.Close;
 fmSvedOrder.quWork.SQL.Clear;
 fmSvedOrder.quWork.SQL.Add('select ISNULL(ValueInt,0) ValueInt from Setup where SetupName = ''SvedOrderMode''');
 fmSvedOrder.quWork.Open;
 if fmSvedOrder.quWork.RecordCount > 0 then fmSvedOrder.SvedMode:= fmSvedOrder.quWork.FieldByName('ValueInt').AsInteger;

 fmSvedOrder.DateOrder:=Period[1];
 fmSvedOrder.spSvedOrder.ParamByName('@DateOrder').AsDate:=Period[1];
 fmSvedOrder.spSvedOrder.Open;
 fmSvedOrder.RxDBGrid1.Col:=2;
 fmSvedOrder.LockOrder;
 Orders := TOrders.Create(Period[1]);
 fmSvedOrder.ShowModal;
 finally
 Orders.Free;
 fmSvedOrder.quWork.Close;
 fmSvedOrder.spSvedOrder.Close;
 fmSvedOrder.Free;

 end;
end;

procedure TfmSvedOrder.RxDBGrid1DblClick(Sender: TObject);
begin
 SvodOrderTovar(spSvedOrderTovarNo.AsInteger,DateOrder);
 spSvedOrder.Close;
 spSvedOrder.Open;
end;

procedure TfmSvedOrder.spSvedOrderBeforeClose(DataSet: TDataSet);
begin
 TovarNo:=spSvedOrderTovarNo.AsInteger;
end;

procedure TfmSvedOrder.spSvedOrderAfterOpen(DataSet: TDataSet);
begin
 spSvedOrder.Locate('TovarNo',TovarNo,[]);
end;

procedure TfmSvedOrder.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (spSvedOrderKolOst.AsCurrency<(spSvedOrderKolRas.AsCurrency+spSvedOrderKolRasB.AsCurrency)) and (not Highlight) then
  AFont.Color:=clRed;
end;

procedure TfmSvedOrder.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             RxDBGrid1DblClick(Sender);
            end;
  VK_UP,VK_DOWN:begin
                 SearchString:='';
                end;
 end;
end;

procedure TfmSvedOrder.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,AnsiUpperCase(SearchString),[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmSvedOrder.acExitExecute(Sender: TObject);
begin
 fmSvedOrder.Close;
end;

procedure TfmSvedOrder.acToNaklExecute(Sender: TObject);
var
 SkipOrder:boolean;
begin
 if GetUserEnableLockOrder then Exit;
 if ShowInfoDay(DateOrder) then Exit;
 spSvedOrder.First;

 if SvedMode = 0 then begin
  while not spSvedOrder.Eof do
   begin
    if (spSvedOrderKolOst.AsCurrency<spSvedOrderKolRas.AsCurrency) then
     begin
      ShowMessage('Не все позиции сведены!');
      exit;
     end;
    spSvedOrder.Next;
   end;
 end;
// Блокировки
 if SvedMode = 0 then
   acPrint.Execute;
// Orders.CheckLockAllOrders(True);

 if Application.MessageBox('Сформировать накладные?','Формирование накладных',MB_YESNO)=IDYES then
  begin
   Screen.Cursor:=crHourGlass;
   quOrderM.Close;
   quOrderM.ParamByName('DateNakl').AsDate:=DateOrder;
   quOrderM.Open;
   quOrderM.First;
   ProgressBar1.Position:=0;
   ProgressBar1.Max:=quOrderM.RecordCount;
   ProgressBar1.Visible:=True;
   try
   while not quOrderM.Eof do
    begin
     SkipOrder:=false;
     if SvedMode <> 0 then begin
      spDeficitTovarOnOrder.Close;
      spDeficitTovarOnOrder.ParamByName('@NaklNo').AsInteger:=quOrderMNaklNo.AsInteger;
      spDeficitTovarOnOrder.Open;
      if (spDeficitTovarOnOrder.RecordCount > 0) or ( not quOrderMIsReady.AsBoolean ) then SkipOrder:= true  ;
     end;

     if (not Orders.CheckLockOrder(quOrderMNaklNo.AsInteger)) and (not SkipOrder) then
        MakeNaklRFromOrder(quOrderMNaklNo.AsInteger,true);
     ProgressBar1.Position:=ProgressBar1.Position+1;
     quOrderM.Next;
    end;
   finally
   Screen.Cursor:=crDefault;
   spDeficitTovarOnOrder.Close;
   quOrderM.EnableControls;
   ProgressBar1.Visible:=False;
   ProgressBar1.Position:=0;
   end;
   spSvedOrder.Close;
   spSvedOrder.Open;
  end;
end;

procedure TfmSvedOrder.acAutoExecute(Sender: TObject);
begin
 if Application.MessageBox('Свести заказы автоматически?','Заказы',MB_YESNO)=ID_YES then
  begin
   ProgressBar1.Position:=0;
   ProgressBar1.Max:=spSvedOrder.RecordCount;
   ProgressBar1.Visible:=True;
   try
   spSvedOrder.First;
   while not spSvedOrder.Eof do
    begin
     if spSvedOrderKolRas.AsCurrency>spSvedOrderKolOst.AsCurrency then
      begin
       spSvodOrderTovar.ParamByName('@DateOrder').AsDate:=DateOrder;
       spSvodOrderTovar.ParamByName('@TovarNo').AsInteger:=spSvedOrderTovarNo.AsInteger;
       spSvodOrderTovar.ExecProc;
      end;
     ProgressBar1.Position:=ProgressBar1.Position+1;
     spSvedOrder.Next;
    end;
   spSvedOrder.Close;
   spSvedOrder.Open;
   finally
   ProgressBar1.Visible:=False;
   end;
  end;
end;
procedure TfmSvedOrder.LockOrder;
var UnLockOrder : Boolean;
begin
  UnLockOrder := not GetUserEnableLockOrder;
  acToNakl.Enabled := UnLockOrder;
  acAuto.Enabled := UnLockOrder;
  RxDBGrid1.ReadOnly := not UnLockOrder;
  if SvedMode <> 0 then acAuto.Enabled:=false;
end;
{ TOrder }

constructor TOrder.Create(dNom: String; dDateOrder: TDate; dNaklno: integer);
begin
 Nom := dNom;
 DateOrder := dDateOrder;
 Naklno := dNaklNo;
end;

function TOrder.GetLockMessage: string;
begin
 if Lock then
 Result := ' № '+ Nom +' от '+ DateToStr(DateOrder)+' '+LockMessage
  else Result := '';
end;

{ TOrders }

procedure TOrders.CheckLockAllOrders(lShow : Boolean);
var Order : TOrder;
    i : integer;
    Info:TRInfoAddressPost ;
    ExistsBlock:boolean;
begin
i := 0;
while (i< ListOrder.Count) do
 begin
  Order := ListOrder[i];
//  Order.Lock := CheckAllLocksForOrder(Order.NaklNo,lShow );
  Order.Lock := CheckAllLocksForOrderNew(Order.NaklNo,0,0,50,lShow,Info,ExistsBlock);
  i := i + 1;
 end;
end;

function TOrders.CheckLockOrder(NaklNo:integer): Boolean;
var Order : TOrder;
    i : integer;
    lExit : Boolean;
begin
i := 0;
lExit := False;
Result := False;
while (not lExit) and (i< ListOrder.Count) do
 begin
  Order := ListOrder[i];
  if Order.NaklNo = NaklNo then
   begin
     lExit:= True;
     Result := Order.Lock;
   end;
  i := i + 1;
 end;
end;

constructor TOrders.Create(dDateOrder: TDate);
begin
  ListOrder := TList.Create;
  DateOrder := dDateOrder;
  with fmSvedOrder do
    begin
     quOrderM.Close;
     quOrderM.ParamByName('DateNakl').AsDate:=DateOrder;
     quOrderM.Open;
     quOrderM.First;
      while not quOrderM.Eof do
       begin
         ListOrder.Add(TOrder.Create(quOrderMNom.AsString,quOrderMDateNakl.AsDateTime, quOrderMNaklNo.AsInteger));
         quOrderM.Next;
       end;
    end;
end;

destructor TOrders.Destroy;
begin
  ListOrder.Free;
 inherited;
end;

procedure TfmSvedOrder.acCheckOrdersExecute(Sender: TObject);
begin
  Orders.CheckLockAllOrders(True);
end;

procedure TfmSvedOrder.acPrintExecute(Sender: TObject);
begin
 dmDataModule.mdLockMessages.Close;
 dmDataModule.mdLockMessages.Open;
 Orders.CheckLockAllOrders(False);
 frxReport1.LoadFromFile(PathFR3+'LockMessages0.FR3');
 frxReport1.ShowReport(True);
 dmDataModule.mdLockMessages.Close;
end;

procedure TfmSvedOrder.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName = 'RepTitle' then Value := 'Блокировки и предупреждения по заказам за '+ DateToStr(DateOrder);
end;

end.
