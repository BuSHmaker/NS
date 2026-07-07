unit InputPlanCompany2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, ComCtrls, ToolWin, DB, DBTables, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxGridBandedTableView,
  cxGridDBBandedTableView, frxClass, frxDBSet, StdCtrls, CheckLst, Mask,
  ToolEdit, RXSpin, RxQuery, cxGridCustomPopupMenu, cxGridPopupMenu, Menus,
  RxMemDS, cxCalc, cxDataStorage, cxButtonEdit, cxCalendar, cxTextEdit,
  cxContainer, cxMaskEdit, cxDropDownEdit, cxCheckComboBox, IUtils;

type
  TfmInputPlanCompany2 = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ActionList1: TActionList;
    AcExecute: TAction;
    AcPrint: TAction;
    AcExit: TAction;
    spInputPlanSotrudCompany: TStoredProc;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dsInputPlanSotrudCompany: TDataSource;
    cxGrid1DBBandedTableView1: TcxGridDBBandedTableView;
    cxGrid1DBBandedTableView1SotrudName: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1CompanyGroupName: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PredSumma: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PredKol: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PredKolPos: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PredKolPoint: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PlanSumma: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PlanKol: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PlanKolPos: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1PlanKolPoint: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1CurrSumma: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1CurrKol: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1CurrKolPos: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1CurrKolPoint: TcxGridDBBandedColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    frInputPlanSotrudCompany: TfrxDBDataset;
    MBox: TComboBox;
    YEdit: TRxSpinEdit;
    ComboEdit1: TComboEdit;
    clbPoints: TCheckListBox;
    cxGrid1DBBandedTableView1GroupSotrudName: TcxGridDBBandedColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    qGroupSotrud: TRxQuery;
    qGroupSotrudGroupSotrudNo: TSmallintField;
    qGroupSotrudGroupSotrudName: TStringField;
    qGroups: TQuery;
    qGroupsGroups: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    mdPrint: TRxMemoryData;
    quCountPoint: TQuery;
    quCountPointSotrudNo: TSmallintField;
    quCountPointC: TIntegerField;
    mdPrintSotrudNo: TSmallintField;
    mdPrintCompanyGroupNo: TSmallintField;
    mdPrintSotrudName: TStringField;
    mdPrintCompanyGroupName: TStringField;
    mdPrintPredSumma: TBCDField;
    mdPrintPredKol: TBCDField;
    mdPrintPredKolPos: TBCDField;
    mdPrintPredKolPoint: TBCDField;
    mdPrintPlanSumma: TBCDField;
    mdPrintPlanKol: TBCDField;
    mdPrintPlanKolPos: TBCDField;
    mdPrintPlanKolPoint: TBCDField;
    mdPrintCurrSumma: TBCDField;
    mdPrintCurrKol: TBCDField;
    mdPrintCurrKolPos: TBCDField;
    mdPrintCurrKolPoint: TBCDField;
    mdPrintGroupSotrudNo: TSmallintField;
    mdPrintGroupSotrudName: TStringField;
    quUpdatePlanSotrudCompany: TQuery;
    quUpdatePlanSotrudCompanyKolPos: TQuery;
    quUpdatePlanSotrudCompanyKolPoint: TQuery;
    PopupMenu2: TPopupMenu;
    N3: TMenuItem;
    qWork: TRxQuery;
    N4: TMenuItem;
    qWork2: TRxQuery;
    mdPrintPlanSummaSupervisor: TBCDField;
    dsPrint: TDataSource;
    spPlanSotrudCompanyDetailReport: TStoredProc;
    N5: TMenuItem;
    frxDBDataset1: TfrxDBDataset;
    spPlanSotrudCompanyDetailReportName: TStringField;
    spPlanSotrudCompanyDetailReportAddress: TStringField;
    spPlanSotrudCompanyDetailReportCompanyGroupName: TStringField;
    spPlanSotrudCompanyDetailReportSummaPlan: TBCDField;
    spPlanSotrudCompanyDetailReportKolPosPlan: TIntegerField;
    spPlanSotrudCompanyDetailReportSummaCurr: TBCDField;
    spPlanSotrudCompanyDetailReportKolPosCurr: TIntegerField;
    spPlanSotrudCompanyDetailReportTipAddrName: TStringField;
    mdPrintCurrPoint_: TIntegerField;
    mdPrintPredPoint_: TIntegerField;
    spInputPlanSotrudCompanySotrudNo: TSmallintField;
    spInputPlanSotrudCompanyCompanyGroupNo: TSmallintField;
    spInputPlanSotrudCompanySotrudName: TStringField;
    spInputPlanSotrudCompanyCompanyGroupName: TStringField;
    spInputPlanSotrudCompanyGroupSotrudNo: TSmallintField;
    spInputPlanSotrudCompanyGroupSotrudName: TStringField;
    spInputPlanSotrudCompanyPredSumma: TBCDField;
    spInputPlanSotrudCompanyPredKol: TBCDField;
    spInputPlanSotrudCompanyPredKolPos: TBCDField;
    spInputPlanSotrudCompanyPredKolPoint: TBCDField;
    spInputPlanSotrudCompanyPlanSumma: TBCDField;
    spInputPlanSotrudCompanyPlanKol: TBCDField;
    spInputPlanSotrudCompanyPlanKolPos: TBCDField;
    spInputPlanSotrudCompanyPlanKolPoint: TBCDField;
    spInputPlanSotrudCompanyCurrSumma: TBCDField;
    spInputPlanSotrudCompanyCurrKol: TBCDField;
    spInputPlanSotrudCompanyCurrKolPos: TBCDField;
    spInputPlanSotrudCompanyCurrKolPoint: TBCDField;
    spInputPlanSotrudCompanyCurrPoint_: TSmallintField;
    spInputPlanSotrudCompanyPredPoint_: TSmallintField;
    spInputPlanSotrudCompanyCurrKolPoint_Group: TBCDField;
    spInputPlanSotrudCompanyPlanSummaSupervisor: TBCDField;
    cxGrid1DBBandedTableView1PredDall: TcxGridDBBandedColumn;
    spInputPlanSotrudCompanyPredDall: TBCDField;
    spInputPlanSotrudCompanyPlanDall: TBCDField;
    spInputPlanSotrudCompanyCurrDall: TBCDField;
    mdPrintPredDall: TBCDField;
    mdPrintPlanDall: TBCDField;
    mdPrintCurrDall: TBCDField;
    cxGrid1DBBandedTableView1PlanDal: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1CurrDall: TcxGridDBBandedColumn;
    N6: TMenuItem;
    N7: TMenuItem;
    frxReport1: TfrxReport;
    cxChCBVidNaklR: TcxCheckComboBox;
    quVidNaklR: TRxQuery;
    frxReport2: TfrxReport;
    procedure AcExitExecute(Sender: TObject);
    procedure AcExecuteExecute(Sender: TObject);
    procedure clbPointsExit(Sender: TObject);
    procedure clbPointsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure N2Click(Sender: TObject);
    procedure mdPrintPlanKolPosChange(Sender: TField);
    procedure mdPrintPlanKolPointChange(Sender: TField);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure Gjhtylfv1Click(Sender: TObject);
    procedure cxGrid1DBBandedTableView1PlanKolPosPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure mdPrintPlanSummaSupervisorChange(Sender: TField);
    procedure N5Click(Sender: TObject);
    procedure frxReport2GetValue(const VarName: String;
      var Value: Variant);
    procedure N6Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
  private
    { Private declarations }
    GroupSotrud:string;
    DaysToEnd:integer;
    qcVidNaklR : TDBCheckComboBox;

  public
    { Public declarations }
    vidNaklR: string;
    DatePlan:TDate;
  end;

