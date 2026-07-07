unit EditState;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls;

type
  TfmEditState = class(TForm)
    DBEdit1: TDBEdit;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label3: TLabel;
    DBText1: TDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditState: TfmEditState;
   procedure EnterEditState;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditState;
begin
  fmEditState:= TfmEditState.Create(Application);
 try
  PostWithMessage(DataProject.quState,fmEditState.ShowModal=mrOk);
 finally
  fmEditState.Free;
 end;
end;
end.
