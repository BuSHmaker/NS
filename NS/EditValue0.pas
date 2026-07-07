unit EditValue0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  TfmEditValue = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    eValue: TEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditValue: TfmEditValue;
  function EditValue:string;

implementation

{$R *.dfm}

function EditValue:string;
begin
 fmEditValue:= TfmEditValue.Create(Application);
 try
  if fmEditValue.ShowModal = mrOk then
   begin
    EditValue:=fmEditValue.eValue.Text;
   end
  else EditValue := '';
 finally
    fmEditValue.Free;
 end;

end;
end.