var
  fmInputPlanCompany2: TfmInputPlanCompany2;
  Procedure InputPlanCompany_2;
implementation

uses data, DateUtils, Sotrud, SelectCompanyGroups0, SelectGroupSotrud0,
  EditPlanCompany0, Utils;

{$R *.dfm}
Procedure InputPlanCompany_2;
var i:integer;
Begin
 //
try
 fmInputPlanCompany2:=TfmInputPlanCompany2.Create(Application);
 with fmInputPlanCompany2 do
 begin
  YEdit.Value:=YearOf(Now);
  mBox.ItemIndex:=MonthOfTheYear(now)-1;
  qGroupSotrud.Close;
  qGroups.Close;
  qGroups.ParamByName('UserNo').AsInteger:=UserNo;
  qGroups.Open;
  if qGroupsGroups.AsString<>'' then
   qGroupSotrud.SQL.Text:='Select * from GroupSotrud where GroupSotrudNo in '+qGroupsGroups.AsString
  Else
   qGroupSotrud.SQL.Text:='Select * from GroupSotrud';
  qGroups.Close;
  qGroupSotrud.Open;
  qGroupSotrud.First;
  clbPoints.Items.Clear;
  while not qGroupSotrud.Eof do
  begin
   i:=clbPoints.Items.AddObject(qGroupSotrudGroupSotrudName.AsString,TObject(qGroupSotrudGroupSotrudNo.AsInteger));
   clbPoints.Checked[i]:=True;
   qGroupSotrud.Next;
  end;
  ComboEdit1.Text:='';
  clbPointsExit(nil);

  quVidNaklR.Close;
  quVidNaklR.Open;
  qcVidNaklR := TDBCheckComboBox.Create(cxChCBVidNaklR,TDataSet(quVidNaklR),'VidNaklNo','VidNaklName',1, False);
  qcVidNaklR.SetDefaultCheck('(1,6)');

 end;
 fmInputPlanCompany2.ShowModal;
