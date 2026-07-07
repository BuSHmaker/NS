unit AnalizForRudas0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGridEh, Db, DBTables, ExtCtrls, ActnList,
  ComCtrls, ToolWin, Menus, Placemnt;

type
  TfmAnalizForRudas = class(TForm)
    dsAnalizForRudas: TDataSource;
    spAnalizForRudas: TStoredProc;
    spAnalizForRudasNameTovar: TStringField;
    spAnalizForRudasCompanyName: TStringField;
    spAnalizForRudasOstNS: TBCDField;
    spAnalizForRudasSaleNS: TBCDField;
    spAnalizForRudasSaleNSMag: TBCDField;
    spAnalizForRudasOstTaler: TBCDField;
    spAnalizForRudasSaleTaller: TBCDField;
    spAnalizForRudasOstMoscow: TBCDField;
    spAnalizForRudasSaleMoscow: TBCDField;
    DBGridEh1: TDBGridEh;
    spAnalizForRudasTovarNo: TSmallintField;
    spAnalizForRudasKolZak: TBCDField;
    spAnalizForRudasKolSaleAll: TBCDField;
    UpdateSQL1: TUpdateSQL;
    spAnalizForRudasNotBuy: TSmallintField;
    quUpdTovar: TQuery;
    spAnalizForRudasNamePost: TStringField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    acKartTovar: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    acPrint: TAction;
    PopupMenu1: TPopupMenu;
    acFilterNotBuy: TAction;
    acSetNotBuy: TAction;
    ac1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    acSetFilter: TAction;
    N3: TMenuItem;
    N4: TMenuItem;
    acSetColor: TAction;
    spAnalizForRudasColor: TIntegerField;
    N5: TMenuItem;
    ColorDialog1: TColorDialog;
    acFilterColor: TAction;
    acFilterColor1: TMenuItem;
    StatusBar1: TStatusBar;
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure spAnalizForRudasCalcFields(DataSet: TDataSet);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure spAnalizForRudasNotBuyChange(Sender: TField);
    procedure acExitExecute(Sender: TObject);
    procedure acKartTovarExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acSetNotBuyExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acFilterNotBuyExecute(Sender: TObject);
    procedure acSetFilterExecute(Sender: TObject);
    procedure acSetColorExecute(Sender: TObject);
    procedure acFilterColorExecute(Sender: TObject);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmAnalizForRudas: TfmAnalizForRudas;
  procedure AnalizForRudas;
implementation

uses GetDate0, data, SelectItem0, qrAnalizForRudas0, LastPrihod0, Kart;

{$R *.DFM}
procedure AnalizForRudas;
var
 Period:TPeriodDate;
 i:integer;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 i:=SelectItem('Анализ',['Дистрибьюция','Прочее']);
 if i=-1 then exit;


 Screen.Cursor:=crHourGlass;
 fmAnalizForRudas:=TfmAnalizForRudas.Create(Application);
 try
 with fmAnalizForRudas do
  begin
   spAnalizForRudas.ParamByName('@DateBegin').AsDate:=Period[1];
   spAnalizForRudas.ParamByName('@DateEnd').AsDate:=Period[2];
   spAnalizForRudas.ParamByName('@ToPrice').AsBoolean:=(i=0);
   spAnalizForRudas.Open;
   acSetFilter.Execute;
   Screen.Cursor:=crDefault;
   fmAnalizForRudas.ShowModal;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmAnalizForRudas.spAnalizForRudas.Close;
 fmAnalizForRudas.Free;
 end;
end;

procedure TfmAnalizForRudas.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
  VK_SPACE:DBGridEh1.SelectedRows.CurrentRowSelected:=not DBGridEh1.SelectedRows.CurrentRowSelected;
 end; 
end;

