unit CopyContract0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls;

type
  TfmCopyContract = class(TForm)
    DateTimePicker1: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmCopyContract: TfmCopyContract;
function CopyContract(ContractNo : integer; ContractNom : string): integer;
function CopyContractSQL(ContractNo : integer; ContractNom : string; DateContract : TDate): integer;
implementation

uses data;

{$R *.DFM}
function CopyContract(ContractNo : integer; ContractNom : string): integer;
begin
Result:=-1;
fmCopyContract:= TfmCopyContract.Create(Application);
try
fmCopyContract.DateTimePicker1.Date := Date();
fmCopyContract.Edit1.Text := ContractNom;
  if fmCopyContract.ShowModal = mrOk then
      begin
        Result := CopyContractSQL(ContractNo, fmCopyContract.Edit1.Text, fmCopyContract.DateTimePicker1.Date);
      end;
finally
  fmCopyContract.Free;
end;
end;

function CopyContractSQL(ContractNo : integer; ContractNom : string; DateContract : TDate): integer;
var NewContractNo : integer;
begin
with dmDataModule do
  begin
   // Код нового контракта
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(ContractNo) ContractNo from Contracts ');
   quWork.Open;
   NewContractNo:=quWork.FieldByName('ContractNo').AsInteger+1;
   quWork.Close;
   // Добавить контракт
   quWork.SQL.Clear;
   quWork.SQL.Add(' insert into Contracts '+
        ' (ContractNo,PostNo,NomContract,DateContract,DateEndContract, NameContract, TipContract, AddressNo, SotrudNo) '+
        ' select :NewContractNo,PostNo,:NomContract,:DateContract,:DateEndContract,NameContract, TipContract, AddressNo, SotrudNo '+
        ' from Contracts '+
        ' where ContractNo=:ContractNo ');
   quWork.Prepare;
   quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
   quWork.ParamByName('NewContractNo').AsInteger:=NewContractNo;
   quWork.ParamByName('NomContract').AsString:=ContractNom ; //fmCopyContract.Edit1.Text;
   quWork.ParamByName('DateContract').AsDate:=DateContract;//fmCopyContract.DateTimePicker1.Date;
   quWork.ParamByName('DateEndContract').AsDate:=IncMonth(DateContract,1);//IncMonth(fmCopyContract.DateTimePicker1.Date,1);
   quWork.ExecSQL;

   // Добавить контракт аппендикс
   quWork.SQL.Clear;
   quWork.SQL.Add(' insert into ContractAppendix '+
        ' (ContractNo,AppendixNo,DateAppendix,TipOplat) '+
        ' select :NewContractNo,AppendixNo,:DateAppendix,TipOplat '+
        ' from ContractAppendix '+
        ' where ContractNo=:ContractNo');
   quWork.Prepare;
   quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
   quWork.ParamByName('NewContractNo').AsInteger:=NewContractNo;
   quWork.ParamByName('DateAppendix').AsDate:=DateContract;//fmCopyContract.DateTimePicker1.Date;
   quWork.ExecSQL;
   quWork.SQL.Clear;

    // Добавить контракт аппендикс c производителями
   quWork.SQL.Add('insert into ContractAppendixCompany '+
        ' (ContractNo,AppendixNo,CompanyNo,MinCount,MinSumma,PriceCount, PercentCount) '+
        ' select :NewContractNo,AppendixNo,CompanyNo,MinCount,MinSumma,PriceCount, PercentCount '+
        ' from ContractAppendixCompany '+
        ' where ContractNo=:ContractNo ');
   quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
   quWork.ParamByName('NewContractNo').AsInteger:=NewContractNo;
   quWork.Prepare;
   quWork.ExecSQL;
   quWork.SQL.Clear;

    // Добавить контракт аппендикс c производителями  по оплатам
   quWork.SQL.Add('insert into ContractAppendixCompanyByOplat '+
        ' (ContractNo,AppendixNo,CompanyNo,SummaOplat,PercentOplat,SummaPlan, SummaConst) '+
        ' select :NewContractNo,AppendixNo,CompanyNo,SummaOplat,PercentOplat,SummaPlan, SummaConst '+
        ' from ContractAppendixCompanyByOplat '+
        ' where ContractNo=:ContractNo ');
   quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
   quWork.ParamByName('NewContractNo').AsInteger:=NewContractNo;
   quWork.Prepare;
   quWork.ExecSQL;

   Result := NewContractNo;
  end;
end;
end.
