unit EditContractAppendix0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, ComCtrls, ImgList,
  ToolWin, ActnList, Menus, frxClass, frxDBSet,data;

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
    quContractAppendixTovar: TQuery;
    dsContractAppendixTovar: TDataSource;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    quContractAppendixTovarContractNo: TSmallintField;
    quContractAppendixTovarAppendixNo: TSmallintField;
    quContractAppendixTovarTovarNo: TSmallintField;
    quContractAppendixTovarPriceIn: TBCDField;
    quContractAppendixTovarNameTovar: TStringField;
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
    quContractAppendixTovarPriceOut0: TBCDField;
    quContractAppendixTovarPriceOut1: TBCDField;
    quContractAppendixTovarPriceOut2: TBCDField;
    quContractAppendixTovarPriceOut3: TBCDField;
    quContractAppendixTovarPriceOut4: TBCDField;
    quContractAppendixTovarPriceOut5: TBCDField;
    quContractAppendixTovarPriceOut6: TBCDField;
    quContractAppendixTovarPriceOut7: TBCDField;
    quContractAppendixTovarPriceOut8: TBCDField;
    ToolButton2: TToolButton;
    acPrint: TAction;
    frxDBCAT1: TfrxDBDataset;
    quContractAppendixTovarPercent0: TBCDField;
    quContractAppendixTovarPercent1: TBCDField;
    quContractAppendixTovarPercent2: TBCDField;
    quContractAppendixTovarPercent3: TBCDField;
    quContractAppendixTovarPercent4: TBCDField;
    quContractAppendixTovarPercent5: TBCDField;
    quContractAppendixTovarPercent6: TBCDField;
    quContractAppendixTovarPercent7: TBCDField;
    quContractAppendixTovarPercent8: TBCDField;
    quUpdateTovarPercent: TQuery;
    quGetColnPrice: TQuery;
    quGetColnPriceColnPrice: TSmallintField;
    quContractAppendixTovarEdIzm: TStringField;
    quContractAppendixTovarBarCode: TStringField;
    acExcel: TAction;
    SaveDialogForExcel: TSaveDialog;
    ToolButton3: TToolButton;
    quContractAppendixTovarTimeLife: TBCDField;
    quContractAppendixTovarKolPerPak: TBCDField;
    quContractAppendixTovarCompanyName: TStringField;
    frxReport1: TfrxReport;
    quContractAppendixTovarPriceOut9: TBCDField;
    quContractAppendixTovarPriceOut10: TBCDField;
    quContractAppendixTovarPriceOut11: TBCDField;
    quContractAppendixTovarPriceOut12: TBCDField;
    quContractAppendixTovarPriceOut13: TBCDField;
    quContractAppendixTovarPriceOut14: TBCDField;
    quContractAppendixTovarPercent9: TBCDField;
    quContractAppendixTovarPercent10: TBCDField;
    quContractAppendixTovarPercent11: TBCDField;
    quContractAppendixTovarPercent12: TBCDField;
    quContractAppendixTovarPercent13: TBCDField;
    quContractAppendixTovarPercent14: TBCDField;
    quContractAppendixTovarPriceOut15: TBCDField;
    quContractAppendixTovarPriceOut16: TBCDField;
    quContractAppendixTovarPercent15: TBCDField;
    quContractAppendixTovarPercent16: TBCDField;
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure acAddTovarExecute(Sender: TObject);
    procedure quContractAppendixTovarNewRecord(DataSet: TDataSet);
    procedure quContractAppendixTovarBeforePost(DataSet: TDataSet);
    procedure acDelTovarExecute(Sender: TObject);
    procedure quContractAppendixTovarBeforeDelete(DataSet: TDataSet);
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
    procedure SetEnableAddAndDelTovar(lSet:Boolean);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure acExcelExecute(Sender: TObject);

  private
    { Private declarations }
    ContractNo :SmallInt;
    SearchString:string;
    procedure LoadTreeView;
    function GetPriceSale(TovarNo:integer):Double;
  public
    Contract:TRContract;
    { Public declarations }
  end;

var
  fmEditContractAppendix: TfmEditContractAppendix;
  procedure EditContractAppendix(Contract:TRContract);
