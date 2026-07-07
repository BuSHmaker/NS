unit EditSaleChannel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, DBCtrls;

type
  TfmEditSaleChannel = class(TForm)
    Label3: TLabel;
    DBText1: TDBText;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditSaleChannel: TfmEditSaleChannel;
  procedure EnterEditSaleChannel;


implementation
 uses  data_tp, iutils;

{$R *.dfm}
procedure EnterEditSaleChannel;
begin
 fmEditSaleChannel:= TfmEditSaleChannel.Create(Application);
 try
   PostWithMessage(DataProject.quSaleChannel,fmEditSaleChannel.ShowModal=mrOk);
 finally
   fmEditSaleChannel.Free;
 end;
end;

end.
