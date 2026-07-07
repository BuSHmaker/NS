unit PlanSaleReport0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, StdCtrls, Spin, ComCtrls, DBTables, ToolWin, DB,
  RxMemDS, ExtCtrls, Grids, DBGrids, RXDBCtrl, CheckLst, Mask, ToolEdit,
  Menus, frxClass, frxDBSet, RxQuery;

type
  TfmPlanSaleReport = class(TForm)
    mdPlanSaleSotrud: TRxMemoryData;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    spPlanSaleReport: TStoredProc;
    cbMonth: TComboBox;
    ToolButton1: TToolButton;
    seYear: TSpinEdit;
    ActionList1: TActionList;
    acStart: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    PageControl1: TPageControl;
    tsGroupSotrud: TTabSheet;
    mdPlanSaleSotrudGroupSotrudName: TStringField;
    mdPlanSaleSotrudSummaPred: TBCDField;
    mdPlanSaleSotrudSummaPlan: TBCDField;
    mdPlanSaleSotrudSummaCurr: TBCDField;
    dsPlanSaleSotrud: TDataSource;
    RxDBGrid1: TRxDBGrid;
    spPlanSaleReportSotrudName: TStringField;
    spPlanSaleReportCompanyName: TStringField;
    spPlanSaleReportCompanyGroupName: TStringField;
    spPlanSaleReportGroupSotrudName: TStringField;
    spPlanSaleReportSummaPred: TBCDField;
    spPlanSaleReportSummaPlan: TBCDField;
    spPlanSaleReportSummaCurr: TBCDField;
    acExit: TAction;
    ToolButton4: TToolButton;
    mdPlanSaleCompany: TRxMemoryData;
    dsPlanSaleCompany: TDataSource;
    mdPlanSaleCompanyCompanyName: TStringField;
    mdPlanSaleCompanySummaPrev: TBCDField;
    mdPlanSaleCompanySummaPlan: TBCDField;
    mdPlanSaleCompanySummaCurr: TBCDField;
    mdPlanSaleGroupCompany: TRxMemoryData;
    dsPlanSaleGroupCompany: TDataSource;
    mdPlanSaleGroupCompanySummaPlan: TBCDField;
    mdPlanSaleGroupCompanySummaCurr: TBCDField;
    mdPlanSaleGroupCompanyCompanyGroupName: TStringField;
    mdPlanSaleGroupCompanySummaPrev: TBCDField;
    cbGroupSotrud: TComboEdit;
    ToolButton5: TToolButton;
    clbGroupSotrud: TCheckListBox;
    quGroupSotrud: TRxQuery;
    quGroupSotrudGroupSotrudNo: TSmallintField;
    quGroupSotrudGroupSotrudName: TStringField;
    acPrint0: TAction;
    ToolButton6: TToolButton;
    PopupMenu1: TPopupMenu;
    mdPrint0: TRxMemoryData;
    mdPrint0CompanyGroupName: TStringField;
    mdPrint0GroupSotrudName: TStringField;
    mdPrint0SummaPred: TBCDField;
    mdPrint0SummaPlan: TBCDField;
    mdPrint0SummaCurr: TBCDField;
    dsPrint0: TDataSource;
    frxDBDataset1: TfrxDBDataset;
    acPrint01: TMenuItem;
    spPlanSaleReportKolPred: TBCDField;
    spPlanSaleReportKolPlan: TBCDField;
    spPlanSaleReportKolCurr: TBCDField;
    mdPrint0KolPred: TBCDField;
    mdPrint0KolPlan: TBCDField;
    mdPrint0KolCurr: TBCDField;
    mdPrint0PercentKol: TBCDField;
    mdPrint0PercentSumma: TBCDField;
    acPrint1: TAction;
    frxDBDataset2: TfrxDBDataset;
    N1: TMenuItem;
    mdPlanSaleGroupCompanyKolPred: TBCDField;
    mdPlanSaleGroupCompanyKolPlan: TBCDField;
    mdPlanSaleGroupCompanyKolCurr: TBCDField;
    TreeView1: TTreeView;
    Splitter1: TSplitter;
    spPlanSaleReportSotrudNo: TSmallintField;
    spPlanSaleReportCompanyNo: TSmallintField;
    spPlanSaleReportGroupSotrudNo: TSmallintField;
    tsAgent: TTabSheet;
    RxDBGrid4: TRxDBGrid;
    dsPlanSaleReport: TDataSource;
    mdSotruds: TRxMemoryData;
    dsSotruds: TDataSource;
    mdSotrudsSummaPlan: TBCDField;
    mdSotrudsSummaPrev: TBCDField;
    mdSotrudsSummaCurr: TBCDField;
    mdSotrudsSotrudNo: TSmallintField;
    mdSotrudsSotrudName: TStringField;
    mdSotrudsGroupSotrudNo: TSmallintField;
    tsCompanyOnSotrud: TTabSheet;
    mdCompanyOnSotrud: TRxMemoryData;
    mdCompanyOnSotrudSotrudNo: TSmallintField;
    mdCompanyOnSotrudCompanyName: TStringField;
    mdCompanyOnSotrudSummaPred: TBCDField;
    mdCompanyOnSotrudSummaPlan: TBCDField;
    mdCompanyOnSotrudSummaCurr: TBCDField;
    RxDBGrid5: TRxDBGrid;
    dsCompanyOnSotrud: TDataSource;
    mdCompanyOnSotrudCompanyNo: TSmallintField;
    tsTovarOnSotrud: TTabSheet;
    RxDBGrid2: TRxDBGrid;
    tsPostAddress: TTabSheet;
    RxDBGrid3: TRxDBGrid;
    spPlanSaleReportDetailSotrudCompany: TStoredProc;
    dsPlanSaleReportDetailSotrudCompany: TDataSource;
    spPlanSaleReportDetailSotrudCompanyTovarNo: TSmallintField;
    spPlanSaleReportDetailSotrudCompanyNameTovar: TStringField;
    spPlanSaleReportDetailSotrudCompanyCompanyNo: TSmallintField;
    spPlanSaleReportDetailSotrudCompanySummaPred: TBCDField;
    spPlanSaleReportDetailSotrudCompanySummaPlan: TBCDField;
    spPlanSaleReportDetailSotrudCompanySummaCurr: TBCDField;
    spPlanSaleReportDetailSotrudCompanyKolPred: TBCDField;
    spPlanSaleReportDetailSotrudCompanyKolPlan: TBCDField;
    spPlanSaleReportDetailSotrudCompanyKolCurr: TBCDField;
    spPlanSaleReportDetailSotrudTovar: TStoredProc;
    dsPlanSaleReportDetailSotrudTovar: TDataSource;
    spPlanSaleReportDetailSotrudTovarNamePost: TStringField;
    spPlanSaleReportDetailSotrudTovarAddress: TStringField;
    spPlanSaleReportDetailSotrudTovarKolPred: TBCDField;
    spPlanSaleReportDetailSotrudTovarKolPlan: TBCDField;
    spPlanSaleReportDetailSotrudTovarKolCurr: TBCDField;
    spPlanSaleReportDetailSotrud: TStoredProc;
    spPlanSaleReportDetailSotrudNamePost: TStringField;
    spPlanSaleReportDetailSotrudAddress: TStringField;
    spPlanSaleReportDetailSotrudCompanyName: TStringField;
    spPlanSaleReportDetailSotrudNameTovar: TStringField;
    spPlanSaleReportDetailSotrudKolPred: TBCDField;
    spPlanSaleReportDetailSotrudKolPlan: TBCDField;
    spPlanSaleReportDetailSotrudKolCurr: TBCDField;
    spPlanSaleReportDetailSotrudSummaPred: TBCDField;
    spPlanSaleReportDetailSotrudSummaPlan: TBCDField;
    spPlanSaleReportDetailSotrudSummaCurr: TBCDField;
    frxDBDataset3: TfrxDBDataset;
    acPrint2: TAction;
    N2: TMenuItem;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    N3: TMenuItem;
    acPrint3: TAction;
    frxDBDataset4: TfrxDBDataset;
    mdSotrudCompany: TRxMemoryData;
    KolPos: TRxQuery;
    mdSotrudCompanySotrudNo: TSmallintField;
    mdSotrudCompanySotrudName: TStringField;
    mdSotrudCompanyCompanyNo: TSmallintField;
    mdSotrudCompanyCompanyName: TStringField;
    mdSotrudCompanyPlSumma: TCurrencyField;
    mdSotrudCompanyPlKol: TIntegerField;
    mdSotrudCompanyPlKolPos: TIntegerField;
    mdSotrudCompanyPlKolToch: TIntegerField;
    mdSotrudCompanyTekSumma: TCurrencyField;
    mdSotrudCompanyTekKol: TIntegerField;
    mdSotrudCompanyTekKolPos: TIntegerField;
    mdSotrudCompanyTekKolToch: TIntegerField;
    mdSotrudCompanyPersSumma: TCurrencyField;
    mdSotrudCompanyPersKol: TCurrencyField;
    mdSotrudCompanyPersKolPos: TCurrencyField;
    mdSotrudCompanyPersKolToch: TCurrencyField;
    mdSotrudCompanyNeadSum: TCurrencyField;
    mdSotrudCompanyNeadKol: TIntegerField;
    KolPosKolPos: TIntegerField;
    KolToch: TRxQuery;
    KolTochKolToch: TIntegerField;
    KolTochTek: TRxQuery;
    KolPosTek: TRxQuery;
    KolPosTekKolPos: TIntegerField;
    KolPosSotrudNo: TSmallintField;
    KolPosCompanyNo: TSmallintField;
    KolPosTekSotrudNo: TSmallintField;
    KolPosTekCompanyNo: TSmallintField;
    KolTochSotrudNo: TSmallintField;
    KolTochCompanyNo: TSmallintField;
    KolTochTekSotrudNo: TSmallintField;
    KolTochTekCompanyNo: TSmallintField;
    KolTochTekKolToch: TIntegerField;
    quCountZakrPost: TRxQuery;
    mdSotrudCompanyKolZakrPost: TSmallintField;
    quCountZakrPostSotrudNo: TSmallintField;
    quCountZakrPostC: TIntegerField;
    frxReport3: TfrxReport;
    procedure acStartExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure cbGroupSotrudButtonClick(Sender: TObject);
    procedure clbGroupSotrudExit(Sender: TObject);
    procedure clbGroupSotrudKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acPrint0Execute(Sender: TObject);
    procedure mdPrint0CalcFields(DataSet: TDataSet);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acPrint1Execute(Sender: TObject);
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure mdSotrudsFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure mdCompanyOnSotrudFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure FormDestroy(Sender: TObject);
    procedure ToolButton6Click(Sender: TObject);
    procedure acPrint2Execute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure frxReport2GetValue(const VarName: String;
      var Value: Variant);
    procedure spPlanSaleReportDetailSotrudFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure acPrint3Execute(Sender: TObject);
  private
    { Private declarations }
    DatePlan:TDate;
    GroupsSotrud,PeriodName:string;
    CurrGroupSotrudNo,CurrSotrudNo:SmallInt;
  public
    { Public declarations }
  end;

