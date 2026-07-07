unit PlanSaleReport1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, DB, RxMemDS, Buttons, 
  Grids, DBGridEh, StdCtrls, RXSpin, CheckLst, cxGraphics, cxControls,
  Mask, ToolEdit, DBTables, ActnList, ToolWin, Menus, frxClass, frxDBSet,
  RxQuery;

type
  TfmPlanSaleReport1 = class(TForm)
    Splitter1: TSplitter;
    PageControl1: TPageControl;
    TSAgentu: TTabSheet;
    TSGroupAgent: TTabSheet;
    TSBrendu: TTabSheet;
    TSPost: TTabSheet;
    DBGridAgent: TDBGridEh;
    DBGridEh2: TDBGridEh;
    DBGridEh3: TDBGridEh;
    DBGridEh4: TDBGridEh;
    rxmdAgents: TRxMemoryData;
    rxmdGroupAgent: TRxMemoryData;
    rxmdGroupAgentGroupSotrudName: TStringField;
    rxmdCompany: TRxMemoryData;
    rxmdCompanyCompanyGroupName: TStringField;
    clbGroupAgent: TCheckListBox;
    rxmdGroupAgentSummaPred: TFloatField;
    rxmdGroupAgentSummaPlan: TFloatField;
    rxmdGroupAgentSummaCurr: TFloatField;
    rxmdAgentsSummaPred: TFloatField;
    rxmdAgentsSummaPlan: TFloatField;
    rxmdAgentsSummaCurr: TFloatField;
    rxmdCompanySummaPred: TFloatField;
    rxmdCompanySummaPlan: TFloatField;
    rxmdCompanySummaCurr: TFloatField;
    spPlanSaleReport: TStoredProc;
    quGroupSotrud: TRxQuery;
    spCompanyPlan: TStoredProc;
    rxmdPostAdress: TRxMemoryData;
    rxmdPostAdressName: TStringField;
    rxmdPostAdressAddress: TStringField;
    rxmdPostAdressCompanyGroupName: TStringField;
    rxmdPostAdressSummaPlan: TFloatField;
    rxmdPostAdressSummaCurr: TFloatField;
    Tree: TTreeView;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    cbMonth: TComboBox;
    ToolButton1: TToolButton;
    seYear: TRxSpinEdit;
    ActionList1: TActionList;
    acStart: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    acClose: TAction;
    ToolButton5: TToolButton;
    cbGroupSotrud: TComboEdit;
    ToolButton6: TToolButton;
    acPrint: TAction;
    ToolButton4: TToolButton;
    PopupMenu1: TPopupMenu;
    frxDBset: TfrxDBDataset;
    quGroupSotrudGroupSotrudNo: TSmallintField;
    quGroupSotrudGroupSotrudName: TStringField;
    quWork: TQuery;
    spPlanSaleReportName: TStringField;
    spPlanSaleReportAddress: TStringField;
    spPlanSaleReportSotrudNo: TSmallintField;
    spPlanSaleReportCompanyGroupNo: TSmallintField;
    spPlanSaleReportPostNo: TSmallintField;
    spPlanSaleReportAddressNo: TSmallintField;
    spPlanSaleReportSotrudName: TStringField;
    spPlanSaleReportSummaPred: TBCDField;
    spPlanSaleReportKolPosPred: TIntegerField;
    spPlanSaleReportSummaCurr: TBCDField;
    spPlanSaleReportKolPosCurr: TIntegerField;
    spPlanSaleReportSummaPlan: TBCDField;
    spPlanSaleReportKolPosPlan: TIntegerField;
    spPlanSaleReportCompanyGroupName: TStringField;
    rxmdAgentsGroupSotrudNo: TSmallintField;
    spPlanSaleReportSotrudGroupNo: TSmallintField;
    rxmdGroupAgentGroupSotrudNo: TSmallintField;
    spPlanSaleReportGroupSotrudName: TStringField;
    rxmdAgentsSotrudName: TStringField;
    dsGroupAgent: TDataSource;
    dsAgents: TDataSource;
    rxmdAgentsSotrudNo: TSmallintField;
    dsCompany: TDataSource;
    rxmdCompanyCompanyGroupNo: TSmallintField;
    rxmdCompanySotrudNo: TSmallintField;
    dsPostAddressPost: TDataSource;
    rxmdPostAddressPost: TRxMemoryData;
    rxmdPostAddressPostSotrudNo: TSmallintField;
    rxmdPostAddressPostCompanyGroupNo: TSmallintField;
    rxmdPostAddressPostSummaPred: TBCDField;
    rxmdPostAddressPostSummaCurr: TBCDField;
    rxmdPostAddressPostSummaPlan: TBCDField;
    rxmdPostAddressPostName: TStringField;
    rxmdPostAddressPostAddress: TStringField;
    rxmdPostAddressPostKolPosPlan: TIntegerField;
    rxmdPostAddressPostKolPosPred: TIntegerField;
    rxmdPostAddressPostKolPosCurr: TIntegerField;
    frxReport1: TfrxReport;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TreeChange(Sender: TObject; Node: TTreeNode);
    procedure rxmdPostAdressFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure acStartExecute(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure cbGroupSotrudButtonClick(Sender: TObject);
    procedure clbGroupAgentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure clbGroupAgentExit(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure rxmdAgentsFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure rxmdCompanyFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure rxmdPostAddressPostFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure acPrintExecute(Sender: TObject);
  private
    { Private declarations }
   GroupSotrud:string;
   CurrGroupSotrudNo,CurrSotrudNo,CurrCompanyGroupNo:SmallInt;
   PeriodName,CompanyName,RepTitle:string;
  public
    { Public declarations }
  end;

var
  fmPlanSaleReport1: TfmPlanSaleReport1;
  procedure PlanSaleRepot1;
implementation



uses data, PrintUniversalUnit, ObjectForRet;

{$R *.dfm}

type
  TNodeData =class(TObject)
   TipNode       : SmallInt;
   GroupSotrudNo : SmallInt;
   SotrudNo      : SmallInt;
   CompanyGroupNo: SmallInt;
   constructor Create(fTipNode,fGroupSotrudNo,fSotrudNo,fCompanyGroupNo:SmallInt);
end;

procedure PlanSaleRepot1;
var
 i: integer;
 Year,Month,Day:word;
begin
 fmPlanSaleReport1:=TfmPlanSaleReport1.Create(Application);
 try
 with fmPlanSaleReport1 do
  begin
   DecodeDate(Date(),Year,Month,Day);
   cbMonth.ItemIndex:=Month-1;
   seYear.Value:=Year;
   for i:=0 to PageControl1.PageCount-1 do
    begin
     PageControl1.Pages[i].TabVisible:=false;
    end;
   quWork.SQL.Clear;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Groups from Users where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=data.UserNo;
   quWork.Open;
   if quWork.FieldByName('Groups').AsString='' then
    quGroupSotrud.MacroByName('_where').AsString:='0=0'
   else
    quGroupSotrud.MacroByName('_where').AsString:='GroupSotrudNo in '+quWork.FieldByName('Groups').AsString;
   quWork.Close;
   quGroupSotrud.Open;
   clbGroupAgent.Items.Clear;
   cbGroupSotrud.Text:='';
   quGroupSotrud.First;
   while not quGroupSotrud.Eof do
    begin
     i:=clbGroupAgent.Items.AddObject(quGroupSotrudGroupSotrudName.AsString,TGroupSotrud.Create(quGroupSotrudGroupSotrudNo.AsInteger,quGroupSotrudGroupSotrudName.AsString));
     clbGroupAgent.Checked[i]:=True;
     quGroupSotrud.Next;
    end;
   quGroupSotrud.Close;
   clbGroupAgentExit(nil);

   fmPlanSaleReport1.ShowModal;
  end;
 finally
 fmPlanSaleReport1.Free;
 end
end;

constructor TNodeData.Create(fTipNode,fGroupSotrudNo,fSotrudNo,fCompanyGroupNo:SmallInt);
begin
 TipNode:=fTipNode;
 GroupSotrudNo:=fGroupSotrudNo;
 SotrudNo:=fSotrudNo;
 CompanyGroupNo:=fCompanyGroupNo;
end;

procedure TfmPlanSaleReport1.acStartExecute(Sender: TObject);
var
 RootNode,AgentGroupNode,AgentNode,CompanyNode:TTreeNode;
 PrevGroupSotrudName,PrevSotrudName,PrevCompanyName:string;
begin
 Screen.Cursor:=crHourGlass;
 if clbGroupAgent.Visible then clbGroupAgentExit(Sender);

 PeriodName:=cbMonth.Text+' '+seYear.Text;

 Application.ProcessMessages;
 spCompanyPlan.Close;
 spCompanyPlan.ParamByName('@DatePlan').AsDate:=EncodeDate(StrToInt(seYear.Text),cbMonth.ItemIndex+1,01);
 spCompanyPlan.Open;

 spPlanSaleReport.Close;
 spPlanSaleReport.ParamByName('@DatePlan').AsDate:=EncodeDate(StrToInt(seYear.Text),cbMonth.ItemIndex+1,01);
 spPlanSaleReport.ParamByName('@GroupsSotrud').AsString:=GroupSotrud;
 spPlanSaleReport.Open;

 Tree.Items.Clear;
 rxmdGroupAgent.Filtered:=false;
 rxmdAgents.Filtered:=false;
 rxmdPostAdress.Filtered:=false;

 rxmdPostAdress.Close;
 rxmdPostAdress.Open;

 rxmdGroupAgent.Close;
 rxmdGroupAgent.Open;

 rxmdAgents.Close;
 rxmdAgents.Open;

 rxmdCompany.Close;
 rxmdCompany.Open;

 rxmdPostAddressPost.Close;
 rxmdPostAddressPost.Open;
 rxmdPostAddressPost.LoadFromDataSet(spPlanSaleReport,0,lmAppend);


 {Adress and Name Post}
  While Not spCompanyPlan.Eof do
       begin
       rxmdPostAdress.Append;
       rxmdPostAdress.FieldByName('Name').Value:=spCompanyPlan.FieldValues['Name'];
       rxmdPostAdress.Post;
       rxmdPostAdress.Edit;
       rxmdPostAdress.FieldByName('Address').Value:=spCompanyPlan.FieldValues['Address'];
       rxmdPostAdress.FieldByName('CompanyGroupName').Value:=spCompanyPlan.FieldValues['CompanyGroupName'];
       rxmdPostAdress.FieldByName('SummaPlan').Value:=spCompanyPlan.FieldValues['SummaPlan'];
       rxmdPostAdress.FieldByName('SummaCurr').Value:=spCompanyPlan.FieldValues['SummaCurr'];
       rxmdPostAdress.Post;
       spCompanyPlan.Next;
       end;

 Tree.Items.BeginUpdate;
 Tree.Items.Clear;
 AgentGroupNode:=nil;
 AgentNode:=nil;
 RootNode:=Tree.Items.AddObjectFirst(nil,PeriodName,TNodeData.Create(0,0,0,0));
 RootNode.SelectedIndex:=1;
 RootNode.ImageIndex:=1;
 PrevGroupSotrudName:='@@##';
 PrevCompanyName:='@#@#';

 spPlanSaleReport.First;
 while not spPlanSaleReport.Eof do
  begin
   {группы агентов}
   if rxmdGroupAgent.Locate('GroupSotrudNo',spPlanSaleReportSotrudGroupNo.AsInteger,[]) then
    begin
     rxmdGroupAgent.Edit
    end
   else
    begin
     rxmdGroupAgent.Append;
    end;
   rxmdGroupAgentGroupSotrudNo.AsInteger:=spPlanSaleReportSotrudGroupNo.AsInteger;
   rxmdGroupAgentGroupSotrudName.AsString:=spPlanSaleReportGroupSotrudName.AsString;
   rxmdGroupAgentSummaPred.AsCurrency:=rxmdGroupAgentSummaPred.AsCurrency+spPlanSaleReportSummaPred.AsCurrency;
   rxmdGroupAgentSummaPlan.AsCurrency:=rxmdGroupAgentSummaPlan.AsCurrency+spPlanSaleReportSummaPlan.AsCurrency;
   rxmdGroupAgentSummaCurr.AsCurrency:=rxmdGroupAgentSummaCurr.AsCurrency+spPlanSaleReportSummaCurr.AsCurrency;
   rxmdGroupAgent.Post;

   if rxmdAgents.Locate('SotrudNo',spPlanSaleReportSotrudNo.AsInteger,[]) then
    rxmdAgents.Edit
   else
    rxmdAgents.Append;

   rxmdAgentsGroupSotrudNo.AsInteger:=spPlanSaleReportSotrudGroupNo.AsInteger;
   rxmdAgentsSotrudNo.AsInteger:=spPlanSaleReportSotrudNo.AsInteger;
   rxmdAgentsSotrudName.AsString:=spPlanSaleReportSotrudName.AsString;
   rxmdAgentsSummaPred.AsCurrency:=rxmdAgentsSummaPred.AsCurrency+spPlanSaleReportSummaPred.AsCurrency;
   rxmdAgentsSummaPlan.AsCurrency:=rxmdAgentsSummaPlan.AsCurrency+spPlanSaleReportSummaPlan.AsCurrency;
   rxmdAgentsSummaCurr.AsCurrency:=rxmdAgentsSummaCurr.AsCurrency+spPlanSaleReportSummaCurr.AsCurrency;
   rxmdAgents.Post;

   if rxmdCompany.Locate('SotrudNo;CompanyGroupNo',VarArrayOf([spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyGroupNo.AsInteger]),[]) then
    rxmdCompany.Edit
   else
    rxmdCompany.Append;

   rxmdCompanySotrudNo.AsInteger:=spPlanSaleReportSotrudNo.AsInteger;
   rxmdCompanyCompanyGroupNo.AsInteger:=spPlanSaleReportCompanyGroupNo.AsInteger;
   rxmdCompanyCompanyGroupName.AsString:=spPlanSaleReportCompanyGroupName.AsString;
   rxmdCompanySummaPred.AsCurrency:=rxmdCompanySummaPred.AsCurrency+spPlanSaleReportSummaPred.AsCurrency;
   rxmdCompanySummaPlan.AsCurrency:=rxmdCompanySummaPlan.AsCurrency+spPlanSaleReportSummaPlan.AsCurrency;
   rxmdCompanySummaCurr.AsCurrency:=rxmdCompanySummaCurr.AsCurrency+spPlanSaleReportSummaCurr.AsCurrency;
   rxmdCompany.Post;


   {**************************************************************
    *                    TreeView                                *
    **************************************************************}

   if spPlanSaleReportGroupSotrudName.AsString<>PrevGroupSotrudName then
    begin
     AgentGroupNode:=Tree.Items.AddChildObject(RootNode,spPlanSaleReportGroupSotrudName.AsString,TNodeData.Create(1,spPlanSaleReportSotrudGroupNo.AsInteger,0,0));
     PrevGroupSotrudName:=spPlanSaleReportGroupSotrudName.AsString;
    end;

   if spPlanSaleReportSotrudName.AsString<>PrevSotrudName then
    begin
     AgentNode:=Tree.Items.AddChildObject(AgentGroupNode,spPlanSaleReportSotrudName.AsString,TNodeData.Create(2,0,spPlanSaleReportSotrudNo.AsInteger,0));
     PrevSotrudName:=spPlanSaleReportSotrudName.AsString;
     PrevCompanyName:='@#@#';
    end;

   if spPlanSaleReportCompanyGroupName.AsString<>PrevCompanyName then
    begin
     CompanyNode:=Tree.Items.AddChildObject(AgentNode,spPlanSaleReportCompanyGroupName.AsString,TNodeData.Create(3,0,spPlanSaleReportSotrudNo.AsInteger,spPlanSaleReportCompanyGroupNo.AsInteger));
     CompanyNode.HasChildren:=False;
     PrevCompanyName:=spPlanSaleReportCompanyGroupName.AsString;
    end;
   spPlanSaleReport.Next;
  end;
 rxmdGroupAgent.SortOnFields('GroupSotrudNo'); 
 rxmdAgents.SortOnFields('SotrudName');
 rxmdCompany.SortOnFields('SotrudNo;CompanyGroupName');
 Tree.Items.EndUpdate;
 Screen.Cursor:=crDefault;
end;

procedure TfmPlanSaleReport1.TreeChange(Sender: TObject; Node: TTreeNode);
begin
 if Assigned(Node.Data) then
  begin
   if TNodeData(Node.Data).TipNode=0 then
    PageControl1.ActivePage:=TSGroupAgent;

   if TNodeData(Node.Data).TipNode=1 then //Группа
    begin
     rxmdAgents.Filtered:=False;
     CurrGroupSotrudNo:=TNodeData(Node.Data).GroupSotrudNo;
     rxmdAgents.Filtered:=True;
     PageControl1.ActivePage:=TSAgentu;
    end;

   if TNodeData(Node.Data).TipNode=2 then //Агент
    begin
     rxmdCompany.Filtered:=False;
     CurrSotrudNo:=TNodeData(Node.Data).SotrudNo;
     rxmdCompany.Filtered:=True;
     PageControl1.ActivePage:=TSBrendu;
    end;

   if TNodeData(Node.Data).TipNode=3 then  //Агент+Производитель
    begin
     rxmdPostAddressPost.Filtered:=False;
     CurrCompanyGroupNo:=TNodeData(Node.Data).CompanyGroupNo;
     CurrSotrudNo:=TNodeData(Node.Data).SotrudNo;
     rxmdPostAddressPost.Filtered:=True;
     PageControl1.ActivePage:=TSPost;
    end;
  end;
end;


procedure TfmPlanSaleReport1.acCloseExecute(Sender: TObject);
begin
 fmPlanSaleReport1.Close;
end;


procedure TfmPlanSaleReport1.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
 i:integer;
begin
 for i:=0 to clbGroupAgent.Items.Count-1 do
  begin
   TGroupSotrud(clbGroupAgent.Items.Objects[i]).Free;
  end;
end;


procedure TfmPlanSaleReport1.rxmdPostAdressFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=rxmdPostAdressCompanyGroupName.AsString=CompanyName;
end;


procedure TfmPlanSaleReport1.cbGroupSotrudButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbGroupAgent.Width:=cbGroupSotrud.Width;
 clbGroupAgent.Height:=225;
 P.x:=0;
 P.y:=cbGroupSotrud.Height;
 clbGroupAgent.Left:=fmPlanSaleReport1.ScreenToClient(cbGroupSotrud.ClientToScreen(P)).x;
 clbGroupAgent.Top:=fmPlanSaleReport1.ScreenToClient(cbGroupSotrud.ClientToScreen(P)).y;
 clbGroupAgent.Ctl3D:=False;
 clbGroupAgent.Show;
 clbGroupAgent.SetFocus;
end;

procedure TfmPlanSaleReport1.clbGroupAgentKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
  var i: integer;
begin
   case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbGroupAgent.Items.Count-1 do
                clbGroupAgent.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbGroupAgent.Items.Count-1 do
                clbGroupAgent.Checked[i]:=True;
              end;
  VK_RETURN  :begin
               fmPlanSaleReport1.SelectNext(clbGroupAgent,True,True); //потеря фокуса
              end;
 end;
end;

procedure TfmPlanSaleReport1.clbGroupAgentExit(Sender: TObject);
var
 i: integer;
begin
 clbGroupAgent.Visible:=False;
 GroupSotrud:='';
 cbGroupSotrud.Text:='';
 for i:=0 to clbGroupAgent.Items.Count-1 do
  begin
   if clbGroupAgent.Checked[i] then
    begin
     GroupSotrud:=GroupSotrud+IntToStr(TGroupSotrud(clbGroupAgent.Items.Objects[i]).GroupSotrudNo)+',';
     cbGroupSotrud.Text:=cbGroupSotrud.Text+clbGroupAgent.Items[i]+',';
    end
  end;
 if Length(GroupSotrud)>0 then
  begin
   GroupSotrud:='('+GroupSotrud;
   GroupSotrud[Length(GroupSotrud)]:=')';
  end;
end;

procedure TfmPlanSaleReport1.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName = 'RepTitle' then
  Value:=RepTitle;
end;

procedure TfmPlanSaleReport1.rxmdAgentsFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=(rxmdAgentsGroupSotrudNo.AsInteger=CurrGroupSotrudNo);
end;

procedure TfmPlanSaleReport1.rxmdCompanyFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
 Accept:=rxmdCompanySotrudNo.AsInteger=CurrSotrudNo;
end;

procedure TfmPlanSaleReport1.rxmdPostAddressPostFilterRecord(
  DataSet: TDataSet; var Accept: Boolean);
begin
 Accept:=(rxmdPostAddressPostSotrudNo.AsInteger=CurrSotrudNo) and
         (rxmdPostAddressPostCompanyGroupNo.AsInteger=CurrCompanyGroupNo);
end;

procedure TfmPlanSaleReport1.acPrintExecute(Sender: TObject);
var
 Node:TTreeNode;
begin
 RepTitle:='';
 Node:=Tree.Selected;
 while Node<>nil do
  begin
   RepTitle:=Node.Text+'->'+RepTitle;
   Node:=Node.Parent;
  end;

 if PageControl1.ActivePage = TSGroupAgent Then
  begin
   frxDBset.DataSet:=rxmdGroupAgent;
   frxReport1.LoadFromFile(PathFR3+'PlanSaleReportGroupAgentu.fr3',True);
   frxReport1.ShowReport(true);
  end;

 if PageControl1.ActivePage = TSAgentu Then
  begin
   frxDBset.DataSet:=rxmdAgents;
   frxReport1.LoadFromFile(PathFR3+'PlanSaleReportAgentu.fr3');
   frxReport1.ShowReport(true);
  end;

 if PageControl1.ActivePage = TSBrendu Then
  begin
   frxDBset.DataSet:=rxmdCompany;
   frxReport1.LoadFromFile(PathFR3+'PlanSaleReportBrendu.fr3');
   frxReport1.ShowReport(true);
  end;

 if PageControl1.ActivePage = TSPost Then
  begin
   frxDBset.DataSet:=rxmdPostAddressPost;
   frxReport1.LoadFromFile(PathFR3+'PlanSaleReportPostAddress.fr3');
   frxReport1.ShowReport(true);
  end;
end;

end.
