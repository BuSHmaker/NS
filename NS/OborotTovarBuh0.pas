unit OborotTovarBuh0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, Grids, DBGrids, RXDBCtrl, Db, DBTables, ActnList,
  StdCtrls, Menus, ADODB;

type
  TfmOborotTovarBuh = class(TForm)
    OborotTovarParty: TDataSource;
    RxDBGrid1: TRxDBGrid;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    ActionList1: TActionList;
    Label1: TLabel;
    acExit: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acOk: TAction;
    ToolButton3: TToolButton;
    acCountSumma: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    spOborotTovarBuh: TStoredProc;
    spOborotTovarBuhTovarNo: TSmallintField;
    spOborotTovarBuhNameTovar: TStringField;
    spOborotTovarBuhPartyNo: TStringField;
    spOborotTovarBuhKolPrih: TBCDField;
    spOborotTovarBuhKolRas: TBCDField;
    spOborotTovarBuhKolPrihB: TBCDField;
    spOborotTovarBuhKolRasB: TBCDField;
    spOborotTovarBuhKolOstC: TBCDField;
    spOborotTovarBuhKolOstCB: TBCDField;
    spOborotTovarBuhPriceIn: TBCDField;
    spOborotTovarBuhNamePost: TStringField;
    spOborotTovarBuhDateParty: TDateTimeField;
    spOborotTovarBuhKolOst: TBCDField;
    spOborotTovarBuhTipNDS: TSmallintField;
    N2: TMenuItem;
    acSetFilter: TAction;
    acDelFilter: TAction;
    N3: TMenuItem;
    spOborotTovarBuhPriceInRound: TBCDField;
    procedure acExitExecute(Sender: TObject);
    procedure acCountSummaExecute(Sender: TObject);
    procedure acOkExecute(Sender: TObject);
    procedure spOborotTovarBuhCalcFields(DataSet: TDataSet);
    procedure spOborotTovarBuhFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acSetFilterExecute(Sender: TObject);
    procedure acDelFilterExecute(Sender: TObject);
  private
    { Private declarations }
    pDateOst:TDate;
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmOborotTovarBuh: TfmOborotTovarBuh;
  procedure OstatokBuhForRashod(DateOst:TDate;var ListTovar:TList);
implementation

uses data, Ostatok, Math;

{$R *.DFM}
procedure OstatokBuhForRashod(DateOst:TDate;var ListTovar:TList);
var
 P:POstRet;
 i:integer;
begin
 Screen.Cursor:=crHourGlass;
 fmOborotTovarBuh:=TfmOborotTovarBuh.Create(Application);
 try
 with fmOborotTovarBuh do
  begin
   fmOborotTovarBuh.Caption:='Бухгалтерские остатки на '+DateToStr(DateOst);
   pDateOst:=DateOst;
   spOborotTovarBuh.ParamByName('@DateBegin').AsDate:=EncodeDate(2000,01,01);
   spOborotTovarBuh.ParamByName('@DateEnd').AsDate:=DateOst;
   spOborotTovarBuh.Open;
   spOborotTovarBuh.Filtered:=True;
   fmOborotTovarBuh.acCountSumma.Execute;
   RxDBGrid1.Col:=2;
   Screen.Cursor:=crDefault;
   if fmOborotTovarBuh.ShowModal=mrOk then
    begin
     for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
      begin
       spOborotTovarBuh.Bookmark:=RxDBGrid1.SelectedRows[i];
       New(P);
       P^.TovarNo:=spOborotTovarBuhTovarNo.AsInteger;
       P^.TipNDS:=spOborotTovarBuhTipNDS.AsInteger;
       P^.PartyNo:=spOborotTovarBuhPartyNo.AsString;
       P^.Kol:=spOborotTovarBuhKolOst.AsCurrency;
     //  P^.Price:=SimpleRoundTo(spOborotTovarBuhPriceIn.AsCurrency,-2)+0.01;
       P^.Price:=spOborotTovarBuhPriceInRound.AsCurrency;
       P^.AvgPriceIn:=spOborotTovarBuhPriceIn.AsFloat;
       P^.BasePrice:=spOborotTovarBuhPriceIn.AsFloat;
       P^.SurPrice:=spOborotTovarBuhPriceIn.AsFloat;
       P^.NameTovar:=spOborotTovarBuhNameTovar.AsString;
       P^.TaraExists:=False;
       P^.SkladNo:=1;
       P^.ColnPrice:=1;
       P^.IsSpirt:=False;
       P^.IsTobaco:=False;
       P^.TovarTip:=1;
       if P^.Kol > 0 then
        ListTovar.Add(P);
     end;
    end;
   spOborotTovarBuh.Filtered:=False;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmOborotTovarBuh.spOborotTovarBuh.Close;
 fmOborotTovarBuh.Free;
 end;
end;

procedure TfmOborotTovarBuh.acExitExecute(Sender: TObject);
begin
 fmOborotTovarBuh.Close;
end;

procedure TfmOborotTovarBuh.acCountSummaExecute(Sender: TObject);
var
 Rec:TBookmarkStr;
 Summa:Currency;
 i:integer;
begin
 Rec:=spOborotTovarBuh.Bookmark;
 Summa:=0;
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   spOborotTovarBuh.Bookmark:=RxDBGrid1.SelectedRows[i];
   Summa:=Summa+spOborotTovarBuhKolOst.AsCurrency*spOborotTovarBuhPriceIn.AsCurrency;
  end;
 spOborotTovarBuh.Bookmark:=Rec;
 Label1.Caption:=format('Сумма: %.2n',[Summa]);
end;

procedure TfmOborotTovarBuh.acOkExecute(Sender: TObject);
begin
 fmOborotTovarBuh.Close;
 fmOborotTovarBuh.ModalResult:=mrOk;
end;

procedure TfmOborotTovarBuh.spOborotTovarBuhCalcFields(DataSet: TDataSet);
begin
 spOborotTovarBuhKolOst.AsCurrency:=spOborotTovarBuhKolOstCB.AsCurrency-spOborotTovarBuhKolOstC.AsCurrency;
end;

procedure TfmOborotTovarBuh.spOborotTovarBuhFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=((spOborotTovarBuhKolOstCB.AsCurrency-spOborotTovarBuhKolOstC.AsCurrency)<>0) and
         (spOborotTovarBuhDateParty.AsDateTime<=pDateOst);
end;

procedure TfmOborotTovarBuh.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 {case ACol of
  0:spOborotTovarBuh.Sort:='TovarNo';
  1:spOborotTovarBuh.Sort:='NameTovar';
  //2:spOborotTovarBuh.Sort:='KolOst,NameTovar';
  3:spOborotTovarBuh.Sort:='PriceIn,NameTovar';
  4:spOborotTovarBuh.Sort:='PartyNo,NameTovar';
  5:spOborotTovarBuh.Sort:='NamePost,DateParty,NameTovar';
  6:spOborotTovarBuh.Sort:='DateParty,NameTovar';
 end;}
end;

procedure TfmOborotTovarBuh.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean; 
begin
 if (Key in data.SearchSet) then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmOborotTovarBuh.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
   VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmOborotTovarBuh.acSetFilterExecute(Sender: TObject);
begin
 spOborotTovarBuh.Filter := 'NamePost = '+''''+spOborotTovarBuhNamePost.AsString+'''';
end;

procedure TfmOborotTovarBuh.acDelFilterExecute(Sender: TObject);
begin
 spOborotTovarBuh.Filter := '';

end;

end.