procedure TfmAnalizForRudas.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;  
begin
 if (Key in data.SearchSetWithoutDigits) then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=DBGridEh1.DataSource.DataSet.Locate(DBGridEh1.Columns[DBGridEh1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if DBGridEh1.Columns[DBGridEh1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;
end;

procedure TfmAnalizForRudas.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
type
 PSaveZak=^SaveZak;
 SaveZak=record
  TovarNo:SmallInt;
  Kol    :double;
end;
var
 TovarNo,i:integer;
 P:PSaveZak;
 ListZakaz:TList;
begin
 Screen.Cursor:=crHourGlass;
 TovarNo:=spAnalizForRudasTovarNo.Asinteger;
 ListZakaz:=TList.Create;
 try
 spAnalizForRudas.DisableControls;
 spAnalizForRudas.First;
 while not spAnalizForRudas.Eof do
  begin
   if spAnalizForRudasKolZak.AsCurrency<>0 then
    begin
     New(P);
     P^.TovarNo:=spAnalizForRudasTovarNo.AsInteger;
     P^.Kol:=spAnalizForRudasKolZak.AsCurrency;
     ListZakaz.Add(P);
    end;
   spAnalizForRudas.Next;
  end;
 spAnalizForRudas.Close;
 case ACol of
  0:spAnalizForRudas.ParamByName('@orderBy').AsString:='NameTovar,CompanyName';
  1:spAnalizForRudas.ParamByName('@orderBy').AsString:='CompanyName,NameTovar';
 11:spAnalizForRudas.ParamByName('@orderBy').AsString:='NamePost,CompanyName,NameTovar';
 end;
 finally
 spAnalizForRudas.Open;
 for i:=0 to ListZakaz.Count-1 do
  begin
   if spAnalizForRudas.Locate('TovarNo',PSaveZak(ListZakaz.Items[i])^.TovarNo,[]) then
    begin
     spAnalizForRudas.Edit;
     spAnalizForRudasKolZak.AsCurrency:=PSaveZak(ListZakaz.Items[i])^.Kol;
     spAnalizForRudas.Post;
    end;
  end;
 spAnalizForRudas.EnableControls;

 for i:=0 to ListZakaz.Count-1 do
  FreeMem(PSaveZak(ListZakaz.Items[i]));
 ListZakaz.Free;

 spAnalizForRudas.Locate('TovarNo',TovarNo,[]);
 Screen.Cursor:=crDefault;
 end;
end;

procedure TfmAnalizForRudas.spAnalizForRudasCalcFields(DataSet: TDataSet);
begin
 spAnalizForRudasKolSaleAll.AsCurrency:=spAnalizForRudasSaleNS.AsCurrency+
                                        spAnalizForRudasSaleNSMag.AsCurrency+
                                        spAnalizForRudasSaleTaller.AsCurrency+
                                        spAnalizForRudasSaleMoscow.AsCurrency;
end;

procedure TfmAnalizForRudas.DBGridEh1DblClick(Sender: TObject);
begin
 LastPrihod(spAnalizForRudasTovarNo.AsInteger);
end;

procedure TfmAnalizForRudas.DBGridEh1GetCellParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  State: TGridDrawState);
begin
 if //(not Highlight) and
    not(gdSelected in State) and
    (spAnalizForRudasNotBuy.AsInteger=1) then
  AFont.Color:=clRed;

 if spAnalizForRudasColor.AsInteger<>0 then
  AFont.Color:=spAnalizForRudasColor.AsInteger;
end;

procedure TfmAnalizForRudas.spAnalizForRudasNotBuyChange(Sender: TField);
begin
 quUpdTovar.ParamByName('TovarNo').AsInteger:=spAnalizForRudasTovarNo.AsInteger;
 quUpdTovar.ParamByName('Color').AsInteger:=spAnalizForRudasColor.AsInteger;
 quUpdTovar.ParamByName('NotBuy').AsInteger:=spAnalizForRudasNotBuy.AsInteger;
 quUpdTovar.ExecSQL;
end;

procedure TfmAnalizForRudas.acExitExecute(Sender: TObject);
begin
 fmAnalizForRudas.Close;
end;

procedure TfmAnalizForRudas.acKartTovarExecute(Sender: TObject);
begin
 KartTovar(spAnalizForRudasTovarNo.AsInteger);
end;

procedure TfmAnalizForRudas.acPrintExecute(Sender: TObject);
begin
 qrAnalizForRudas:=TqrAnalizForRudas.Create(Application);
 try
 qrAnalizForRudas.Preview;
 finally
 qrAnalizForRudas.Free;
 end
end;

procedure TfmAnalizForRudas.acSetNotBuyExecute(Sender: TObject);
begin
 if not(spAnalizForRudas.State in [dsInsert,dsEdit]) and
    (Application.MessageBox('Вы уверены?',PChar(acSetNotBuy.Caption),MB_YESNO)=IDYES) then
  begin
   spAnalizForRudas.Edit;
   if (spAnalizForRudasNotBuy.AsInteger=1) then
    spAnalizForRudasNotBuy.AsInteger:=0
   else
    spAnalizForRudasNotBuy.AsInteger:=1;
   spAnalizForRudas.Post;
  end;
end;

procedure TfmAnalizForRudas.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 if (spAnalizForRudasNotBuy.AsInteger=1) then
  acSetNotBuy.Caption:='Вернуть в закупку'
 else
  acSetNotBuy.Caption:='Убрать из закупки';
end;

procedure TfmAnalizForRudas.acFilterNotBuyExecute(Sender: TObject);
begin
 acFilterNotBuy.Checked:=not acFilterNotBuy.Checked;
 acSetFilter.Execute;
end;

procedure TfmAnalizForRudas.acFilterColorExecute(Sender: TObject);
begin
 acFilterColor.Checked:=not acFilterColor.Checked;
 if acFilterColor.Checked then
  begin
   if not ColorDialog1.Execute then
    acFilterColor.Checked:=False;
  end;
 acSetFilter.Execute;
end;

procedure TfmAnalizForRudas.acSetFilterExecute(Sender: TObject);
var
 S:string;
begin
 S:='';
 if acFilterNotBuy.Checked then
  S:='(NotBuy=0 or OstNS<>0)';

 if acFilterColor.Checked then
  begin
   if S<>'' then
    S:=S+' and ';
   S:=S+'(Color='+IntToStr(ColorDialog1.Color)+')';
  end;

 if S<>'' then
  begin
   spAnalizForRudas.Filtered:=False;
   spAnalizForRudas.Filter:=S;
   spAnalizForRudas.Filtered:=True;
  end
 else
  begin
   spAnalizForRudas.Filtered:=False;
  end;
end;

procedure TfmAnalizForRudas.acSetColorExecute(Sender: TObject);
var
 i:integer;
begin
 if ColorDialog1.Execute then
  begin
   if DBGridEh1.SelectedRows.Count=0 then
    begin
     spAnalizForRudas.Edit;
     spAnalizForRudasColor.AsInteger:=ColorDialog1.Color;
     spAnalizForRudas.Post;
    end
   else
    begin
     for i:=0 to DBGridEh1.SelectedRows.Count-1 do
      begin
       spAnalizForRudas.Bookmark:=DBGridEh1.SelectedRows[i];
       spAnalizForRudas.Edit;
       spAnalizForRudasColor.AsInteger:=ColorDialog1.Color;
       spAnalizForRudas.Post;
      end;
    end;
  end;
end;


end.
