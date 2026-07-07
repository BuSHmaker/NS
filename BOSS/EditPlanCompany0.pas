unit EditPlanCompany0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh;

type
  TfmEditPlanCompany = class(TForm)
    DBGridEh3: TDBGridEh;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPlanCompany: TfmEditPlanCompany;
  procedure EditPlanCompany;
implementation

uses PrognozProdazUnot;

{$R *.dfm}
procedure EditPlanCompany;
begin
 fmEditPlanCompany:=TfmEditPlanCompany.Create(Application);
 try
 fmEditPlanCompany.Caption:=frmPrognozProdaz.mdInputPlanDetailCompanyName.AsString;
 frmPrognozProdaz.mdInputPlanDetail.Filtered:=True;
 fmEditPlanCompany.Caption:=frmPrognozProdaz.mdInputPlanCompanyCompanyName.AsString;
 fmEditPlanCompany.DBGridEh3.Columns[3].Title.Caption:=frmPrognozProdaz.DBGridEh1.Columns[3].Title.Caption;
 fmEditPlanCompany.ShowModal;
 finally
 fmEditPlanCompany.Free;
 frmPrognozProdaz.mdInputPlanDetail.Filtered:=False;
 end;
end;

procedure TfmEditPlanCompany.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_ESCAPE then
  begin
   fmEditPlanCompany.Close;
  end;
end;

end.
