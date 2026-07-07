unit GroupSotrud0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, ActnList, ComCtrls, ToolWin, Grids, DBGrids, RXDBCtrl,
  RxQuery, Menus, frxClass, frxDBSet;

type
  TfmGroupSotrud = class(TForm)
    quGroupSotrud: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    ActionList1: TActionList;
    dsGroupSotrud: TDataSource;
    UpdateGroupSotrud: TUpdateSQL;
    acExit: TAction;
    ToolButton1: TToolButton;
    quGroupSotrudGroupSotrudNo: TSmallintField;
    quGroupSotrudGroupSotrudName: TStringField;
    acEdit: TAction;
    acInsert: TAction;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    acPrintAll: TAction;
    ToolButton2: TToolButton;
    quGroupCompany: TRxQuery;
    frDBdsGroupCompany: TfrxDBDataset;
    dsGroupCompany: TDataSource;
    quGroupCompanyGroupSotrudNo: TSmallintField;
    quGroupCompanyGroupSotrudName: TStringField;
    quGroupCompanyCompanyName: TStringField;
    acPrintCompany: TAction;
    acPrintGroup: TAction;
    PopupMenuPrint: TPopupMenu;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    acPrintSotrudGroup: TAction;
    quSotrudGroup: TRxQuery;
    dsSotrudGroup: TDataSource;
    frDBdsSotrudGroup: TfrxDBDataset;
    quSotrudGroupGroupSotrudNo: TSmallintField;
    quSotrudGroupGroupSotrudName: TStringField;
    quSotrudGroupSotrudName: TStringField;
    N6: TMenuItem;
    frxReport1: TfrxReport;
    quGroupSotrudGroupEmployeeNo: TSmallintField;
    procedure acExitExecute(Sender: TObject);
    procedure quGroupSotrudBeforePost(DataSet: TDataSet);
    procedure quGroupSotrudBeforeDelete(DataSet: TDataSet);
    procedure acEditExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure acPrintAllExecute(Sender: TObject);
    procedure acPrintCompanyExecute(Sender: TObject);
    procedure acPrintGroupExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acPrintSotrudGroupExecute(Sender: TObject);
  private
    procedure SelectPrint(Tip :byte);
    { Private declarations }
  public
     RepTitle : string;
    { Public declarations }
  end;

var
  fmGroupSotrud: TfmGroupSotrud;
  procedure GroupSotrud;
implementation

uses data, EditGroupSotrud0, SelectCompany0, SelectGroupSotrud0;

{$R *.DFM}
procedure GroupSotrud;
begin
 fmGroupSotrud:=TfmGroupSotrud.Create(Application);
 try
 with fmGroupSotrud do
  begin
   quGroupSotrud.Open;
   RxDBGrid1.Col:=2;
   fmGroupSotrud.ShowModal;
  end;
 finally
 fmGroupSotrud.quGroupSotrud.Close;
 fmGroupSotrud.Free;
 end;
end;

procedure TfmGroupSotrud.acExitExecute(Sender: TObject);
begin
 fmGroupSotrud.Close;
end;

procedure TfmGroupSotrud.quGroupSotrudBeforePost(DataSet: TDataSet);
begin
 if quGroupSotrud.State=dsInsert then
  begin
   dmDataModule.quWork.Close;
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select MAX(GroupSotrudNo) GroupSotrudNo FROM GroupSotrud');
   dmDataModule.quWork.Open;
   quGroupSotrudGroupSotrudNo.AsInteger:=dmDataModule.quWork.FieldByName('GroupSotrudNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdateGroupSotrud.Apply(ukInsert);
  end
 else
  UpdateGroupSotrud.Apply(ukModify);
end;

procedure TfmGroupSotrud.quGroupSotrudBeforeDelete(DataSet: TDataSet);
begin
 UpdateGroupSotrud.Apply(ukDelete);
end;

procedure TfmGroupSotrud.acEditExecute(Sender: TObject);
begin
 EditGroupSotrud;
end;

procedure TfmGroupSotrud.acInsertExecute(Sender: TObject);
begin
 quGroupSotrud.Append;
 EditGroupSotrud;
end;

procedure TfmGroupSotrud.acDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
  quGroupSotrud.Delete;
end;

procedure TfmGroupSotrud.acPrintAllExecute(Sender: TObject);
begin
 SelectPrint(0);
end;

procedure TfmGroupSotrud.SelectPrint(Tip: byte);
var CompanyNos, GroupSotrud : string;
begin
 quGroupCompany.Close;
 quGroupCompany.MacroByName('_where').AsString := '0=0';
 RepTitle := 'Список производителей по группам сотрудников ';
 case Tip of
      1: begin
          CompanyNos := SelectCompany;
          if CompanyNos = '' then exit;
          RepTitle := 'Выбранные производители по группам сотрудников';
          quGroupCompany.MacroByName('_where').AsString := 'CompanyToGroupSotrud.CompanyNo IN '+ CompanyNos;
         end;
      2: begin
          GroupSotrud:= GetGroupSotrudDefault;
          if GroupSotrud='' then GroupSotrud:=SelectGroupSotrud;
          if GroupSotrud='' then exit;
          RepTitle := 'Список производителей по выбранным группам сотрудников ';
          quGroupCompany.MacroByName('_where').AsString := 'GroupSotrud.GroupSotrudNo IN  '+GroupSotrud;
         end;
 end;
 Screen.Cursor:=crHourGlass;
 quGroupCompany.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'GroupCompany0.fr3');
 Screen.Cursor:=crDefault;
 frxReport1.ShowReport;
 quGroupCompany.Close;
end;

procedure TfmGroupSotrud.acPrintCompanyExecute(Sender: TObject);
begin
  SelectPrint(1);
end;

procedure TfmGroupSotrud.acPrintGroupExecute(Sender: TObject);
begin
  SelectPrint(2);
end;

procedure TfmGroupSotrud.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
  if ParName='RepTitle' then ParValue:=RepTitle;
end;

procedure TfmGroupSotrud.acPrintSotrudGroupExecute(Sender: TObject);
var GroupSotrud : string;
begin
 GroupSotrud:= GetGroupSotrudDefault;
 if GroupSotrud='' then GroupSotrud:=SelectGroupSotrud;
 if GroupSotrud='' then  exit;
 Screen.Cursor:=crHourGlass;
 quSotrudGroup.Close;
 quSotrudGroup.MacroByName('_where').AsString := 'GroupSotrud.GroupSotrudNo IN  '+GroupSotrud;
 RepTitle := 'Список сотрудников по группам ';
 quSotrudGroup.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'GroupSotrud0.fr3');
 Screen.Cursor:=crDefault;
 frxReport1.ShowReport;
 quSotrudGroup.Close;
end;

end.
