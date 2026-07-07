unit TaraForRetTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, Grids, DBGrids, RXDBCtrl, StdCtrls, Db, DBTables,
  RxQuery, ActnList;

type
  TfmTaraForRetTara = class(TForm)
    RxDBGrid1: TRxDBGrid;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    quTara: TRxQuery;
    dsTara: TDataSource;
    cbNaklS: TComboBox;
    quListNaklR: TQuery;
    quListNaklRNom: TIntegerField;
    quListNaklRDateNakl: TDateTimeField;
    quListNaklRNameBuh: TStringField;
    quListNaklRNaklNo: TIntegerField;
    quTaraTaraNo: TSmallintField;
    quTaraNameTara: TStringField;
    quTaraKol: TBCDField;
    ActionList1: TActionList;
    acOK: TAction;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    acExit: TAction;
    ToolButton2: TToolButton;
    quTaraPrice: TBCDField;
    UpdateSQL1: TUpdateSQL;
    acOnly: TAction;
    quTaraTipNDS: TSmallintField;
    procedure cbNaklSChange(Sender: TObject);
    procedure acOKExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
    FullListTara:boolean;
  public
    { Public declarations }
  end;

type
  TReturnTara=class(TObject)
    TaraNo  :SmallInt;
    Kol     :Currency;
    Price   :Currency;
    TipTara :SmallInt;
    NameTara:string;
    TipNDS  :SmallInt;
    
    constructor Create(fTaraNo,fTipTara:SmallInt;fNameTara:string;fKol,fPrice:Currency;fTipNDS:SmallInt);
end;


var
  fmTaraForRetTara: TfmTaraForRetTara;
  procedure TaraForRetTara(PostNo,Buh:SmallInt;Flag:boolean;var ListTara:TList);
implementation

uses data;

{$R *.DFM}
type
 TListNakl = class(TObject)
  NaklNo  :integer;
  constructor Create(fNaklNo:Integer);
end;

procedure TaraForRetTara(PostNo,Buh:SmallInt;Flag:boolean;var ListTara:TList);
begin
 fmTaraForRetTara:=TfmTaraForRetTara.Create(Application);
 try
 with fmTaraForRetTara do
  begin
   FullListTara:=Flag;
   cbNaklS.Items.AddObject('Полный список',TListNakl.Create(-1));
   quListNaklR.ParamByName('Buh').AsInteger:=Buh;
   quListNaklR.ParamByName('PostNo').AsInteger:=PostNo;
   quListNaklR.Open;
   while not quListNaklR.Eof do
    begin
     cbNaklS.Items.AddObject(format('Дата: %s № %s Тип: %s',[quListNaklRDateNakl.AsString,quListNaklRNom.AsString,quListNaklRNameBuh.AsString]),TListNakl.Create(quListNaklRNaklNo.AsInteger));
     quListNaklR.Next;
    end;
   cbNaklS.ItemIndex:=0;
   cbNaklSChange(nil);
   RxDBGrid1.Col:=3;
   if fmTaraForRetTara.ShowModal=mrOk then
    begin
     quTara.First;
     while not quTara.Eof do
      begin
       if quTaraKol.AsCurrency<>0 then
        begin
         ListTara.Add(TReturnTara.Create(quTaraTaraNo.AsInteger,1,quTaraNameTara.AsString,quTaraKol.AsCurrency,quTaraPrice.AsCurrency,quTaraTipNDS.AsInteger ));
        end;
       quTara.Next;
      end;
    end;
  end;
 finally
 fmTaraForRetTara.Free;
 end;

end;

constructor TListNakl.Create(fNaklNo:Integer);
begin
 NaklNo:=fNaklNo;
end;

constructor TReturnTara.Create(fTaraNo,fTipTara:SmallInt;fNameTara:string;fKol,fPrice:Currency;fTipNDS:SmallInt);
begin
 TaraNo:=fTaraNo;
 TipTara:=fTipTara;
 NameTara:=fNameTara;
 Kol:=fKol;
 Price:=fPrice;
 TipNDS:=fTipNDS;
end;


procedure TfmTaraForRetTara.cbNaklSChange(Sender: TObject);
begin
 quTara.Close;
 if FullListTara then
  quTara.MacroByName('_where').AsString:= ' 0=0'
 else
  quTara.MacroByName('_where').AsString:= ' Tara.TipTaraNo in (2,3) ' ;
 quTara.ParamByName('NaklNo').AsInteger:=TListNakl(cbNaklS.Items.Objects[cbNaklS.ItemIndex]).NaklNo;
 quTara.Open;
end;

procedure TfmTaraForRetTara.acOKExecute(Sender: TObject);
begin
 fmTaraForRetTara.Close;
 fmTaraForRetTara.ModalResult:=mrOk;
end;

procedure TfmTaraForRetTara.acExitExecute(Sender: TObject);
begin
 fmTaraForRetTara.Close;
 fmTaraForRetTara.ModalResult:=mrCancel;
end;

procedure TfmTaraForRetTara.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

procedure TfmTaraForRetTara.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if (Key in Data.SearchSetWithoutDigits) then
  begin
   SearchString:=SearchString+Key;
   Key:=chr(0);
   if not quTara.Locate('NameTara',SearchString,[loCaseInsensitive,loPartialKey]) then
    begin
     SearchString:=Copy(SearchString,1,Length(SearchString)-1);
    end;
  end;
end;

procedure TfmTaraForRetTara.FormActivate(Sender: TObject);
begin
 RxDBGrid1.SetFocus;
end;

end.
