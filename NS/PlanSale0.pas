unit PlanSale0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ExtCtrls, Db, DBTables, Grids, DBGridEh, RxQuery, ToolWin,
  StdCtrls, RXSpin, ActnList, Menus, DBSumLst, frxDBSet, frxClass, IniFiles,
  Buttons, ValEdit;

type
  TfmPlanSale = class(TForm)
    DBGridEh1: TDBGridEh;
    DataSource1: TDataSource;
    Query1: TQuery;
    Panel1: TPanel;
    Panel2: TPanel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TreeView1: TTreeView;
    TreeView2: TTreeView;
    QuWork: TQuery;
    RxQuery1: TRxQuery;
    QuWork2: TQuery;
    QuWork3: TQuery;
    Splitter1: TSplitter;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    MBox: TComboBox;
    YEdit: TRxSpinEdit;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ActionList1: TActionList;
    AcEdit: TAction;
    AcInsert: TAction;
    AcDelete: TAction;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    UpdateSQL1: TUpdateSQL;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    RxQuery1DatePlan: TDateTimeField;
    RxQuery1SotrudNo: TSmallintField;
    RxQuery1PostNo: TSmallintField;
    RxQuery1AddressNo: TSmallintField;
    RxQuery1TovarNo: TSmallintField;
    RxQuery1SotrudName: TStringField;
    RxQuery1Name: TStringField;
    RxQuery1Address: TStringField;
    RxQuery1CompanyName: TStringField;
    RxQuery1NameTovar: TStringField;
    RxQuery1Kol: TBCDField;
    AcApply: TAction;
    AcCencel: TAction;
    AcCopyPlan: TAction;
    ToolButton6: TToolButton;
    RxQuery1Sum: TCurrencyField;
    ToolButton7: TToolButton;
    AcPrint: TAction;
    frxDBPlanSale: TfrxDBDataset;
    DBSumList1: TDBSumList;
    ToolButton8: TToolButton;
    AcExit: TAction;
    AcNoBLOCK: TAction;
    RxQuery1PriceOut: TBCDField;
    ToolButton9: TToolButton;
    AcCopyPercent: TAction;
    AcOkCopyPercent: TAction;
    RxQuery1CompanyNo: TSmallintField;
    frxReport1: TfrxReport;
    AcOkCopyPercentAll: TAction;
    spKPK_GetPriceOutForPost: TStoredProc;
    spKPK_GetPriceOutForPostPriceOut: TBCDField;
    spKPK_GetPriceOutForPostSurPrice: TBCDField;
    spKPK_GetPriceOutForPostTip: TSmallintField;
    spKPK_GetPriceOutForPostColnPrice: TSmallintField;
    spMovingTovarOnPeriodFromAgent: TStoredProc;
    spMovingTovarOnPeriodFromAgentNameTovar: TStringField;
    spMovingTovarOnPeriodFromAgentTovarNo: TSmallintField;
    spMovingTovarOnPeriodFromAgentCompanyName: TStringField;
    spMovingTovarOnPeriodFromAgentCompanyNo: TSmallintField;
    spMovingTovarOnPeriodFromAgentKolRash: TBCDField;
    spMovingTovarOnPeriodFromAgentPostNo: TIntegerField;
    spMovingTovarOnPeriodFromAgentAddressNo: TIntegerField;
    acRakirovka: TAction;
    ToolButton10: TToolButton;
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure ToolButton1Click(Sender: TObject);
    procedure TreeView2Change(Sender: TObject; Node: TTreeNode);
    procedure MBoxChange(Sender: TObject);
    procedure AcEditExecute(Sender: TObject);
    procedure AcInsertExecute(Sender: TObject);
    procedure AcDeleteExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure RxQuery1BeforeDelete(DataSet: TDataSet);
    procedure AcApplyExecute(Sender: TObject);
    procedure AcCencelExecute(Sender: TObject);
    procedure RxQuery1BeforeInsert(DataSet: TDataSet);
    procedure AcCopyPlanExecute(Sender: TObject);
    procedure RxQuery1CalcFields(DataSet: TDataSet);
    procedure RxQuery1AfterOpen(DataSet: TDataSet);
    procedure AcPrintExecute(Sender: TObject);
    procedure TabSheet1Show(Sender: TObject);
    procedure TabSheet2Show(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure AcExitExecute(Sender: TObject);
    procedure AcNoBLOCKExecute(Sender: TObject);
    procedure AcCopyPercentExecute(Sender: TObject);
    procedure AcOkCopyPercentExecute(Sender: TObject);
    procedure AcOkCopyPercentAllExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure acRakirovkaExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPlanSale: TfmPlanSale;
  Buf: string;
  Companyes:string;
  procedure PlanSale;

implementation

uses data, EditPlanSale0, Math, DateUtils, KoefUnit, PlanSaleRakirovka;

{$R *.DFM}

Procedure Start;
var TrNod, TrNodWork, TrNodWork2, TrNodWork3 :TTreeNode;
Begin
 with fmPlanSale do
 Begin
   TreeView1.Items.Clear;
   TrNod:=TreeView1.Items.Add(nil,'Общий план');
   TrNod.ImageIndex:=23;
   TrNod.SelectedIndex:=23;
   QuWork2.Filter:='';
   QuWork3.Filter:='';
   quwork.sql.text:='select sotrud.sotrudNo, sotrud.sotrudName from sotrud, PlanSale';
   quwork.sql.Add(' WHERE PlanSale.SotrudNo=Sotrud.SotrudNo and');
   quwork.sql.Add(' month(PlanSale.datePlan)='+inttostr(MBox.ItemIndex+1)+' and');
   quwork.sql.Add(' Year(PlanSale.datePlan)='+YEdit.Text);
   quwork.sql.Add(' Group By sotrud.sotrudNo,sotrud.sotrudName');
   quwork.sql.Add(' Order By sotrud.sotrudName');

   quwork2.SQL.text:='select PlanSale.sotrudNo, Post.PostNo, Post.Name from post, PlanSale';
   quwork2.SQL.add('WHERE PlanSale.PostNo=Post.PostNo');
   quwork2.sql.Add(' and month(PlanSale.datePlan)='+inttostr(MBox.ItemIndex+1)+' and');
   quwork2.sql.Add(' Year(PlanSale.datePlan)='+YEdit.Text);
   quwork2.SQL.Add(' Group By PlanSale.SotrudNo, Post.PostNo, Post.Name');
   quwork2.sql.Add(' Order By Post.Name');

   quwork3.SQL.text:='select PlanSale.sotrudNo, PlanSale.PostNo, AddressPost.AddressNo, AddressPost.Address  from  PlanSale, AddressPost, Post';
   quwork3.SQL.add('WHERE PlanSale.PostNo=Post.PostNo');
   quwork3.SQL.add(' and PlanSale.AddressNo=AddressPost.AddressNo');
   quwork3.SQL.add(' and AddressPost.PostNo=Post.PostNo');
   quwork3.sql.Add(' and month(PlanSale.datePlan)='+inttostr(MBox.ItemIndex+1)+' and');
   quwork3.sql.Add(' Year(PlanSale.datePlan)='+YEdit.Text);
   quwork3.SQL.Add(' Group By PlanSale.SotrudNo, PlanSale.PostNo, AddressPost.AddressNo, AddressPost.Address');
   quwork3.sql.Add(' Order By AddressPost.Address');
   quwork.Open;
   quwork2.Open;
   quwork3.Open;
   quwork.First;
   while not (quwork.eof) do
   Begin
    TrNodWork:=TreeView1.Items.AddChild(TrNod,QuWork.fieldByName('sotrudName').asstring);
    TrNodWork.StateIndex:=QuWork.fieldByName('sotrudNo').asinteger;
    TrNodWork.ImageIndex:=27;
    TrNodWork.SelectedIndex:=26;
    quwork2.Filter:='SotrudNo='+ QuWork.fieldByName('SotrudNo').asstring;
    quwork2.filtered:=true;
    quwork2.First;
    while not(quwork2.eof) do
    Begin
     TrNodWork2:=TreeView1.Items.AddChild(TrNodWork,QuWork2.fieldByName('Name').asstring);
     TrNodWork2.StateIndex:=QuWork2.fieldByName('PostNo').asinteger;
     TrNodWork2.ImageIndex:=25;
     TrNodWork2.SelectedIndex:=26;
     quwork3.filter:='SotrudNo='+ QuWork.fieldByName('SotrudNo').asstring+'and PostNo='+ QuWork2.fieldByName('PostNo').asstring;
     quwork3.Filtered:=true;
     quwork3.First;
     While not(Quwork3.eof) do
     Begin
      TrNodWork3:=TreeView1.Items.AddChild(TrNodWork2,QuWork3.fieldByName('Address').asstring);
      TrNodWork3.StateIndex:=QuWork3.fieldByName('AddressNo').asinteger;
      TrNodWork3.ImageIndex:=24;
      TrNodWork3.SelectedIndex:=26;
      Quwork3.next;
     end;
     QuWork2.next;
    end;
    QuWork.Next;
   end;
   //>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
   TreeView2.Items.Clear;
   QuWork2.Filter:='';
   QuWork3.Filter:='';
   TrNod:=TreeView2.Items.Add(nil,'Общий план');
   TrNod.ImageIndex:=23;
   TrNod.SelectedIndex:=23;
   quwork.sql.text:='select Company.CompanyNo, Company.CompanyName from Company, Tovar, PlanSale';
   quwork.sql.Add('WHERE PlanSale.TovarNo=Tovar.TovarNo and');
   quwork.sql.Add(' month(PlanSale.datePlan)='+inttostr(MBox.ItemIndex+1)+' and');
   quwork.sql.Add(' Year(PlanSale.datePlan)='+YEdit.Text);
   quwork.sql.Add('    And Company.CompanyNo=Tovar.CompanyNo');
   quwork.sql.Add(' Group By Company.CompanyNo,Company.CompanyName');

   quwork2.SQL.text:='select Tovar.CompanyNo, Tovar.TovarNo, Tovar.NameTovar from Tovar, PlanSale';
   quwork2.SQL.add('WHERE PlanSale.TovarNo=Tovar.TovarNo');
   quwork2.sql.Add(' and month(PlanSale.datePlan)='+inttostr(MBox.ItemIndex+1)+' and');
   quwork2.sql.Add(' Year(PlanSale.datePlan)='+YEdit.Text);
   quwork2.SQL.Add(' Group By Tovar.CompanyNo, Tovar.TovarNo, Tovar.NameTovar');

   quwork3.SQL.text:='select Tovar.CompanyNo, PlanSale.TovarNo, Sotrud.SotrudNo, Sotrud.SotrudName from Sotrud, PlanSale, tovar, company';
   quwork3.SQL.add('WHERE PlanSale.SotrudNo=Sotrud.SotrudNo');
   quwork3.SQL.Add(' and PlanSale.TovarNo=Tovar.TovarNo');
   quwork3.SQL.Add(' and Tovar.CompanyNo=Company.CompanyNo');
   quwork3.sql.Add(' and month(PlanSale.datePlan)='+inttostr(MBox.ItemIndex+1)+' and');
   quwork3.sql.Add(' Year(PlanSale.datePlan)='+YEdit.Text);
   quwork3.SQL.Add(' Group By Tovar.CompanyNo, PlanSale.TovarNo, Sotrud.SotrudNo, Sotrud.SotrudName');

   quwork.Open;
   quwork2.Open;
   quwork3.Open;
   while not (quwork.eof) do
   Begin
    TrNodWork:=TreeView2.Items.AddChild(TrNod,QuWork.fieldByName('CompanyName').asstring);
    TrNodWork.StateIndex:=QuWork.fieldByName('CompanyNo').asinteger;
    TrNodWork.ImageIndex:=24;
    TrNodWork.SelectedIndex:=26;
    QuWork2.Filter:='CompanyNo='+ QuWork.fieldByName('CompanyNo').asstring;
    QuWork2.Filtered:=true;
    while not(quwork2.eof) do
    Begin
     TrNodWork2:=TreeView2.Items.AddChild(TrNodWork,QuWork2.fieldByName('NameTovar').asstring);
     TrNodWork2.StateIndex:=QuWork2.fieldByName('TovarNo').asinteger;
     TrNodWork2.ImageIndex:=25;
     TrNodWork2.SelectedIndex:=26;
     quwork3.Filter:='CompanyNo='+ QuWork.fieldByName('CompanyNo').asstring+' and TovarNo='+ QuWork2.fieldByName('TovarNo').asstring;
     quwork3.Filtered:=true;
     While not(Quwork3.eof) do
     Begin
      TrNodWork3:=TreeView1.Items.AddChild(TrNodWork2,QuWork3.fieldByName('SotrudName').asstring);
      TrNodWork3.StateIndex:=QuWork3.fieldByName('SotrudNo').asinteger;
      TrNodWork3.ImageIndex:=27;
      TrNodWork3.SelectedIndex:=26;
      Quwork3.next;
     end;
     QuWork2.next;
    end;
    QuWork.Next;
   end;
   RxQuery1.Close;
   PageControl1.ActivePageIndex:=0;
   TreeView1.Items[0].Selected:=true;
 end;
end;


procedure PlanSale;
Var     y,m,d:word;
Begin
 try
  fmPlanSale:=TfmPlanSale.create(Application);
  decodedate(now,y,m,d);
  if m=12 then
  Begin
   fmPlanSale.MBox.ItemIndex:=0;
   fmPlanSale.YEdit.Value:=Y+1;
  end
  else
  Begin
   fmPlanSale.MBox.ItemIndex:=m;
   fmPlanSale.YEdit.Value:=y
  end;
  //fmPlanSale.MBoxChange(nil);
  //Start;
  fmPlanSale.ShowModal;
 finally
 fmPlanSale.Close;
 end;
end;

procedure TfmPlanSale.TreeView1Change(Sender: TObject; Node: TTreeNode);
begin
 if not(RxQuery1.Active) then
 Begin
  RxQuery1.ParamByName('Year').AsInteger:=strtoint(YEdit.Text);
  if MBox.ItemIndex<>12 then
   RxQuery1.ParamByName('Month').AsInteger:=MBox.ItemIndex+1
  else
   RxQuery1.ParamByName('Month').AsInteger:=1;
  RxQuery1.Open;
 end;

 case TreeView1.Selected.Level of
      0:Begin
         DBGridEh1.Columns[1].Visible:=True;
         DBGridEh1.Columns[7].Visible:=True;
         DBGridEh1.Columns[2].Visible:=True;
         DBGridEh1.Columns[3].Visible:=True;
         RxQuery1.Filter:='';
        end;
      1:Begin
         DBGridEh1.Columns[1].Visible:=false;
         DBGridEh1.Columns[7].Visible:=True;
         DBGridEh1.Columns[2].Visible:=True;
         DBGridEh1.Columns[3].Visible:=True;
         RxQuery1.Filter:='SotrudNo='+inttostr(TreeView1.Selected.StateIndex);
        end;
      2:Begin
         DBGridEh1.Columns[1].Visible:=false;
         DBGridEh1.Columns[7].Visible:=false;
         DBGridEh1.Columns[2].Visible:=True;
         DBGridEh1.Columns[3].Visible:=True;
         RxQuery1.Filter:='SotrudNo='+inttostr(TreeView1.Selected.Parent.StateIndex)+' and PostNo='+inttostr(TreeView1.Selected.StateIndex);
        end;
      3:Begin
         DBGridEh1.Columns[1].Visible:=false;
         DBGridEh1.Columns[7].Visible:=false;
         DBGridEh1.Columns[2].Visible:=True;
         DBGridEh1.Columns[3].Visible:=True;
         RxQuery1.Filter:='SotrudNo='+inttostr(TreeView1.Selected.Parent.Parent.StateIndex)+' and PostNo='+inttostr(TreeView1.Selected.Parent.StateIndex)+' and AddressNo='+inttostr(TreeView1.Selected.StateIndex);
        end;

 end;
end;

procedure TfmPlanSale.ToolButton1Click(Sender: TObject);
begin
Start;
end;

procedure TfmPlanSale.TreeView2Change(Sender: TObject; Node: TTreeNode);
begin
 case TreeView2.Selected.Level of
      0:Begin
         DBGridEh1.Columns[1].Visible:=true;
         DBGridEh1.Columns[2].Visible:=true;
         DBGridEh1.Columns[3].Visible:=True;
         DBGridEh1.Columns[7].Visible:=True;
         RxQuery1.Filter:='';
        end;
      1:Begin
         DBGridEh1.Columns[1].Visible:=true;
         DBGridEh1.Columns[2].Visible:=false;
         DBGridEh1.Columns[3].Visible:=true;
         DBGridEh1.Columns[7].Visible:=True;
         RxQuery1.Filter:='CompanyNo='+inttostr(TreeView2.Selected.StateIndex);
        end;
      2:Begin
         DBGridEh1.Columns[1].Visible:=true;
         DBGridEh1.Columns[2].Visible:=false;
         DBGridEh1.Columns[3].Visible:=False;
         DBGridEh1.Columns[7].Visible:=True;
         RxQuery1.Filter:='CompanyNo='+inttostr(TreeView2.Selected.Parent.StateIndex)+' and TovarNo='+inttostr(TreeView2.Selected.StateIndex);
        end;
      3:Begin
         DBGridEh1.Columns[1].Visible:=true;
         DBGridEh1.Columns[2].Visible:=false;
         DBGridEh1.Columns[3].Visible:=False;
         DBGridEh1.Columns[7].Visible:=True;
         RxQuery1.Filter:='CompanyNo='+inttostr(TreeView2.Selected.Parent.Parent.StateIndex)+' and TovarNo='+inttostr(TreeView2.Selected.Parent.StateIndex);
        end;
 end;
end;

procedure TfmPlanSale.MBoxChange(Sender: TObject);
begin
  //
//  rxQuery1.MacroByName('_Month').AsInteger:=MBox.ItemIndex+1;
//  rxQuery1.MacroByName('_Year').AsString:=YEdit.Text;
  Start;
end;

procedure TfmPlanSale.AcEditExecute(Sender: TObject);
begin
 try
  fmEditPlanSale:=TfmEditPlanSale.Create(Application);
  fmEditPlanSale.Caption:='Редактирование заявки';
  fmEditPlanSale.Tag:=1; //редактирование
  fmEditPlanSale.MBox.ItemIndex:=MBox.ItemIndex;
  fmEditPlanSale.YEdit.Value:=YEdit.Value;
  fmEditPlanSale.TorgPred.Tag:=RxQuery1SotrudNo.AsInteger;
  fmEditPlanSale.TorgPred.Text:=RxQuery1SotrudName.AsString;
  fmEditPlanSale.PostEdit.Tag:=RxQuery1PostNo.AsInteger;
  fmEditPlanSale.PostEdit.Text:=RxQuery1Name.AsString;
  fmEditPlanSale.AddrEdit.Text:=RxQuery1Address.AsString;
  fmEditPlanSale.AddrEdit.Tag:=RxQuery1AddressNo.AsInteger;
  with fmEditPlanSale do
  Begin
   mdTovar.Open;
   QuWork.SQL.Text:='select PlanSale.TovarNo, PlanSale.PriceOut, Company.CompanyName, Tovar.NameTovar, PlanSale.Kol';
   QuWork.SQL.Add(' from PlanSale,Company,Tovar');
   QuWork.SQL.Add('where PlanSale.TovarNo=Tovar.TovarNo and Tovar.CompanyNo=Company.CompanyNo and');
   QuWork.SQL.Add('month(PlanSale.DatePlan) = '+inttostr(strtoint(copy(RxQuery1DatePlan.AsString,4,2)))+' and');
   QuWork.SQL.Add('PlanSale.SotrudNo = '+RxQuery1SotrudNo.AsString+' and');
   QuWork.SQL.Add('PlanSale.PostNo = '+RxQuery1PostNo.AsString+' and');
   QuWork.SQL.Add('PlanSale.AddressNo = '+RxQuery1AddressNo.AsString);
   QuWork.Open;
   QuWork.First;
   While not(QuWork.Eof) do
   Begin
    mdTovar.Append;
    mdTovarCompanyName.AsString:=QuWork.fieldByName('CompanyName').AsString;
    mdTovarTovarNo.AsInteger:=QuWork.fieldByName('TovarNo').AsInteger;
    mdTovarTovarName.AsString:=QuWork.fieldByName('NameTovar').AsString;
    mdTovarKol.AsCurrency:=QuWork.fieldByName('kol').AsCurrency;
    mdTovarPrice0.AsCurrency:=QuWork.fieldByName('PriceOut').AsCurrency;
    mdTovarSel.AsBoolean:=False;
    mdTovar.post;
    QuWork.Next;
   end;
  end;
  fmEditPlanSale.ShowModal;
 finally
  fmEditPlanSale.Close;
 end;
end;

procedure TfmPlanSale.AcInsertExecute(Sender: TObject);
begin
//
 try
  fmEditPlanSale:=TfmEditPlanSale.Create(Application);
  fmEditPlanSale.Caption:='Создание заявки';
  fmEditPlanSale.Tag:=2; //Вставка
  fmEditPlanSale.MBox.ItemIndex:=MBox.ItemIndex;
  fmEditPlanSale.YEdit.Value:=YEdit.Value;
  fmEditPlanSale.mdTovar.Open;
  fmEditPlanSale.ShowModal;
 finally
  fmEditPlanSale.Close;
 end;
end;

procedure TfmPlanSale.AcDeleteExecute(Sender: TObject);
begin
//
if MessageDlg('Удалить запись?',mtConfirmation,[mbYes,mbNo],0)=6 then
RxQuery1.Delete;
end;

procedure TfmPlanSale.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 AcEdit.Enabled:=not(RxQuery1.IsEmpty);
 AcDelete.Enabled:=not(RxQuery1.IsEmpty);
 if fmEditPlanSale=nil then
  AcApply.Enabled:=false
 else
  AcApply.Enabled:=not((fmEditPlanSale.mdTovar.Active and fmEditPlanSale.mdTovar.IsEmpty) or (fmEditPlanSale.TorgPred.Tag=0) or (fmEditPlanSale.PostEdit.Tag=0));
 AcCopyPlan.Enabled:=not(RxQuery1.IsEmpty);
 AcCopyPercent.Enabled:=not(RxQuery1.IsEmpty);
end;

procedure TfmPlanSale.RxQuery1BeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
end;

procedure TfmPlanSale.AcApplyExecute(Sender: TObject);
Var ini:TiniFile;
s:string;
y,m,d:Word;
begin
//Apply
 if fmEditPlanSale.Timer1.Enabled then
 Begin
  ShowMessage('Не могу сохранить документ! Дублирование строк в таблице.');
  Exit;
 end;
 if fmEditPlanSale.tag=1 then // редактирование
 Begin
  Decodedate(RxQuery1DatePlan.AsDateTime,y,m,d);
  QuWork.SQL.Text:='delete from PlanSale';
  QuWork.SQL.Add('where (month(PlanSale.DatePlan) = :m) and');
  QuWork.SQL.Add('Year(PlanSale.DatePlan) = :y and');
  QuWork.SQL.Add('PlanSale.SotrudNo = :SotrNo and');
  QuWork.SQL.Add('PlanSale.PostNo = :PostNo and');
  QuWork.SQL.Add('PlanSale.AddressNo = :AdrNo');
  QuWork.Prepare;
  QuWork.ParamByName('m').AsInteger:=m;
  QuWork.ParamByName('y').AsInteger:=y;
  QuWork.ParamByName('SotrNo').AsInteger:=RxQuery1SotrudNo.AsInteger;
  QuWork.ParamByName('PostNo').AsInteger:=RxQuery1PostNo.AsInteger;
  QuWork.ParamByName('AdrNo').AsInteger:=RxQuery1AddressNo.AsInteger;
  QuWork.ExecSQL;
  fmEditPlanSale.mdTovar.First;
//  QuWork3.SQL.Text:='insert into PlanSale (DatePlan, SotrudNo, PostNo, AddressNo, TovarNo, Kol)';
//  QuWork3.SQL.Add('values (:DatePlan, :SotrudNo, :PostNo, :AddressNo, :TovarNo, :Kol)');
  s:='if exists (SELECT *  FROM PlanSale where DatePlan=:DatePlan and SotrudNo=:SotrudNo and PostNo=:PostNo and AddressNo=:AddressNo and TovarNo=:TovarNo) ';
  s:=s+'Begin ';
  s:=s+' Update PlanSale set';
  s:=s+'  Kol=:Kol, PriceOut=:PriceOut';
  s:=s+' Where';
  s:=s+'  DatePlan=:DatePlan and';
  s:=s+'  SotrudNo=:SotrudNo and';
  s:=s+'  PostNo=:PostNo and';
  s:=s+'  AddressNo=:AddressNo and';
  s:=s+'  TovarNo=:TovarNo ';
  s:=s+'end ';
  s:=s+'else ';
  s:=s+'Begin ';
  s:=s+'insert into PlanSale (DatePlan, SotrudNo, PostNo, AddressNo, TovarNo, Kol, PriceOut)';
  s:=s+'                      Values';
  s:=s+'                     (:DatePlan, :SotrudNo, :PostNo, :AddressNo, :TovarNo, :Kol, :PriceOut) ';
  s:=s+'end';
  QuWork3.sql.text:=s;
  QuWork3.Prepare;
  While not(fmEditPlanSale.mdTovar.eof) do
  Begin
   QuWork3.ParamByName('DatePlan').AsDateTime:=Encodedate(strtoint(fmEditPlanSale.YEdit.Text),fmEditPlanSale.MBox.ItemIndex+1,1);
   QuWork3.ParamByName('SotrudNo').AsInteger:=fmEditPlanSale.TorgPred.Tag;
   QuWork3.ParamByName('PostNo').AsInteger:=fmEditPlanSale.PostEdit.Tag;
   QuWork3.ParamByName('AddressNo').AsInteger:=fmEditPlanSale.AddrEdit.Tag;
   QuWork3.ParamByName('TovarNo').AsInteger:=fmEditPlanSale.mdTovarTovarNo.AsInteger;
   QuWork3.ParamByName('Kol').AsCurrency:=fmEditPlanSale.mdTovarKol.AsCurrency;
   QuWork3.ParamByName('PriceOut').AsCurrency:=fmEditPlanSale.mdTovarPrice0.AsCurrency;
   QuWork3.ExecSQL;
   fmEditPlanSale.mdTovar.Next;
  end;
  INI:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'BLOCK.INI');
  ini.DeleteKey(RxQuery1DatePlan.AsString+'·'+RxQuery1SotrudNo.AsString+'·'+RxQuery1PostNo.AsString+'·'+RxQuery1AddressNo.AsString,'user');
  ini.Free;
 end;

 if fmEditPlanSale.tag=2 then // Добавление
 Begin
  fmEditPlanSale.mdTovar.First;
  QuWork3.SQL.Text:='insert into PlanSale (DatePlan, SotrudNo, PostNo, AddressNo, TovarNo, Kol, PriceOut)';
  QuWork3.SQL.Add('values (:DatePlan, :SotrudNo, :PostNo, :AddressNo, :TovarNo, :Kol, :PriceOut)');
  QuWork3.Prepare;
  While not(fmEditPlanSale.mdTovar.eof) do
  Begin
   QuWork3.ParamByName('DatePlan').AsDateTime:=Encodedate(strtoint(fmEditPlanSale.YEdit.Text),fmEditPlanSale.MBox.ItemIndex+1,1);
   QuWork3.ParamByName('SotrudNo').AsInteger:=fmEditPlanSale.TorgPred.Tag;
   QuWork3.ParamByName('PostNo').AsInteger:=fmEditPlanSale.PostEdit.Tag;
   QuWork3.ParamByName('AddressNo').AsInteger:=fmEditPlanSale.AddrEdit.Tag;
   QuWork3.ParamByName('TovarNo').AsInteger:=fmEditPlanSale.mdTovarTovarNo.AsInteger;
   QuWork3.ParamByName('Kol').AsCurrency:=fmEditPlanSale.mdTovarKol.AsCurrency;
   QuWork3.ParamByName('PriceOut').AsCurrency:=fmEditPlanSale.mdTovarPrice0.AsCurrency;
   QuWork3.ExecSQL;
   fmEditPlanSale.mdTovar.Next;
  end;
 end;
 fmEditPlanSale.Close;
 Start;