finally
 fmInputPlanCompany2.Free;
end;
end;

procedure TfmInputPlanCompany2.AcExitExecute(Sender: TObject);
begin
//
fmInputPlanCompany2.Close;
end;

procedure TfmInputPlanCompany2.AcExecuteExecute(Sender: TObject);
Var i:integer;
begin
{Polja [SUM(<frInputPlanSotrudCompany."PredKolPoint">,MasterData2)]}
 DatePlan:=EncodeDate(YEdit.AsInteger,MBox.ItemIndex+1,1);
// Execute
 if clbPoints.Visible then
  clbPointsExit(nil);

 vidNaklR :='';
 vidNaklR:=qcVidNaklR.GetMarkResult;
 if vidNaklR = '' then begin
  ShowMessage('Нет установленных видов накладных ');
  exit;
 end;

 if GroupSotrud = '' then begin
  ShowMessage('Нет установленных групп ');
  exit;
 end;    

 spInputPlanSotrudCompany.Close;
 spInputPlanSotrudCompany.ParamByName('@DatePlan').AsDate:=DatePlan;
 spInputPlanSotrudCompany.ParamByName('@Groups').AsString:=GroupSotrud;
 spInputPlanSotrudCompany.ParamByName('@VidnaklR').AsString:=vidNaklR;
 spInputPlanSotrudCompany.Open;

 mdPrint.close;
 mdPrint.Open;
 mdPrintPlanKolPoint.OnChange:=nil;
 mdPrintPlanKolPos.OnChange:=nil;
 mdPrintPlanSummaSupervisor.OnChange:=nil;
 try
 mdPrint.LoadFromDataSet(spInputPlanSotrudCompany,spInputPlanSotrudCompany.RecordCount,lmAppend);
 finally
 mdPrintPlanKolPoint.OnChange:=mdPrintPlanKolPointChange;
 mdPrintPlanKolPos.OnChange:=mdPrintPlanKolPosChange;
 mdPrintPlanSummaSupervisor.OnChange:=mdPrintPlanSummaSupervisorChange;
 end;

 quCountPoint.Close;
 quCountPoint.Open;

 DaysToEnd:=0;
 if Date()<(IncMonth(spInputPlanSotrudCompany.ParamByName('@DatePlan').AsDate,1)-1) then
 begin
  for i:=TRUNC(Date()+1) to TRUNC(IncMonth(spInputPlanSotrudCompany.ParamByName('@DatePlan').AsDate,1)-1) do
  begin
   if DayOfWeek(i)<>1 then
   INC(DaysToEnd);
  end;
 end;
end;

procedure TfmInputPlanCompany2.clbPointsExit(Sender: TObject);
var
 i:integer;
begin
 clbPoints.Visible:=False;
 GroupSotrud:='';
 ComboEdit1.Text:='';
 for i:=0 to clbPoints.Items.Count-1 do
  begin
   if clbPoints.Checked[i] then
    begin
     GroupSotrud:=GroupSotrud+IntToStr(Integer(clbPoints.Items.Objects[i]))+',';
     ComboEdit1.Text:=ComboEdit1.Text+clbPoints.Items[i]+',';
    end
  end;
 if Length(GroupSotrud)>0 then
  begin
   GroupSotrud:='('+GroupSotrud;
   GroupSotrud[Length(GroupSotrud)]:=')';
  end;
end;

procedure TfmInputPlanCompany2.clbPointsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbPoints.Items.Count-1 do
                clbPoints.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbPoints.Items.Count-1 do
                clbPoints.Checked[i]:=True;
              end;
  VK_RETURN:fmInputPlanCompany2.SelectNext(clbPoints,True,True); //потеря фокуса
 end;
end;

