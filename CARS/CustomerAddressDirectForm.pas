unit CustomerAddressDirectForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables, SysTools;

type
  TfmCustomerAddressDirect = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    edFindStr: TEdit;
    RxDBGrid1: TRxDBGrid;
    qryCustAddress: TQuery;
    dsCustAddress: TDataSource;
    qryCustAddressPostNo: TSmallintField;
    qryCustAddressAddress: TStringField;
    qryCustAddressAddressNo: TSmallintField;
    pnCustomerName: TPanel;
    edCustomerName: TEdit;
    procedure edFindStrChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure FindAddress(const Address: String);
  end;

var
  fmCustomerAddressDirect: TfmCustomerAddressDirect;

  function ShowCustomerAddressDirectForm(PostNo: Integer; PointNo: Integer;const CustName: String; var Address: String; EditType: TEditType): Boolean;

implementation

{$R *.DFM}

uses Data0;

var
  TmpAddress: String;

function ShowCustomerAddressDirectForm(PostNo: Integer; PointNo: Integer;const CustName: String; var Address: String; EditType: TEditType): Boolean;
begin
  Result:= False;
  TmpAddress:= '';
  with TfmCustomerAddressDirect.Create(Application) do
    try
      edCustomerName.Text:= CustName;
      qryCustAddress.ParamByName('PointNo').AsInteger:= PointNo;
      qryCustAddress.ParamByName('PostNo').AsInteger:= PostNo;
      qryCustAddress.Open;
      if EditType = etEdit then
      begin
        qryCustAddress.Locate('Address', Address, [loCaseInsensitive, loPartialKey]);
        TmpAddress:= Address;
        edFindStr.Text:= Address;
      end;
      if ShowModal = mrOK then
      begin
        Address:=   qryCustAddressAddress.AsString;
        Result:=    True;
      end;
    finally
      qryCustAddress.Close;
      Free;
    end;
end;

{ TfmCustomerAddressDirect }

procedure TfmCustomerAddressDirect.FindAddress(const Address: String);
begin
  edFindStr.Text:= Address;
  qryCustAddress.Locate('Address', Address, [loCaseInsensitive, loPartialKey]);
end;

procedure TfmCustomerAddressDirect.edFindStrChange(Sender: TObject);
begin
  if ActiveControl = edFindStr then
    if edFindStr.Text <> '' then
    begin
      qryCustAddress.Locate('Address', edFindStr.Text, [loCaseInsensitive, loPartialKey]);
    end;
end;

procedure TfmCustomerAddressDirect.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then
    ModalResult:= mrOK;
  if Key = #27 then
    ModalResult:= mrCancel;
end;

procedure TfmCustomerAddressDirect.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key in Data0.SearchSet then
  begin
    TmpAddress:= TmpAddress + Key;
    FindAddress(TmpAddress);
    Key:= #0;
  end
    else
      if Key = Chr(VK_BACK) then
      begin
        if Length(TmpAddress) > 0 then
        begin
          TmpAddress:= Copy(TmpAddress, 1, Length(TmpAddress)-1);
          edFindStr.Text:= TmpAddress;
        end;
        Key:= #0;
      end;
end;

end.
