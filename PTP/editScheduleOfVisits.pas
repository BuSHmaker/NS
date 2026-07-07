unit EditScheduleOfVisits;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, Menus;

type
  TfmEditScheduleOfVisits = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBLookupCombo1: TRxDBLookupCombo;
    Label2: TLabel;
    Label3: TLabel;
    DBText1: TDBText;
    Label1: TLabel;
    RxDBLookupCombo2: TRxDBLookupCombo;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditScheduleOfVisits: TfmEditScheduleOfVisits;
   procedure EnterEditScheduleOfVisits;

implementation
 uses  data_tp,iutils;
{$R *.dfm}
procedure EnterEditScheduleOfVisits;
begin
 fmEditScheduleOfVisits:= TfmEditScheduleOfVisits.Create(Application);
 try
  DataProject.quDayOfWeek.Close;
  DataProject.quDayOfWeek.Open;
  DataProject.quEmployee.Close;
  if data_tp.EmployeeGroups <> '' then   DataProject.quEmployee.MacroByName('_Where').AsString :=   ' e.GroupEmployeeNo in ( '+data_tp.EmployeeGroups+') ';
  DataProject.quEmployee.Open;
  PostWithMessage(DataProject.quScheduleOfVisits,fmEditScheduleOfVisits.ShowModal=mrOk);
 finally
  DataProject.quDayOfWeek.Close;
  DataProject.quEmployee.Close;
 fmEditScheduleOfVisits.Free;
 end;
end;
end.