var
  fmPlanSaleReport: TfmPlanSaleReport;
  procedure PlanSaleReport;
implementation


uses StdConvs, data, PrintUniversalUnit, SelectItem0;

type
  TGroupSotrudItem=class(TObject)
   GroupSotrudNo:SmallInt;
   constructor Create(fGroupSotrudNo:SmallInt);
end;

type
  TNodeData =class(TObject)
   TipNode       : SmallInt;
   GroupSotrudNo : SmallInt;
   SotrudNo      : SmallInt;
   CompanyNo     : SmallInt;
   TovarNo       : SmallInt;
   constructor Create(fTipNode,fGroupSotrudNo,fSotrudNo,fCompanyNo,fTovarNo:SmallInt);
   destructor Destroy;override;
end;



{$R *.dfm}
procedure PlanSaleReport;
var
 Year,Month,Day:word;
 i:integer;
 UserGroups:string;
begin
 fmPlanSaleReport:=TfmPlanSaleReport.Create(Application);
 try
 with fmPlanSaleReport do
  begin
   PageControl1.ActivePage:=tsGroupSotrud;

   tsAgent.TabVisible:=False;
   tsCompanyOnSotrud.TabVisible:=False;
   tsGroupSotrud.TabVisible:=False;
   tsPostAddress.TabVisible:=False;
   tsTovarOnSotrud.TabVisible:=False;

   DecodeDate(Date(),Year,Month,Day);
   seYear.Value:=Year;
   cbMonth.ItemIndex:=Month-1;
   dmDataModule.quGetUsers.Close;
   dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
   dmDataModule.quGetUsers.Open;
   UserGroups:=dmDataModule.quGetUsers.FieldByName('Groups').AsString;
   dmDataModule.quGetUsers.Close;
   if UserGroups='' then
    quGroupSotrud.MacroByName('_where').AsString:='0=0'
   else
    quGroupSotrud.MacroByName('_where').AsString:='GroupSotrudNo in '+UserGroups;
   quGroupSotrud.Open;
   while not quGroupSotrud.Eof do
    begin
     i:=clbGroupSotrud.Items.AddObject(quGroupSotrudGroupSotrudName.AsString,TGroupSotrudItem.Create(quGroupSotrudGroupSotrudNo.Asinteger));
     clbGroupSotrud.Checked[i]:=True;
     quGroupSotrud.Next;
    end;
   quGroupSotrud.Close;
   clbGroupSotrud.ItemIndex:=0;
   clbGroupSotrudExit(nil);
   fmPlanSaleReport.ShowModal;
  end;
 finally
 fmPlanSaleReport.Free;
 end;
