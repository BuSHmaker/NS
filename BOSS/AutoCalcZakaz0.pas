unit AutoCalcZakaz0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, RXSpin;

type
  TAutoZakaz = record
                Period       : integer;
                TruncationNo : integer;
                RuleNo       : integer;
               end;
  TfmAutoCalcZakaz = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    rgPeriod: TRadioGroup;
    sePeriod: TRxSpinEdit;
    rgTruncation: TRadioGroup;
    rgRule: TRadioGroup;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmAutoCalcZakaz: TfmAutoCalcZakaz;
function SelectOptionAutoZakaz(FilialName : string):TAutoZakaz;
implementation

{$R *.dfm}
function SelectOptionAutoZakaz(FilialName : string):TAutoZakaz;
begin
  fmAutoCalcZakaz := TfmAutoCalcZakaz.Create(Application);
  try
 //   fmAutoCalcZakaz.Caption := fmAutoCalcZakaz.Caption + ' для филиала ' +FilialName;
    Result.Period := -1;
    if fmAutoCalcZakaz.ShowModal = mrOk then
      with fmAutoCalcZakaz do
      begin
        if rgPeriod.ItemIndex = 0 then Result.Period := 0
                                  else Result.Period := sePeriod.AsInteger;

         Result.TruncationNo := rgTruncation.ItemIndex;
         Result.RuleNo := rgRule.ItemIndex;
      end;
  finally
   fmAutoCalcZakaz.Free;
  end;
end;
end.
