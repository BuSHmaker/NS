unit EditContractAppendix0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, ComCtrls, ImgList,
  ToolWin, ActnList, Menus, frxClass, frxDBSet,data0, SelectTovar0,SelectPost1,
  StdCtrls, ToolEdit, Mask, DBCtrls, CurrEdit;

Type
  TfmEditContractAppendix = class(TForm)
    TreeView1: TTreeView;
    Splitter1: TSplitter;
    RxDBGrid1: TRxDBGrid;
    quContractAppendix: TQuery;
    quContractAppendixContractNo: TSmallintField;
    quContractAppendixAppendixNo: TSmallintField;
    quContractAppendixDateAppendix: TDateTimeField;
    ImageList1: TImageList;
    dsContractAppendixTovar: TDataSource;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acAddTovar: TAction;
    UpdateContractAppendixTovar: TUpdateSQL;
    PopupMenu1: TPopupMenu;
    PopupMenu2: TPopupMenu;
    N1: TMenuItem;
    acDelTovar: TAction;
    N2: TMenuItem;
    acExit: TAction;
    acAddAppendix: TAction;
    acDelAppendix: TAction;
    acCopyAppendix: TAction;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    UpdateContactAppendix: TUpdateSQL;
    quWork: TQuery;
    ToolButton2: TToolButton;
    acPrint: TAction;
    frxDBCAT1: TfrxDBDataset;
    Panel1: TPanel;
    deNomContract: TDBEdit;
    deDateEndContract: TDBDateEdit;
    deDateContract: TDBDateEdit;
    dePost: TDBEdit;
    deNameContract: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    spContractAppendixTovar: TStoredProc;
    spContractAppendixTovarContractNo: TSmallintField;
    spContractAppendixTovarAppendixNo: TSmallintField;
    spContractAppendixTovarBarCode: TStringField;
    spContractAppendixTovarNameTovar: TStringField;
    spContractAppendixTovarCompanyName: TStringField;
    spContractAppendixTovarPriceIn: TBCDField;
    spContractAppendixTovarEdIzm: TStringField;
    spContractAppendixTovarKolPerPak: TSmallintField;
    acFilterAll: TAction;
    acFilterBuyOnly: TAction;
    acFilterNotBuyOnly: TAction;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    spContractAppendixTovarNotBuy: TBooleanField;
    frxReport1: TfrxReport;
    RxDBCalcEdit1: TRxDBCalcEdit;
    Label6: TLabel;
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure acAddTovarExecute(Sender: TObject);
    procedure acDelTovarExecute(Sender: TObject);
    procedure quContractAppendixTovarBeforeDelete(DataSet: TDataSet);
    procedure acExitExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acAddAppendixExecute(Sender: TObject);
    procedure quContractAppendixBeforePost(DataSet: TDataSet);
    procedure acDelAppendixExecute(Sender: TObject);
    procedure acCopyAppendixExecute(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure SetEnableAddAndDelTovar(lSet:Boolean);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure dePostEnter(Sender: TObject);
    procedure dePostDblClick(Sender: TObject);
    procedure dePostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Panel1Exit(Sender: TObject);
    procedure spContractAppendixTovarBeforeDelete(DataSet: TDataSet);
    procedure spContractAppendixTovarBeforePost(DataSet: TDataSet);
    procedure spContractAppendixTovarNewRecord(DataSet: TDataSet);
    procedure quContractAppendixBeforeDelete(DataSet: TDataSet);
    procedure ActionList1Change(Sender: TObject);
    procedure acFilterAllExecute(Sender: TObject);
    procedure SetEnabledFilter(SetValue:Boolean);
    procedure acFilterBuyOnlyExecute(Sender: TObject);
    procedure acFilterNotBuyOnlyExecute(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { Private declarations }
    SearchString:string;
    procedure LoadTreeView;
  public
     procedure ChangePost;
    { Public declarations }
  end;

var
  fmEditContractAppendix: TfmEditContractAppendix;
  procedure EditContractAppendix;
implementation

uses GetDate0,  Utils, IUtils, contracts0;

{$R *.DFM}

procedure EditContractAppendix;
begin
 fmEditContractAppendix:=TfmEditContractAppendix.Create(Application);
 try
 with fmEditContractAppendix do
  begin
   spContractAppendixTovar.ParamByName('@ContractNo').AsInteger := fmContracts.spSelectContractsContractNo.AsInteger;
   quContractAppendix.ParamByName('ContractNo').AsInteger       := fmContracts.spSelectContractsContractNo.AsInteger;
   LoadTreeView;
   fmEditContractAppendix.ShowModal;
  end;
 finally
 fmEditContractAppendix.spContractAppendixTovar.Close;
 fmEditContractAppendix.quContractAppendix.Close;
 fmEditContractAppendix.Free;
 end;
end;

procedure TfmEditContractAppendix.LoadTreeView;
var
 P:PInteger;
 FirstNode,Node:TTreeNode;
begin
 quContractAppendix.Close;
 quContractAppendix.ParamByName('ContractNo').AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
 quContractAppendix.Open;
 Node:=nil;
 TreeView1.Items.BeginUpdate;
 TreeView1.Items.Clear;
 New(P);
 P^:=0;
 FirstNode:=TreeView1.Items.AddObjectFirst(nil,'Спецификации',P);
 FirstNode.HasChildren:=True;
 while not quContractAppendix.Eof do
  begin
   New(P);
   P^:=quContractAppendixAppendixNo.AsInteger;
   Node:=TreeView1.Items.AddChildObject(FirstNode,quContractAppendixDateAppendix.AsString,P);
   Node.ImageIndex:=0;
   quContractAppendix.Next;
  end;
 TreeView1.FullExpand;
 if Assigned(Node) then
  Node.Selected:=True;
 TreeView1.Items.EndUpdate;
end;

procedure TfmEditContractAppendix.TreeView1Change(Sender: TObject;
  Node: TTreeNode);
begin
 spContractAppendixTovar.Close;
 spContractAppendixTovar.ParamByName('@ContractNo').AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
 spContractAppendixTovar.ParamByName('@AppendixNo').AsInteger:=PInteger(TreeView1.Items[Node.AbsoluteIndex].Data)^;
 SetEnableAddAndDelTovar(PInteger(TreeView1.Items[Node.AbsoluteIndex].Data)^>0);
 spContractAppendixTovar.Open;
end;

procedure TfmEditContractAppendix.acAddTovarExecute(Sender: TObject);
var
 RTovar:TRTovar;
 ListTovar: TList;
 i:integer;
begin
 ListTovar:=SelectTovar(' (#Tmp.BarCode not in (Select BarCode From ContractAppendixTovar WHERE ContractNo = '+quContractAppendixContractNo.AsString+' AND AppendixNo = '+quContractAppendixAppendixNo.AsString+') )');
 if ListTovar.Count>0 then
  begin
   for i := 0 to ListTovar.Count-1 do
     begin
       RTovar := ListTovar[i];
       spContractAppendixTovar.Append;
        spContractAppendixTovarBarCode.AsString       := RTovar.BarCode;
        spContractAppendixTovarKolPerPak.AsCurrency   := RTovar.KolPerPak;
        spContractAppendixTovarCompanyName.AsString   := RTovar.CompanyName;
        spContractAppendixTovarEdIzm.AsString         := RTovar.EdIzm;
        spContractAppendixTovarNameTovar.AsString     := RTovar.NameTovar;
       spContractAppendixTovar.Post;
     end;
  end;
end;

procedure TfmEditContractAppendix.acDelTovarExecute(Sender: TObject);
begin
 if (not spContractAppendixTovar.IsEmpty) and
    (Application.MessageBox('Удалить ?','Удаление',MB_YESNO)=ID_YES) then
  begin
   spContractAppendixTovar.Delete;
  end;
end;

procedure TfmEditContractAppendix.quContractAppendixTovarBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateContractAppendixTovar.Apply(ukDelete);
end;

procedure TfmEditContractAppendix.acExitExecute(Sender: TObject);
begin
 fmEditContractAppendix.Close;
end;

procedure TfmEditContractAppendix.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

procedure TfmEditContractAppendix.acAddAppendixExecute(Sender: TObject);
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(1);
 if Period[1]=0 then exit;
 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(AppendixNo) AppendixNo from ContractAppendix where ContractNo=:ContractNo');
 quWork.ParamByName('ContractNo').AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
 quWork.Open;
 quContractAppendix.Append;
 quContractAppendixContractNo.AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
 quContractAppendixAppendixNo.AsInteger:=quWork.FieldByName('AppendixNo').AsInteger+1;
 quWork.Close;
 quContractAppendixDateAppendix.AsDateTime:=Period[1];
 quContractAppendix.Post;
 LoadTreeView;
end;

procedure TfmEditContractAppendix.quContractAppendixBeforePost(
  DataSet: TDataSet);
begin
 if quContractAppendix.State=dsInsert then  UpdateContactAppendix.Apply(ukInsert)
                                      else  UpdateContactAppendix.Apply(ukModify);
end;

procedure TfmEditContractAppendix.acDelAppendixExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  begin
   if quContractAppendix.Locate('AppendixNo',PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^,[]) then
    begin
     quContractAppendix.Delete;
     TreeView1.Items.Delete(TreeView1.Items[TreeView1.Selected.AbsoluteIndex]);
    end;
  end;
end;

procedure TfmEditContractAppendix.acCopyAppendixExecute(Sender: TObject);
var
 Period:TPeriodDate;
 OldAppendixNo,NewAppendixNo:integer;
begin
 Period:=ZapDate(1);
 if Period[1]=0 then exit;

 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(AppendixNo) AppendixNo from ContractAppendix where ContractNo=:ContractNo');
 quWork.ParamByName('ContractNo').AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
 quWork.Open;
 NewAppendixNo:=quWork.FieldByName('AppendixNo').AsInteger+1;
 quWork.Close;

 quContractAppendix.Append;
 quContractAppendixContractNo.AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
 quContractAppendixAppendixNo.AsInteger:=NewAppendixNo;
 quContractAppendixDateAppendix.AsDateTime:=Period[1];
 quContractAppendix.Post;

 OldAppendixNo:=PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^;
 quWork.SQL.Clear;
 quWork.SQL.Add('insert into ContractAppendixTovar '+
                ' (ContractNo,AppendixNo,BarCode,PriceIn) '+
                ' select ContractNo,:NewAppendixNo,BarCode,PriceIn '+
                ' from ContractAppendixTovar '+
                ' where ContractNo=:ContractNo and '+
                '      AppendixNo=:OldAppendixNo ');
 quWork.ParamByName('ContractNo').AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
 quWork.ParamByName('OldAppendixNo').AsInteger:=OldAppendixNo;
 quWork.ParamByName('NewAppendixNo').AsInteger:=NewAppendixNo;
 quWork.ExecSQL;
 LoadTreeView;
end;

procedure TfmEditContractAppendix.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;
begin
 if (Key in Data0.SearchSet) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].ReadOnly) then
  begin
   SearchString:=SearchString+Key;
   Key:=chr(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   Found:=False;
   end;
   if (not Found) and
      (RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString) then
    SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end;
end;

procedure TfmEditContractAppendix.acPrintExecute(Sender: TObject);
begin
 spContractAppendixTovar.DisableControls;
 spContractAppendixTovar.Close;
 spContractAppendixTovar.ParamByName('@ContractNo').AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
 spContractAppendixTovar.ParamByName('@AppendixNo').AsInteger:=PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^;
 SetEnableAddAndDelTovar(PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^>0);
 spContractAppendixTovar.Open;
 try
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile('ContractAppendixTovar0.fr3');
   frxReport1.ShowReport;
 finally
 spContractAppendixTovar.EnableControls;
 end;
end;

procedure TfmEditContractAppendix.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
var
 Year,Month,Day:word;
begin
 if ParName='NamePost' then
  begin
   dmDataModule.quGetPost.ParamByName('OKPO').AsString:=fmContracts.spSelectContractsOKPO.AsString;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='FirmName' then
  begin
   dmDataModule.quGetPost.ParamByName('OKPO').AsString:=dmDataModule.FirmOKPO;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='RepTitle' then
  begin
   quContractAppendix.Locate('AppendixNo',PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^,[]);
   ParValue:=format('Прайс-лист к договору №%s от %s ',[fmContracts.spSelectContractsNomContract.AsString,fmContracts.spSelectContractsDateContract.AsString]);;
  end;
 if ParName='RepTitle' then
  begin
   quContractAppendix.Locate('AppendixNo',PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^,[]);
   ParValue:=format('К договору поставки №%s от %sг.',[fmContracts.spSelectContractsNomContract.AsString,fmContracts.spSelectContractsDateContract.AsString]);;
  end;
 if ParName='RepTitle2' then
  begin
   quContractAppendix.Locate('AppendixNo',PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^,[]);
   ParValue:=format('Настоящая Спецификация принята сторонами в дополнение к договору поставки №%s от %s г. и является его неотъемлемой частью.',[fmContracts.spSelectContractsNomContract.AsString,fmContracts.spSelectContractsDateContract.AsDateTime]);;
  end;

 if ParName='DateAppendixStr' then
  begin
   DecodeDate(quContractAppendixDateAppendix.AsDateTime,Year,Month,Day);
   ParValue:=format('"%.2d" %s %d',[Day,MonthToString(Month,True),Year]);
  end;

 if ParName='Director' then
  begin
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('SurName').AsString;

   if length(dmDataModule.quGetPost.FieldByName('FirstName').AsString)>0 then
    ParValue:=ParValue+' '+Copy(dmDataModule.quGetPost.FieldByName('FirstName').AsString,1,1)+'.';
   if length(dmDataModule.quGetPost.FieldByName('Patronymic').AsString)>0 then
    ParValue := ParValue + Copy(dmDataModule.quGetPost.FieldByName('Patronymic').AsString,1,1)+'.';
   dmDataModule.quGetPost.Close;
  end;

end;

procedure TfmEditContractAppendix.SetEnableAddAndDelTovar(lSet:Boolean);
begin
 acAddTovar.Enabled := lSet;
 acDelTovar.Enabled := lSet;
end;

procedure TfmEditContractAppendix.RxDBGrid1Exit(Sender: TObject);
begin
  if spContractAppendixTovar.State in [dsInsert,dsEdit]  then
     spContractAppendixTovar.Post;
end;

procedure TfmEditContractAppendix.dePostEnter(Sender: TObject);
begin
   if fmContracts.spSelectContractsOKPO.IsNull then ChangePost;
end;

procedure TfmEditContractAppendix.dePostDblClick(Sender: TObject);
begin
   ChangePost;
end;

procedure TfmEditContractAppendix.dePostKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key=VK_RETURN then  ChangePost;
end;

procedure TfmEditContractAppendix.ChangePost;
var RecPost : TRecPost;
begin
 RecPost := SelectPostWithOKPO('(1)');
 if RecPost.OKPO = '-1' then Exit;
 fmContracts.spSelectContractsName.AsString := RecPost.Name;
 fmContracts.spSelectContractsOKPO.AsString := RecPost.OKPO;
end;

procedure TfmEditContractAppendix.Panel1Exit(Sender: TObject);
begin
 if fmContracts.spSelectContractsOKPO.IsNull then
  begin
   fmEditContractAppendix.ActiveControl:=dePost;
   SysUtils.Beep;
   exit;
  end;

 try
 if fmContracts.spSelectContracts.State in [dsEdit,dsInsert] then
    fmContracts.spSelectContracts.Post;
 except
   deNomContract.SetFocus;
 end;

 if not quContractAppendix.Active then
  begin
   quContractAppendix.ParamByName('ContractNo').AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
   quContractAppendix.Open;
   LoadTreeView;
  end;

  if not quContractAppendix.IsEmpty then
  if not spContractAppendixTovar.Active then
  begin
   spContractAppendixTovar.ParamByName('@ContractNo').AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
   spContractAppendixTovar.ParamByName('@AppendixNo').AsInteger:=PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^;
   spContractAppendixTovar.Open;
  end;
end;

procedure TfmEditContractAppendix.spContractAppendixTovarBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateContractAppendixTovar.Apply(ukDelete);
end;

procedure TfmEditContractAppendix.spContractAppendixTovarBeforePost(
  DataSet: TDataSet);
begin
 if spContractAppendixTovar.State=dsInsert then  UpdateContractAppendixTovar.Apply(ukInsert)
                                           else  UpdateContractAppendixTovar.Apply(ukModify);
end;

procedure TfmEditContractAppendix.spContractAppendixTovarNewRecord(
  DataSet: TDataSet);
begin
 spContractAppendixTovarContractNo.AsInteger:=fmContracts.spSelectContractsContractNo.AsInteger;
 spContractAppendixTovarAppendixNo.AsInteger:=PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^;
 spContractAppendixTovarPriceIn.AsInteger:=0;
end;

procedure TfmEditContractAppendix.quContractAppendixBeforeDelete(
  DataSet: TDataSet);
begin
  UpdateContactAppendix.Apply(ukDelete);
end;

procedure TfmEditContractAppendix.ActionList1Change(Sender: TObject);
begin
   acAddTovar.Enabled := RxDBGrid1.Focused;
   acDelTovar.Enabled := RxDBGrid1.Focused;
end;

procedure TfmEditContractAppendix.acFilterAllExecute(Sender: TObject);
begin
 spContractAppendixTovar.Filtered := False;
 spContractAppendixTovar.Filter := '';
 SetEnabledFilter(True);
end;

procedure TfmEditContractAppendix.SetEnabledFilter(SetValue: Boolean);
begin
 acFilterAll.Enabled := not SetValue;
 acFilterBuyOnly.Enabled := SetValue;
 acFilterNotBuyOnly.Enabled := SetValue;
end;

procedure TfmEditContractAppendix.acFilterBuyOnlyExecute(Sender: TObject);
begin
  spContractAppendixTovar.Filtered := False;
  spContractAppendixTovar.Filter := 'NotBuy = 0';
  spContractAppendixTovar.Filtered := True;
  SetEnabledFilter(False);
end;

procedure TfmEditContractAppendix.acFilterNotBuyOnlyExecute(
  Sender: TObject);
begin
  spContractAppendixTovar.Filtered := False;
  spContractAppendixTovar.Filter := 'NotBuy = 1';
  spContractAppendixTovar.Filtered := True;
  SetEnabledFilter(False);
end;

procedure TfmEditContractAppendix.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
  SetSortingInRxDBGridSP(spContractAppendixTovar, RxDBGrid1, ACol , 'BarCode',spContractAppendixTovarBarCode.AsString );
end;

end.
