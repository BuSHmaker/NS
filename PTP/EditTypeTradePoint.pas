unit EditTypeTradePoint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls;

type
  TfmEditTypeTradePoint = class(TForm)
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
  fmEditTypeTradePoint: TfmEditTypeTradePoint;
   procedure EnterEditTypeTradePoint;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditTypeTradePoint;
begin
 fmEditTypeTradePoint:= TfmEditTypeTradePoint.Create(Application);
 try
   PostWithMessage(DataProject.quTypeTradePoint,fmEditTypeTradePoint.ShowModal=mrOk);
 finally
   fmEditTypeTradePoint.Free;
 end;
end;
end.
