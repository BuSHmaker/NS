unit FiltrForLoad0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  TfmFilterForLoad = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    Panel2: TPanel;
    edFilter: TEdit;
    Label1: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmFilterForLoad: TfmFilterForLoad;
  function FilterForLoad: string;

implementation

{$R *.dfm}
function FilterForLoad: string;
begin
 fmFilterForLoad:=TfmFilterForLoad.Create(Application);
 Result:='';
 try
 if fmFilterForLoad.ShowModal=mrOk then
   Result:= fmFilterForLoad.edFilter.Text;
 finally
 fmFilterForLoad.Free;
 end;


end;

end.