end;

constructor TGroupSotrudItem.Create(fGroupSotrudNo:SmallInt);
begin
 GroupSotrudNo:=fGroupSotrudNo;
end;

destructor TNodeData.Destroy;
begin
 inherited Destroy;
end;

constructor TNodeData.Create(fTipNode,fGroupSotrudNo,fSotrudNo,fCompanyNo,fTovarNo:SmallInt);
begin
 TipNode:=fTipNode;
 GroupSotrudNo:=fGroupSotrudNo;
 SotrudNo:=fSotrudNo;
 CompanyNo:=fCompanyNo;
 TovarNo:=fTovarNo;
end;

procedure TfmPlanSaleReport.acStartExecute(Sender: TObject);
var
 RootNode,AgentGroupNode,AgentNode,CompanyNode:TTreeNode;
 PrevGroupSotrudName,PrevSotrudName,PrevCompanyName:string;
 i:integer;
begin
 for i:=0 to TreeView1.Items.Count-1 do
  begin
   if Assigned(TreeView1.Items[i].Data) then
    TNodeData(TreeView1.Items[i].Data).Free;
  end;

 TreeView1.Items.Clear; 


 if clbGroupSotrud.Visible then
  clbGroupSotrudExit(nil);

 PeriodName:=cbMonth.Text+' '+seYear.Text;

 spPlanSaleReport.Close;
 DatePlan:=EncodeDate(seYear.Value,cbMonth.ItemIndex+1,01);
 spPlanSaleReport.ParamByName('@DatePlan').AsDate:=DatePlan;
 spPlanSaleReport.ParamByName('@GroupsSotrud').AsString:=GroupsSotrud;
 spPlanSaleReport.Open;
 spPlanSaleReport.DisableConstraints;

 mdPlanSaleSotrud.DisableControls;
 mdPlanSaleSotrud.Close;
 mdPlanSaleSotrud.Open;

 mdPlanSaleCompany.DisableControls;
 mdPlanSaleCompany.Close;
 mdPlanSaleCompany.Open;

 mdPlanSaleGroupCompany.DisableControls;
 mdPlanSaleGroupCompany.Close;
 mdPlanSaleGroupCompany.Open;

 mdPrint0.Close;
 mdPrint0.Open;

 mdSotruds.Close;
 mdSotruds.Open;
 mdSotruds.DisableControls;

 mdCompanyOnSotrud.Close;
 mdCompanyOnSotrud.Open;
 mdCompanyOnSotrud.DisableControls;

 spPlanSaleReportDetailSotrudTovar.Close;

 TreeView1.Items.BeginUpdate;
 TreeView1.Items.Clear;
 AgentGroupNode:=nil;
 AgentNode:=nil;
 RootNode:=TreeView1.Items.AddObjectFirst(nil,PeriodName,TNodeData.Create(0,0,0,0,0));
 RootNode.SelectedIndex:=1;
 RootNode.ImageIndex:=1;
 PrevGroupSotrudName:='@@##';
 PrevCompanyName:='@#@#';


 while not spPlanSaleReport.Eof do
  begin
   //По группам агентов
   if mdPlanSaleSotrud.Locate('GroupSotrudName',spPlanSaleReportGroupSotrudName.AsString,[]) then
    mdPlanSaleSotrud.Edit
   else
    begin
     mdPlanSaleSotrud.Append;
    end;
   mdPlanSaleSotrudGroupSotrudName.AsString:=spPlanSaleReportGroupSotrudName.AsString;
   mdPlanSaleSotrudSummaPred.AsCurrency:=mdPlanSaleSotrudSummaPred.AsCurrency+spPlanSaleReportSummaPred.AsCurrency;
   mdPlanSaleSotrudSummaPlan.AsCurrency:=mdPlanSaleSotrudSummaPlan.AsCurrency+spPlanSaleReportSummaPlan.AsCurrency;
   mdPlanSaleSotrudSummaCurr.AsCurrency:=mdPlanSaleSotrudSummaCurr.AsCurrency+spPlanSaleReportSummaCurr.AsCurrency;
   mdPlanSaleSotrud.Post;
   //По производителям
   if mdPlanSaleCompany.Locate('CompanyName',spPlanSaleReportCompanyName.AsString,[]) then
    mdPlanSaleCompany.Edit
   else
    mdPlanSaleCompany.Append;

   mdPlanSaleCompanyCompanyName.AsString:=spPlanSaleReportCompanyName.AsString;
   mdPlanSaleCompanySummaPrev.AsCurrency:=mdPlanSaleCompanySummaPrev.AsCurrency+spPlanSaleReportSummaPred.AsCurrency;
   mdPlanSaleCompanySummaPlan.AsCurrency:=mdPlanSaleCompanySummaPlan.AsCurrency+spPlanSaleReportSummaPlan.AsCurrency;
   mdPlanSaleCompanySummaCurr.AsCurrency:=mdPlanSaleCompanySummaCurr.AsCurrency+spPlanSaleReportSummaCurr.AsCurrency;
   mdPlanSaleCompany.Post;

   //группы производителей
   if mdPlanSaleGroupCompany.Locate('CompanyGroupName',spPlanSaleReportCompanyGroupName.AsString,[]) then
    mdPlanSaleGroupCompany.Edit
   else
    mdPlanSaleGroupCompany.Append;

   mdPlanSaleGroupCompanyCompanyGroupName.AsString:=spPlanSaleReportCompanyGroupName.AsString;
   mdPlanSaleGroupCompanySummaPrev.AsCurrency:=mdPlanSaleGroupCompanySummaPrev.AsCurrency+spPlanSaleReportSummaPred.AsCurrency;
   mdPlanSaleGroupCompanySummaPlan.AsCurrency:=mdPlanSaleGroupCompanySummaPlan.AsCurrency+spPlanSaleReportSummaPlan.AsCurrency;
   mdPlanSaleGroupCompanySummaCurr.AsCurrency:=mdPlanSaleGroupCompanySummaCurr.AsCurrency+spPlanSaleReportSummaCurr.AsCurrency;
   mdPlanSaleGroupCompanyKolPred.AsCurrency:=mdPlanSaleGroupCompanyKolPred.AsCurrency+spPlanSaleReportKolPred.AsCurrency;
   mdPlanSaleGroupCompanyKolPlan.AsCurrency:=mdPlanSaleGroupCompanyKolPlan.AsCurrency+spPlanSaleReportKolPlan.AsCurrency;
   mdPlanSaleGroupCompanyKolCurr.AsCurrency:=mdPlanSaleGroupCompanyKolCurr.AsCurrency+spPlanSaleReportKolCurr.AsCurrency;
   mdPlanSaleGroupCompany.Post;

   //Агенты
   if mdSotruds.Locate('SotrudNo',spPlanSaleReportSotrudNo.AsInteger,[]) then
    mdSotruds.Edit
   else
    mdSotruds.Append;

   mdSotrudsSotrudName.AsString:=spPlanSaleReportSotrudName.AsString;
   mdSotrudsSotrudNo.AsInteger:=spPlanSaleReportSotrudNo.AsInteger;
   mdSotrudsGroupSotrudNo.AsInteger:=spPlanSaleReportGroupSotrudNo.AsInteger;
   mdSotrudsSummaPrev.AsCurrency:=mdSotrudsSummaPrev.AsCurrency+spPlanSaleReportSummaPred.AsCurrency;
   mdSotrudsSummaPlan.AsCurrency:=mdSotrudsSummaPlan.AsCurrency+spPlanSaleReportSummaPlan.AsCurrency;
   mdSotrudsSummaCurr.AsCurrency:=mdSotrudsSummaCurr.AsCurrency+spPlanSaleReportSummaCurr.AsCurrency;
   mdSotruds.Post;

   //Компании по агентам
   if mdCompanyOnSotrud.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[]) then
    mdCompanyOnSotrud.Edit
   else
    mdCompanyOnSotrud.Append;

   mdCompanyOnSotrudSotrudNo.AsInteger:=spPlanSaleReportSotrudNo.AsInteger;
   mdCompanyOnSotrudCompanyNo.AsInteger:=spPlanSaleReportCompanyNo.AsInteger;
   mdCompanyOnSotrudCompanyName.AsString:=spPlanSaleReportCompanyName.AsString;
   mdCompanyOnSotrudSummaPred.AsCurrency:=mdCompanyOnSotrudSummaPred.AsCurrency+spPlanSaleReportSummaPred.AsCurrency;
   mdCompanyOnSotrudSummaPlan.AsCurrency:=mdCompanyOnSotrudSummaPlan.AsCurrency+spPlanSaleReportSummaPlan.AsCurrency;
   mdCompanyOnSotrudSummaCurr.AsCurrency:=mdCompanyOnSotrudSummaCurr.AsCurrency+spPlanSaleReportSummaCurr.AsCurrency;
   mdCompanyOnSotrud.Post;

   //печать группы производителей->группы агентов
   if mdPrint0.Locate('CompanyGroupName;GroupSotrudName',VarArrayOf([spPlanSaleReportCompanyGroupName.AsString,spPlanSaleReportGroupSotrudName.AsString]),[]) then
    mdPrint0.Edit
   else
    mdPrint0.Append;

   mdPrint0CompanyGroupName.AsString:=spPlanSaleReportCompanyGroupName.AsString;
   mdPrint0GroupSotrudName.AsString:=spPlanSaleReportGroupSotrudName.AsString;
   mdPrint0SummaCurr.AsCurrency:=mdPrint0SummaCurr.AsCurrency+spPlanSaleReportSummaCurr.AsCurrency;
   mdPrint0SummaPlan.AsCurrency:=mdPrint0SummaPlan.AsCurrency+spPlanSaleReportSummaPlan.AsCurrency;
   mdPrint0SummaPred.AsCurrency:=mdPrint0SummaPred.AsCurrency+spPlanSaleReportSummaPred.AsCurrency;

   mdPrint0KolPred.AsCurrency:=mdPrint0KolPred.AsCurrency+spPlanSaleReportKolPred.AsCurrency;
   mdPrint0KolPlan.AsCurrency:=mdPrint0KolPlan.AsCurrency+spPlanSaleReportKolPlan.AsCurrency;
   mdPrint0KolCurr.AsCurrency:=mdPrint0KolCurr.AsCurrency+spPlanSaleReportKolCurr.AsCurrency;
   mdPrint0.Post;

   {**************************************************************
    *                    TreeView                                *
    **************************************************************}

   if spPlanSaleReportGroupSotrudName.AsString<>PrevGroupSotrudName then
    begin
     AgentGroupNode:=TreeView1.Items.AddChildObject(RootNode,spPlanSaleReportGroupSotrudName.AsString,TNodeData.Create(1,spPlanSaleReportGroupSotrudNo.AsInteger,0,0,0));
     PrevGroupSotrudName:=spPlanSaleReportGroupSotrudName.AsString;
    end;

   if spPlanSaleReportSotrudName.AsString<>PrevSotrudName then
    begin
     AgentNode:=TreeView1.Items.AddChildObject(AgentGroupNode,spPlanSaleReportSotrudName.AsString,TNodeData.Create(2,0,spPlanSaleReportSotrudNo.AsInteger,0,0));
     PrevSotrudName:=spPlanSaleReportSotrudName.AsString;
     PrevCompanyName:='@#@#';
    end;

   if spPlanSaleReportCompanyName.AsString<>PrevCompanyName then
    begin
     CompanyNode:=TreeView1.Items.AddChildObject(AgentNode,spPlanSaleReportCompanyName.AsString,TNodeData.Create(3,0,spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger,0));
     CompanyNode.HasChildren:=True;
     PrevCompanyName:=spPlanSaleReportCompanyName.AsString;
    end;

   spPlanSaleReport.Next;
  end;
 mdPlanSaleSotrud.SortOnFields('GroupSotrudName');
 mdPlanSaleSotrud.EnableControls;

 mdPlanSaleCompany.SortOnFields('CompanyName');
 mdPlanSaleCompany.EnableControls;

 mdPlanSaleGroupCompany.SortOnFields('CompanyGroupName');
 mdPlanSaleGroupCompany.EnableControls;

 mdPrint0.SortOnFields('CompanyGroupName;GroupSotrudName');
 mdPrint0.EnableControls;

 mdSotruds.SortOnFields('SotrudName');
 mdSotruds.EnableControls;

 mdCompanyOnSotrud.SortOnFields('SotrudNo;CompanyName');
 mdCompanyOnSotrud.EnableControls;

 //spPlanSaleReport.Close;
 spPlanSaleReport.EnableControls;

 TreeView1.Items.EndUpdate;
 TreeView1.SetFocus;