end;

procedure TfmPlanSale.AcCencelExecute(Sender: TObject);
Var INI: TIniFile;
begin
if not(fmEditPlanSale.mdTovar.IsEmpty) then
if messagedlg('Выйти без записи?',mtConfirmation,[mbYes,mbNo],0) = 6
 then fmEditPlanSale.Close
 else
else fmEditPlanSale.Close;
INI:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'BLOCK.INI');
ini.DeleteKey(RxQuery1DatePlan.AsString+'·'+RxQuery1SotrudNo.AsString+'·'+RxQuery1PostNo.AsString+'·'+RxQuery1AddressNo.AsString,'user');
ini.Free;
end;

procedure TfmPlanSale.RxQuery1BeforeInsert(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukInsert);
end;

procedure TfmPlanSale.AcCopyPlanExecute(Sender: TObject);
Var Y,M,D:Word;
begin
 try
  fmEditPlanSale:=TfmEditPlanSale.Create(Application);
  fmEditPlanSale.Caption:='Редактирование заявки';
  fmEditPlanSale.Tag:=2; //Создание/Копирование
  fmEditPlanSale.MBox.ItemIndex:=MBox.ItemIndex;
  fmEditPlanSale.YEdit.Value:=YEdit.Value;
  fmEditPlanSale.TorgPred.Tag:=RxQuery1SotrudNo.AsInteger;
  fmEditPlanSale.TorgPred.Text:=RxQuery1SotrudName.AsString;
  fmEditPlanSale.PostEdit.Tag:=RxQuery1PostNo.AsInteger;
  fmEditPlanSale.PostEdit.Text:=RxQuery1Name.AsString;
  fmEditPlanSale.AddrEdit.Text:=RxQuery1Address.AsString;
  fmEditPlanSale.AddrEdit.Tag:=RxQuery1AddressNo.AsInteger;
  with fmEditPlanSale do
  Begin
  DecodeDate(RxQuery1DatePlan.AsDateTime,y,m,d);
   mdTovar.Open;
   QuWork.SQL.Text:='select PlanSale.TovarNo, PlanSale.PriceOut, Company.CompanyName, Tovar.NameTovar, PlanSale.Kol';
   QuWork.SQL.Add(' from PlanSale,Company,Tovar');
   QuWork.SQL.Add('where PlanSale.TovarNo=Tovar.TovarNo and Tovar.CompanyNo=Company.CompanyNo and');
   QuWork.SQL.Add('month(PlanSale.DatePlan) = '+inttoStr(m)+' and');
   QuWork.SQL.Add('Year(PlanSale.DatePlan) = '+inttostr(y)+' and');
   QuWork.SQL.Add('PlanSale.SotrudNo = '+RxQuery1SotrudNo.AsString+' and');
   QuWork.SQL.Add('PlanSale.PostNo = '+RxQuery1PostNo.AsString+' and');
   QuWork.SQL.Add('PlanSale.AddressNo = '+RxQuery1AddressNo.AsString);
   QuWork.Open;
   QuWork.First;
   While not(QuWork.Eof) do
   Begin
    mdTovar.Append;
    mdTovarCompanyName.AsString:=QuWork.fieldByName('CompanyName').AsString;
    mdTovarTovarNo.AsInteger:=QuWork.fieldByName('TovarNo').AsInteger;
    mdTovarTovarName.AsString:=QuWork.fieldByName('NameTovar').AsString;
    mdTovarKol.AsCurrency:=QuWork.fieldByName('kol').AsCurrency;
    mdTovarPrice0.AsCurrency:=QuWork.fieldByName('PriceOut').AsCurrency;
    mdTovarSel.AsBoolean:=False;
    mdTovar.post;
    QuWork.Next;
   end;
  end;
  fmEditPlanSale.ShowModal;
 finally
  fmEditPlanSale.Close;
 end;
