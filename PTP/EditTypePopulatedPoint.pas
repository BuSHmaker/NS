unit EditTypePopulatedPoint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls;

type
  TfmEditTypePopulatedPoint = class(TForm)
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
  fmEditTypePopulatedPoint: TfmEditTypePopulatedPoint;
   procedure EnterEditTypePopulatedPoint;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditTypePopulatedPoint;
begin
 fmEditTypePopulatedPoint:= TfmEditTypePopulatedPoint.Create(Application);
 try
   PostWithMessage(DataProject.quTypePopulatedPoint,fmEditTypePopulatedPoint.ShowModal=mrOk);
 finally
   fmEditTypePopulatedPoint.Free;
 end;
end;
end.
