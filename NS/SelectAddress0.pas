unit SelectAddress0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, DB, Menus, ActnList, ToolWin, Grids, DBGridEh,
  DBTables;

type
  TfmSelectAddress = class(TForm)
    quAddressPost: TQuery;
    quAddressPostPostNo: TSmallintField;
    quAddressPostAddressNo: TSmallintField;
    quAddressPostAddress: TStringField;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    acSelect: TAction;
    acCancel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    dsAddressPost: TDataSource;
    quPost: TQuery;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    quPostname: TStringField;
    procedure acSelectExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectAddress: TfmSelectAddress;
function SelectAddress(PostNo : integer) : integer;
implementation

uses data;

{$R *.dfm}
function SelectAddress(PostNo : integer) : integer;
begin
  Result :=-1;
  fmSelectAddress := TfmSelectAddress.Create(Application);
  try
   with fmSelectAddress do
   begin
      quPost.Close;
      quPost.ParamByName('PostNo').AsInteger := PostNo;
      quPost.Open;
      Caption := quPostname.AsString;
      quAddressPost.Close;
      quAddressPost.ParamByName('PostNo').AsInteger := PostNo;
      quAddressPost.Open;
      if ShowModal = mrOk then Result :=quAddressPostAddressNo.AsInteger;
   end;
  finally
    fmSelectAddress.quPost.Close;
    fmSelectAddress.quAddressPost.Close;
    fmSelectAddress.Free;
  end;


end;


procedure TfmSelectAddress.acSelectExecute(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfmSelectAddress.acCancelExecute(Sender: TObject);
begin
 ModalResult := mrCancel;
end;

end.
