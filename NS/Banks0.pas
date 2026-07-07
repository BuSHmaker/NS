unit Banks0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, DBTables, Db,
  RxQuery;

type
  TfmBanks = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quBanks: TRxQuery;
    quBanksBankNo: TSmallintField;
    quBanksNameBank: TStringField;
    quBanksMFO: TStringField;
    quBanksAddressBank: TStringField;
    dsBanks: TDataSource;
    UpdateBanks: TUpdateSQL;
    quWork: TQuery;
    quBanksImportDLL: TStringField;
    quBanksImportParam0: TStringField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quBanksBeforePost(DataSet: TDataSet);
    procedure quBanksBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type
  TRetBank=record
   BankNo  :SmallInt;
   NameBank:string;
end;
var
  fmBanks: TfmBanks;
  function SelectBank(Select:boolean):TRetBank;
implementation

uses Data, EditBank0;

{$R *.DFM}

function SelectBank(Select:boolean):TRetBank;
begin
 Result.BankNo:=0;
 fmBanks:=TfmBanks.Create(Application);
 try
 fmBanks.bbOk.Default:=Select;
 fmBanks.quBanks.Open;
 fmBanks.RxDBGrid1.Col:=2;
 if fmBanks.ShowModal=mrOk then
  begin
   Result.BankNo:=fmBanks.quBanksBankNo.AsInteger;
   Result.NameBank:=fmBanks.quBanksNameBank.AsString;
  end;
 finally
 fmBanks.quBanks.Close;
 fmBanks.Free;
 end;
end;

procedure TfmBanks.RxDBGrid1DblClick(Sender: TObject);
begin
 EditBank;
end;

procedure TfmBanks.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditBank;
            end;
  VK_INSERT:begin
             Key:=0;
             fmBanks.quBanks.Append;
             EditBank;
            end;
 end;
end;

procedure TfmBanks.quBanksBeforePost(DataSet: TDataSet);
begin
 if quBanks.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(BankNo) BankNo from Banks ');
   quWork.Open;
   quBanksBankNo.AsInteger:=quWork.Fields[0].AsInteger+1;
   quWork.Close;
   UpdateBanks.Apply(ukInsert);
  end
 else
  UpdateBanks.Apply(ukModify);
end;

procedure TfmBanks.quBanksBeforeDelete(DataSet: TDataSet);
begin
 UpdateBanks.Apply(ukDelete);
end;

end.
