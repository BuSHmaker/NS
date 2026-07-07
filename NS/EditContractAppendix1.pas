unit EditContractAppendix1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, ComCtrls, ImgList,
  ToolWin, ActnList, Menus, frxClass, frxDBSet,data, DBGridEh;


type
  TfmEditContractAppendixCompany = class(TForm)
    TreeView1: TTreeView;
    Splitter1: TSplitter;
    quContractAppendix: TQuery;
    ImageList1: TImageList;
    quContractAppendixCompany: TQuery;
    dsContractAppendixCompany: TDataSource;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    quContractAppendixCompanyContractNo: TSmallintField;
    quContractAppendixCompanyAppendixNo: TSmallintField;
    ActionList1: TActionList;
    acAddCompany: TAction;
    UpdateContractAppendixCompany: TUpdateSQL;
    PopupMenu1: TPopupMenu;
    PopupMenu2: TPopupMenu;
    N1: TMenuItem;
    acDelCompany: TAction;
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
    frxDBCAC1: TfrxDBDataset;
    quContractAppendixCompanyCompanyNo: TSmallintField;
    quContractAppendixCompanyMinCount: TBCDField;
    quContractAppendixCompanyMinSumma: TBCDField;
    quContractAppendixCompanyCompanyName: TStringField;
    quContractAppendixCompanyPriceCount: TBCDField;
    quContractAppendixCompanyPercentCount: TBCDField;
    acControl: TAction;
    quContractAppendixContractNo: TSmallintField;
    quContractAppendixAppendixNo: TSmallintField;
    quContractAppendixDateAppendix: TDateTimeField;
    quContractAppendixDateContract: TDateTimeField;
    N6: TMenuItem;
    N7: TMenuItem;
    ToolButton3: TToolButton;
    frxReport1: TfrxReport;
    PageControl1: TPageControl;
    tsTipOplat1: TTabSheet;
    tsTipOplat2: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    quContractAppendixTipOplat: TSmallintField;
    UpdateSQL1: TUpdateSQL;
    dsGetContractAppendixCompanyByOplat: TDataSource;
    spGetContractAppendixCompanyByOplat: TStoredProc;
    DBGridEh1: TDBGridEh;
    acAddAppendixOplat: TAction;
    PopupMenu3: TPopupMenu;
    N8: TMenuItem;
    acAddColumn: TAction;
    N9: TMenuItem;
    acDelCompanyOplat: TAction;
    N10: TMenuItem;
    N11: TMenuItem;
    acDelColumn: TAction;
    N12: TMenuItem;
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure acAddCompanyExecute(Sender: TObject);
    procedure quContractAppendixCompanyNewRecord(DataSet: TDataSet);
    procedure quContractAppendixCompanyBeforePost(DataSet: TDataSet);
    procedure acDelCompanyExecute(Sender: TObject);
    procedure quContractAppendixCompanyBeforeDelete(DataSet: TDataSet);
    procedure acExitExecute(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acAddAppendixExecute(Sender: TObject);
    procedure quContractAppendixBeforePost(DataSet: TDataSet);
    procedure quContractAppendixBeforeDelete(DataSet: TDataSet);
    procedure acDelAppendixExecute(Sender: TObject);
    procedure acCopyAppendixExecute(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure SetEnableAddAndDelCompany(lSet:Boolean);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure acControlExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure spGetContractAppendixCompanyByOplatAfterOpen(
      DataSet: TDataSet);
    procedure spGetContractAppendixCompanyByOplatSummaPlanChange(
      Sender: TField);
    procedure spGetContractAppendixCompanyByOplatSummaConstChange(
      Sender: TField);
    procedure spGetContractAppendixCompanyByOplatSummaOplatChange(
      Sender: TField);
    procedure acAddAppendixOplatExecute(Sender: TObject);
    procedure acAddColumnExecute(Sender: TObject);
    procedure acDelCompanyOplatExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acDelColumnExecute(Sender: TObject);
  private
    Contract:TRContract;
    lShowMessage : Boolean;
    { Private declarations }
    ContractNo : integer;
    AppendixNo:SmallInt;
    SearchString:string;
    procedure LoadTreeView;
  public
    { Public declarations }
  end;

type
  TInfoContractAppendix = class (TObject)
  private
    pAppendixNo,pTipOplat:SmallInt;
  public
    constructor Create(AppendixNo,TipOplat:SmallInt);
    property AppendixNo:SmallInt read pAppendixNo write pAppendixNo;
    property TipOplat:SmallInt read pTipOplat write pTipOplat;
  end;

var
  fmEditContractAppendixCompany: TfmEditContractAppendixCompany;
procedure EditContractAppendixCompany(Contract:TRContract);
implementation

uses Company0, GetDate0, SelectCompany0, EditContractAppendix0,
  StoreChekForContract0, SelectItem0, ContractAppendixColumnAdd0;

{$R *.DFM}

procedure EditContractAppendixCompany(Contract:TRContract);
begin
 fmEditContractAppendixCompany:=TfmEditContractAppendixCompany.Create(Application);
 try
 fmEditContractAppendixCompany.ContractNo:=Contract.ContractNo;
 fmEditContractAppendixCompany.Contract := Contract;
 with fmEditContractAppendixCompany do
  begin
   tsTipOplat1.TabVisible:=False;
   tsTipOplat2.TabVisible:=False;
   quContractAppendixCompany.ParamByName('ContractNo').AsInteger:=ContractNo;
   quContractAppendix.ParamByName('ContractNo').AsInteger:=ContractNo;
   LoadTreeView;
   if dmDataModule.quContracts.Active then
    fmEditContractAppendixCompany.Caption := fmEditContractAppendixCompany.Caption +
                                             format(' к договору № %s от %s ',[Contract.NomContract ,
                                                                               Contract.DateContract]);
   fmEditContractAppendixCompany.ShowModal;
  end;
 finally
 fmEditContractAppendixCompany.quContractAppendixCompany.Close;
 fmEditContractAppendixCompany.quContractAppendix.Close;
 fmEditContractAppendixCompany.Free;
 end;
end;

procedure TfmEditContractAppendixCompany.LoadTreeView;
var
 FirstNode,Node:TTreeNode;
 i:integer;
begin
 quContractAppendix.Close;
 quContractAppendix.Open;
 Node:=nil;
 TreeView1.Items.BeginUpdate;
 for i:=0 to TreeView1.Items.Count-1 do
  begin
   if Assigned(TreeView1.Items[i].Data) then
    TInfoContractAppendix(TreeView1.Items[i].Data).Free;
  end;
 TreeView1.Items.Clear;
 FirstNode:=TreeView1.Items.AddObjectFirst(nil,'Услуги мерчендайзинга',TInfoContractAppendix.Create(0,0));
 FirstNode.HasChildren:=True;
 while not quContractAppendix.Eof do
  begin
   Node:=TreeView1.Items.AddChildObject(FirstNode,quContractAppendixDateAppendix.AsString,TInfoContractAppendix.Create(quContractAppendixAppendixNo.AsInteger,quContractAppendixTipOplat.AsInteger));
   Node.ImageIndex:=0;
   quContractAppendix.Next;
  end;
 TreeView1.FullExpand;
 if Assigned(Node) then
  Node.Selected:=True;
 TreeView1.Items.EndUpdate;
end;

constructor TInfoContractAppendix.Create(AppendixNo,TipOplat:SmallInt);
begin
 pAppendixNo:=AppendixNo;
 pTipOplat:=TipOplat;
end;


procedure TfmEditContractAppendixCompany.TreeView1Change(Sender: TObject;
  Node: TTreeNode);
begin
 fmEditContractAppendixCompany.AppendixNo :=TInfoContractAppendix(TreeView1.Items[Node.AbsoluteIndex].Data).AppendixNo;
 case TInfoContractAppendix(TreeView1.Items[Node.AbsoluteIndex].Data).TipOplat of
  1:begin //схема выплат по отгрузке
     quContractAppendixCompany.Close;
     quContractAppendixCompany.ParamByName('AppendixNo').AsInteger:=TInfoContractAppendix(TreeView1.Items[Node.AbsoluteIndex].Data).AppendixNo;
     SetEnableAddAndDelCompany(TInfoContractAppendix(TreeView1.Items[Node.AbsoluteIndex].Data).AppendixNo>0);
     quContractAppendixCompany.Open;
     PageControl1.ActivePage:=tsTipOplat1;
   end;
  2:begin //схема выплат по принесённым деньгам
     PageControl1.ActivePage:=tsTipOplat2;
     spGetContractAppendixCompanyByOplat.Close;
     spGetContractAppendixCompanyByOplat.ParamByName('@AppendixNo').AsInteger:=TInfoContractAppendix(TreeView1.Items[Node.AbsoluteIndex].Data).AppendixNo;
     spGetContractAppendixCompanyByOplat.ParamByName('@ContractNo').AsInteger:=fmEditContractAppendixCompany.ContractNo;
     spGetContractAppendixCompanyByOplat.Open;
    end;
 end;
end;

procedure TfmEditContractAppendixCompany.acAddCompanyExecute(Sender: TObject);
var
// RetCompany:TRetCompany;
 sCompanys : string;
begin
 sCompanys :=  SelectCompany;
 if sCompanys <> '' then
   begin
   quWork.SQL.Clear;
   quWork.SQL.Add('insert into ContractAppendixCompany '+
                ' (ContractNo,AppendixNo,CompanyNo,MinCount,MinSumma,PriceCount)'+
                'select :ContractNo,:AppendixNo,CompanyNo,0,0,0 '+
                'from Company '+
                'where CompanyNo in' + sCompanys);
   quWork.ParamByName('ContractNo').AsInteger:=fmEditContractAppendixCompany.ContractNo;
   quWork.ParamByName('AppendixNo').AsInteger:=fmEditContractAppendixCompany.AppendixNo;
   quWork.ExecSQL;
   quContractAppendixCompany.Close;
   quContractAppendixCompany.Open;
   end;
end;

procedure TfmEditContractAppendixCompany.quContractAppendixCompanyNewRecord(
  DataSet: TDataSet);
begin
 quContractAppendixCompanyContractNo.AsInteger:=ContractNo;
 quContractAppendixCompanyAppendixNo.AsInteger:=TInfoContractAppendix(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data).AppendixNo;
 quContractAppendixCompanyMinCount.AsInteger:=0;
 quContractAppendixCompanyMinSumma.AsFloat:=0;
end;

procedure TfmEditContractAppendixCompany.quContractAppendixCompanyBeforePost(
  DataSet: TDataSet);
begin
 if (quContractAppendixCompanyPriceCount.AsInteger > 0) and (quContractAppendixCompanyPercentCount.AsInteger > 0) then
  begin
   if RxDBGrid1.Col < 4 then
      begin
       if lShowMessage then Application.MessageBox('Одновременно процент от выборки и стоимость одной позиции вводить нельзя !' + CHR(13)+
       ' Процент от выборки будет обнулен ','Внимание!!!',MB_OK);
       quContractAppendixCompanyPercentCount.AsInteger := 0;
       lShowMessage := False;
      end
      else
      begin
       if lShowMessage then Application.MessageBox('Одновременно процент от выборки и стоимость одной позиции вводить нельзя !' + CHR(13)+
       ' Стоимость позиции будет обнулена','Внимание!!!',MB_OK);
       quContractAppendixCompanyPriceCount.AsInteger := 0;
       lShowMessage := False;
      end;
  end;
 if quContractAppendixCompany.State=dsInsert then
  UpdateContractAppendixCompany.Apply(ukInsert)
 else
  UpdateContractAppendixCompany.Apply(ukModify);
end;

procedure TfmEditContractAppendixCompany.acDelCompanyExecute(Sender: TObject);
begin
 if (not quContractAppendixCompany.IsEmpty) and
    (Application.MessageBox('Удалить ?','Удаление',MB_YESNO)=ID_YES) then
  begin
   quContractAppendixCompany.Delete;
  end;
end;

procedure TfmEditContractAppendixCompany.quContractAppendixCompanyBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateContractAppendixCompany.Apply(ukDelete);
end;

procedure TfmEditContractAppendixCompany.acExitExecute(Sender: TObject);
begin
 fmEditContractAppendixCompany.Close;
end;

procedure TfmEditContractAppendixCompany.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
          //   EditContractAppedixCompany;
             SearchString:='';
            end;
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

procedure TfmEditContractAppendixCompany.acAddAppendixExecute(Sender: TObject);
var
 Period:TPeriodDate;
 i:Integer;
 Day,Month,Year: word;
begin
 Period:=ZapDate(1);
 if Period[1]=0 then exit;
 DecodeDate(Period[1],Year,Month,Day);

 i:=SelectItem('Тип выплат',['Выплата по отгрузке','Выплата по принесённым деньгам']);
 if i = -1 then exit;

 quWork.SQL.Clear;
 quWork.SQL.Add('select * from ContractAppendix where ContractNo=:ContractNo and '+
                ' DATEPART(month,DateAppendix)=:Month and '+
                ' DATEPART(year,DateAppendix) =:Year  and '+
                ' TipOplat=:TipOplat');
 quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
 quWork.ParamByName('Month').AsInteger:=Month;
 quWork.ParamByName('Year').AsInteger:=Year;
 quWork.ParamByName('TipOplat').AsInteger:=i+1;
 quWork.Open;
 if quWork.RecordCount >0 then begin
  quWork.Close;
  Application.MessageBox('Услуга данного типа уже существует в этом месяце.','Ошибка',MB_OK);
  exit;
 end;



 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(AppendixNo) AppendixNo from ContractAppendix where ContractNo=:ContractNo');
 quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
 quWork.Open;
 quContractAppendix.Append;
 quContractAppendixContractNo.AsInteger:=ContractNo;
 quContractAppendixAppendixNo.AsInteger:=quWork.FieldByName('AppendixNo').AsInteger+1;
 quContractAppendixTipOplat.AsInteger:=i+1;
 quWork.Close;
 quContractAppendixDateAppendix.AsDateTime:=Period[1];
 quContractAppendix.Post;
 LoadTreeView;
end;

procedure TfmEditContractAppendixCompany.quContractAppendixBeforePost(
  DataSet: TDataSet);
begin
 if quContractAppendix.State=dsInsert then
  UpdateContactAppendix.Apply(ukInsert)
 else
  UpdateContactAppendix.Apply(ukModify);
end;

procedure TfmEditContractAppendixCompany.quContractAppendixBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateContactAppendix.Apply(ukDelete);
end;

procedure TfmEditContractAppendixCompany.acDelAppendixExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  begin
   if quContractAppendix.Locate('AppendixNo',TInfoContractAppendix(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data).AppendixNo,[]) then
    begin
     quContractAppendix.Delete;
     TreeView1.Items.Delete(TreeView1.Items[TreeView1.Selected.AbsoluteIndex]);
    end;
  end;
end;

procedure TfmEditContractAppendixCompany.acCopyAppendixExecute(Sender: TObject);
var
 Period:TPeriodDate;
 OldAppendixNo,NewAppendixNo, NewTipOplat:integer;
 Day,Month,Year: word;
begin
 Period:=ZapDate(1);
 if Period[1]=0 then exit;
 DecodeDate(Period[1],Year,Month,Day);

 quWork.SQL.Clear;
 quWork.SQL.Add('select * from ContractAppendix where ContractNo=:ContractNo and '+
                ' DATEPART(month,DateAppendix)=:Month and '+
                ' DATEPART(year,DateAppendix) =:Year  and '+
                ' TipOplat=:TipOplat');
 quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
 quWork.ParamByName('Month').AsInteger:=Month;
 quWork.ParamByName('Year').AsInteger:=Year;
 quWork.ParamByName('TipOplat').AsInteger:=TInfoContractAppendix(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data).TipOplat;
 quWork.Open;
 if quWork.RecordCount >0 then begin
  quWork.Close;
  Application.MessageBox('Услуга данного типа уже существует в этом месяце.','Ошибка',MB_OK);
  exit;
 end;

 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(AppendixNo) AppendixNo from ContractAppendix where ContractNo=:ContractNo');
 quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
 quWork.Open;
 NewAppendixNo:=quWork.FieldByName('AppendixNo').AsInteger+1;
 quWork.Close;
 NewTipOplat:=TInfoContractAppendix(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data).TipOplat;

 quContractAppendix.Append;
 quContractAppendixContractNo.AsInteger:=ContractNo;
 quContractAppendixAppendixNo.AsInteger:=NewAppendixNo;
 quContractAppendixDateAppendix.AsDateTime:=Period[1];
 quContractAppendixTipOplat.AsInteger:= NewTipOplat;
 quContractAppendix.Post;

 OldAppendixNo:=TInfoContractAppendix(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data).AppendixNo;
 quWork.SQL.Clear;
 if (NewTipOplat =1) then begin
  quWork.SQL.Add('insert into ContractAppendixCompany '+
                 ' (ContractNo,AppendixNo,CompanyNo,MinCount,MinSumma,PriceCount, PercentCount)'+
                 'select ContractNo,:NewAppendixNo,CompanyNo,MinCount,MinSumma,PriceCount, PercentCount '+
                 'from ContractAppendixCompany '+
                 'where ContractNo=:ContractNo and '+
                 '      AppendixNo=:OldAppendixNo ');
  quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
  quWork.ParamByName('OldAppendixNo').AsInteger:=OldAppendixNo;
  quWork.ParamByName('NewAppendixNo').AsInteger:=NewAppendixNo;
 end
 else begin
  quWork.SQL.Add('insert into ContractAppendixCompanybyOplat '+
                 ' (ContractNo,AppendixNo,CompanyNo,SummaOplat,PercentOplat,SummaPlan, SummaConst)'+
                 'select ContractNo,:NewAppendixNo,CompanyNo,SummaOplat,PercentOplat,SummaPlan, SummaConst '+
                 'from ContractAppendixCompanybyOplat '+
                 'where ContractNo=:ContractNo and '+
                 '      AppendixNo=:OldAppendixNo ');
  quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
  quWork.ParamByName('OldAppendixNo').AsInteger:=OldAppendixNo;
  quWork.ParamByName('NewAppendixNo').AsInteger:=NewAppendixNo;
 end ;
 quWork.ExecSQL;
 LoadTreeView;

end;

procedure TfmEditContractAppendixCompany.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;
begin
 if (Key in Data.SearchSet) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].ReadOnly) then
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

