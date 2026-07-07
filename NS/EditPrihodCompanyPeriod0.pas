unit EditPrihodCompanyPeriod0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh;

type
  TfmEditPrihodCompanyPeriod = class(TForm)
    DBGridEh1: TDBGridEh;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPrihodCompanyPeriod: TfmEditPrihodCompanyPeriod;
  procedure EditPrihodCompanyPeriod;
implementation

uses PrihodCompanyPeriod0;

{$R *.dfm}
procedure EditPrihodCompanyPeriod;
begin
 fmEditPrihodCompanyPeriod:=TfmEditPrihodCompanyPeriod.Create(Application);
 try
 with fmEditPrihodCompanyPeriod do
  begin
   DBGridEh1.Columns.Assign(fmPrihodCompanyPeriod.DBGridEhDetail.Columns);
   fmPrihodCompanyPeriod.spPrihodCompanyPeriods.Filter:='CompanyNo='+fmPrihodCompanyPeriod.mdGroup.FieldByName('CompanyNo').AsString;
   fmPrihodCompanyPeriod.spPrihodCompanyPeriods.Filtered:=True;
   fmEditPrihodCompanyPeriod.Caption:=fmPrihodCompanyPeriod.mdGroup.FieldByName('CompanyName').AsString;
   DBGridEh1.Columns[0].Visible:=False;
   fmEditPrihodCompanyPeriod.ShowModal;
   fmPrihodCompanyPeriod.spPrihodCompanyPeriods.Filtered:=False;
  end;
 finally
 fmEditPrihodCompanyPeriod.Free;
 end;
end;

procedure TfmEditPrihodCompanyPeriod.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if Key=VK_ESCAPE then
  fmEditPrihodCompanyPeriod.Close;
end;

end.