implementation

uses Tovar0, GetDate0, EditContractAppedixTovar0, Utils, IUtils;

{$R *.DFM}

procedure EditContractAppendix(Contract:TRContract);
begin
 fmEditContractAppendix:=TfmEditContractAppendix.Create(Application);
 try
 fmEditContractAppendix.ContractNo:=Contract.ContractNo;
 fmEditContractAppendix.Contract := Contract;
 with fmEditContractAppendix do
  begin
   {if Contract.TipContract = 2 then
      begin
        RxDBGrid1.Columns[2].Visible := False;
      end;}
   quContractAppendixTovar.ParamByName('ContractNo').AsInteger:=ContractNo;
   quContractAppendix.ParamByName('ContractNo').AsInteger:=ContractNo;
   LoadTreeView;
   fmEditContractAppendix.ShowModal;
  end;
 finally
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
 quContractAppendixTovar.Close;
 quContractAppendixTovar.ParamByName('AppendixNo').AsInteger:=PInteger(TreeView1.Items[Node.AbsoluteIndex].Data)^;
 SetEnableAddAndDelTovar(PInteger(TreeView1.Items[Node.AbsoluteIndex].Data)^>0);
 quContractAppendixTovar.Open;
end;

procedure TfmEditContractAppendix.acAddTovarExecute(Sender: TObject);
var
 RetTovar:TRetTovar;
 ListTovar: TList;
 TovarItem:TTovar;
 i:integer;
begin
case Contract.TipContract of
1:
 begin
 RetTovar:=Tovar(True);
 if RetTovar.TovarNo>0 then
  begin
   quContractAppendixTovar.Append;
   quContractAppendixTovarTovarNo.AsInteger:=RetTovar.TovarNo;
   quContractAppendixTovarNameTovar.AsString:=RetTovar.NameTovar;
   quWork.SQL.Clear;
   quWork.SQL.Add('select Price0,Price1,Price2,Price3,Price4,Price5,Price6,Price7,Price8,Price9,Price10,Price11,Price12,Price13,Price14,Price15,Price16 from Tovar where TovarNo=:TovarNo');
   quWork.ParamByName('TovarNo').AsInteger:=RetTovar.TovarNo;
   quWork.Open;
   quContractAppendixTovarPriceOut0.AsCurrency:=quWork.FieldByName('Price0').AsCurrency;
   quContractAppendixTovarPriceOut1.AsCurrency:=quWork.FieldByName('Price1').AsCurrency;
   quContractAppendixTovarPriceOut2.AsCurrency:=quWork.FieldByName('Price2').AsCurrency;
   quContractAppendixTovarPriceOut3.AsCurrency:=quWork.FieldByName('Price3').AsCurrency;
   quContractAppendixTovarPriceOut4.AsCurrency:=quWork.FieldByName('Price4').AsCurrency;
   quContractAppendixTovarPriceOut5.AsCurrency:=quWork.FieldByName('Price5').AsCurrency;
   quContractAppendixTovarPriceOut6.AsCurrency:=quWork.FieldByName('Price6').AsCurrency;
   quContractAppendixTovarPriceOut7.AsCurrency:=quWork.FieldByName('Price7').AsCurrency;
   quContractAppendixTovarPriceOut8.AsCurrency:=quWork.FieldByName('Price8').AsCurrency;
   quContractAppendixTovarPriceOut9.AsCurrency:=quWork.FieldByName('Price9').AsCurrency;
   quContractAppendixTovarPriceOut10.AsCurrency:=quWork.FieldByName('Price10').AsCurrency;
   quContractAppendixTovarPriceOut11.AsCurrency:=quWork.FieldByName('Price11').AsCurrency;
   quContractAppendixTovarPriceOut12.AsCurrency:=quWork.FieldByName('Price12').AsCurrency;
   quContractAppendixTovarPriceOut13.AsCurrency:=quWork.FieldByName('Price13').AsCurrency;
   quContractAppendixTovarPriceOut14.AsCurrency:=quWork.FieldByName('Price14').AsCurrency;
   quContractAppendixTovarPriceOut15.AsCurrency:=quWork.FieldByName('Price15').AsCurrency;
   quContractAppendixTovarPriceOut16.AsCurrency:=quWork.FieldByName('Price16').AsCurrency;

   quWork.Close;
   EditContractAppedixTovar;
  end;
 end;
