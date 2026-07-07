unit selprinter0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons;

type
  TfmSelectPrinter = class(TForm)
    RadioGroup1: TRadioGroup;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectPrinter: TfmSelectPrinter;
procedure SelectPrinter;
implementation

uses Data;

{$R *.DFM}
procedure SelectPrinter;
begin
  fmSelectPrinter:= TfmSelectPrinter.Create(Application);
  try
    if fmSelectPrinter.ShowModal = mrOk then
       begin
         with dmDataModule do
          begin
            quWork.Close;
            quWork.SQL.Clear;
            quWork.SQL.Add('update UsersKassa set PrinterTip = :PrinterTip where UserNo=:UserNo');
            quWork.Prepare;
            quWork.ParamByName('PrinterTip').AsInteger := fmSelectPrinter.RadioGroup1.ItemIndex;
            quWork.ParamByName('UserNo').AsInteger := data.UserNo;
            quWork.ExecSQL;
            data.PrinterTip := fmSelectPrinter.RadioGroup1.ItemIndex;
          end;
       end;
  finally
    fmSelectPrinter.Free;
  end;
end;

procedure TfmSelectPrinter.FormCreate(Sender: TObject);
begin
  RadioGroup1.ItemIndex := data.PrinterTip;
end;

end.