end;

procedure TfmPlanSaleReport.acExitExecute(Sender: TObject);
begin
 fmPlanSaleReport.Close;
end;

procedure TfmPlanSaleReport.cbGroupSotrudButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbGroupSotrud.Width:=cbGroupSotrud.Width;
 clbGroupSotrud.Height:=225;
 P.x:=0;
 P.y:=cbGroupSotrud.Height;
 clbGroupSotrud.Left:=fmPlanSaleReport.ScreenToClient(cbGroupSotrud.ClientToScreen(P)).x;
 clbGroupSotrud.Top:=fmPlanSaleReport.ScreenToClient(cbGroupSotrud.ClientToScreen(P)).y;
 clbGroupSotrud.Ctl3D:=False;
 clbGroupSotrud.Show;
 clbGroupSotrud.SetFocus;
end;

procedure TfmPlanSaleReport.clbGroupSotrudExit(Sender: TObject);
var
 i:integer;
begin
 clbGroupSotrud.Visible:=False;
 GroupsSotrud:='';
 cbGroupSotrud.Text:='';
 for i:=0 to clbGroupSotrud.Items.Count-1 do
  begin
   if clbGroupSotrud.Checked[i] then
    begin
     GroupsSotrud:=GroupsSotrud+IntToStr(TGroupSotrudItem(clbGroupSotrud.Items.Objects[i]).GroupSotrudNo)+',';
     cbGroupSotrud.Text:=cbGroupSotrud.Text+clbGroupSotrud.Items[i]+',';
    end
  end;
 if Length(GroupsSotrud)>0 then
  begin
   GroupsSotrud:='('+GroupsSotrud;
   GroupsSotrud[Length(GroupsSotrud)]:=')';
  end;

