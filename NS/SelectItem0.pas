unit SelectItem0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectItem = class(TForm)
    RadioGroup1: TRadioGroup;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectItem: TfmSelectItem;
  function SelectItem(Title:string;Value:array of string):integer;
implementation

uses IUtils;

{$R *.DFM}
function SelectItem(Title:string;Value:array of string):integer;
var
 i:integer;
begin
 Result:=-1;
 fmSelectItem:=TfmSelectItem.Create(Application);
 try
 fmSelectItem.Caption:=Title;
 //if (Length(MaxLenItemInArray(Value))*7 + 20) > fmSelectItem.RadioGroup1.Width then
// fmSelectItem.RadioGroup1.Width := Length(MaxLenItemInArray(Value))*7 + 20;
 if (fmSelectItem.Canvas.TextWidth(MaxLenItemInArray(Value)) + 30) > fmSelectItem.RadioGroup1.Width then
   fmSelectItem.RadioGroup1.Width := fmSelectItem.Canvas.TextWidth(MaxLenItemInArray(Value)) + 30;
 fmSelectItem.RadioGroup1.Height:=(High(Value)+1)*25;
 fmSelectItem.bbOk.Top:=fmSelectItem.RadioGroup1.Top+
                        fmSelectItem.RadioGroup1.Height+6;
 fmSelectItem.bbCancel.Top:=fmSelectItem.bbOk.Top;
 fmSelectItem.ClientHeight:=fmSelectItem.RadioGroup1.Height+1+38;
 fmSelectItem.ClientWidth:=fmSelectItem.RadioGroup1.Width+20;
 for i:=Low(Value) to High(Value) do
  fmSelectItem.RadioGroup1.Items.Add(Value[i]);
 fmSelectItem.RadioGroup1.ItemIndex:=0;
 fmSelectItem.bbOk.Left := Round(fmSelectItem.ClientWidth/2) -90;
 fmSelectItem.bbCancel.Left := Round(fmSelectItem.ClientWidth/2) + 7;

 if fmSelectItem.ShowModal=mrOk then
  Result:=fmSelectItem.RadioGroup1.ItemIndex;
 finally
 fmSelectItem.Free;
 end;
end;
end.
