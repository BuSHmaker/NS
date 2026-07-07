unit EditGroupDistribution;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls;

type
  TfmEditGroupDistribution = class(TForm)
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
  fmEditGroupDistribution: TfmEditGroupDistribution;
   procedure EnterEditGroupDistribution;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditGroupDistribution;
begin
  fmEditGroupDistribution:= TfmEditGroupDistribution.Create(Application);
 try
  PostWithMessage(DataProject.quGroupDistribution,fmEditGroupDistribution.ShowModal=mrOk);
 finally
  fmEditGroupDistribution.Free;
 end;
end;
end.