end;

procedure TfmPlanSale.RxQuery1CalcFields(DataSet: TDataSet);
begin
RxQuery1Sum.AsCurrency:=RxQuery1Kol.AsCurrency*RxQuery1PriceOut.AsCurrency;
end;

procedure TfmPlanSale.RxQuery1AfterOpen(DataSet: TDataSet);
begin
 DBGridEh1.SumList.Active:=false;
 DBGridEh1.SumList.Active:=True;
end;

procedure TfmPlanSale.AcPrintExecute(Sender: TObject);
begin
Case PageControl1.ActivePageIndex of
     0: Begin
         RxQuery1.DisableControls;
         RxQuery1.MacroByName('_order').AsString:='Sotrud.SotrudName, Post.Name, AddressPost.Address, Company.CompanyName';
         RxQuery1.Close;
         RxQuery1.Open;
         RxQuery1.First;
         frxReport1.LoadFromFile(PathFR3+'Planirovanie0.fr3');
         frxReport1.ShowReport;
         RxQuery1.EnableControls;
        end;
     1: Begin
         RxQuery1.DisableControls;
         RxQuery1.MacroByName('_order').AsString:='Company.CompanyName, Sotrud.SotrudName';
         RxQuery1.Close;
         RxQuery1.Open;
         RxQuery1.First;
         frxReport1.LoadFromFile(PathFR3+'Planirovanie1.fr3');
         frxReport1.ShowReport;
         RxQuery1.EnableControls;
        end;
