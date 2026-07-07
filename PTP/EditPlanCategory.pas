unit EditPlanCategory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls;

type
  TfmEditPlanCategory = class(TForm)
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
  fmEditPlanCategory: TfmEditPlanCategory;
   procedure EnterEditPlanCategory;

implementation
 uses  data_tp, iutils;
{$R *.dfm}
procedure EnterEditPlanCategory;
begin
 fmEditPlanCategory:= TfmEditPlanCategory.Create(Application);
 try
   PostWithMessage(DataProject.quPlanCategory,fmEditPlanCategory.ShowModal=mrOk);
 finally
   fmEditPlanCategory.Free;
 end;
end;
end.