end;

procedure TfmPlanSaleReport.clbGroupSotrudKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbGroupSotrud.Items.Count-1 do
                clbGroupSotrud.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbGroupSotrud.Items.Count-1 do
                clbGroupSotrud.Checked[i]:=True;
              end;
  VK_RETURN  :begin
               fmPlanSaleReport.SelectNext(clbGroupSotrud,True,True); //потеря фокуса
              end;
 end;
end;

procedure TfmPlanSaleReport.acPrint0Execute(Sender: TObject);
begin
 frxReport1.LoadFromFile(Data.PathFR3+'PlanSotrudCompany3_.fr3');
 frxReport1.ShowReport();
end;

procedure TfmPlanSaleReport.mdPrint0CalcFields(DataSet: TDataSet);
begin
 if mdPrint0SummaPlan.AsCurrency<>0 then
  mdPrint0PercentSumma.AsCurrency:=(mdPrint0SummaCurr.AsCurrency/mdPrint0SummaPlan.AsCurrency)*100;

 if mdPrint0KolPlan.AsCurrency<>0 then
  mdPrint0PercentKol.AsCurrency:=(mdPrint0KolCurr.AsCurrency/mdPrint0KolPlan.AsCurrency)*100;
end;

procedure TfmPlanSaleReport.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
if varName='RepTitle' then
 Value:='Выполнение плана на '+cbMonth.Text+' '+seYear.Text+'г.';