end;
end;

procedure TfmPlanSale.TabSheet1Show(Sender: TObject);
begin
 TreeView1.SetFocus;
 TreeView1Change(nil,nil);
end;

procedure TfmPlanSale.TabSheet2Show(Sender: TObject);
begin
 TreeView2.SetFocus;
 TreeView2Change(nil,nil);
end;

procedure TfmPlanSale.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
if ParName='sum1' then
  ParValue:=DBSumList1.SumCollection.Items[0].SumValue;
if ParName='sum2' then
  ParValue:=DBSumList1.SumCollection.Items[1].SumValue;
if ParName='Title' then
  ParValue:='на '+MBox.Text+'  '+YEdit.Text+'года';

end;

procedure TfmPlanSale.AcExitExecute(Sender: TObject);
begin
fmPlanSale.Close;
end;

procedure TfmPlanSale.AcNoBLOCKExecute(Sender: TObject);
Var INI:TIniFile;
begin
if messagedlg('Вы уверенны что никто не работает с данной заявкой?',mtConfirmation,[mbYes,mbNo],0) = 6
then
Begin
 INI:=TIniFile.Create(ExtractFilePath(Application.ExeName)+'BLOCK.INI');
 ini.DeleteKey(RxQuery1DatePlan.AsString+'·'+RxQuery1SotrudNo.AsString+'·'+RxQuery1PostNo.AsString+'·'+RxQuery1AddressNo.AsString,'user');
 ini.Free;