procedure TfmInputPlanCompany2.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbPoints.Width:=ComboEdit1.Width;
 clbPoints.Height:=225;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbPoints.Left:=fmInputPlanCompany2.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbPoints.Top:=fmInputPlanCompany2.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbPoints.Ctl3D:=False;
 clbPoints.Show;
 clbPoints.SetFocus;
end;

procedure TfmInputPlanCompany2.N1Click(Sender: TObject);
begin
try
 mdPrint.DisableControls;
 mdPrint.SortOnFields('SotrudName',true);
 frxReport1.LoadFromFile(PathFR3+'InputPlanCompany2_1.fr3');
 frxReport1.ShowReport;
finally
 mdPrint.EnableControls;
end;
end;

procedure TfmInputPlanCompany2.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='KolToch' then
 Begin
   Value:='';
   if quCountPoint.Locate('SotrudNo',mdPrint.FieldByName('SotrudNo').asInteger,[]) then
    Value:=quCountPointC.AsString;
 end;

 If VarName='KolDay' then
 Begin
  Value:=DaysToEnd;
 end;

 If VarName='Title1' then
 Value:='План по брендам на '+Mbox.text+' '+YEdit.Text+'г. в разрезе сотрудников';

 If VarName='Title2' then
 Value:='План по брендам на '+Mbox.text+' '+YEdit.Text+'г. в разрезе груп';

end;


procedure TfmInputPlanCompany2.N2Click(Sender: TObject);
begin
try
 mdPrint.DisableControls;
 mdPrint.SortOnFields('CompanyGroupName;GroupSotrudName',true);
 frxReport1.LoadFromFile(PathFR3+'InputPlanCompany2_2.fr3');
 frxReport1.ShowReport;
finally
 mdPrint.EnableControls;
end;
end;

procedure TfmInputPlanCompany2.mdPrintPlanKolPosChange(Sender: TField);
begin
 quUpdatePlanSotrudCompanyKolPos.ParamByName('KolPos').AsFloat:=Sender.AsCurrency;
 quUpdatePlanSotrudCompanyKolPos.ParamByName('DatePlan').AsDate:=spInputPlanSotrudCompany.ParamByName('@DatePlan').AsDate;
 quUpdatePlanSotrudCompanyKolPos.ParamByName('SotrudNo').AsInteger:=mdPrintSotrudNo.AsInteger;
 quUpdatePlanSotrudCompanyKolPos.ParamByName('CompanyGroupNo').AsInteger:=mdPrintCompanyGroupNo.AsInteger;
 quUpdatePlanSotrudCompanyKolPos.ExecSQL;
end;

procedure TfmInputPlanCompany2.mdPrintPlanKolPointChange(Sender: TField);
begin
 quUpdatePlanSotrudCompanyKolPoint.ParamByName('KolPoint').AsFloat:=Sender.AsCurrency;
 quUpdatePlanSotrudCompanyKolPoint.ParamByName('DatePlan').AsDate:=spInputPlanSotrudCompany.ParamByName('@DatePlan').AsDate;
 quUpdatePlanSotrudCompanyKolPoint.ParamByName('SotrudNo').AsInteger:=mdPrintSotrudNo.AsInteger;
 quUpdatePlanSotrudCompanyKolPoint.ParamByName('CompanyGroupNo').AsInteger:=mdPrintCompanyGroupNo.AsInteger;
 quUpdatePlanSotrudCompanyKolPoint.ExecSQL;
end;

procedure TfmInputPlanCompany2.N3Click(Sender: TObject);
var Sotr: TRetSotrud;
    GroupComp: String;
