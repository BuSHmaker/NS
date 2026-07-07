unit EditContract0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, IniFiles,DBCtrls, Buttons, ExtCtrls, Db, DBTables;

type

  TfmEditContract = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deName: TDBEdit;
    deDateContract: TDBEdit;
    deNameContract: TDBEdit;
    Label1: TLabel;
    deNomContract: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    deDateEndContract: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    Button1: TButton;
    lcNameTipContractLC: TDBLookupComboBox;
    Label7: TLabel;
    Label8: TLabel;
    lcAddressLC: TDBLookupComboBox;
    BitBtn1: TBitBtn;
    lcSotrudLC: TDBLookupComboBox;
    Label9: TLabel;
    procedure deNameEnter(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ReadTip;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure lcAddressLCCloseUp(Sender: TObject);
    procedure lcNameTipContractLCCloseUp(Sender: TObject);
  private
    { Private declarations }
    EnableEditContractMerch: boolean;
    procedure ChangePost;
  public
    TipContract : integer;
    lAccess : Boolean;
    procedure RefreshLookUp(PostNo, AddressNo : integer;AddressRefresh : Boolean);
        { Public declarations }
  end;

var
  fmEditContract: TfmEditContract;
  procedure EditContract;
implementation

uses data, post, EditContractAppendix0,EditContractAppendix1, IUtils, Utils;

{$R *.DFM}
procedure EditContract;
begin
 fmEditContract:=TfmEditContract.Create(Application);
 try
  dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
  dmDataModule.quGetUsers.Open;
  fmEditContract.EnableEditContractMerch:= dmDataModule.quGetUsersEnableEditContractMerch.AsBoolean;
  dmDataModule.quGetUsers.Close;

  dmDataModule.quTipContracts.Close;
  if (not fmEditContract.EnableEditContractMerch) then
   dmDataModule.quTipContracts.MacroByName('_where').AsString :=' TipContract <> 3';
  dmDataModule.quTipContracts.Open;
  if dmDataModule.quContracts.State = dsEdit then
   begin
    fmEditContract.RefreshLookUp(dmDataModule.quContractsPostNo.AsInteger,dmDataModule.quContractsAddressNo.AsInteger,True);
   // lAccess := False;
   end;// else lAccess := True;
   if dmDataModule.quContracts.MacroByName('_where').AsString='Contracts.TipContract = 1' then
      dmDataModule.quContractsTipContract.AsInteger := 1;
   if dmDataModule.quContracts.MacroByName('_where').AsString='Contracts.TipContract = 2' then
      dmDataModule.quContractsTipContract.AsInteger := 2;
   if dmDataModule.quContracts.MacroByName('_where').AsString='Contracts.TipContract = 3' then
      dmDataModule.quContractsTipContract.AsInteger := 3;


  if (not fmEditContract.EnableEditContractMerch and (dmDataModule.quContractsTipContract.AsInteger = 3)) then
   begin
    fmEditContract.Button1.Enabled:= False;
    fmEditContract.Panel1.Enabled:=False;
   end;

 if fmEditContract.ShowModal=mrOk then
  begin
   if dmDataModule.quContracts.State in [dsInsert,dsEdit] then
    dmDataModule.quContracts.Post;
  end
 else
  begin
   if dmDataModule.quContracts.State in [dsInsert,dsEdit] then
    dmDataModule.quContracts.Cancel;
  end
 finally
 fmEditContract.Free;
 end;
 dmDataModule.quAddressPost.Close;
end;
procedure TfmEditContract.deNameEnter(Sender: TObject);
begin
 if dmDataModule.quContractsPostNo.AsInteger=0 then
  ChangePost;
end;

procedure TfmEditContract.ChangePost;
var
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo>0 then
  begin
   RefreshLookUp(RetPost.PostNo,999,True);
   dmDataModule.quContracts.Edit;
   dmDataModule.quContractsPostNo.AsInteger:=RetPost.PostNo;
   dmDataModule.quContractsName.AsString:=RetPost.NamePost;
  end;
end;

procedure TfmEditContract.Button1Click(Sender: TObject);
var Contract:TRContract;
begin
 if dmDataModule.quContracts.State=dsInsert then
  dmDataModule.quContracts.Post;
  Contract.ContractNo := dmDataModule.quContractsContractNo.AsInteger;
  Contract.DateContract := dmDataModule.quContractsDateContract.AsString;
  Contract.NomContract := dmDataModule.quContractsNomContract.AsString;
  Contract.Address := dmDataModule.quContractsAddress.AsString;
  Contract.TipContract := dmDataModule.quContractsTipContract.AsInteger;
  Case fmEditContract.TipContract of
      1,2: EditContractAppendix(Contract);
      3: EditContractAppendixCompany(Contract);
  end;
end;

procedure TfmEditContract.ReadTip;
begin
   fmEditContract.TipContract := dmDataModule.quContractsTipContract.AsInteger;
  Case fmEditContract.TipContract of
     1:
       begin
        Button1.Caption := 'Спецификации';
        Button1.Width := 100;
        Button1.Visible :=TRUE;
        lcAddressLC.Enabled := False;
        lcSotrudLC.Enabled := False;
        dmDataModule.quContractsAddressNo.AsInteger := GetMINAddressNo(dmDataModule.quContractsPostNo.AsInteger);
       end;
     2:
       begin
        Button1.Visible := True;
        Button1.Caption := 'Спецификации';
        Button1.Width := 100;
        lcAddressLC.Enabled := False;
        lcSotrudLC.Enabled := False;
        dmDataModule.quContractsAddressNo.AsInteger := GetMINAddressNo(dmDataModule.quContractsPostNo.AsInteger);;
       end;
     3:
       begin
        Button1.Caption := 'Услуги мерчендайзинга';
        Button1.Width := 170;
        Button1.Visible :=TRUE;
        lcAddressLC.Enabled := True;
        lcSotrudLC.Enabled := True;
        RefreshLookUp(dmDataModule.quContractsPostNo.AsInteger,dmDataModule.quContractsAddressNo.AsInteger,True);
       end;
  end;

end;

procedure TfmEditContract.FormShow(Sender: TObject);
begin
  ReadTip;
end;

procedure TfmEditContract.BitBtn1Click(Sender: TObject);
begin
  dmDataModule.ContractToWord(dmDataModule.quContracts);
end;

procedure TfmEditContract.RefreshLookUp(PostNo, AddressNo : integer;AddressRefresh : Boolean);
begin
    if AddressRefresh then
      begin
        dmDataModule.quAddressPost.Close;
        dmDataModule.quAddressPost.ParamByName('PostNo').AsInteger := PostNo;//    dmDataModule.quContractsPostNo.AsInteger;
        dmDataModule.quAddressPost.Open;
        dmDataModule.quContractsAddressNo.AsInteger := dmDataModule.quAddressPostAddressNo.AsInteger;
      end;
    dmDataModule.quSotrud_.Close;
    dmDataModule.quSotrud_.ParamByName('PostNo').AsInteger := PostNo;// dmDataModule.quContractsPostNo.AsInteger;
    dmDataModule.quSotrud_.ParamByName('AddressNo').AsInteger := AddressNo;//dmDataModule.quContractsAddressNo.AsInteger;
    dmDataModule.quSotrud_.Open;
    dmDataModule.quContractsSotrudNo.AsInteger := dmDataModule.quSotrud_SotrudNo.AsInteger;
end;

procedure TfmEditContract.lcAddressLCCloseUp(Sender: TObject);
begin
   RefreshLookUp(dmDataModule.quContractsPostNo.AsInteger,dmDataModule.quContractsAddressNo.AsInteger, False);
end;

procedure TfmEditContract.lcNameTipContractLCCloseUp(Sender: TObject);
begin
   ReadTip;
end;

end.