end;
end;

procedure TfmPlanSale.AcCopyPercentExecute(Sender: TObject);
Var y,m,d :word;
begin
// копирование с коэфициентом
if (PageControl1.ActivePageIndex=1) or ((PageControl1.ActivePageIndex=0) and (TreeView1.Selected.Level=3)) then
Begin
 QuWork.SQL.Text:='select Company.CompanyNo, Company.CompanyName';
 QuWork.SQL.Add(' from PlanSale,Company,Tovar');
 QuWork.SQL.Add('where PlanSale.TovarNo=Tovar.TovarNo and Tovar.CompanyNo=Company.CompanyNo and');
 QuWork.SQL.Add('month(PlanSale.DatePlan) = '+inttostr(MonthOf(RxQuery1DatePlan.AsDateTime))+' and');
 QuWork.SQL.Add('Year(PlanSale.DatePlan) = '+inttostr(YearOf(RxQuery1DatePlan.AsDateTime))+' and');
 QuWork.SQL.Add('PlanSale.SotrudNo = '+RxQuery1SotrudNo.AsString+' and');
 QuWork.SQL.Add('PlanSale.PostNo = '+RxQuery1PostNo.AsString+' and');
 QuWork.SQL.Add('PlanSale.AddressNo = '+RxQuery1AddressNo.AsString);
 QuWork.SQL.Add('group by Company.CompanyNo, Company.CompanyName');
 QuWork.Open;
 QuWork.First;
 Companyes:='(';
 while Not(QuWork.Eof) do
 begin
  Companyes:=Companyes+QuWork.fieldByName('CompanyNo').AsString+',';
  QuWork.Next;
 end;    // while
 Companyes[Length(Companyes)]:=')';
 QuWork.First;
 try
  frmKoef:=TfrmKoef.Create(Application);
  frmKoef.RxMemoryData1.Close;
  frmKoef.RxMemoryData1.Open;
  while not(QuWork.Eof) do
  begin
   frmKoef.RxMemoryData1.Append;
   frmKoef.RxMemoryData1CompanyNo.AsInteger:=QuWork.fieldByName('CompanyNo').AsInteger;
   frmKoef.RxMemoryData1CompanyName.AsString:=QuWork.fieldByName('CompanyName').AsString;
   frmKoef.RxMemoryData1Koef.AsCurrency:=1.00;
   frmKoef.RxMemoryData1.Post;
   QuWork.Next;
  end;    // while
  frmKoef.Panel1.Visible:=False;
  frmKoef.ShowModal;
  if frmKoef.ModalResult=mrOk then
     AcOkCopyPercentExecute(nil);
 finally
  frmKoef.Free;
 end;
