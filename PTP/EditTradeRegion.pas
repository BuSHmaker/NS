unit EditTradeRegion;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls;

type
  TfmEditTradeRegion = class(TForm)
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
  fmEditTradeRegion: TfmEditTradeRegion;
   procedure EnterEditTradeRegion;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditTradeRegion;
begin
   fmEditTradeRegion:= TfmEditTradeRegion.Create(Application);
 try
   PostWithMessage(DataProject.quTradeRegion,fmEditTradeRegion.ShowModal=mrOk);
 finally
   fmEditTradeRegion.Free;
 end;
end;
end.
