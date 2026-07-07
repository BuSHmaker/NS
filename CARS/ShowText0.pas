unit ShowText0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls, Buttons;

type
  TfmShowText = class(TForm)
    Panel1: TPanel;
    RichEdit1: TRichEdit;
    bbOk: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmShowText: TfmShowText;
  procedure ShowText(StringList:TstringList; Caption:string);

implementation

{$R *.dfm}
procedure ShowText(StringList:TstringList; Caption:string);
begin
  fmShowText:=TfmShowText.Create(Application);
  fmShowText.RichEdit1.Text:= StringList.Text;
  fmShowText.Caption:=caption;
  fmShowText.ShowModal;
end;

end.