procedure TfmEditContractAppendixCompany.RxDBGrid1DblClick(Sender: TObject);
begin
// EditContractAppedixCompany;
end;

procedure TfmEditContractAppendixCompany.acPrintExecute(Sender: TObject);
begin
 quContractAppendixCompany.DisableControls;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'ContractAppendixCompany0.fr3');
 frxReport1.ShowReport;
 finally
 quContractAppendixCompany.EnableControls;
 end;
end;

procedure TfmEditContractAppendixCompany.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='FirmName' then
  begin
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.quContractsPostNo.AsInteger;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;
   if ParName='Address' then
    ParValue := fmEditContractAppendixCompany.Contract.Address;
 if ParName='RepTitle' then
  begin
   quContractAppendix.Locate('AppendixNo',TInfoContractAppendix(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data).AppendixNo,[]);
   ParValue:=format('Приложение от %s к договору № %s от %s ',[
                     fmEditContractAppendixCompany.quContractAppendixDateAppendix.AsString,
                     Contract.NomContract,Contract.DateContract]);
  end;
end;
procedure TfmEditContractAppendixCompany.SetEnableAddAndDelCompany(lSet:Boolean);
begin
acAddCompany.Enabled := lSet;
acDelCompany.Enabled := lSet;
end;

procedure TfmEditContractAppendixCompany.RxDBGrid1Exit(Sender: TObject);
begin
 if quContractAppendixCompany.State in [dsInsert,dsEdit] then
  quContractAppendixCompany.Post;