end;

procedure TfmPlanSaleReport.acPrint1Execute(Sender: TObject);
begin
 frxReport1.LoadFromFile(Data.PathFR3+'PlanSotrudCompany1_.fr3',True);
 frxReport1.ShowReport();
end;

procedure TfmPlanSaleReport.TreeView1Change(Sender: TObject;
  Node: TTreeNode);
var
 i:integer;
begin
 if Assigned(Node.Data) then
  begin
   if TNodeData(Node.Data).TipNode=0 then
    PageControl1.ActivePage:=tsGroupSotrud;

   if TNodeData(Node.Data).TipNode=1 then //Группа
    begin
     mdSotruds.Filtered:=False;
     CurrGroupSotrudNo:=TNodeData(Node.Data).GroupSotrudNo;
     mdSotruds.Filtered:=True;
     PageControl1.ActivePage:=tsAgent;
    end;

   if TNodeData(Node.Data).TipNode=2 then //Агент
    begin
     mdCompanyOnSotrud.Filtered:=False;
     CurrSotrudNo:=TNodeData(Node.Data).SotrudNo;
     mdCompanyOnSotrud.Filtered:=True;
     PageControl1.ActivePage:=tsCompanyOnSotrud;
    end;

   if TNodeData(Node.Data).TipNode=3 then  //Агент+Производитель
    begin
     TreeView1.Items.BeginUpdate;
     for i:=0 to Node.Count-1 do
      begin
       if Assigned(Node.Item[i].Data) then
       TNodeData(Node.Item[i].Data).Free;
      end;
     Node.DeleteChildren;
     spPlanSaleReportDetailSotrudCompany.Close;
     spPlanSaleReportDetailSotrudCompany.ParamByName('@DatePlan').AsDate:=DatePlan;
     spPlanSaleReportDetailSotrudCompany.ParamByName('@SotrudNo').AsInteger:=TNodeData(Node.Data).SotrudNo;
     spPlanSaleReportDetailSotrudCompany.ParamByName('@CompanyNo').AsInteger:=TNodeData(Node.Data).CompanyNo;
     spPlanSaleReportDetailSotrudCompany.Open;

     while not spPlanSaleReportDetailSotrudCompany.Eof do
      begin
       TreeView1.Items.AddChildObject(Node,spPlanSaleReportDetailSotrudCompanyNameTovar.AsString,TNodeData.Create(4,0,TNodeData(Node.Data).SotrudNo,TNodeData(Node.Data).CompanyNo,spPlanSaleReportDetailSotrudCompanyTovarNo.Asinteger));
       spPlanSaleReportDetailSotrudCompany.Next;
      end;
     TreeView1.Items.EndUpdate;
     PageControl1.ActivePage:=tsTovarOnSotrud;
    end;

   if TNodeData(Node.Data).TipNode=4 then
    begin
     spPlanSaleReportDetailSotrudTovar.Close;
     spPlanSaleReportDetailSotrudTovar.ParamByName('@DatePlan').AsDate:=DatePlan;
     spPlanSaleReportDetailSotrudTovar.ParamByName('@SotrudNo').AsInteger:= TNodeData(Node.Data).SotrudNo;
     spPlanSaleReportDetailSotrudTovar.ParamByName('@TovarNo').AsInteger:= TNodeData(Node.Data).TovarNo;
     spPlanSaleReportDetailSotrudTovar.Open;

     PageControl1.ActivePage:=tsPostAddress;
    end;

  end;