2:
 begin
 ListTovar:=TovarMultiSelect;
 for i:=0 to ListTovar.Count-1 do
  begin
   TovarItem := ListTovar[i];
   quContractAppendixTovar.Append;
   quContractAppendixTovarTovarNo.AsInteger:=TovarItem.TovarNo;
   quContractAppendixTovarNameTovar.AsString:=TovarItem.TovarName;
   quContractAppendixTovarPriceIn.AsFloat := GetPriceSale(TovarItem.TovarNo);
   quContractAppendixTovar.Post;
  end;
 end;
end;
end;

procedure TfmEditContractAppendix.quContractAppendixTovarNewRecord(
  DataSet: TDataSet);
begin
 quContractAppendixTovarContractNo.AsInteger:=ContractNo;
 quContractAppendixTovarAppendixNo.AsInteger:=PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^;
 quContractAppendixTovarPriceIn.AsInteger:=0;
end;

procedure TfmEditContractAppendix.quContractAppendixTovarBeforePost(
  DataSet: TDataSet);
begin
 if quContractAppendixTovar.State=dsInsert then
  UpdateContractAppendixTovar.Apply(ukInsert)
 else
  begin
    with quUpdateTovarPercent do
      begin
        ParamByName('Percent0').AsFloat := quContractAppendixTovar.FieldByName('Percent0').AsFloat;
        ParamByName('Percent1').AsFloat := quContractAppendixTovar.FieldByName('Percent1').AsFloat;
        ParamByName('Percent2').AsFloat := quContractAppendixTovar.FieldByName('Percent2').AsFloat;
        ParamByName('Percent3').AsFloat := quContractAppendixTovar.FieldByName('Percent3').AsFloat;
        ParamByName('Percent4').AsFloat := quContractAppendixTovar.FieldByName('Percent4').AsFloat;
        ParamByName('Percent5').AsFloat := quContractAppendixTovar.FieldByName('Percent5').AsFloat;
        ParamByName('Percent6').AsFloat := quContractAppendixTovar.FieldByName('Percent6').AsFloat;
        ParamByName('Percent7').AsFloat := quContractAppendixTovar.FieldByName('Percent7').AsFloat;
        ParamByName('Percent8').AsFloat := quContractAppendixTovar.FieldByName('Percent8').AsFloat;
        ParamByName('TovarNo').AsInteger := quContractAppendixTovar.FieldByName('TovarNo').AsInteger;
        Prepare;
        ExecSQL;
        UpdateContractAppendixTovar.Apply(ukModify);
      end;
  end;
end;

procedure TfmEditContractAppendix.acDelTovarExecute(Sender: TObject);
begin
 if (not quContractAppendixTovar.IsEmpty) and
    (Application.MessageBox('Удалить ?','Удаление',MB_YESNO)=ID_YES) then
  begin
   quContractAppendixTovar.Delete;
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
  VK_RETURN:begin
             Key:=0;
             if Contract.TipContract = 1 then EditContractAppedixTovar;
             SearchString:='';
            end;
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
 quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
 quWork.Open;
 quContractAppendix.Append;
 quContractAppendixContractNo.AsInteger:=ContractNo;
 quContractAppendixAppendixNo.AsInteger:=quWork.FieldByName('AppendixNo').AsInteger+1;
 quWork.Close;
 quContractAppendixDateAppendix.AsDateTime:=Period[1];
 quContractAppendix.Post;
 LoadTreeView;
end;

procedure TfmEditContractAppendix.quContractAppendixBeforePost(
  DataSet: TDataSet);
begin
 if quContractAppendix.State=dsInsert then
  UpdateContactAppendix.Apply(ukInsert)
 else
  UpdateContactAppendix.Apply(ukModify);
end;

