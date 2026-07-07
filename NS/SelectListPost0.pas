unit SelectListPost0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectListPost = class(TForm)
    RadioGroup1: TRadioGroup;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectListPost: TfmSelectListPost;
function SelectTipListPost:integer;
implementation

{$R *.dfm}
function SelectTipListPost:integer;
begin
 fmSelectListPost := TfmSelectListPost.Create(Application);
 try
  if fmSelectListPost.ShowModal = mrOk then Result := fmSelectListPost.RadioGroup1.ItemIndex
                                       else Result := -1;
 finally
  fmSelectListPost.Free;
 end;
end;
end.
