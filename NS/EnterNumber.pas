unit EnterNumber;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ToolEdit, CurrEdit;

type
  TfmEnterNumber = class(TForm)
    RxCalcEdit1: TRxCalcEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEnterNumber: TfmEnterNumber;
 function EnterNumberValue(Caption : string; DefValue : double):double;


implementation


{$R *.dfm}
 function EnterNumberValue(Caption : string; DefValue : double):double;
 begin
    fmEnterNumber:= TfmEnterNumber.Create(Application);
    fmEnterNumber.Caption := Caption;
    fmEnterNumber.RxCalcEdit1.Value := DefValue;
 try
    if  fmEnterNumber.ShowModal = mrOk then Result := fmEnterNumber.RxCalcEdit1.Value else Result := -1;
 finally
  fmEnterNumber.Free;
 end;
end;
end.