procedure TfmEditContractAppendix.quContractAppendixBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateContactAppendix.Apply(ukDelete);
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
 quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
 quWork.Open;
 NewAppendixNo:=quWork.FieldByName('AppendixNo').AsInteger+1;
 quWork.Close;

 quContractAppendix.Append;
 quContractAppendixContractNo.AsInteger:=ContractNo;
 quContractAppendixAppendixNo.AsInteger:=NewAppendixNo;
 quContractAppendixDateAppendix.AsDateTime:=Period[1];
 quContractAppendix.Post;

 OldAppendixNo:=PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^;
 quWork.SQL.Clear;
 quWork.SQL.Add('insert into ContractAppendixTovar '+
                ' (ContractNo,AppendixNo,TovarNo,PriceIn,PriceOut0,PriceOut1,PriceOut2,PriceOut3,PriceOut4,PriceOut5,PriceOut6,PriceOut7,PriceOut8)'+
                'select ContractNo,:NewAppendixNo,TovarNo,PriceIn,PriceOut0,PriceOut1,PriceOut2,PriceOut3,PriceOut4,PriceOut5,PriceOut6,PriceOut7,PriceOut8 '+
                'from ContractAppendixTovar '+
                'where ContractNo=:ContractNo and '+
                '      AppendixNo=:OldAppendixNo ');
 quWork.ParamByName('ContractNo').AsInteger:=ContractNo;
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

procedure TfmEditContractAppendix.RxDBGrid1DblClick(Sender: TObject);
begin
if Contract.TipContract = 1 then EditContractAppedixTovar;
end;

procedure TfmEditContractAppendix.acPrintExecute(Sender: TObject);
begin
 quContractAppendixTovar.DisableControls;
 quContractAppendixTovar.Close;
 quContractAppendixTovar.ParamByName('AppendixNo').AsInteger:=PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^;
 SetEnableAddAndDelTovar(PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^>0);
 quContractAppendixTovar.Open;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 case Contract.TipContract of
   1: frxReport1.LoadFromFile(PathFR3+'ContractAppendixTovar0.fr3');
   2: frxReport1.LoadFromFile(PathFR3+'ContractAppendixTovar1.fr3');
 end;
 frxReport1.ShowReport;
 finally
 quContractAppendixTovar.EnableControls;
 end;
end;

procedure TfmEditContractAppendix.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
var
 Year,Month,Day:word;
begin
 if ParName='NamePost' then
  begin
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.quContractsPostNo.AsInteger;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='FirmName' then
  begin
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='RepTitle' then
  begin
   quContractAppendix.Locate('AppendixNo',PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^,[]);
   ParValue:=format('Прайс-лист к договору №%s от %s ',[Contract.NomContract,Contract.DateContract]);;
  end;
 if ParName='RepTitle1' then
  begin
   quContractAppendix.Locate('AppendixNo',PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^,[]);
   ParValue:=format('К договору поставки №%s от %sг.',[Contract.NomContract,Contract.DateContract]);;
  end;
 if ParName='RepTitle2' then
  begin
   quContractAppendix.Locate('AppendixNo',PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^,[]);
   ParValue:=format('Настоящая Спецификация принята сторонами в дополнение к договору поставки №%s от %s г. и является его неотъемлемой частью.',[Contract.NomContract,Contract.DateContract]);;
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
  if quContractAppendixTovar.State in [dsInsert,dsEdit]  then
     quContractAppendixTovar.Post;
end;

function TfmEditContractAppendix.GetPriceSale(TovarNo: integer): Double;
var ColnPrice:string;
begin
quGetColnPrice.Close;
 quGetColnPrice.ParamByName('ContractNo').AsInteger := ContractNo;
 quGetColnPrice.ParamByName('TovarNo').AsInteger := TovarNo;
 quGetColnPrice.Open;
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('select Price0,Price1,Price2,Price3,Price4,Price5,Price6,Price7,Price8, Price9,Price10,Price11,Price12,Price13,Price14,Price15,Price16 from Tovar where TovarNo=:TovarNo');
 quWork.ParamByName('TovarNo').AsInteger:=TovarNo;
 quWork.Open;
 if quGetColnPrice.RecordCount>0 then
   ColnPrice := quGetColnPriceColnPrice.AsString
   else ColnPrice:='1';
 Result := quWork.FieldByName('Price'+ColnPrice).AsCurrency;
 quWork.Close;