end;

procedure TfmEditContractAppendixCompany.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if quContractAppendixCompany.State in [dsInsert,dsEdit] then
          quContractAppendixCompany.Post;
end;

procedure TfmEditContractAppendixCompany.FormCreate(Sender: TObject);
begin
lShowMessage := True;
end;

procedure TfmEditContractAppendixCompany.acControlExecute(Sender: TObject);
begin
 StoreCheckForContract(quContractAppendixContractNo.AsInteger,quContractAppendixDateContract.AsDateTime,Date);
end;

procedure TfmEditContractAppendixCompany.FormDestroy(Sender: TObject);
var
 i:integer;
begin
 for i:=0 to TreeView1.Items.Count-1 do
  begin
   if Assigned(TreeView1.Items[i].Data) then
    TInfoContractAppendix(TreeView1.Items[i].Data).Free;
  end;
end;

procedure TfmEditContractAppendixCompany.spGetContractAppendixCompanyByOplatAfterOpen(
  DataSet: TDataSet);
var
 i:integer;
begin
 DBGridEh1.Columns.Clear;
 for i:=0 to spGetContractAppendixCompanyByOplat.FieldCount-1 do
  begin
   if (Pos('CompanyNo',spGetContractAppendixCompanyByOplat.Fields[i].FieldName)>0) or
      (Pos('AppendixNo',spGetContractAppendixCompanyByOplat.Fields[i].FieldName)>0) or
      (Pos('ContractNo',spGetContractAppendixCompanyByOplat.Fields[i].FieldName)>0)  then continue;

   with DBGridEh1.Columns.Add do
    begin
     FieldName:=spGetContractAppendixCompanyByOplat.Fields[i].FieldName;
     if (Pos('SummaOplat',spGetContractAppendixCompanyByOplat.Fields[i].FieldName)>0) then
      begin
       Title.Caption:='Сумма полученных денег|'+Copy(spGetContractAppendixCompanyByOplat.Fields[i].FieldName,11,200);
       Width:=65;
       spGetContractAppendixCompanyByOplat.Fields[i].OnChange:=spGetContractAppendixCompanyByOplatSummaOplatChange;
      end
     else
      if (Pos('CompanyName',spGetContractAppendixCompanyByOplat.Fields[i].FieldName)>0) then
       begin
        Title.Caption:='Производитель';
        width:=161;
        ReadOnly:=True;
       end
      else
       if (Pos('SummaPlan',spGetContractAppendixCompanyByOplat.Fields[i].FieldName)>0) then
        begin
         Title.Caption:='План';
         spGetContractAppendixCompanyByOplat.Fields[i].OnChange:=spGetContractAppendixCompanyByOplatSummaPlanChange;
        end
       else
        if (Pos('SummaConst',spGetContractAppendixCompanyByOplat.Fields[i].FieldName)>0) then
         begin
          Title.Caption:='Оплата полок';
          spGetContractAppendixCompanyByOplat.Fields[i].OnChange:=spGetContractAppendixCompanyByOplatSummaConstChange;
         end
        else
         begin
          Title.Caption:=spGetContractAppendixCompanyByOplat.Fields[i].FieldName;
         end;
    end;
  end;
