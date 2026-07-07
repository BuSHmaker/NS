unit CustomerDirectForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables, SysTools;

type
  TfmCustomerDirect = class(TForm)
    pnButtom: TPanel;
    pnClient: TPanel;
    edFindStr: TEdit;
    RxDBGridCust: TRxDBGrid;
    qryCust: TQuery;
    dsCust: TDataSource;
    qryCustPostNo: TSmallintField;
    qryCustName: TStringField;
    qryCustNameLong: TStringField;
    procedure edFindStrChange(Sender: TObject);
    procedure RxDBGridCustKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure FindCustomer(const CustName: String);

  end;

var
  fmCustomerDirect: TfmCustomerDirect;

  function ShowCustomerDirectForm(var CustID: Integer; const CustName: String; EditType: TEditType): Boolean;

implementation

{$R *.DFM}

uses Data0;

var
  TmpCustName: String;

function ShowCustomerDirectForm(var CustID: Integer; const CustName: String; EditType: TEditType): Boolean;
begin
  Result:= False;
  TmpCustName:= '';
  with TfmCustomerDirect.Create(Application) do
    try
      qryCust.Open;
      if EditType = etEdit then
      begin
        qryCust.Locate('NAME', CustName, [loCaseInsensitive, loPartialKey]);
        TmpCustName:= CustName;
        edFindStr.Text:= CustName;
      end;
      if ShowModal = mrOK then
      begin
         CustID:=   qryCustPostNo.AsInteger;
         Result:=   True;
      end;
    finally
      qryCust.Close;
      Free;
    end;
end;

procedure TfmCustomerDirect.edFindStrChange(Sender: TObject);
begin
  if ActiveControl = edFindStr then
    if edFindStr.Text <> '' then
    begin
      qryCust.Locate('NAME', edFindStr.Text, [loCaseInsensitive, loPartialKey]);
    end;
end;

procedure TfmCustomerDirect.FindCustomer(const CustName: String);
begin
  edFindStr.Text:= CustName;
  qryCust.Locate('NAME', CustName, [loCaseInsensitive, loPartialKey]);
end;

procedure TfmCustomerDirect.RxDBGridCustKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key in Data0.SearchSet then
  begin
    TmpCustName:= TmpCustName + Key;
    FindCustomer(TmpCustName);
    Key:= #0;
  end
    else
      if Key = Chr(VK_BACK) then
      begin
        if Length(TmpCustName) > 0 then
        begin
          TmpCustName:= Copy(TmpCustName, 1, Length(TmpCustName)-1);
          edFindStr.Text:= TmpCustName;
        end;
        Key:= #0;
      end;
end;

procedure TfmCustomerDirect.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    ModalResult:= mrOK;
  if Key = #27 then
    ModalResult:= mrCancel;
end;

end.