end
else   // Копирование всего агента
Begin
spMovingTovarOnPeriodFromAgent.Close;
  spMovingTovarOnPeriodFromAgent.ParamByName('@DateBegin').AsDate:=RxQuery1DatePlan.AsDateTime;
  DecodeDate(RxQuery1DatePlan.AsDateTime,y,m,d);
  if m<>12 then
   m:=m+1
  else
  Begin
   y:=y+1;
   m:=1;
  end;
  spMovingTovarOnPeriodFromAgent.ParamByName('@DateEnd').AsDate:=EncodeDate(y,m,d)-1;
  spMovingTovarOnPeriodFromAgent.ParamByName('@Companyes').AsString:='';
  spMovingTovarOnPeriodFromAgent.ParamByName('@OrderBy').AsString:='Tovar.TovarNo';
  spMovingTovarOnPeriodFromAgent.ParamByName('@SotrudNo').AsInteger:=RxQuery1SotrudNo.AsInteger;
  spMovingTovarOnPeriodFromAgent.Open;
 try
  frmKoef:=TfrmKoef.Create(Application);
  frmKoef.RxMemoryData1.Close;
  frmKoef.RxMemoryData1.Open;
  spMovingTovarOnPeriodFromAgent.First;
  while not(spMovingTovarOnPeriodFromAgent.Eof) do
  begin
   if not(frmKoef.RxMemoryData1.Locate('CompanyNo',spMovingTovarOnPeriodFromAgentCompanyNo.AsInteger,[])) then
   Begin
    frmKoef.RxMemoryData1.Append;
    frmKoef.RxMemoryData1CompanyNo.AsInteger:=spMovingTovarOnPeriodFromAgentCompanyNo.AsInteger;
    frmKoef.RxMemoryData1CompanyName.AsString:=spMovingTovarOnPeriodFromAgentCompanyName.AsString;
    frmKoef.RxMemoryData1Koef.AsCurrency:=1.00;
    frmKoef.RxMemoryData1.Post;
   end;
   spMovingTovarOnPeriodFromAgent.Next
  end;    // while
  frmKoef.Panel1.Visible:=true;
  if MBox.ItemIndex<>11 then
  Begin
   frmKoef.YEdit.Value:=YEdit.Value;
   frmKoef.MBox.ItemIndex:=MBox.ItemIndex+1;
  end
  else
  Begin
   frmKoef.YEdit.Value:=YEdit.Value+1;
   frmKoef.MBox.ItemIndex:=0;
  end;
  frmKoef.ShowModal;
  if frmKoef.ModalResult=mrOk then
     AcOkCopyPercentAllExecute(nil);
 finally
  frmKoef.Free;
 end;