end;

procedure TfmEditContractAppendixCompany.spGetContractAppendixCompanyByOplatSummaPlanChange(
  Sender: TField);
begin
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('update ContractAppendixCompanyByOplat set SummaPlan=:SummaPlan '+
                'where ContractNo=:ContractNo and '+
                '      AppendixNo=:AppendixNo and '+
                '      CompanyNo=:CompanyNo');
 quWork.ParamByName('ContractNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('ContractNo').AsInteger;
 quWork.ParamByName('AppendixNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('AppendixNo').AsInteger;
 quWork.ParamByName('CompanyNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('CompanyNo').AsInteger;
 quWork.ParamByName('SummaPlan').AsCurrency:=spGetContractAppendixCompanyByOplat.FieldByName('SummaPlan').AsCurrency;
 quWork.ExecSQL;
end;

procedure TfmEditContractAppendixCompany.spGetContractAppendixCompanyByOplatSummaConstChange(
  Sender: TField);
begin
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('update ContractAppendixCompanyByOplat set SummaConst=:SummaConst '+
                'where ContractNo=:ContractNo and '+
                '      AppendixNo=:AppendixNo and '+
                '      CompanyNo=:CompanyNo');
 quWork.ParamByName('ContractNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('ContractNo').AsInteger;
 quWork.ParamByName('AppendixNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('AppendixNo').AsInteger;
 quWork.ParamByName('CompanyNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('CompanyNo').AsInteger;
 quWork.ParamByName('SummaConst').AsCurrency:=spGetContractAppendixCompanyByOplat.FieldByName('SummaConst').AsCurrency;
 quWork.ExecSQL;
end;

procedure TfmEditContractAppendixCompany.spGetContractAppendixCompanyByOplatSummaOplatChange(
  Sender: TField);
begin
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('if exists(select * from ContractAppendixCompanyByOplat where ContractNo=:ContractNo and AppendixNo=:AppendixNo and CompanyNo=:CompanyNo and SummaOplat=:SummaOplat) ' +
                ' begin '+
                '  update ContractAppendixCompanyByOplat set PercentOplat=:PercentOplat '+
                '  where ContractNo=:ContractNo and '+
                '        AppendixNo=:AppendixNo and '+
                '        CompanyNo=:CompanyNo   and '+
                '        SummaOplat=:SummaOplat '+
                ' end '+
                'else '+
                ' begin '+
                '  insert into ContractAppendixCompanyByOplat '+
                '   (ContractNo,AppendixNo,CompanyNo,SummaOplat,PercentOplat,SummaPlan,SummaConst) '+
                '  select :ContractNo,:AppendixNo,:CompanyNo,:SummaOplat,:PercentOplat,'+
                '     (select MAX(SummaPlan) from ContractAppendixCompanyByOplat where ContractNo=:ContractNo and AppendixNo=:AppendixNo and CompanyNo=:CompanyNo),'+
                '     (select MAX(SummaConst) from ContractAppendixCompanyByOplat where ContractNo=:ContractNo and AppendixNo=:AppendixNo and CompanyNo=:CompanyNo) '+
                ' end '
                );
 quWork.ParamByName('ContractNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('ContractNo').AsInteger;
 quWork.ParamByName('AppendixNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('AppendixNo').AsInteger;
 quWork.ParamByName('CompanyNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('CompanyNo').AsInteger;
 quWork.ParamByName('PercentOplat').AsCurrency:=Sender.AsCurrency;
 quWork.ParamByName('SummaOplat').AsString:=Copy(Sender.FieldName,Length('SummaOplat')+1,20);
 quWork.ExecSQL;
end;

procedure TfmEditContractAppendixCompany.acAddAppendixOplatExecute(
  Sender: TObject);
var
 sCompanys : string;
begin
 sCompanys :=  SelectCompany;
 if sCompanys <> '' then
  begin
   if spGetContractAppendixCompanyByOplat.IsEmpty then
    begin
     fmContractAppendixColumnAdd:=TfmContractAppendixColumnAdd.Create(Application);
     try
     with fmContractAppendixColumnAdd do
      begin
       quColumns.ParamByName('ContractNo').AsInteger:=ContractNo;
       quColumns.ParamByName('AppendixNo').AsInteger:=AppendixNo;
       quColumns.Open;
       if fmContractAppendixColumnAdd.ShowModal=mrOK then
        begin
         if (quColumns.State=dsInsert) and (quColumnsSummaOplat.AsCurrency>0) then
          quColumns.Post;

         quColumns.First;
         while not quColumns.Eof do
          begin
           quWork.SQL.Clear;
           quWork.SQL.Add('insert into ContractAppendixCompanyByOplat '+
                          ' (ContractNo,AppendixNo,CompanyNo,SummaOplat,PercentOplat)'+
                          'select :ContractNo,:AppendixNo,Company.CompanyNo,:SummaOplat,0 '+
                          'from Company '+
                          'where Company.CompanyNo in' + sCompanys);
           quWork.ParamByName('ContractNo').AsInteger:=fmEditContractAppendixCompany.ContractNo;
           quWork.ParamByName('AppendixNo').AsInteger:=fmEditContractAppendixCompany.AppendixNo;
           quWork.ParamByName('SummaOplat').AsInteger:=quColumnsSummaOplat.AsInteger;
           quWork.ExecSQL;
           quColumns.Next;
          end;
        end;
      end;
     finally
     fmContractAppendixColumnAdd.quColumns.Close;
     fmContractAppendixColumnAdd.Free;
     end;
    end
   else
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('insert into ContractAppendixCompanyByOplat '+
                  ' (ContractNo,AppendixNo,CompanyNo,SummaOplat,PercentOplat)'+
                  'select :ContractNo,:AppendixNo,Company.CompanyNo,C.SummaOplat,0'+
                  'from Company, '+
                  '           (select SummaOplat,max(SummaPlan) SummaPlan '+
                  '            from ContractAppendixCompanyByOplat '+
                  '            where ContractAppendixCompanyByOplat.ContractNo=:ContractNo and '+
                  '                  ContractAppendixCompanyByOplat.AppendixNo=:AppendixNo '+
                  '            group by SummaOplat) AS C '+
                  'where Company.CompanyNo in' + sCompanys+' and '+
                  '      Company.CompanyNo not in (select CompanyNo '+
                  '                                from ContractAppendixCompanyByOplat '+
                  '                                where ContractAppendixCompanyByOplat.ContractNo=:ContractNo and '+
                  '                                      ContractAppendixCompanyByOplat.AppendixNo=:AppendixNo '+
                  '                                group by CompanyNo) ');
     quWork.ParamByName('ContractNo').AsInteger:=fmEditContractAppendixCompany.ContractNo;
     quWork.ParamByName('AppendixNo').AsInteger:=fmEditContractAppendixCompany.AppendixNo;
     quWork.ExecSQL;
    end;
   spGetContractAppendixCompanyByOplat.Close;
   spGetContractAppendixCompanyByOplat.Open;
  end;
end;

procedure TfmEditContractAppendixCompany.acAddColumnExecute(
  Sender: TObject);
begin
 fmContractAppendixColumnAdd:=TfmContractAppendixColumnAdd.Create(Application);
 try
 with fmContractAppendixColumnAdd do
  begin
   quColumns.ParamByName('ContractNo').AsInteger:=ContractNo;
   quColumns.ParamByName('AppendixNo').AsInteger:=AppendixNo;
   quColumns.Open;
   if fmContractAppendixColumnAdd.ShowModal=mrOK then
    begin
     if (quColumns.State=dsInsert) and (quColumnsSummaOplat.AsCurrency>0) then
      quColumns.Post;

     quColumns.First;
     while not quColumns.Eof do
      begin
       quUpdateColumns.ParamByName('ContractNo').AsInteger:=ContractNo;
       quUpdateColumns.ParamByName('AppendixNo').AsInteger:=AppendixNo;
       quUpdateColumns.ParamByName('SummaOplat').AsCurrency:=quColumnsSummaOplat.AsCurrency;
       quUpdateColumns.ExecSQL;
       quColumns.Next;
      end;
    end;
  end;
 finally
 fmContractAppendixColumnAdd.quColumns.Close;
 fmContractAppendixColumnAdd.Free;
 end;
 spGetContractAppendixCompanyByOplat.Close;
 spGetContractAppendixCompanyByOplat.Open;
end;

procedure TfmEditContractAppendixCompany.acDelCompanyOplatExecute(
  Sender: TObject);
begin
 if (Application.MessageBox('Удалить ?','Удаление',MB_YESNO)=ID_YES) then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('delete from ContractAppendixCompanyByOplat '+
                  'where ContractNo=:ContractNo and '+
                  '      AppendixNo=:AppendixNo and '+
                  '      CompanyNo=:CompanyNo');
   quWork.ParamByName('ContractNo').AsInteger:=fmEditContractAppendixCompany.ContractNo;
   quWork.ParamByName('AppendixNo').AsInteger:=fmEditContractAppendixCompany.AppendixNo;
   quWork.ParamByName('CompanyNo').AsInteger:=spGetContractAppendixCompanyByOplat.FieldByName('CompanyNo').AsInteger;
   quWork.ExecSQL;
   spGetContractAppendixCompanyByOplat.Delete;
  end;
end;

procedure TfmEditContractAppendixCompany.ActionList1Update(
  Action: TBasicAction; var Handled: Boolean);
begin
 acDelCompanyOplat.Enabled:=not spGetContractAppendixCompanyByOplat.IsEmpty;
 acAddColumn.Enabled:=not spGetContractAppendixCompanyByOplat.IsEmpty;
 acDelColumn.Enabled:=not spGetContractAppendixCompanyByOplat.IsEmpty;
end;

procedure TfmEditContractAppendixCompany.acDelColumnExecute(
  Sender: TObject);
var
 SummaOplat:string;
begin
 if Pos('SummaOplat',DBGridEh1.Columns[DBGridEh1.Col-1].FieldName)>0 then
  begin
   SummaOplat:=Copy(DBGridEh1.Columns[DBGridEh1.Col-1].FieldName,Length('SummaOplat')+1,255);
   if (Application.MessageBox(PChar('Удалить '+SummaOplat+' ?'),'Удаление',MB_YESNO)=ID_YES) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('delete from ContractAppendixCompanyByOplat '+
                    'where ContractNo=:ContractNo and '+
                    '      AppendixNo=:AppendixNo and '+
                    '      SummaOplat=:SummaOplat');
     quWork.ParamByName('ContractNo').AsInteger:=fmEditContractAppendixCompany.ContractNo;
     quWork.ParamByName('AppendixNo').AsInteger:=fmEditContractAppendixCompany.AppendixNo;
     quWork.ParamByName('SummaOplat').AsString:=SummaOplat;
     quWork.ExecSQL;
     spGetContractAppendixCompanyByOplat.Close;
     spGetContractAppendixCompanyByOplat.Open;;
    end;
  end;
end;

end.
