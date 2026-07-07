unit EditJobTitle;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls;

type
  TfmEditJobTitle = class(TForm)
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
  fmEditJobTitle: TfmEditJobTitle;
   procedure EnterEditJobTitle;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditJobTitle;
begin
 fmEditJobTitle:= TfmEditJobTitle.Create(Application);
 try
   PostWithMessage(DataProject.quJobTitle,fmEditJobTitle.ShowModal=mrOk);
 finally
   fmEditJobTitle.Free;
 end;
end;
end.