end;

procedure TfmPlanSaleReport.mdSotrudsFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=mdSotrudsGroupSotrudNo.AsInteger=CurrGroupSotrudNo;
end;

procedure TfmPlanSaleReport.mdCompanyOnSotrudFilterRecord(
  DataSet: TDataSet; var Accept: Boolean);
begin
 Accept:=mdCompanyOnSotrudSotrudNo.AsInteger=CurrSotrudNo;
end;

procedure TfmPlanSaleReport.FormDestroy(Sender: TObject);
var
 i:integer;
begin
 for i:=0 to TreeView1.Items.Count-1 do
  begin
   if Assigned(TreeView1.Items[i].Data) then
    TNodeData(TreeView1.Items[i].Data).Free;
  end;
end;

procedure TfmPlanSaleReport.ToolButton6Click(Sender: TObject);
var
 CurrentGrid:TDBGrid;
 i:integer;
 RepTitle2:string;
 Node:TTreeNode;
begin
 Node:=TreeView1.Selected;
 while Node<>nil do
  begin
   RepTitle2:=Node.Text+'->'+RepTitle2;
   Node:=Node.Parent;
  end;

 CurrentGrid:=nil;
 if PageControl1.ActivePageIndex<>-1 then
  begin
   for i:=0 to PageControl1.ActivePage.ControlCount-1 do
    begin
     if PageControl1.ActivePage.Controls[i] is TDBGrid then
      CurrentGrid:=TDBGrid(PageControl1.ActivePage.Controls[i]);
    end;
   PrintToFr3(CurrentGrid,fmPlanSaleReport.Caption,RepTitle2);
  end;
end;

procedure TfmPlanSaleReport.acPrint2Execute(Sender: TObject);
var
 i:integer;
begin
 i:=SelectItem('Печать',['Полный список','Только запланированные позиции']);
 spPlanSaleReportDetailSotrud.Close;
 spPlanSaleReportDetailSotrud.ParamByName('@DatePlan').AsDate:=DatePlan;
 spPlanSaleReportDetailSotrud.ParamByName('@SotrudNo').AsInteger:=CurrSotrudNo;
 spPlanSaleReportDetailSotrud.Open;
 spPlanSaleReportDetailSotrud.Filtered:=(i=1);
 frxReport2.LoadFromFile(Data.PathFR3+'PlanSotrudCompany5.fr3',True);
 frxReport2.ShowReport();
 spPlanSaleReportDetailSotrud.Close;
end;

procedure TfmPlanSaleReport.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acPrint2.Enabled:=CurrSotrudNo<>0;
end;

procedure TfmPlanSaleReport.frxReport2GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='RepTitle' then
  begin
   dmDataModule.quWork.Close;
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select SotrudName from Sotrud where SotrudNo=:SotrudNo');
   dmDataModule.quWork.ParamByName('SotrudNo').AsInteger:=CurrSotrudNo;
   dmDataModule.quWork.Open;
   Value:=fmPlanSaleReport.Caption+' '+dmDataModule.quWork.FieldByName('SotrudName').AsString;
   dmDataModule.quWork.Close;
  end;
end;

procedure TfmPlanSaleReport.spPlanSaleReportDetailSotrudFilterRecord(
  DataSet: TDataSet; var Accept: Boolean);
begin
 Accept:=spPlanSaleReportDetailSotrudKolPlan.AsCurrency<>0;
end;

procedure TfmPlanSaleReport.acPrint3Execute(Sender: TObject);
Var Pos,Toch:string;
    y,m,d:Word;
    y2,m2,d2:word;
