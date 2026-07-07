unit TovarPrih;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, DBCtrls, StdCtrls, Buttons, DB, Mask,
  CurrEdit, ToolEdit, DBTables;

type
  TfmTovarPrih = class(TForm)
    paBottom: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbInsert: TBitBtn;
    Bevel1: TBevel;
    ceKol: TCurrencyEdit;
    cePriceIn: TCurrencyEdit;
    Label1: TLabel;
    Label2: TLabel;
    cePrice: TCurrencyEdit;
    Label3: TLabel;
    cePrice3: TCurrencyEdit;
    Label4: TLabel;
    quLastPrihod: TQuery;
    BitBtn1: TBitBtn;
    quLastPrihodPrice: TBCDField;
    Label5: TLabel;
    Label6: TLabel;
    meExpDate: TMaskEdit;
    quLastPrihodSurPriceIn: TBCDField;
    Edit1: TEdit;
    Label7: TLabel;
    procedure bbOkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbInsertClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure BitBtn1Click(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    SearchString:string;
    SkladNoL:integer;
    SurPriceIn:Currency;
  public
    { Public declarations }
  end;
type TPrihRet = record
   TovarNo   :Integer;
   Kol       :Double;
   PriceIn   :Currency;
   Price     :double;
   Price3    :double;
   NameTovar :string;
   ExpDate   :string;
   SurPriceIn:Currency;
   TipNDS    :Integer;
end;
var
  fmTovarPrih: TfmTovarPrih;
  function EditTovarPrih(SkladNo:integer;PriceWithoutNDS:boolean):TPrihRet;

implementation

uses data, EditTovar0, LastPrihod0;

{$R *.DFM}
function EditTovarPrih(SkladNo:integer;PriceWithoutNDS:boolean):TPrihRet;
begin
 fmTovarPrih:=TfmTovarPrih.Create(Application);
 try
 if PriceWithoutNDS then
  fmTovarPrih.Label2.Caption:='Цена (без ндс)'
 else
  fmTovarPrih.Label2.Caption:='Цена (c ндс)';
 fmTovarPrih.SkladNoL:=SkladNo;
 dmDataModule.quCompany.Open;
 dmDataModule.quVidTov.Open;
 dmDataModule.quMonopolVidNo.Open;
 dmDataModule.quTovar.Open;
 if fmTovarPrih.ShowModal=mrOK then
  begin
   Result.TovarNo:=dmDataModule.quTovarTovarNo.AsInteger;
   Result.Kol:=fmTovarPrih.ceKol.Value;
   if PriceWithoutNDS then
    Result.PriceIn:=fmTovarPrih.cePriceIn.Value*1.2
   else
    Result.PriceIn:=fmTovarPrih.cePriceIn.Value;
   Result.Price:=fmTovarPrih.cePrice.Value;
   Result.Price3:=fmTovarPrih.cePrice3.Value;
   Result.NameTovar:=dmDataModule.quTovarNameTovar.AsString;
   Result.SurPriceIn:=fmTovarPrih.SurPriceIn;
   Result.TipNDS:=dmDataModule.quTovarTipNDS.AsInteger;
   try
   Result.ExpDate:=DateToStr(StrToDate(fmTovarPrih.meExpDate.Text));
   except
   Result.ExpDate:='';
   end;
  end
 else
  Result.TovarNo:=0;
 finally
 dmDataModule.quTovar.Close;
 dmDataModule.quVidTov.Close;
 dmDataModule.quMonopolVidNo.Close;
 dmDataModule.quCompany.Close;
 fmTovarPrih.Free;
 end;
end;

procedure TfmTovarPrih.bbOkClick(Sender: TObject);
begin
 if RxDBGrid1.DataSource.DataSet.State in [dsInsert,dsEdit] then
  RxDBGrid1.DataSource.DataSet.Post;
  fmTovarPrih.Close;
  fmTovarPrih.ModalResult:=mrOK;
end;

procedure TfmTovarPrih.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 if RxDBGrid1.DataSource.DataSet.State in [dsInsert,dsEdit] then
  RxDBGrid1.DataSource.DataSet.Cancel;
end;

procedure TfmTovarPrih.bbInsertClick(Sender: TObject);
begin
 RxDBGrid1.DataSource.DataSet.Insert;
 EditTovar;
end;

procedure TfmTovarPrih.FormShow(Sender: TObject);
begin
 fmTovarPrih.SearchString:='';
 fmTovarPrih.ceKol.Value:=0.00;
 fmTovarPrih.cePriceIn.Value:=0.00;
 fmTovarPrih.ActiveControl:=RxDBGrid1;
 RxDBGrid1.Col:=3;
end;

procedure TfmTovarPrih.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN: begin
              fmTovarPrih.ActiveControl:=ceKol;
              fmTovarPrih.SearchString:='';
              Key:=0;
             end;
  VK_INSERT: begin
        //      bbInsert.Click;
              Key:=0;
             end;
  VK_DOWN,VK_UP:fmTovarPrih.SearchString:='';
 end;
end;

procedure TfmTovarPrih.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if (Key in data.SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loPartialKey,loCaseInsensitive]);
   except
   Found:=False;
   end;
   if (not Found) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString) then
    begin
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;

