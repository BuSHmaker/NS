unit SelectDate0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, Mask, ToolEdit;

type
  TfmSelectDate = class(TForm)
    RadioGroup1: TRadioGroup;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    deDate: TDateEdit;
    procedure RadioGroup1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectDate: TfmSelectDate;

function SelectDate:TDate;

implementation

uses data;

{$R *.DFM}
function SelectDate:TDate;
begin
 Result:=0;
 fmSelectDate:= TfmSelectDate.Create(Application);
 try
 fmSelectDate.deDate.Date:=Date()+1;
 fmSelectDate.RadioGroup1.ItemIndex:=1;
 fmSelectDate.RadioGroup1Click(nil);
 if fmSelectDate.ShowModal=mrOK then
  begin
   case fmSelectDate.RadioGroup1.ItemIndex of
    0..3:Result := Date()+ fmSelectDate.RadioGroup1.ItemIndex;
    4:Result :=fmSelectDate.deDate.Date;
   end;
  end;
 finally
   fmSelectDate.Free;
 end;
end;

procedure TfmSelectDate.RadioGroup1Click(Sender: TObject);
begin
 deDate.Enabled:=RadioGroup1.ItemIndex=4;
end;

procedure TfmSelectDate.BitBtn1Click(Sender: TObject);
begin
 if fmSelectDate.RadioGroup1.ItemIndex=4 then
  begin
   if (deDate.Date<GetDateFromSQL) or (deDate.Date>GetDateFromSQL+21) then
    begin
     ShowMessage('Неверная дата!');
     exit;
    end;
  end;
 fmSelectDate.Close;
 fmSelectDate.ModalResult:=mrOk;
end;

end.
