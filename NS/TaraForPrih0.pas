unit TaraForPrih0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons, DB, Mask,
  ToolEdit, CurrEdit, DBCtrls;

type
 TTipTara = class(TObject)
  TipNo  :SmallInt;
  TipName:string;
  constructor Create(fTipNo:SmallInt;fTipName:string);
 end;

  TfmTaraForPrih = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Bevel1: TBevel;
    ceKol: TCurrencyEdit;
    Label1: TLabel;
    Label2: TLabel;
    cbTipTara: TComboBox;
    Label3: TLabel;
    dePrice: TCurrencyEdit;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormDestroy(Sender: TObject);
    procedure RxDBGrid1Exit(Sender: TObject);
  private
    { Private declarations }
   SearchString:string;
  public
    { Public declarations }
  end;

type
 TPrihTara=record
  TaraNo  :integer;
  Kol     :double;
  PriceIn :double;
  NameTara:string;
  TipTara :SmallInt;
  TipNDS  :SmallInt;
end;

var
  fmTaraForPrih: TfmTaraForPrih;
  function PrihodTara(TipTara:SmallInt):TPrihTara;
implementation

uses data, EditTara0;

{$R *.DFM}



constructor TTipTara.Create(fTipNo:SmallInt;fTipName:string);
begin
 TipNo:=fTipNo;
 TipName:=fTipName;
end;

function PrihodTara(TipTara:SmallInt):TPrihTara;
var
 i,j:integer;
begin
 Result.TaraNo:=0;
 fmTaraForPrih:=TfmTaraForPrih.Create(Application);
 try
 dmDataModule.quTipsTara.Open;
 dmDataModule.quTipsTara.First;
 fmTaraForPrih.cbTipTara.Items.Clear;
 i:=1;
 while not dmDataModule.quTipsTara.Eof do
  begin
   j:=fmTaraForPrih.cbTipTara.Items.AddObject(dmDataModule.quTipsTaraNameTipTara.AsString,TTipTara.Create(dmDataModule.quTipsTaraTipTara.AsInteger,dmDataModule.quTipsTaraNameTipTara.AsString));
   if TipTara=dmDataModule.quTipsTaraTipTara.AsInteger then
    begin
     i:=j;
    end;
   dmDataModule.quTipsTara.Next;
  end;
 fmTaraForPrih.cbTipTara.ItemIndex:=i;
 dmDataModule.quTara.Open;
 fmTaraForPrih.RxDBGrid1.Col:=2;
 if (fmTaraForPrih.ShowModal=mrOk) and
    (fmTaraForPrih.ceKol.Value>0) then
  begin
   Result.TaraNo:=dmDataModule.quTaraTaraNo.AsInteger;
   Result.TipNDS:=dmDataModule.quTaraTipNDS.AsInteger;
   Result.Kol:=fmTaraForPrih.ceKol.Value;
   Result.PriceIn:=fmTaraForPrih.dePrice.Value;
   Result.NameTara:=dmDataModule.quTaraNameTara.AsString;
   Result.TipTara:=TTipTara(fmTaraForPrih.cbTipTara.Items.Objects[fmTaraForPrih.cbTipTara.ItemIndex]).TipNo;
   if dmDataModule.quTara.State in [dsInsert,dsEdit] then
    dmDataModule.quTara.Post;
  end
 else
  begin
   if dmDataModule.quTara.State in [dsInsert,dsEdit] then
    dmDataModule.quTara.Cancel;
  end;
 finally
 dmDataModule.quTara.Close;
 fmTaraForPrih.Free;
 end;
end;

procedure TfmTaraForPrih.RxDBGrid1DblClick(Sender: TObject);
begin
 EditTara;
end;

procedure TfmTaraForPrih.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_INSERT:begin
             Key:=0;
             dmDataModule.quTara.Insert;
             EditTara;
            end;
  VK_RETURN:begin
             Key:=0;
             fmTaraForPrih.ActiveControl:=fmTaraForPrih.ceKol;
            end;
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

procedure TfmTaraForPrih.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not dmDataModule.quTara.Locate('NameTara',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end;
end;

procedure TfmTaraForPrih.FormDestroy(Sender: TObject);
var
 i:integer;
begin
 for i:=0 to cbTipTara.Items.Count-1 do
  begin
   if Assigned(cbTipTara.Items.Objects[i]) then
    TTipTara(cbTipTara.Items.Objects[i]).Free;
  end;
end;

procedure TfmTaraForPrih.RxDBGrid1Exit(Sender: TObject);
begin
  fmTaraForPrih.dePrice.Value := dmDataModule.quTaraPrice.AsFloat;
end;

end.
