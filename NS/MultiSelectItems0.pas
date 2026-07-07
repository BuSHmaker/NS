unit MultiSelectItems0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, CheckLst, Buttons;

type
  TMultiSelectItem = class
                      Name : string;
                      Selected : Boolean;
                      constructor Create(_Name:string);
                     end;
  TfmMultiSelectItems = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Panel3: TPanel;
    CheckListBox: TCheckListBox;
    procedure CheckListBoxKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmMultiSelectItems: TfmMultiSelectItems;
  ListItems : TList;
function MultiSelectItems(Title:string):Boolean;

implementation

{$R *.DFM}

{ TMultiSelectItem }

function MultiSelectItems(Title:string):Boolean;
var i :integer;
    MultiSelectItem: TMultiSelectItem;
begin
 fmMultiSelectItems:= TfmMultiSelectItems.Create(Application);
 try
   with fmMultiSelectItems do
    begin
       Caption := Title;
       for i:= 0 to ListItems.Count-1 do
         begin
           MultiSelectItem := ListItems[i];
           CheckListBox.Items.Add(MultiSelectItem.Name);
           CheckListBox.Checked[i] := MultiSelectItem.Selected;
         end;
       if fmMultiSelectItems.ShowModal = mrOk then
         begin
           for i:= 0 to ListItems.Count-1 do
               begin
                 MultiSelectItem := ListItems[i];
                 MultiSelectItem.Selected := CheckListBox.Checked[i];
                 ListItems[i] := MultiSelectItem;
               end;
           Result := True;
         end
         else Result := False;
    end;
 finally
   fmMultiSelectItems.Free;
 end;

end;

constructor TMultiSelectItem.Create(_Name: string);
begin
 Name := _Name;
 Selected := True;
end;

procedure TfmMultiSelectItems.CheckListBoxKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
Var i: integer;
begin
 case Key of
  VK_ADD:begin
         for i:= 0 to ListItems.Count-1 do
             CheckListBox.Checked[i]:= true;

         end;
  VK_SUBTRACT:begin
                for i:= 0 to ListItems.Count-1 do
                    CheckListBox.Checked[i]:= false;
              end;
 end;
end;
end.
