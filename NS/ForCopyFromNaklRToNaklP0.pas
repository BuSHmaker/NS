unit ForCopyFromNaklRToNaklP0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ToolEdit, CurrEdit;

type
  TfmForCopyFromNaklRToNaklP = class(TForm)
    edNameDataBase: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    cedNaklNo: TCurrencyEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmForCopyFromNaklRToNaklP: TfmForCopyFromNaklRToNaklP;

 procedure ForCopyFromNaklRToNaklP(var NameDataBase:string;var NaklNo : integer);
 implementation

{$R *.DFM}

procedure ForCopyFromNaklRToNaklP(var NameDataBase:string;var NaklNo : integer);
begin
 NaklNo := -1;
 fmForCopyFromNaklRToNaklP := TfmForCopyFromNaklRToNaklP.Create(Application);
 try
 if fmForCopyFromNaklRToNaklP.ShowModal = mrOk then
   begin
     NameDataBase := fmForCopyFromNaklRToNaklP.edNameDataBase.Text;
     NaklNo := fmForCopyFromNaklRToNaklP.cedNaklNo.AsInteger;
   end;
 finally
   fmForCopyFromNaklRToNaklP.Free;
 end;
end;
end.
