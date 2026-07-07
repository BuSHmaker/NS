unit ContainerListForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons;

type
  TfmContainerList = class(TForm)
    pnList: TPanel;
    Panel2: TPanel;
    ListBoxContainer: TListBox;
    bbtnShow: TBitBtn;
    btnCancel: TButton;
    procedure bbtnShowClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmContainerList: TfmContainerList;

  function ShowContainerListForm(List: TStringList; var CntCaption: String): Boolean;

implementation

{$R *.DFM}

function ShowContainerListForm(List: TStringList; var CntCaption: String): Boolean;
begin
  Result:= False;
  with TfmContainerList.Create(Application) do
    try
      ListBoxContainer.Items.Assign(List);
      if ShowModal = mrOK then
      begin
        CntCaption:= ListBoxContainer.Items.Strings[ListBoxContainer.ItemIndex];
        Result:= True;
      end;
    finally
      Free;
    end;
end;

procedure TfmContainerList.bbtnShowClick(Sender: TObject);
begin
  if ListBoxContainer.ItemIndex >= 0 then
    ModalResult:= mrOK;
end;

procedure TfmContainerList.FormShow(Sender: TObject);
begin
  ListBoxContainer.SetFocus;
  ListBoxContainer.ItemIndex:= 0;
  bbtnShow.Enabled:= ListBoxContainer.Items.Count > 0;
end;

end.