end;
end;

procedure TfmPlanSale.AcOkCopyPercentExecute(Sender: TObject);
var kol:Currency;
begin
 try
  fmEditPlanSale:=TfmEditPlanSale.Create(Application);
  fmEditPlanSale.Caption:='Редактирование заявки';
  fmEditPlanSale.Tag:=2; //Создание/Копирование с коэфицентом
  fmEditPlanSale.MBox.ItemIndex:=MBox.ItemIndex;
  fmEditPlanSale.YEdit.Value:=YEdit.Value;
  fmEditPlanSale.TorgPred.Tag:=RxQuery1SotrudNo.AsInteger;
  fmEditPlanSale.TorgPred.Text:=RxQuery1SotrudName.AsString;
  fmEditPlanSale.PostEdit.Tag:=RxQuery1PostNo.AsInteger;
  fmEditPlanSale.PostEdit.Text:=RxQuery1Name.AsString;
  fmEditPlanSale.AddrEdit.Text:=RxQuery1Address.AsString;
  fmEditPlanSale.AddrEdit.Tag:=RxQuery1AddressNo.AsInteger;
  with fmEditPlanSale do
  Begin
   mdTovar.Open;
   QuWork.SQL.Text:='select PlanSale.TovarNo, PlanSale.PriceOut, Company.CompanyNo, Company.CompanyName, Tovar.NameTovar, PlanSale.Kol';
   QuWork.SQL.Add(' from PlanSale,Company,Tovar');
   QuWork.SQL.Add('where PlanSale.TovarNo=Tovar.TovarNo and Tovar.CompanyNo=Company.CompanyNo and');
   QuWork.SQL.Add('month(PlanSale.DatePlan) = '+inttostr(MonthOf(RxQuery1DatePlan.AsDateTime))+' and');
   QuWork.SQL.Add('Year(PlanSale.DatePlan) = '+inttostr(YearOf(RxQuery1DatePlan.AsDateTime))+' and');
   QuWork.SQL.Add('PlanSale.SotrudNo = '+RxQuery1SotrudNo.AsString+' and');
   QuWork.SQL.Add('PlanSale.PostNo = '+RxQuery1PostNo.AsString+' and');
   QuWork.SQL.Add('PlanSale.AddressNo = '+RxQuery1AddressNo.AsString);
   QuWork.Open;
   QuWork.First;
   While not(QuWork.Eof) do
   Begin
    mdTovar.Append;
    mdTovarCompanyName.AsString:=QuWork.fieldByName('CompanyName').AsString;
    mdTovarTovarNo.AsInteger:=QuWork.fieldByName('TovarNo').AsInteger;
    mdTovarTovarName.AsString:=QuWork.fieldByName('NameTovar').AsString;
    if frmKoef.RxMemoryData1.Locate('CompanyNo',QuWork.fieldByName('CompanyNo').AsInteger,[]) then
       kol:=RoundTo(QuWork.fieldByName('kol').AsCurrency*frmKoef.RxMemoryData1Koef.AsCurrency,0)
    else
       kol:=QuWork.fieldByName('kol').AsCurrency;
    if kol<QuWork.fieldByName('kol').AsCurrency then
    kol:=kol+1;
    mdTovarKol.AsCurrency:=kol;
    mdTovarPrice0.AsCurrency:=QuWork.fieldByName('PriceOut').AsCurrency;
    mdTovarSel.AsBoolean:=False;
    mdTovar.post;
    QuWork.Next;
   end;
  end;
  fmEditPlanSale.ShowModal;
 finally
  fmEditPlanSale.Close;
 end;
