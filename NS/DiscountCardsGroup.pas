unit DiscountCardsGroup;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, ComCtrls, ImgList,
  ToolWin, ActnList, Menus, frxClass, frxDBSet, RxQuery;

type
  RGroupForSelect = record
                     BDate : TDateTime;
                     GroupNo : Integer;
                    end;
  TfmDiscountGroup = class(TForm)
    TreeView1: TTreeView;
    Splitter1: TSplitter;
    RxDBGrid1: TRxDBGrid;
    quDiscountGroup: TQuery;
    ImageList1: TImageList;
    quDiscountGroupCompany: TQuery;
    dsDiscountGroupCompany: TDataSource;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acAddCompany: TAction;
    UpdateDiscountGroupCompany: TUpdateSQL;
    PopupMenu1: TPopupMenu;
    PopupMenu2: TPopupMenu;
    N1: TMenuItem;
    acDelCompany: TAction;
    N2: TMenuItem;
    acExit: TAction;
    acAddGroup: TAction;
    acDelGroup: TAction;
    acCopyGroup: TAction;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    UpdateDiscountGroup: TUpdateSQL;
    quWork: TQuery;
    acPrint: TAction;
    frxDBPDGC: TfrxDBDataset;
    quDiscountGroupDiscountGroupNo: TSmallintField;
    quDiscountGroupDiscountGroupName: TStringField;
    quDiscountGroupDateBegin: TDateTimeField;
    quDiscountGroupCompanyDateBegin: TDateTimeField;
    quDiscountGroupCompanyDiscountGroupNo: TSmallintField;
    quDiscountGroupCompanyCompanyNo: TSmallintField;
    quDiscountGroupCompanyCompanyName: TStringField;
    quMonth: TQuery;
    quMonthDateBegin: TDateTimeField;
    dsDiscountGroup: TDataSource;
    quDiscountGroupEdit: TRxQuery;
    quDiscountGroupEditDiscountGroupNo: TSmallintField;
    quDiscountGroupEditDiscountGroupName: TStringField;
    quDiscountGroupEditDateBegin: TDateTimeField;
    acEditGroup: TAction;
    N6: TMenuItem;
    acAddMonth: TAction;
    acAddMonth1: TMenuItem;
    N7: TMenuItem;
    acDelAll: TAction;
    N8: TMenuItem;
    acCopyGroupInMonth: TAction;
    N9: TMenuItem;
    dsPrint: TDataSource;
    quPrintDiscountGroupCompany: TQuery;
    quPrintDiscountGroupSum: TQuery;
    quPrintDiscountGroupCompanyDateBegin: TDateTimeField;
    quPrintDiscountGroupCompanyDiscountGroupNo: TSmallintField;
    quPrintDiscountGroupCompanyCompanyNo: TSmallintField;
    quPrintDiscountGroupCompanyCompanyName: TStringField;
    quPrintDiscountGroupCompanyDiscountGroupName: TStringField;
    N10: TMenuItem;
    frxDBPDGS: TfrxDBDataset;
    dsPrintGroupSum: TDataSource;
    acPrintSum: TAction;
    quPrintDiscountGroupSumDateBegin: TDateTimeField;
    quPrintDiscountGroupSumDiscountGroupNo: TSmallintField;
    quPrintDiscountGroupSumItemNo: TSmallintField;
    quPrintDiscountGroupSumDiscountGroupName: TStringField;
    quPrintDiscountGroupSumSumma: TBCDField;
    quPrintDiscountGroupSumDiscountPercent: TBCDField;
    N11: TMenuItem;
    N12: TMenuItem;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure acAddCompanyExecute(Sender: TObject);
    procedure acDelCompanyExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acAddGroupExecute(Sender: TObject);
    procedure quDiscountGroupBeforePost(DataSet: TDataSet);
    procedure quDiscountGroupBeforeDelete(DataSet: TDataSet);
    procedure acDelGroupExecute(Sender: TObject);
    procedure acCopyGroupExecute(Sender: TObject);
    procedure quDiscountGroupEditBeforePost(DataSet: TDataSet);
    procedure quDiscountGroupEditBeforeDelete(DataSet: TDataSet);
    procedure quDiscountGroupCompanyBeforeDelete(DataSet: TDataSet);
    procedure acEditGroupExecute(Sender: TObject);
    procedure LoadTreeView;
    function SelectedCompany:String;
    function NextDate:TDateTime;
    procedure acAddMonthExecute(Sender: TObject);
    procedure TreeView1DblClick(Sender: TObject);
    function NextMonthDate(dDateBegin: TDateTime): TDateTime;
    procedure acDelAllExecute(Sender: TObject);
    procedure SetEnableAddAndDel(lSet:Boolean);
    procedure quDiscountGroupEditNewRecord(DataSet: TDataSet);
    procedure acCopyGroupInMonthExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acPrintSumExecute(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    DiscountGroupNo : Integer;
    arRet : array of RGroupForSelect;
    SearchString:string;
  public
    DateBegin : TDateTime;
    IndexTreeView : integer;
    { Public declarations }
  end;
var
  fmDiscountGroup: TfmDiscountGroup;

procedure DiscountGroup;
function DateMonthYearToString(Value:TDateTime;RodPad:boolean):string;

implementation

uses Tovar0, data, GetDate0, Utils, SelectCompany0, EditGroupDiscount;

{$R *.DFM}

procedure DiscountGroup;
begin
 fmDiscountGroup:=TfmDiscountGroup.Create(Application);
 try
 with fmDiscountGroup do
  begin
   IndexTreeView := 1;
   DateBegin := StrToDate('01.07.2004');
   LoadTreeView;
   fmDiscountGroup.ShowModal;
  end;
 finally
 fmDiscountGroup.Free;
 end;
end;

procedure TfmDiscountGroup.LoadTreeView;
var
 P,D:PInteger;
 FirstNode,Node,NodeGroup:TTreeNode;
 IndexMonthGroup : integer;
begin
 SetLength(arRet,0);
 TreeView1.Items.BeginUpdate;
 TreeView1.Items.Clear;
 IndexMonthGroup :=1;
 New(P);
 P^:=0;
 FirstNode:=TreeView1.Items.AddObjectFirst(nil,'Скидки',P);
 FirstNode.HasChildren:=True;
 FirstNode.ImageIndex:=0;
 FirstNode.SelectedIndex := 2;
 quMonth.Close;
 quMonth.Open;
while not quMonth.Eof do
begin
 New(P);
 IndexMonthGroup := IndexMonthGroup + 1;
 P^ := IndexMonthGroup;
 SetLength(arRet,IndexMonthGroup+1);
 arRet[IndexMonthGroup].BDate := quMonthDateBegin.AsDateTime;
 arRet[IndexMonthGroup].GroupNo :=-1;
 Node:=TreeView1.Items.AddChildObject(FirstNode,DateMonthYearToString(quMonthDateBegin.AsDateTime,False) ,P);
 Node.ImageIndex:=0;
 Node.SelectedIndex := 2;
 quDiscountGroup.Close;
 quDiscountGroup.ParamByName('DateBegin').AsDateTime := quMonthDateBegin.AsDateTime;
 quDiscountGroup.Open;
    while not quDiscountGroup.Eof do
     begin
       New(D);
       IndexMonthGroup := IndexMonthGroup + 1;
       SetLength(arRet,IndexMonthGroup+1);
       arRet[IndexMonthGroup].BDate := quMonthDateBegin.AsDateTime;
       arRet[IndexMonthGroup].GroupNo :=quDiscountGroupDiscountGroupNo.AsInteger;
       D^ := IndexMonthGroup;
       NodeGroup:=TreeView1.Items.AddChildObject(Node,quDiscountGroupDiscountGroupName.AsString  ,D);
       NodeGroup.ImageIndex:=0;
       NodeGroup.SelectedIndex := 2;
       quDiscountGroup.Next;
     end;
 quMonth.Next;
end;
 //TreeView1.FullExpand;
// if Assigned(Node) then Node.Selected:=True;
 if IndexTreeView < TreeView1.Items.Count then TreeView1.Items[IndexTreeView].Selected := True;
 TreeView1.Items.EndUpdate;
end;

procedure TfmDiscountGroup.TreeView1Change(Sender: TObject;
  Node: TTreeNode);
  var i : integer;
begin
  quDiscountGroupCompany.Close;
  try
  IndexTreeView := Node.AbsoluteIndex;
  i := PInteger(TreeView1.Items[Node.AbsoluteIndex].Data)^;
  SetEnableAddAndDel(i > 0);
  if i > 0 then
    begin
      DateBegin :=arRet[i].BDate;
      DiscountGroupNo := arRet[i].GroupNo;
      quDiscountGroupCompany.ParamByName('DateBegin').AsDate:= DateBegin;
      quDiscountGroupCompany.ParamByName('DiscountGroupNo').AsInteger:=DiscountGroupNo;
      quDiscountGroupCompany.Open;
    end else DiscountGroupNo := -1;
    SetEnableAddAndDel((i > 0)and(DiscountGroupNo <> -1));
  except
  end;
end;

procedure TfmDiscountGroup.acAddCompanyExecute(Sender: TObject);
var
 sCompanys : string;
begin
 sCompanys :=  SelectCompany1(SelectedCompany);
 if sCompanys <> '' then
   begin
   quWork.SQL.Clear;
   quWork.SQL.Add('insert into DiscountForCardD '+
                ' (DateBegin,DiscountGroupNo,CompanyNo)'+
                'select :DateBegin,:DiscountGroupNo,CompanyNo '+
                'from Company '+
                'where CompanyNo in' + sCompanys);
   quWork.ParamByName('DateBegin').AsDate:=fmDiscountGroup.DateBegin;
   quWork.ParamByName('DiscountGroupNo').AsInteger:=fmDiscountGroup.DiscountGroupNo;
   quWork.ExecSQL;
   quDiscountGroupCompany.Close;
   quDiscountGroupCompany.Open;
 end;
end;

procedure TfmDiscountGroup.acDelCompanyExecute(Sender: TObject);
begin
 if (not quDiscountGroupCompany.IsEmpty) and
    (Application.MessageBox('Удалить ?','Удаление',MB_YESNO)=ID_YES) then
  begin
     quDiscountGroupCompany.Delete;
  end;
end;

procedure TfmDiscountGroup.acExitExecute(Sender: TObject);
begin
 fmDiscountGroup.Close;
end;

procedure TfmDiscountGroup.acAddGroupExecute(Sender: TObject);
begin
 quDiscountGroupEdit.Open;
 quDiscountGroupEdit.Append;
 if EditGroupDiscount0 = mrOK then LoadTreeView;
 quDiscountGroupEdit.Close;
end;

procedure TfmDiscountGroup.quDiscountGroupBeforePost(
  DataSet: TDataSet);
begin
 if quDiscountGroupEdit.State=dsInsert then
  UpdateDiscountGroup.Apply(ukInsert)
 else
  UpdateDiscountGroup.Apply(ukModify);
end;

procedure TfmDiscountGroup.quDiscountGroupBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateDiscountGroup.Apply(ukDelete);
end;

procedure TfmDiscountGroup.acDelGroupExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  begin
    quDiscountGroupEdit.Close;
    quDiscountGroupEdit.MacroByName('_where').AsString:='DateBegin=:DateBegin and DiscountGroupNo = :DiscountGroupNo';
    quDiscountGroupEdit.Prepare;
    quDiscountGroupEdit.ParamByName('DateBegin').asDate := DateBegin;
    quDiscountGroupEdit.ParamByName('DiscountGroupNo').asInteger := DiscountGroupNo;
    quDiscountGroupEdit.Open;
    quDiscountGroupEdit.Delete;
    LoadTreeView;
    quDiscountGroupEdit.Close;
    quDiscountGroupEdit.MacroByName('_where').AsString:='0=0';
  end;
end;


procedure TfmDiscountGroup.acCopyGroupExecute(Sender: TObject);
var
 NewGroupNo:integer;
 GroupName : string;
 NewDate : TDateTime;
begin
 NewDate := NextMonthDate(DateBegin);

// новый номер
 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(DiscountGroupNo) MaxDiscountForCardM from DiscountForCardM where DateBegin = :DateBegin');
 quWork.ParamByName('DateBegin').AsDate := NewDate;
 quWork.Open;
 NewGroupNo:=quWork.FieldByName('MaxDiscountForCardM').AsInteger+1;
 quWork.Close;

// Чтение копируемых имени и процента
  quDiscountGroupEdit.Close;
  quDiscountGroupEdit.MacroByName('_where').AsString:='DateBegin=:DateBegin and DiscountGroupNo = :DiscountGroupNo';
  quDiscountGroupEdit.Prepare;
  quDiscountGroupEdit.ParamByName('DateBegin').asDate := DateBegin;
  quDiscountGroupEdit.ParamByName('DiscountGroupNo').AsInteger := DiscountGroupNo;
  quDiscountGroupEdit.Open;
  GroupName :=  quDiscountGroupEditDiscountGroupName.AsString;
  quDiscountGroupEdit.Close;
  quDiscountGroupEdit.MacroByName('_where').AsString:='0=0';

 quDiscountGroupEdit.Open;
 quDiscountGroupEdit.Append;
 quDiscountGroupEditDiscountGroupNo.AsInteger:=NewGroupNo;
 quDiscountGroupEditDiscountGroupName.AsString:=GroupName;
 quDiscountGroupEditDateBegin.AsDateTime:=NewDate;
 quDiscountGroupEdit.Post;
//Производители копируются
 quWork.SQL.Clear;
 quWork.SQL.Add('insert into DiscountForCardD '+
                ' (DateBegin,DiscountGroupNo,CompanyNo)'+
                'select :DateBegin,:NewGroupNo,CompanyNo '+
                'from DiscountForCardD '+
                'where DateBegin=:OldDateBegin and '+
                '      DiscountGroupNo=:DiscountGroupNo ');
 quWork.ParamByName('NewGroupNo').AsInteger:=NewGroupNo;
 quWork.ParamByName('DateBegin').AsDate:=NewDate;
 quWork.ParamByName('OldDateBegin').AsDate:=DateBegin;
 quWork.ParamByName('DiscountGroupNo').AsInteger:=DiscountGroupNo;
 quWork.ExecSQL;
//Суммы скидок копируются
 quWork.SQL.Clear;
 quWork.SQL.Add('insert into DiscountForCardSD '+
                ' (DateBegin,DiscountGroupNo,ItemNo,Summa,DiscountPercent)'+
                'select :DateBegin,:NewGroupNo,ItemNo,Summa,DiscountPercent '+
                'from DiscountForCardSD '+
                'where DateBegin=:OldDateBegin and '+
                '      DiscountGroupNo=:DiscountGroupNo ');
 quWork.ParamByName('NewGroupNo').AsInteger:=NewGroupNo;
 quWork.ParamByName('DateBegin').AsDate:=NewDate;
 quWork.ParamByName('OldDateBegin').AsDate:=DateBegin;
 quWork.ParamByName('DiscountGroupNo').AsInteger:=DiscountGroupNo;
 quWork.ExecSQL;
 LoadTreeView;
end;

procedure TfmDiscountGroup.quDiscountGroupEditBeforePost(DataSet: TDataSet);
begin
 if quDiscountGroupEdit.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(DiscountGroupNo) MaxDiscountForCardM from DiscountForCardM where DateBegin = :DateBegin');
   quWork.ParamByName('DateBegin').AsDate := dsDiscountGroup.DataSet.FieldByName('DateBegin').AsDateTime;
   quWork.Open;
   quDiscountGroupEditDiscountGroupNo.AsInteger:=quWork.FieldByName('MaxDiscountForCardM').AsInteger+1;
   quWork.Close;
   UpdateDiscountGroup.Apply(ukInsert);
  end
 else
  UpdateDiscountGroup.Apply(ukModify);
end;

procedure TfmDiscountGroup.quDiscountGroupEditBeforeDelete(DataSet: TDataSet);
begin
 UpdateDiscountGroup.Apply(ukDelete);
end;

procedure TfmDiscountGroup.quDiscountGroupCompanyBeforeDelete(DataSet: TDataSet);
begin
UpdateDiscountGroupCompany.Apply(ukDelete);
end;

procedure TfmDiscountGroup.acEditGroupExecute(Sender: TObject);
begin
if DiscountGroupNo <> -1 then
 with quDiscountGroupEdit do
  begin
      Close;
      MacroByName('_where').AsString:='DateBegin=:DateBegin and DiscountGroupNo = :DiscountGroupNo';
      Prepare;
      ParamByName('DateBegin').asDate := DateBegin;
      ParamByName('DiscountGroupNo').asInteger := DiscountGroupNo;
      Open;
      Edit;
      if EditGroupDiscount0 = mrOK then LoadTreeView;
      Close;
      MacroByName('_where').AsString:='0=0';
  end;
end;
function TfmDiscountGroup.SelectedCompany:String;
begin
 with quWork do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select CompanyNo from DiscountForCardD where DateBegin=:DateBegin');
    Prepare;
    ParamByName('DateBegin').asDate := DateBegin;
    Open;
    Result:='(';
    while not Eof do
      begin
       Result:=Result+ FieldByName('CompanyNo').AsString+',';
       Next;
      end;
     Result:=Copy(Result,1,Length(Result)-1);
     if Result <> '' then Result:=Result+')';
  end;
end;
function DateMonthYearToString(Value:TDateTime;RodPad:boolean):string;
var Year, Month, Day : Word;
begin
DecodeDate(Value, Year, Month, Day);
Result := MonthToString(Month,False)+ ' '+ IntToStr(Year);
end;

procedure TfmDiscountGroup.acAddMonthExecute(Sender: TObject);
var NewDate : TDateTime;
begin
 NewDate := NextDate;
 quDiscountGroupEdit.Open;
 quDiscountGroupEdit.Append;
 quDiscountGroupEditDiscountGroupNo.AsInteger := 1;
 quDiscountGroupEditDiscountGroupName.AsString:='__________';
 quDiscountGroupEditDateBegin.AsDateTime:= NewDate;
 quDiscountGroupEdit.Post;
 LoadTreeView;
end;
function TfmDiscountGroup.NextDate:TDateTime;
var  WorkDate : TDateTime;
     NotExit : Boolean;
begin
WorkDate := DateBegin;
NotExit := True;
while NotExit do
 begin
  WorkDate := NextMonthDate(WorkDate);
  with quWork do
    begin
      SQL.Clear;
      SQL.Add('select DateBegin from DiscountForCardM where DateBegin = :DateBegin ');
      Prepare;
      ParamByName('DateBegin').asDate := WorkDate;
      Open;
      if Eof then NotExit := False;
    end;
 end;
 Result := WorkDate;
end;
function TfmDiscountGroup.NextMonthDate(dDateBegin: TDateTime): TDateTime;
var  Year, Month, Day : Word;
begin
  DecodeDate(dDateBegin, Year, Month, Day);
  if Month = 12 then
                 begin
                  Year := Year + 1;
                  Month := 1;
                 end
                else Month := Month + 1;
  Result := EncodeDate(Year, Month, Day);
end;
procedure TfmDiscountGroup.TreeView1DblClick(Sender: TObject);
begin
acEditGroupExecute(Sender);
end;

procedure TfmDiscountGroup.acDelAllExecute(Sender: TObject);
begin
if DiscountGroupNo <> -1 then
 begin
 if Application.MessageBox('Вы уверены ?','Удаление всей группы',MB_YESNO)=ID_YES then
  if Application.MessageBox('Вы уверены, будут удалены все производители из группы?','Удаление всей группы',MB_YESNO)=ID_YES then
   with quWork do
    begin
      SQL.Clear;
      SQL.Add('delete from DiscountForCardD where DateBegin = :DateBegin and DiscountGroupNo = :DiscountGroupNo');
      Prepare;
      ParamByName('DateBegin').asDate := DateBegin;
      ParamByName('DiscountGroupNo').asInteger := DiscountGroupNo;
      ExecSQL;
      LoadTreeView;
    end
 end else Application.MessageBox('Выберите группу !','Удаление всей группы',MB_OK);
end;
procedure TfmDiscountGroup.SetEnableAddAndDel(lSet:Boolean);
begin
acAddCompany.Enabled := lSet;
acDelCompany.Enabled := lSet;
acDelAll.Enabled := lSet;
acDelGroup.Enabled := lSet;
acCopyGroup.Enabled := lSet;
acCopyGroupInMonth.Enabled := lSet;
acEditGroup.Enabled := lSet;
acPrint.Enabled := lSet;
acPrintSum.Enabled := lSet;
end;

procedure TfmDiscountGroup.quDiscountGroupEditNewRecord(DataSet: TDataSet);
begin
  quDiscountGroupEditDiscountGroupName.AsString := ' ';
end;

procedure TfmDiscountGroup.acCopyGroupInMonthExecute(Sender: TObject);
var
 NewGroupNo:integer;
begin

// новый номер
 quWork.SQL.Clear;
 quWork.SQL.Add('select Max(DiscountGroupNo) MaxDiscountForCardM from DiscountForCardM where DateBegin = :DateBegin');
 quWork.ParamByName('DateBegin').AsDate := DateBegin;
 quWork.Open;
 NewGroupNo:=quWork.FieldByName('MaxDiscountForCardM').AsInteger+1;
 quWork.Close;

 quDiscountGroupEdit.Open;
 quDiscountGroupEdit.Append;
 quDiscountGroupEditDiscountGroupNo.AsInteger:=NewGroupNo;
 quDiscountGroupEditDiscountGroupName.AsString:='__________';
 quDiscountGroupEditDateBegin.AsDateTime:=DateBegin;
 quDiscountGroupEdit.Post;
//Суммы скидок копируются
 quWork.SQL.Clear;
 quWork.SQL.Add('insert into DiscountForCardSD '+
                ' (DateBegin,DiscountGroupNo,ItemNo,Summa,DiscountPercent)'+
                'select :DateBegin,:NewGroupNo,ItemNo,Summa,DiscountPercent '+
                'from DiscountForCardSD '+
                'where DateBegin=:DateBegin and '+
                '      DiscountGroupNo=:DiscountGroupNo ');
 quWork.ParamByName('NewGroupNo').AsInteger:=NewGroupNo;
 quWork.ParamByName('DateBegin').AsDate:=DateBegin;
 quWork.ParamByName('DiscountGroupNo').AsInteger:=DiscountGroupNo;
 quWork.ExecSQL;
 LoadTreeView;
end;

procedure TfmDiscountGroup.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:='Список производителей по дисконтным группам за '+DateMonthYearToString(DateBegin,False);
end;

procedure TfmDiscountGroup.acPrintExecute(Sender: TObject);
begin
   with quPrintDiscountGroupCompany,frxReport1 do
    begin
      Close;
      ParamByName('DateBegin').AsDate := DateBegin;
      Open;
      ChDir(ExtractFilePath(ParamStr(0)));
      LoadFromFile(PathFR3+'DiscountGroupCompany.fr3');
      ShowReport;
      Close;
    end;
end;

procedure TfmDiscountGroup.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
if ParName='RepTitle' then
  ParValue:='Список дисконтных групп за '+DateMonthYearToString(DateBegin,False);
end;

procedure TfmDiscountGroup.acPrintSumExecute(Sender: TObject);
begin
   with quPrintDiscountGroupSum,frxReport2 do
    begin
      Close;
      ParamByName('DateBegin').AsDate := DateBegin;
      Open;
      LoadFromFile(PathFR3+'DiscountGroupSum.fr3');
      ShowReport;
      Close;
    end;
end;

procedure TfmDiscountGroup.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;
begin
 if Key in Data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=#0;
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive, loPartialKey]);
   except
   Found:=False;
   end;

   if (not Found) and (RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString) then
    begin
     SearchString:=Copy(SearchString,1,Length(SearchString));
    end;
  end;

end;

procedure TfmDiscountGroup.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

end.
