unit EditPlanCompany0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBTables, Grids, DBGrids, RXDBCtrl, ComCtrls,
  ActnList, ToolWin, Mask, DBCtrls, ExtCtrls, DBGridEh, frxClass, frxDBSet;

type
  TfmEditPlanCompany = class(TForm)
    RxDBGrid1: TDBGridEh;
    UpdateSQL1: TUpdateSQL;
    quUpdatePlanSotrudCompanyDetail: TQuery;
    dsPlanSotrudCompanyDetail: TDataSource;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    quWork: TQuery;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    dePlanSummaSupervisor: TDBEdit;
    Label1: TLabel;
    dePlanSumma: TDBEdit;
    Label2: TLabel;
    spInputPlanSotrudCompanyDetail: TStoredProc;
    spInputPlanSotrudCompanyDetailName: TStringField;
    spInputPlanSotrudCompanyDetailAddress: TStringField;
    spInputPlanSotrudCompanyDetailSotrudNo: TSmallintField;
    spInputPlanSotrudCompanyDetailCompanyGroupNo: TSmallintField;
    spInputPlanSotrudCompanyDetailPostNo: TSmallintField;
    spInputPlanSotrudCompanyDetailAddressNo: TSmallintField;
    spInputPlanSotrudCompanyDetailSummaPred: TBCDField;
    spInputPlanSotrudCompanyDetailKolPosPred: TIntegerField;
    spInputPlanSotrudCompanyDetailSummaCurr: TBCDField;
    spInputPlanSotrudCompanyDetailKolPosCurr: TIntegerField;
    spInputPlanSotrudCompanyDetailSummaPlan: TBCDField;
    spInputPlanSotrudCompanyDetailKolPosPlan: TIntegerField;
    ToolButton2: TToolButton;
    frxDBDataset11: TfrxDBDataset;
    spInputPlanSotrudCompanyDetailDalPred: TBCDField;
    spInputPlanSotrudCompanyDetailDalCurr: TBCDField;
    spInputPlanSotrudCompanyDetailDalPlan: TBCDField;
    frxReport1: TfrxReport;
    procedure acExitExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure spInputPlanSotrudCompanyDetailSummaPlanChange(
      Sender: TField);
    procedure spInputPlanSotrudCompanyDetailAfterPost(DataSet: TDataSet);
    procedure ToolButton2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPlanCompany: TfmEditPlanCompany;
  procedure EditPlanCompany;

implementation

uses InputPlanCompany2, data;

{$R *.dfm}
procedure EditPlanCompany;
begin
 fmEditPlanCompany:=TfmEditPlanCompany.Create(Application);
 try
 with fmEditPlanCompany do
  begin
   fmEditPlanCompany.Caption:='План : '+fmInputPlanCompany2.mdPrintCompanyGroupName.AsString;
   spInputPlanSotrudCompanyDetail.ParamByName('@DatePlan').AsDate:=fmInputPlanCompany2.DatePlan;
   spInputPlanSotrudCompanyDetail.ParamByName('@SotrudNo').AsInteger:=fmInputPlanCompany2.mdPrintSotrudNo.AsInteger;
   spInputPlanSotrudCompanyDetail.ParamByName('@CompanyGroupNo').AsInteger:=fmInputPlanCompany2.mdPrintCompanyGroupNo.AsInteger;
   spInputPlanSotrudCompanyDetail.ParamByName('@VidNaklR').AsString:= fmInputPlanCompany2.vidNaklR;
   spInputPlanSotrudCompanyDetail.Open;
  // RxDBGrid1.Col:=4;
   fmEditPlanCompany.ShowModal;
  end
 finally
 fmEditPlanCompany.spInputPlanSotrudCompanyDetail.Close;
 fmEditPlanCompany.Free;
 end;
end;

procedure TfmEditPlanCompany.acExitExecute(Sender: TObject);
begin
 if spInputPlanSotrudCompanyDetail.State=dsEdit then
  spInputPlanSotrudCompanyDetail.Post;
 if fmInputPlanCompany2.mdPrint.State=dsEdit then
  fmInputPlanCompany2.mdPrint.Post;
 fmEditPlanCompany.Close;
end;