end;

procedure TfmPlanSale.AcOkCopyPercentAllExecute(Sender: TObject);
var kol:Currency;
begin
 try
  QuWork.SQL.Text:='select PlanSale.DatePlan, PlanSale.SotrudNo, PlanSale.PostNo, PlanSale.AddressNo, PlanSale.TovarNo, PlanSale.Kol, PlanSale.PriceOut, Tovar.CompanyNo as CompanyNo from PlanSale, Tovar';
  QuWork.SQL.Add(' where PlanSale.TovarNo=Tovar.TovarNo and');
  QuWork.SQL.Add(' month(PlanSale.DatePlan) = '+inttostr(MonthOf(RxQuery1DatePlan.AsDateTime))+' and');
  QuWork.SQL.Add(' Year(PlanSale.DatePlan) = '+inttostr(YearOf(RxQuery1DatePlan.AsDateTime))+' and');
  QuWork.SQL.Add(' PlanSale.SotrudNo = '+RxQuery1SotrudNo.AsString);
  QuWork.Open;
  QuWork.First;
//  spMovingTovarOnPeriodFromAgent.ParamByName('@DateBegin').AsDate:=RxQuery1DatePlan.AsDateTime;
//  DecodeDate(RxQuery1DatePlan.AsDateTime,y,m,d);
//  if m<>12 then
//   m:=m+1
//  else
//  Begin
//   y:=y+1;
//   m:=1;
//  end;
//  spMovingTovarOnPeriodFromAgent.ParamByName('@DateEnd').AsDate:=EncodeDate(y,m,d)-1;
//  spMovingTovarOnPeriodFromAgent.ParamByName('@Companyes').AsString:=Companyes;
//  spMovingTovarOnPeriodFromAgent.ParamByName('@OrderBy').AsString:='Tovar.TovarNo';
//  spMovingTovarOnPeriodFromAgent.ParamByName('@SotrudNo').AsInteger:=QuWork.fieldByName('SotrudNo').AsInteger;
//  spMovingTovarOnPeriodFromAgent.Open;
  QuWork2.SQL.Text:='INSERT INTO PlanSale(DatePlan, SotrudNo, PostNo, AddressNo, TovarNo, Kol, PriceOut)';
  QuWork2.SQL.Add(' VALUES(:DatePlan, :SotrudNo, :PostNo, :AddressNo, :TovarNo, :Kol, :PriceOut)');
  QuWork2.Prepare;
  spMovingTovarOnPeriodFromAgent.First;
  While not(spMovingTovarOnPeriodFromAgent.Eof) do
  Begin
   QuWork2.ParamByName('DatePlan').AsDate:=EncodeDate(StrToInt(frmKoef.YEdit.Text),frmKoef.MBox.ItemIndex+1,1);
   QuWork2.ParamByName('SotrudNo').AsInteger:=spMovingTovarOnPeriodFromAgent.paramByName('@SotrudNo').AsInteger;
   QuWork2.ParamByName('PostNo').AsInteger:=spMovingTovarOnPeriodFromAgentPostNo.AsInteger;
   QuWork2.ParamByName('AddressNo').AsInteger:=spMovingTovarOnPeriodFromAgentAddressNo.AsInteger;
   QuWork2.ParamByName('TovarNo').AsInteger:=spMovingTovarOnPeriodFromAgentTovarNo.AsInteger;
   if frmKoef.RxMemoryData1.Locate('CompanyNo',spMovingTovarOnPeriodFromAgentCompanyNo.AsInteger,[]) then
      kol:=RoundTo(spMovingTovarOnPeriodFromAgentKolRash.AsCurrency*frmKoef.RxMemoryData1Koef.AsCurrency,0)
   else
      kol:=spMovingTovarOnPeriodFromAgentKolRash.AsCurrency;
   if kol<spMovingTovarOnPeriodFromAgentKolRash.AsCurrency*frmKoef.RxMemoryData1Koef.AsCurrency then
      kol:=kol+1;
   QuWork2.ParamByName('Kol').AsCurrency:=Kol;
   spKPK_GetPriceOutForPost.Close;
   spKPK_GetPriceOutForPost.ParamByName('@PostNo').AsInteger:=spMovingTovarOnPeriodFromAgentPostNo.AsInteger;
   spKPK_GetPriceOutForPost.ParamByName('@TovarNo').AsInteger:=spMovingTovarOnPeriodFromAgentTovarNo.AsInteger;
   spKPK_GetPriceOutForPost.Open;
   QuWork2.ParamByName('PriceOut').AsCurrency:=spKPK_GetPriceOutForPostPriceOut.AsCurrency;
   QuWork2.ExecSQL;
   spMovingTovarOnPeriodFromAgent.Next;
  end;
 Except
  ShowMessage('Тю, А у программистов это не глючило...!!??'+#13+'Ну звоните на 118, будем розбираться.');
 end;
end;

procedure TfmPlanSale.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
 ((Sender as TDBGridEh).DataSource.DataSet as TRxQuery).MacroByName('_order').AsString:=column.FieldName;
 ((Sender as TDBGridEh).DataSource.DataSet as TRxQuery).Close;
 ((Sender as TDBGridEh).DataSource.DataSet as TRxQuery).Open;
end;

procedure TfmPlanSale.acRakirovkaExecute(Sender: TObject);
begin
 if PlanSaleRakirovka_1=1 then
 Start;
end;

end.