quGetColnPrice.Close;
end;

procedure TfmEditContractAppendix.acExcelExecute(Sender: TObject);
var  Excel : TExcel;
     i,nRow:integer;
     CurrentFolder, PostName: string;
begin
 quContractAppendixTovar.Close;
 quContractAppendixTovar.ParamByName('AppendixNo').AsInteger:=PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^;
 SetEnableAddAndDelTovar(PInteger(TreeView1.Items[TreeView1.Selected.AbsoluteIndex].Data)^>0);
 quContractAppendixTovar.Open;
GetDir(0,CurrentFolder);
with dmDataModule do
begin
quWork.Close;
quWork.SQL.Clear;
quWork.SQL.Add('SELECT PostNo, NomContract, DateContract  FROM Contracts WHERE ContractNo = :ContractNo');
quWork.Prepare;
quWork.ParamByName('ContractNo').AsInteger :=ContractNo;
quWork.Open;
quGetPost.ParamByName('PostNo').AsInteger :=quWork.FieldByName('PostNo').AsInteger;
quGetPost.Open;
PostName := quGetPost.FieldByName('Name').AsString;
SaveDialogForExcel.FileName := 'Спецификация от '+ PostName +'.xls';
quGetPost.Close;
if SaveDialogForExcel.Execute then
begin
  Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
  with Excel do
  begin
   i:=1;
   NameSheet(1,'Спецификация');
   with quContractAppendixTovar do
     begin
       DisableConstraints;
       First;
       nRow := 2;
       BoldRow(i, nRow);
       InsertCell(i, 1, nRow, 'Дополнение № ');
       nRow := nRow + 1;
       BoldRow(i, nRow);
       InsertCell(i, 1, nRow,'к Договору поставки № '+ quWork.FieldByName('NomContract').AsString+
        ' от ' + quWork.FieldByName('DateContract').AsString );
       nRow := nRow + 2;
       InsertCell(i, 1, nRow,'г.Харьков');
       InsertCell(i, 4, nRow,'"___"__________2005 г.');
       nRow := nRow + 2;
       HeaderColRow(i, 1, 1,30, 'Наименование товара',nRow);
       HeaderColRow(i, 2, 3,20, 'Единица измерения',nRow);
       HeaderColRow(i, 3, 4,10, 'Кол. в уп-ке',nRow);
       HeaderColRow(i, 4, 4,20, 'Цена за единицу',nRow);
       HeaderColRow(i, 5, 3,20, 'Штрих - код',nRow);
       HeaderColRow(i, 6, 4,20, 'Срок хранения (дней)',nRow);
       

       nRow := nRow + 1;
       while not EOF do
          begin
            InsertCell(i, 1, nRow,quContractAppendixTovarNameTovar.AsString );
            InsertCell(i, 2, nRow,quContractAppendixTovarEdIzm.AsString );
            InsertCell(i, 3, nRow,ReplaceStr(quContractAppendixTovarKolPerPak.AsString,',','.') );
            InsertCell(i, 4, nRow,ReplaceStr(quContractAppendixTovarPriceIn.AsString,',','.') );
            InsertCell(i, 5, nRow,''''+quContractAppendixTovarBarCode.AsString );
            InsertCell(i, 6, nRow,ReplaceStr(quContractAppendixTovarTimeLife.AsString,',','.') );

            nRow := nRow+1;
            Next;
          end;
      quGetPost.Close;
      quGetPost.ParamByName('PostNo').AsInteger :=FirmNo;
      quGetPost.Open;
      nRow := nRow+2;
      BoldRow(i, nRow);
      InsertCell(i, 1, nRow,'Покупатель: '+quGetPost.FieldByName('Name').AsString );
      InsertCell(i, 3, nRow,'Поставщик: '+PostName);
      nRow := nRow+2;
      quGetPost.Close;
      InsertCell(i, 1, nRow,'______________/___________/');
      InsertCell(i, 3, nRow,'______________/___________/');
      nRow := nRow+2;
      InsertCell(i, 1, nRow,'Полные реквизиты сторон указаны в договоре');
      EnableControls;
     end;
   Show;
   Save;
   Excel.Free;
 end;
end;
end;
CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);
end;

end.
