unit EditBank0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, Db, ToolEdit, DBTables;

type
  TfmEditBank = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deBankNo: TDBEdit;
    deNameBank: TDBEdit;
    deMFO: TDBEdit;
    deAddressBank: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    OpenDialog1: TOpenDialog;
    deImportDLL: TDBEdit;
    deImportParam0: TDBEdit;
    Label6: TLabel;
    Label7: TLabel;
    Button1: TButton;
    Button2: TButton;
    cbRS: TComboEdit;
    quBanksRS: TQuery;
    quBanksRSBankNo: TSmallintField;
    quBanksRSRS: TStringField;
    quBanksRSRSName: TStringField;
    dsBanksRS: TDataSource;
    UpdateBanksRS: TUpdateSQL;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure quBanksRSNewRecord(DataSet: TDataSet);
    procedure cbRSButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditBank: TfmEditBank;
  procedure EditBank;
implementation

uses Banks0, EditBanksRS0;

{$R *.DFM}

procedure EditBank;
begin
 fmEditBank:=TfmEditBank.Create(Application);
 try
 with fmEditBank do
  begin
   quBanksRS.ParamByName('BankNo').AsInteger:=fmBanks.quBanksBankNo.AsInteger;
   quBanksRS.Open;
   cbRS.Text:=quBanksRSRS.AsString;
   if fmEditBank.ShowModal=mrOk then
    begin
     if fmBanks.quBanks.State in [dsInsert,dsEdit] then
      fmBanks.quBanks.Post;
    end
   else
    begin
     if fmBanks.quBanks.State in [dsInsert,dsEdit] then
      fmBanks.quBanks.Cancel;
    end;
  end;
 finally
 fmEditBank.quBanksRS.Close;
 fmEditBank.Free;
 end;
end;

procedure TfmEditBank.Button1Click(Sender: TObject);
begin
 OpenDialog1.InitialDir:=fmBanks.quBanksImportDLL.AsString;
 OpenDialog1.Filter:='Библиотеки (*.dll)|*.dll';
 if OpenDialog1.Execute then
  begin
   fmBanks.quBanks.Edit;
   fmBanks.quBanksImportDLL.AsString:=OpenDialog1.FileName;
  end;
end;

procedure TfmEditBank.Button2Click(Sender: TObject);
begin
 OpenDialog1.InitialDir:=fmBanks.quBanksImportParam0.AsString;
 OpenDialog1.Filter:='';
 if OpenDialog1.Execute then
  begin
   fmBanks.quBanks.Edit;
   fmBanks.quBanksImportParam0.AsString:=OpenDialog1.FileName;
  end;
end;

procedure TfmEditBank.quBanksRSNewRecord(DataSet: TDataSet);
begin
 quBanksRSBankNo.AsInteger:=fmBanks.quBanksBankNo.AsInteger;
end;

procedure TfmEditBank.cbRSButtonClick(Sender: TObject);
begin
 EditBanksRS; 
end;

end.
