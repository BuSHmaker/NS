unit OborotTovar0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ImgList, ComCtrls, ExtCtrls, ToolWin, Db, DBTables, Menus, ActnList,
  Grids, DBGrids, DBGridEh, frxDBSet, frxClass;

type
  TfmOborotTovar = class(TForm)
    Panel1: TPanel;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    acExit: TAction;
    acPrint: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    spMovingTaraOnPeriod: TStoredProc;
    spMovingTaraOnPeriodNameTovar: TStringField;
    spMovingTaraOnPeriodTovarNo: TSmallintField;
    spMovingTaraOnPeriodCompanyName: TStringField;
    spMovingTaraOnPeriodKolBegin: TBCDField;
    spMovingTaraOnPeriodSummaBegin: TBCDField;
    spMovingTaraOnPeriodKolPrih: TBCDField;
    spMovingTaraOnPeriodSummaPrih: TBCDField;
    spMovingTaraOnPeriodKolRash: TBCDField;
    spMovingTaraOnPeriodSummaRash: TBCDField;
    spMovingTaraOnPeriodKolEnd: TBCDField;
    spMovingTaraOnPeriodSummaEnd: TBCDField;
    spMovingTaraOnPeriodBarCode: TStringField;
    acKart: TAction;
    dsMovingTaraOnPeriod: TDataSource;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    DateBeg: TDateTimePicker;
    DateEnd: TDateTimePicker;
    ToolButton4: TToolButton;
    AcExecute: TAction;
    DBGridEh1: TDBGridEh;
    ToolButton5: TToolButton;
    AcExport: TAction;
    frxDBMovingTaraOnPeriod: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure acExitExecute(Sender: TObject);
    procedure AcExecuteExecute(Sender: TObject);
    procedure AcExportExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acPrintExecute(Sender: TObject);
    procedure acKartExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOborotTovar: TfmOborotTovar;
 procedure OborotTovar;
implementation

uses data, SelectPeriod0, SelectCompany0, DBGridExportToExcel, Kart;

{$R *.DFM}
procedure OborotTovar;
begin
 fmOborotTovar:=TfmOborotTovar.Create(Application);
 try
 with fmOborotTovar do
  begin
   DateBeg.Date:=Now;
   DateEnd.Date:=Now;
   fmOborotTovar.ShowModal;
  end;
 finally
 fmOborotTovar.spMovingTaraOnPeriod.Close;
 fmOborotTovar.Free;
 end;

end;

procedure TfmOborotTovar.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmOborotTovar.AcExecuteExecute(Sender: TObject);
Var Companyes: string;
begin
  spMovingTaraOnPeriod.close;
  Companyes:=SelectCompany;
  if Companyes='' then exit;
  spMovingTaraOnPeriod.ParamByName('@DateBegin').AsDate :=DateBeg.Date;
  spMovingTaraOnPeriod.ParamByName('@DateEnd').AsDate :=DateEnd.Date;
  //spMovingTaraOnPeriod.ParamByName('@Companyes').AsString := Variant(Companyes);

  with spMovingTaraOnPeriod.ParamByName('@Companyes') do
 begin
  DataType := ftMemo;
  Size := Length(Companyes);
  Value := Companyes;
 end;
  spMovingTaraOnPeriod.Open;
  Screen.Cursor:=crDefault;

end;

procedure TfmOborotTovar.AcExportExecute(Sender: TObject);
begin
 DBGridExportToExcel.SendtoExcel(nil,DBGridEh1,nil);
end;

procedure TfmOborotTovar.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
acPrint.Enabled:=not(spMovingTaraOnPeriod.IsEmpty);
acKart.Enabled:=not(spMovingTaraOnPeriod.IsEmpty);
AcExport.Enabled:=not(spMovingTaraOnPeriod.IsEmpty);
end;

procedure TfmOborotTovar.acPrintExecute(Sender: TObject);
begin
try
 spMovingTaraOnPeriod.DisableControls;
 frxReport1.LoadFromFile(PathFR3+'DvigenieTovara.fr3');
 frxReport1.ShowReport;
finally
 spMovingTaraOnPeriod.EnableControls;
end;
end;

procedure TfmOborotTovar.acKartExecute(Sender: TObject);
begin
KartTovarPeriod(spMovingTaraOnPeriodTovarNo.AsInteger,spMovingTaraOnPeriod.paramByName('@DateBegin').AsDate,spMovingTaraOnPeriod.paramByName('@DateEnd').AsDate);
end;

procedure TfmOborotTovar.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
if ParName='DatBeg' then
   ParValue:=DateBeg.Date;
if ParName='DatEnd' then
   ParValue:=DateEnd.Date;
end;

end.