procedure TfmEditPlanCompany.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if (Key=VK_RETURN) then
  begin
   if (RxDBGrid1.DataSource.DataSet.State=dsEdit) then
    RxDBGrid1.DataSource.DataSet.Post;

   if RxDBGrid1.Col=5 then
    RxDBGrid1.Col:=6
   else
    if RxDBGrid1.Col=6 then
     begin
      RxDBGrid1.DataSource.DataSet.Next;
      RxDBGrid1.Col:=5;
     end;
  end;
end;

procedure TfmEditPlanCompany.spInputPlanSotrudCompanyDetailSummaPlanChange(
  Sender: TField);
begin
 quUpdatePlanSotrudCompanyDetail.ParamByName('DatePlan').AsDate:=fmInputPlanCompany2.DatePlan;
 quUpdatePlanSotrudCompanyDetail.ParamByName('SotrudNo').AsSmallInt:=fmInputPlanCompany2.mdPrintSotrudNo.AsInteger;
 quUpdatePlanSotrudCompanyDetail.ParamByName('CompanyGroupNo').AsSmallInt:=fmInputPlanCompany2.mdPrintCompanyGroupNo.AsInteger;
 quUpdatePlanSotrudCompanyDetail.ParamByName('PostNo').AsSmallInt:=spInputPlanSotrudCompanyDetailPostNo.AsInteger;
 quUpdatePlanSotrudCompanyDetail.ParamByName('AddressNo').AsSmallInt:=spInputPlanSotrudCompanyDetailAddressNo.AsInteger;
 quUpdatePlanSotrudCompanyDetail.ParamByName('KolPos').AsCurrency:=spInputPlanSotrudCompanyDetailKolPosPlan.AsCurrency;
 quUpdatePlanSotrudCompanyDetail.ParamByName('Summa').AsCurrency:=spInputPlanSotrudCompanyDetailSummaPlan.AsCurrency;
 quUpdatePlanSotrudCompanyDetail.ParamByName('Dal').AsCurrency:=spInputPlanSotrudCompanyDetailDalPlan.AsCurrency;
 quUpdatePlanSotrudCompanyDetail.ExecSQL;
end;

procedure TfmEditPlanCompany.spInputPlanSotrudCompanyDetailAfterPost(
  DataSet: TDataSet);
begin
 fmInputPlanCompany2.mdPrint.Edit;
 quWork.SQL.Clear;
 quWork.SQL.Add('select KolPos,Summa,KolPoint,Dal from PlanSotrudCompany where DatePlan=:DatePlan and SotrudNo=:SotrudNo and CompanyGroupNo=:CompanyGroupNo');
 quWork.ParamByName('DatePlan').AsDate:=fmInputPlanCompany2.DatePlan;
 quWork.ParamByName('SotrudNo').AsInteger:=fmInputPlanCompany2.mdPrintSotrudNo.AsInteger;
 quWork.ParamByName('CompanyGroupNo').AsInteger:=fmInputPlanCompany2.mdPrintCompanyGroupNo.AsInteger;
 quWork.Open;
 StatusBar1.Panels[0].Text:='Среднее кол-во:'+quWork.FieldByName('KolPos').AsString;
 StatusBar1.Panels[1].Text:='Сумма:'+format('%.2n',[quWork.FieldByName('Summa').AsCurrency]);
 fmInputPlanCompany2.mdPrintPlanKolPos.AsCurrency:=quWork.FieldByName('KolPos').AsCurrency;
 fmInputPlanCompany2.mdPrintPlanSumma.AsCurrency:=quWork.FieldByName('Summa').AsCurrency;
 fmInputPlanCompany2.mdPrintPlanKolPoint.AsCurrency:=quWork.FieldByName('KolPoint').AsCurrency;
 fmInputPlanCompany2.mdPrintPlanDall.AsCurrency:=quWork.FieldByName('Dal').AsCurrency;
 quWork.Close;
 fmInputPlanCompany2.mdPrint.Post;
end;

procedure TfmEditPlanCompany.ToolButton2Click(Sender: TObject);
begin
// frxReport1.LoadFromFile(PathFR3+'EditPlanCompany.fr3');
 frxReport1.LoadFromFile(PathFR3+'EditPlanCompany_Dal.fr3');
 frxReport1.ShowReport;
end;

procedure TfmEditPlanCompany.FormShow(Sender: TObject);
begin
RxDBGrid1.Col:=4;
end;

end.