begin
 spPlanSaleReport.First;
 mdSotrudCompany.Close;
 mdSotrudCompany.Open;
 Pos:=',';
 Toch:=',';
 KolPos.Close;
 KolPosTek.Close;
 KolToch.Close;
 KolTochTek.Close;
 KolPos.ParamByName('Year').AsInteger:=seYear.Value;
 KolPos.ParamByName('Month').AsInteger:=cbMonth.ItemIndex+1;
 KolToch.ParamByName('Year').AsInteger:=seYear.Value;
 KolToch.ParamByName('Month').AsInteger:=cbMonth.ItemIndex+1;
 KolPosTek.ParamByName('Year').AsInteger:=seYear.Value;
 KolPosTek.ParamByName('Month').AsInteger:=cbMonth.ItemIndex+1;
 KolTochTek.ParamByName('Year').AsInteger:=seYear.Value;
 KolTochTek.ParamByName('Month').AsInteger:=cbMonth.ItemIndex+1;
 KolPos.Open;
 KolPosTek.Open;
 KolToch.Open;
 KolTochTek.Open;
 quCountZakrPost.Close;
 quCountZakrPost.Open;
 DecodeDate(Now,y,m,d);
 if cbMonth.ItemIndex=11 then
 Begin
  y2:=seYear.Value+1;
  m2:=1;
 end
 else
 Begin
  Y2:=seYear.Value;
  m2:=cbMonth.ItemIndex+2;
 end;
 DecodeDate(EncodeDate(y2,m2,1)-1,y2,m2,d2);
 while not(spPlanSaleReport.Eof) do
 begin
  if not(mdSotrudCompany.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[])) then
  Begin
   mdSotrudCompany.Append;
   mdSotrudCompanySotrudNo.AsInteger:=spPlanSaleReportSotrudNo.AsInteger;
   mdSotrudCompanySotrudName.AsString:=spPlanSaleReportSotrudName.AsString;
   if quCountZakrPost.Locate('SotrudNo',spPlanSaleReportSotrudNo.AsInteger,[]) then
    mdSotrudCompanyKolZakrPost.AsInteger:=quCountZakrPostC.AsInteger;
   mdSotrudCompanyCompanyNo.AsInteger:=spPlanSaleReportCompanyNo.AsInteger;
   mdSotrudCompanyCompanyName.AsString:=spPlanSaleReportCompanyName.AsString;
   mdSotrudCompanyPlSumma.AsCurrency:=spPlanSaleReportSummaPlan.AsCurrency;
   mdSotrudCompanyPlKol.AsInteger:=spPlanSaleReportKolPlan.AsInteger;
   if KolPos.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[]) then
    mdSotrudCompanyPlKolPos.AsInteger:=KolPosKolPos.AsInteger;
   if KolToch.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[]) then
    mdSotrudCompanyPlKolToch.AsInteger:=KolTochKolToch.AsInteger;
   mdSotrudCompanyTekSumma.AsCurrency:=spPlanSaleReportSummaCurr.AsCurrency;
   mdSotrudCompanyTekKol.AsInteger:=spPlanSaleReportKolCurr.AsInteger;
   if KolPosTek.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[]) then
    mdSotrudCompanyTekKolPos.AsInteger:=KolPosTekKolPos.AsInteger;
   if KolTochTek.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[]) then
    mdSotrudCompanyTekKolToch.AsInteger:=KolTochTekKolToch.AsInteger;
   if spPlanSaleReportSummaPlan.AsCurrency<>0 then
    mdSotrudCompanyPersSumma.AsCurrency:=(spPlanSaleReportSummaCurr.AsCurrency/spPlanSaleReportSummaPlan.AsCurrency)*100;
   if spPlanSaleReportKolPlan.asCurrency<>0 then
    mdSotrudCompanyPersKol.AsCurrency:=(spPlanSaleReportKolCurr.AsCurrency/spPlanSaleReportKolPlan.asCurrency)*100;
   if KolPos.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[])
      then
      if KolPosTek.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[])
         then
         if KolPosKolPos.AsInteger<>0 then
            mdSotrudCompanyPersKolPos.AsCurrency:=(KolPosTekKolPos.AsInteger/KolPosKolPos.AsInteger)*100
         else
            mdSotrudCompanyPersKolPos.AsCurrency:=100;
   if KolToch.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[])
      then
      if KolTochTek.Locate('SotrudNo;CompanyNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyNo.AsInteger]),[])
         then
          if KolTochKolToch.AsInteger<>0 then
             mdSotrudCompanyPersKolToch.AsCurrency:=(KolTochTekKolToch.AsInteger/KolTochKolToch.AsInteger)*100
          else
             mdSotrudCompanyPersKolToch.AsCurrency:=100;
   if (Y=seYear.Value) and (m=cbMonth.ItemIndex+1) then
   if ((d2-d)<>0) then
   Begin
    mdSotrudCompanyNeadKol.AsCurrency:=((mdSotrudCompanyPlKol.AsCurrency-mdSotrudCompanyTekKol.AsCurrency)/(d2-d));
    mdSotrudCompanyNeadSum.AsCurrency:=((mdSotrudCompanyPlSumma.AsCurrency-mdSotrudCompanyTekSumma.AsCurrency)/(d2-d));
   end;
   mdSotrudCompany.Post;
  end;
  spPlanSaleReport.Next;
 end;    // while
 mdSotrudCompany.SortOnFields('SotrudName;CompanyName');
 frxReport3.LoadFromFile(PathFR3+'PlanSaleSotrudCompany.fr3');
 frxReport3.ShowReport(true);
end;

end.