begin
//
 Sotr:=EditSotrud(true);
 if Sotr.SotrudNo=-1 then exit;

 qWork.SQL.Text:='Select GroupNo from Sotrud where SotrudNo=:SotrudNo';
 qWork.Prepare;
 qWork.ParamByName('SotrudNo').AsInteger:=Sotr.SotrudNo;
 qWork.Open;
 if not(qGroupSotrud.Locate('GroupSotrudNo',qWork.fieldByName('GroupNo').AsInteger,[])) then
 Begin
  ShowMessage('Отказано!');
  Exit;
 end;

 GroupComp:=SelectCompanyGroups;
 if GroupComp='' then Exit;

 qWork.SQL.Text:='Select * from CompanyGroup where CompanyGroupNo in '+GroupComp;
 qWork.Prepare;
 qWork.Open;
 While not(qWork.Eof) do
 Begin
  if not(mdPrint.Locate('SotrudNo;CompanyGroupNo',VarArrayOf([Sotr.SotrudNo,qWork.fieldByName('CompanyGroupNo').AsInteger]),[])) then
  Begin
   mdPrintPlanKolPoint.OnChange:=nil;
   mdPrintPlanKolPos.OnChange:=nil;
   mdPrintPlanSumma.OnChange:=nil;
   mdPrint.Append;
   mdPrintCompanyGroupName.AsString:=qWork.fieldByName('CompanyGroupName').AsString;
   mdPrintCompanyGroupNo.AsInteger:=qWork.fieldByName('CompanyGroupNo').AsInteger;
   mdPrintSotrudName.AsString:=Sotr.SotrudName;
   mdPrintSotrudNo.AsInteger:=Sotr.SotrudNo;
   mdPrintGroupSotrudName.AsString:=qGroupSotrudGroupSotrudName.AsString;
   mdPrintGroupSotrudNo.AsInteger:=qGroupSotrudGroupSotrudNo.AsInteger;
   mdPrintCurrKol.AsCurrency:=0;
   mdPrintCurrKolPoint.AsCurrency:=0;
   mdPrintCurrKolPos.AsCurrency:=0;
   mdPrintCurrSumma.AsCurrency:=0;
   mdPrintPredKol.AsCurrency:=0;
   mdPrintPredKolPoint.AsCurrency:=0;
   mdPrintPredKolPos.AsCurrency:=0;
   mdPrintPredSumma.AsCurrency:=0;
   mdPrintPlanKol.AsCurrency:=0;
   mdPrintPlanKolPoint.AsCurrency:=0;
   mdPrintPlanKolPos.AsCurrency:=0;
   mdPrintPlanSumma.AsCurrency:=0;
   mdPrint.Post;
   mdPrintPlanKolPoint.OnChange:=mdPrintPlanKolPointChange;
   mdPrintPlanKolPos.OnChange:=mdPrintPlanKolPosChange;
   mdPrintPlanSummaSupervisor.OnChange:=mdPrintPlanSummaSupervisorChange;

   mdPrintPlanSummaSupervisorChange(mdPrintPlanSummaSupervisor);
   mdPrintPlanKolPointChange(mdPrintPlanKolPoint);
   mdPrintPlanKolPosChange(mdPrintPlanKolPos);
  end;
  qWork.Next;
 end;
end;

procedure TfmInputPlanCompany2.N4Click(Sender: TObject);
var GroupComp, GroupSotr: String;
begin
//
 GroupComp:=SelectCompanyGroups;
 if GroupComp='' then Exit;

 GroupSotr:=SelectGroupSotrud2;
 if GroupSotr='' then Exit;

 try
  mdPrint.DisableControls;
  qWork.SQL.Text:='Select * from CompanyGroup where CompanyGroupNo in '+GroupComp;
  qWork.Prepare;
  qWork.Open;

  qWork2.SQL.Text:='Select * from Sotrud where GroupNo in '+GroupSotr;
  qWork2.Prepare;
  qWork2.Open;
  While not(qWork.Eof) do
  Begin
  qWork2.First;
   While not(qWork2.Eof) do
   Begin
    if not(mdPrint.Locate('SotrudNo;CompanyGroupNo',VarArrayOf([qWork2.FieldByName('SotrudNo').AsInteger,qWork.fieldByName('CompanyGroupNo').AsInteger]),[])) then
    Begin
     mdPrintPlanKolPoint.OnChange:=nil;
     mdPrintPlanKolPos.OnChange:=nil;
     mdPrintPlanSumma.OnChange:=nil;
     mdPrint.Append;
     mdPrintCompanyGroupName.AsString:=qWork.fieldByName('CompanyGroupName').AsString;
     mdPrintCompanyGroupNo.AsInteger:=qWork.fieldByName('CompanyGroupNo').AsInteger;
     mdPrintSotrudName.AsString:=qWork2.FieldByName('SotrudName').AsString;
     mdPrintSotrudNo.AsInteger:=qWork2.FieldByName('SotrudNo').AsInteger;
     qGroupSotrud.Locate('GroupSotrudNo',qWork2.fieldByName('GroupNo').asInteger,[]);
     mdPrintGroupSotrudName.AsString:=qGroupSotrudGroupSotrudName.AsString;
     mdPrintGroupSotrudNo.AsInteger:=qGroupSotrudGroupSotrudNo.AsInteger;
     mdPrintCurrKol.AsCurrency:=0;
     mdPrintCurrKolPoint.AsCurrency:=0;
     mdPrintCurrKolPos.AsCurrency:=0;
     mdPrintCurrSumma.AsCurrency:=0;
     mdPrintPredKol.AsCurrency:=0;
     mdPrintPredKolPoint.AsCurrency:=0;
     mdPrintPredKolPos.AsCurrency:=0;
     mdPrintPredSumma.AsCurrency:=0;
     mdPrintPlanKol.AsCurrency:=0;
     mdPrintPlanKolPoint.AsCurrency:=0;
     mdPrintPlanKolPos.AsCurrency:=0;
     mdPrintPlanSumma.AsCurrency:=0;
     mdPrint.Post;
     mdPrintPlanKolPoint.OnChange:=mdPrintPlanKolPointChange;
     mdPrintPlanKolPos.OnChange:=mdPrintPlanKolPosChange;
     mdPrintPlanSummaSupervisor.OnChange:=mdPrintPlanSummaSupervisorChange;

     mdPrintPlanSummaSupervisorChange(mdPrintPlanSummaSupervisor);
     mdPrintPlanKolPointChange(mdPrintPlanKolPoint);
     mdPrintPlanKolPosChange(mdPrintPlanKolPos);
    end;
    qWork2.Next;
   end;
   qWork.Next;
  end;
 Finally
  mdPrint.EnableControls;
 end;