procedure TfmTovarPrih.RxDBGrid1DblClick(Sender: TObject);
begin
 EditTovar;
end;

procedure TfmTovarPrih.RxDBGrid1Exit(Sender: TObject);
begin
 cePrice.Value:=dmDataModule.quTovarPrice1.AsFloat;
 cePrice3.Value:=dmDataModule.quTovarPrice3.AsFloat;
 quLastPrihod.ParamByName('TovarNo').AsInteger:=dmDataModule.quTovarTovarNo.AsInteger;
 quLastPrihod.Open;
 Label5.Caption:=format('Последняя вх. цена %.4n / %.4n',[quLastPrihodPrice.AsCurrency,quLastPrihodSurPriceIn.AsCurrency]);
 Label5.Visible:=True;
 fmTovarPrih.SurPriceIn:=quLastPrihodSurPriceIn.AsCurrency;
 quLastPrihod.Close;
end;

procedure TfmTovarPrih.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 TovarNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 TovarNo:=dmDataModule.quTovarTovarNo.AsInteger;
 dmDataModule.quTovar.Close;
 case ACol of
  0:dmDataModule.quTovar.MacroByName('_order').AsString:='TovarNo';
  1:dmDataModule.quTovar.MacroByName('_order').AsString:='VidName,NameTovar';
  2:dmDataModule.quTovar.MacroByName('_order').AsString:='NameTovar';
  3:dmDataModule.quTovar.MacroByName('_order').AsString:='EdIzm,NameTovar';
  4:dmDataModule.quTovar.MacroByName('_order').AsString:='CompanyName,NameTovar';
  5:dmDataModule.quTovar.MacroByName('_order').AsString:='BarCode';
 end;
 dmDataModule.quTovar.Prepare;
 dmDataModule.quTovar.Open;
 dmDataModule.quTovar.Locate('TovarNo',TovarNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmTovarPrih.BitBtn1Click(Sender: TObject);
begin
 LastPrihod(dmDataModule.quTovarTovarNo.AsInteger);
end;

procedure TfmTovarPrih.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
       dmDataModule.quTovar.Close;

    if Trim(Edit1.Text) = '' then
     dmDataModule.quTovar.MacroByName('_where').AsString:=' Tovar.NameTovar like '+QuotedStr('%')
    else
     dmDataModule.quTovar.MacroByName('_where').AsString:=' Tovar.NameTovar like '+QuotedStr('%'+Edit1.Text+'%');
 dmDataModule.quTovar.Open;
end;
end;
end.
