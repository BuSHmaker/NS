unit CreateContainerForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, OrderHodkaForm;

type
  TfmCreateContainer = class(TForm)
    Label1: TLabel;
    edName: TEdit;
    pnBottom: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    procedure btnOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmCreateContainer: TfmCreateContainer;

  function ShowCreateContainerForm(Left, Top: Integer; SetOrderHodka: TSetOrderHodka; var CntName, ObjName: String; var ObjID, ID: Integer): Boolean;

implementation

{$R *.DFM}

uses Data0, ObjTable;

var
  NewLeft, NewTop, NewID, NewObjID: Integer;
  NewObjName: String;
  NewSetOrderHodka: TSetOrderHodka;

function ShowCreateContainerForm(Left, Top: Integer; SetOrderHodka: TSetOrderHodka; var CntName, ObjName: String; var ObjID, ID: Integer): Boolean;
begin
  NewLeft:= Left;
  NewTop:= Top;
  Result:= False;
  NewSetOrderHodka:= SetOrderHodka;
  with TfmCreateContainer.Create(Application) do
    try
      if ShowModal = mrOK then
      begin
        CntName:= edName.Text;
        ObjID:= NewObjID;
        ObjName:= NewObjName;
        ID:= NewID;
        Result:= True;
      end;
    finally
      Free;
    end;
end;

procedure TfmCreateContainer.btnOKClick(Sender: TObject);
begin
  if dmDataModule.tblContainer_Insert(NewLeft, NewTop, edName.Text, NewSetOrderHodka.DateBegin, sOpenCnt, NewObjID, NewObjName, NewID) then
    ModalResult:= mrOK;
end;

end.