end;

procedure TfmInputPlanCompany2.Gjhtylfv1Click(Sender: TObject);
begin
{try
 mdPrint.DisableControls;
 mdPrint.SortOnFields('CompanyGroupName;GroupSotrudName;SotrudName',true);
 frxReport1.LoadFromFile(PathFR3+'InputPlanCompany2_3.fr3');
 frxReport1.ShowReport;
finally
 mdPrint.EnableControls;
end;}
end;

procedure TfmInputPlanCompany2.cxGrid1DBBandedTableView1PlanKolPosPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
 EditPlanCompany;
end;

procedure TfmInputPlanCompany2.mdPrintPlanSummaSupervisorChange(
  Sender: TField);
begin
 quUpdatePlanSotrudCompany.ParamByName('SummaSupervisor').AsFloat:=Sender.AsCurrency;
 quUpdatePlanSotrudCompany.ParamByName('DatePlan').AsDate:=spInputPlanSotrudCompany.ParamByName('@DatePlan').AsDate;
 quUpdatePlanSotrudCompany.ParamByName('SotrudNo').AsInteger:=mdPrintSotrudNo.AsInteger;
 quUpdatePlanSotrudCompany.ParamByName('CompanyGroupNo').AsInteger:=mdPrintCompanyGroupNo.AsInteger;
 quUpdatePlanSotrudCompany.ExecSQL;
end;

procedure TfmInputPlanCompany2.N5Click(Sender: TObject);
begin
 spPlanSotrudCompanyDetailReport.ParamByName('@DatePlan').AsDate:=DatePlan;
 spPlanSotrudCompanyDetailReport.ParamByName('@VidNaklR').AsString:= vidNaklR;
 spPlanSotrudCompanyDetailReport.Open;
 frxReport2.LoadFromFile(PathFR3+'InputPlanCompany2_4.fr3');
 frxReport2.ShowReport;

 spPlanSotrudCompanyDetailReport.Close;

end;

procedure TfmInputPlanCompany2.frxReport2GetValue(const VarName: String;
  var Value: Variant);
var
 Year,Month,Day:word;
begin
 if VarName='RepTitle' then
  begin
   DecodeDate(DatePlan,Year,Month,Day);
   Value:='План по брендам в разрезе торговых точек за '+format('%s %d г.',[MonthToString(Month,False),Year]);
  end;
end;

procedure TfmInputPlanCompany2.N6Click(Sender: TObject);
begin
  try
    mdPrint.DisableControls;
    mdPrint.SortOnFields('SotrudName',true);
    frxReport1.LoadFromFile(PathFR3+'InputPlanCompany2_1_Dal.fr3');
    frxReport1.ShowReport;
  finally
    mdPrint.EnableControls;
  end;
end;

procedure TfmInputPlanCompany2.N7Click(Sender: TObject);
begin
try
 mdPrint.DisableControls;
 mdPrint.SortOnFields('CompanyGroupName;GroupSotrudName',true);
 frxReport1.LoadFromFile(PathFR3+'InputPlanCompany2_2_Dal.fr3');
 frxReport1.ShowReport;
finally
 mdPrint.EnableControls;
end;
end;

end.
