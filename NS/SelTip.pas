unit SelTip;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfmSelectTip = class(TForm)
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    GroupBox1: TGroupBox;
    cb3: TCheckBox;
    cb4: TCheckBox;
    cbNal: TCheckBox;
    cbNalBn: TCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectTip: TfmSelectTip;
  function SelectTip(Enable3:boolean):string;
implementation

{$R *.DFM}
function SelectTip(Enable3:boolean):string;
begin
 fmSelectTip:=TfmSelectTip.Create(Application);
 try
 if not Enable3 then
  begin
   fmSelectTip.cb3.Checked:=False;
   fmSelectTip.cb3.Visible:=False;
   fmSelectTip.cb3.Enabled:=False;
  end;
 if fmSelectTip.ShowModal <> mrOK then exit;
 Result:='';
 if fmSelectTip.cbNal.Checked then
  Result:=Result+'1,';
 if fmSelectTip.cbNalBn.Checked then
  Result:=Result+'2,';
 if fmSelectTip.cb3.Checked then
  Result:=Result+'3,';
 if fmSelectTip.cb4.Checked then
  Result:=Result+'4,';
 if Length(Result)>0 then
  begin
   Result:='('+Copy(Result,1,Length(Result)-1)+')';
  end;
 finally
 fmSelectTip.Free;
 end;
end;

end.
