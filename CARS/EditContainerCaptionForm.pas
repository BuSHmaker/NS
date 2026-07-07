unit EditContainerCaptionForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls;

type
  TfmEditContainerCaption = class(TForm)
    Label1: TLabel;
    edNewName: TEdit;
    pnBottom: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    Label2: TLabel;
    edOldName: TEdit;
    procedure btnOKClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditContainerCaption: TfmEditContainerCaption;

  function ShowEditContainerCaptionForm(ID, Left, Top: Integer; const OldName: String; var NewName: String): Boolean;

implementation

{$R *.DFM}

uses Data0, ObjTable;

var
  NewID, NewLeft, NewTop: Integer;

function ShowEditContainerCaptionForm(ID, Left, Top: Integer; const OldName: String; var NewName: String): Boolean;
begin
  NewID:= ID;
  NewLeft:= Left;
  NewTop:= Top;
  Result:= False;
  with TfmEditContainerCaption.Create(Application) do
    try
      edOldName.Text:= OldName;
      if ShowModal = mrOK then
      begin
        NewName:= edNewName.Text;
        Result:= True;
      end;
    finally
      Free;
    end;
end;

procedure TfmEditContainerCaption.FormKeyPress(Sender: TObject; var Key: Char);
begin
 if Key = #13 then
  begin
    Key:= #0;
    Perform(CM_DialogKey, VK_Tab, 0);
  end;
end;

procedure TfmEditContainerCaption.btnOKClick(Sender: TObject);
var
  OpenDate: TDateTime;

begin
  OpenDate:= Now;
  if dmDataModule.tblContainer_Update(NewID, NewLeft, NewTop, edNewName.Text, OpenDate, sOpenCnt) then
    ModalResult:= mrOK;
end;

end.
