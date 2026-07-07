unit EditContract1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, Db, DBTables;

type
  TfmEditContract_ = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deDateContract: TDBEdit;
    deNameContract: TDBEdit;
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
    Label1: TLabel;
    lcAddressLC: TDBLookupComboBox;
    Button2: TButton;
    lcSotrudLC: TDBLookupComboBox;
    Label8: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure ReadTip;
    procedure FormShow(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure lcNameTipContractLCCloseUp(Sender: TObject);
    procedure lcAddressLCCloseUp(Sender: TObject);
  private
    { Private declarations }
     EnableEditContractMerch:boolean;
  public
    TipContract : integer;
    { Public declarations }
    procedure RefreshLookUp(PostNo, AddressNo : integer;AddressRefresh : Boolean);

  end;

var
  fmEditContract_: TfmEditContract_;
  procedure EditContract_;
implementation

uses data, post, EditContractAppendix0,EditContractAppendix1, EditPost;

{$R *.DFM}
procedure EditContract_;
begin
 fmEditContract_:=TfmEditContract_.Create(Application);
 try
 // dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 // dmDataModule.quGetUsers.Open;
  fmEditContract_.EnableEditContractMerch:= dmDataModule.quGetUsersEnableEditContractMerch.AsBoolean;
 // dmDataModule.quGetUsers.Close;

 if (not dmDataModule.quGetUsersEnableEditPost.AsBoolean) then fmEditContract_.bbOk.Enabled := false;

  dmDataModule.quTipContracts.Close;
  if (not fmEditContract_.EnableEditContractMerch) then
   dmDataModule.quTipContracts.MacroByName('_where').AsString :=' TipContract <> 3';
  dmDataModule.quTipContracts.Open;
  fmEditContract_.RefreshLookUp(fmPost.quPostPostNo.AsInteger,fmEditPost.quContractsAddressNo.AsInteger,True);
  fmEditPost.quContractsPostNo.AsInteger := fmPost.quPostPostNo.AsInteger;
  fmEditPost.quContractsName.AsString := fmPost.quPostName.AsString;
  fmEditContract_.Caption := fmEditContract_.Caption+' ('+fmPost.quPostName.AsString+')';
 // fmEditContract_.ReadTip;
 if fmEditContract_.ShowModal=mrOk then
  begin
   if fmEditPost.quContracts.State in [dsInsert,dsEdit] then
    fmEditPost.quContracts.Post;
  end
 else
  begin
   if fmEditPost.quContracts.State in [dsInsert,dsEdit] then
    fmEditPost.quContracts.Cancel;
  end
 finally
 fmEditContract_.Free;
 end;
 dmDataModule.quTipContracts.Close;
 dmDataModule.quAddressPost.Close;
end;

procedure TfmEditContract_.Button1Click(Sender: TObject);
var Contract:TRContract;
begin
 if fmEditPost.quContracts.State=dsInsert then
  fmEditPost.quContracts.Post;
  Contract.ContractNo :=fmEditPost.quContractsContractNo.AsInteger;
  Contract.DateContract := fmEditPost.quContractsDateContract.AsString;
  Contract.NomContract := fmEditPost.quContractsNomContract.AsString;
  Contract.Address := fmEditPost.quContractsAddress.AsString;
  Contract.TipContract := fmEditPost.quContractsTipContract.AsInteger;
  Case fmEditContract_.TipContract of
    1,2: EditContractAppendix(Contract);
    3: EditContractAppendixCompany(Contract);
  end;
end;

procedure TfmEditContract_.ReadTip;
begin
   fmEditContract_.TipContract := fmEditPost.quContractsTipContract.AsInteger;
  Case fmEditContract_.TipContract of
     1:
       begin
        Button1.Caption := 'Спецификации';
        Button1.Width := 100;
        Button1.Visible := True;
        lcAddressLC.Enabled := False;
        lcSotrudLC.Enabled := False;
        fmEditPost.quContractsAddressNo.AsInteger := GetMINAddressNo(fmEditPost.quContractsPostNo.AsInteger);
       end;
     2:
       begin
        Button1.Visible := True;
        Button1.Caption := 'Спецификации';
        Button1.Width := 100;
        lcAddressLC.Enabled := False;
        lcSotrudLC.Enabled := False;
        fmEditPost.quContractsAddressNo.AsInteger := GetMINAddressNo(fmEditPost.quContractsPostNo.AsInteger);
       end;
     3:
       begin
        Button1.Caption := 'Услуги мерчендайзинга';
        Button1.Width := 170;
        Button1.Visible := True;
        lcAddressLC.Enabled := True;
        lcSotrudLC.Enabled := True;
        lcAddressLC.SetFocus;
        RefreshLookUp(fmEditPost.quContractsPostNo.AsInteger, fmEditPost.quContractsAddressNo.AsInteger, True);
       end;
  end;

end;

procedure TfmEditContract_.FormShow(Sender: TObject);
begin
  ReadTip;
end;

procedure TfmEditContract_.Button2Click(Sender: TObject);
begin
 dmDataModule.ContractToWord(fmEditPost.quContracts);
end;
procedure TfmEditContract_.RefreshLookUp(PostNo, AddressNo : integer;AddressRefresh : Boolean);
begin
    if AddressRefresh then
      begin
        dmDataModule.quAddressPost.Close;
        dmDataModule.quAddressPost.ParamByName('PostNo').AsInteger := PostNo;//    dmDataModule.quContractsPostNo.AsInteger;
        dmDataModule.quAddressPost.Open;
        fmEditPost.quContractsAddressNo.AsInteger := dmDataModule.quAddressPostAddressNo.AsInteger;
      end;
    dmDataModule.quSotrud_.Close;
    dmDataModule.quSotrud_.ParamByName('PostNo').AsInteger := PostNo;// dmDataModule.quContractsPostNo.AsInteger;
    dmDataModule.quSotrud_.ParamByName('AddressNo').AsInteger := AddressNo;//dmDataModule.quContractsAddressNo.AsInteger;
    dmDataModule.quSotrud_.Open;
    fmEditPost.quContractsSotrudNo.AsInteger := dmDataModule.quSotrud_SotrudNo.AsInteger;
end;


procedure TfmEditContract_.lcNameTipContractLCCloseUp(Sender: TObject);
begin
  ReadTip;
end;

procedure TfmEditContract_.lcAddressLCCloseUp(Sender: TObject);
begin
  RefreshLookUp(fmEditPost.quContractsPostNo.AsInteger, fmEditPost.quContractsAddressNo.AsInteger, False);
end;

end.
