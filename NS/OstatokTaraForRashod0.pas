unit OstatokTaraForRashod0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables,
  RxQuery, Mask, ToolEdit, CurrEdit;

type
  TfmOstatokTaraRashod = class(TForm)
    quOstatokTara: TRxQuery;
    quOstatokTaraTaraNo: TSmallintField;
    quOstatokTaraPrice: TBCDField;
    quOstatokTaraKol: TBCDField;
    quOstatokTaraNameTara: TStringField;
    dsOstatokTara: TDataSource;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    ceKol: TCurrencyEdit;
    cePrice: TCurrencyEdit;
    Label1: TLabel;
    Label2: TLabel;
    quOstatokTaraTipNDS: TSmallintField;
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

type
  TRetOstTara=record
   TaraNo  :SmallInt;
   NameTara:string;
   Kol     :Currency;
   Price   :Currency;
   TipNDS  :SmallInt;
end;

var
  fmOstatokTaraRashod: TfmOstatokTaraRashod;
  function OstatokTaraForRashod(OtdelNo:SmallInt):TRetOstTara;
implementation

uses data;

{$R *.DFM}
function OstatokTaraForRashod(OtdelNo:SmallInt):TRetOstTara;
begin
 Result.TaraNo:=0;
 Result.NameTara:='';

 fmOstatokTaraRashod:=TfmOstatokTaraRashod.Create(Application);
 try
 with fmOstatokTaraRashod do
  begin
   quOstatokTara.ParamByName('OtdelNo').AsInteger:=OtdelNo;
   quOstatokTara.Open;
   quOstatokTara.Locate('TaraNo',dmDataModule.PrevTaraNo,[]);
   RxDBGrid1.Col:=2;
   if fmOstatokTaraRashod.ShowModal=mrOk then
    begin
     Result.TaraNo:=quOstatokTaraTaraNo.AsInteger;
     Result.NameTara:=quOstatokTaraNameTara.AsString;
     Result.TipNDS:=quOstatokTaraTipNDS.AsInteger;
     Result.Kol:=ceKol.Value;
     Result.Price:=cePrice.Value;
    end;
  end;
 finally
 dmDataModule.PrevTaraNo:=fmOstatokTaraRashod.quOstatokTaraTaraNo.AsInteger;
 fmOstatokTaraRashod.quOstatokTara.Close;
 fmOstatokTaraRashod.Free;
 end;
end;
procedure TfmOstatokTaraRashod.RxDBGrid1Exit(Sender: TObject);
begin
 cePrice.Value:=quOstatokTaraPrice.AsCurrency;
end;

procedure TfmOstatokTaraRashod.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:begin
                 SearchString:='';
                end;
  VK_RETURN:fmOstatokTaraRashod.ceKol.SetFocus;
 end;
end;

procedure TfmOstatokTaraRashod.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not RxDBGrid1.DataSource.DataSet.Locate('NameTara',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end;
end;

end.
