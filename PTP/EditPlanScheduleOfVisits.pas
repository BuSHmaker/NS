unit EditPlanScheduleOfVisits;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, Menus, ToolEdit,
  CurrEdit, RXDBCtrl;

type
  TfmEditPlanScheduleOfVisits = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBLookupCombo1: TRxDBLookupCombo;
    Label2: TLabel;
    Label3: TLabel;
    DBText1: TDBText;
    Label1: TLabel;
    RxDBLookupCombo2: TRxDBLookupCombo;
    RxDBCalcEdit1: TRxDBCalcEdit;
    Label4: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPlanScheduleOfVisits: TfmEditPlanScheduleOfVisits;
   procedure EnterEditPlanScheduleOfVisits;

implementation
 uses  data_tp,iutils;
{$R *.dfm}
procedure EnterEditPlanScheduleOfVisits;
begin
 fmEditPlanScheduleOfVisits:= TfmEditPlanScheduleOfVisits.Create(Application);
 try
  DataProject.quMonth.Close;
  DataProject.quMonth.Open;
  DataProject.quEmployee.Close;
  if data_tp.EmployeeGroups <> '' then   DataProject.quEmployee.MacroByName('_Where').AsString :=   ' e.GroupEmployeeNo in ( '+data_tp.EmployeeGroups+') ';
  DataProject.quEmployee.Open;
  PostWithMessage(DataProject.quPlanScheduleOfVisits,fmEditPlanScheduleOfVisits.ShowModal=mrOk);
 finally
  DataProject.quMonth.Close;
  DataProject.quEmployee.Close;
 fmEditPlanScheduleOfVisits.Free;
 end;
end;
end.
