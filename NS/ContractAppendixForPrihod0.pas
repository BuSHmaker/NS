unit ContractAppendixForPrihod0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables;

type
  TfmContractAppendixForPrihod = class(TForm)
    quContractAppendixTovar: TQuery;
    quContractAppendixTovarContractNo: TSmallintField;
    quContractAppendixTovarAppendixNo: TSmallintField;
    quContractAppendixTovarTovarNo: TSmallintField;
    quContractAppendixTovarPriceIn: TBCDField;
    quContractAppendixTovarNameTovar: TStringField;
    dsContractAppendixTovar: TDataSource;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quContractAppendixTovarKol: TBCDField;
    UpdateSQL1: TUpdateSQL;
    quContractAppendixTovarPriceOut0: TBCDField;
    quContractAppendixTovarPriceOut3: TBCDField;
    quWork: TQuery;
    quLastPrihod: TQuery;
    quLastPrihodPrice: TBCDField;
    quLastPrihodSurPriceIn: TBCDField;
    quContractAppendixTovarTipNDS: TSmallintField;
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
 PRetAppendixTovar=^TRetAppendixTovar;
 TRetAppendixTovar=record
  TovarNo:integer;
  NameTovar:string;
  Kol:double;
  PriceIn,PriceOut0,PriceOut3,SurPriceIn:double;
  TipNDS:integer;
end;

var
  fmContractAppendixForPrihod: TfmContractAppendixForPrihod;
  function ContractAppendixForPrihod(ContractNo,AppendixNo:SmallInt):TList;
implementation

uses data;

{$R *.DFM}
function ContractAppendixForPrihod(ContractNo,AppendixNo:SmallInt):TList;
var
 P:PRetAppendixTovar;
begin
 Result:=TList.Create;
 fmContractAppendixForPrihod:=TfmContractAppendixForPrihod.Create(Application);
 try
 with fmContractAppendixForPrihod do
  begin
   RxDBGrid1.Col:=3;
   quContractAppendixTovar.ParamByName('ContractNo').AsInteger:=ContractNo;
   quContractAppendixTovar.ParamByName('AppendixNo').AsInteger:=AppendixNo;
   quContractAppendixTovar.Open;
   if fmContractAppendixForPrihod.ShowModal=mrOk then
    begin
     quContractAppendixTovar.First;
     while not quContractAppendixTovar.Eof do
      begin
       if quContractAppendixTovarKol.AsCurrency<>0 then
        begin
         New(P);
         P^.TovarNo:=quContractAppendixTovarTovarNo.AsInteger;
         P^.NameTovar:=quContractAppendixTovarNameTovar.AsString;
         P^.TipNDS:=quContractAppendixTovarTipNDS.AsInteger;
         P^.Kol:=quContractAppendixTovarKol.AsCurrency;
         P^.PriceIn:=quContractAppendixTovarPriceIn.AsCurrency;
         P^.PriceOut0:=quContractAppendixTovarPriceOut0.AsCurrency;
         P^.PriceOut3:=quContractAppendixTovarPriceOut3.AsCurrency;
         if P^.PriceOut0=0 then
          begin
           quWork.SQL.Clear;
           quWork.SQL.Add('SELECT Price0,Price3 FROM Tovar WHERE TovarNo=:TovarNo');
           quWork.ParamByName('TovarNo').AsInteger:=P^.TovarNo;
           quWork.Open;
           P^.PriceOut0:=quWork.FieldByName('Price0').AsCurrency;
           P^.PriceOut3:=quWork.FieldByName('Price3').AsCurrency;
           quWork.Close;
          end;
         quLastPrihod.ParamByName('TovarNo').AsInteger:=quContractAppendixTovarTovarNo.AsInteger;
         quLastPrihod.Open;
         P^.SurPriceIn:=quLastPrihodSurPriceIn.AsCurrency;
         quLastPrihod.Close;
         Result.Add(P);
        end;
       quContractAppendixTovar.Next;
      end;
    end;
  end;
 finally
 fmContractAppendixForPrihod.quContractAppendixTovar.Close;
 fmContractAppendixForPrihod.Free;
 end
end;

procedure TfmContractAppendixForPrihod.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
  VK_RETURN:begin
             if quContractAppendixTovar.State=dsEdit then quContractAppendixTovar.Post;
             SearchString:='';
            end;


 end;
end;

procedure TfmContractAppendixForPrihod.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key in Data.SearchSetWithoutDigits then
  begin
   SearchString:=SearchString+Key;
   Key:=CHR(0);
   if not RxDBGrid1.DataSource.DataSet.Locate('NameTovar',SearchString,[loCaseInsensitive,loPartialKey]) then
    begin
     SearchString:=Copy(SearchString,1,Length(SearchString)-1);
    end;
  end;
end;

end.
