unit EditGroupSotrud0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, ActnList, Menus, RxQuery, frxDBSet, frxClass,
  ComCtrls, ToolWin, ToolEdit;

type
  TfmEditGroupSotrud = class(TForm)
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quCompanyToGroupSotrud: TQuery;
    dsCompanyToGroupSotrud: TDataSource;
    quCompanyToGroupSotrudGroupSotrudNo: TSmallintField;
    quCompanyToGroupSotrudCompanyNo: TSmallintField;
    quCompanyToGroupSotrudCompanyName: TStringField;
    ActionList1: TActionList;
    acIns: TAction;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    quInsert: TRxQuery;
    UpdateCompanyToGroupSotrud: TUpdateSQL;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    acPrint: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    frxDB1: TfrxDBDataset;
    frxDB2: TfrxDBDataset;
    frxReport1: TfrxReport;
    Panel3: TPanel;
    DBEdit1: TDBEdit;
    Label4: TLabel;
    DBEdit2: TDBEdit;
    Label6: TLabel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    RxDBGrid2: TRxDBGrid;
    RxDBGrid1: TRxDBGrid;
    quTovarToGroupSotrud: TQuery;
    quTovarToGroupSotrudGroupSotrudNo: TSmallintField;
    quTovarToGroupSotrudTovarNo: TSmallintField;
    quTovarToGroupSotrudNameTovar: TStringField;
    dsTovarToGroupSotrud: TDataSource;
    UpdateTovarToGroupSotrud: TUpdateSQL;
    quTovarToGroupSotrudKol: TBCDField;
    Label1: TLabel;
    ComboEdit1: TComboEdit;
    procedure acInsExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure quCompanyToGroupSotrudBeforeDelete(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acPrintExecute(Sender: TObject);
    procedure quTovarToGroupSotrudBeforeDelete(DataSet: TDataSet);
    procedure quTovarToGroupSotrudBeforePost(DataSet: TDataSet);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure ComboEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditGroupSotrud: TfmEditGroupSotrud;
  procedure EditGroupSotrud;

implementation

uses GroupSotrud0, SelectCompany0, data, Tovar0,GroupEmployee,data_tp;

{$R *.DFM}
procedure EditGroupSotrud;
begin
 fmEditGroupSotrud:=TfmEditGroupSotrud.Create(Application);
 try
 with fmEditGroupSotrud do
  begin
   quCompanyToGroupSotrud.ParamByName('GroupSotrudNo').AsInteger:=fmGroupSotrud.quGroupSotrudGroupSotrudNo.AsInteger;
   quCompanyToGroupSotrud.Open;
   quTovarToGroupSotrud.ParamByName('GroupSotrudNo').AsInteger:=fmGroupSotrud.quGroupSotrudGroupSotrudNo.AsInteger;
   quTovarToGroupSotrud.Open;
   with DataProject do
    if fmGroupSotrud.quGroupSotrudGroupEmployeeNo.AsString <> '' then
    begin
      quWork.SQL.Clear;
      quWork.SQL.Add('SELECT  GroupEmployeeName FROM GroupEmployee e where GroupEmployeeNo = '+fmGroupSotrud.quGroupSotrudGroupEmployeeNo.AsString);
      quWork.Open;
      fmEditGroupSotrud.ComboEdit1.Text :=quWork.FieldByName('GroupEmployeeName').AsString;
      quWork.Close;
    end;
   if fmEditGroupSotrud.ShowModal=mrOk then
    begin
     if fmGroupSotrud.quGroupSotrud.State in [dsInsert,dsEdit] then
      fmGroupSotrud.quGroupSotrud.Post;
    end
   else
    begin
     if fmGroupSotrud.quGroupSotrud.State in [dsInsert,dsEdit] then
      fmGroupSotrud.quGroupSotrud.Cancel;
    end
  end
 finally
 fmEditGroupSotrud.quCompanyToGroupSotrud.Close;
 fmEditGroupSotrud.quTovarToGroupSotrud.Close;
 fmEditGroupSotrud.Free;
 end;
end;

procedure TfmEditGroupSotrud.acInsExecute(Sender: TObject);
var
 Companyes:string;
 ListTovar: TList;
 TovarItem:TTovar;
 i:integer;
begin
 if PageControl1.ActivePage = TabSheet1 then begin
  Companyes:=SelectCompany;
  if Companyes<>'' then
   begin
    if fmGroupSotrud.quGroupSotrud.State=dsInsert then
     fmGroupSotrud.quGroupSotrud.Post;
    quInsert.MacroByName('companyes').AsString:=Companyes;
    quInsert.ParamByName('GroupSotrudNo').AsInteger:=fmGroupSotrud.quGroupSotrudGroupSotrudNo.AsInteger;
    quInsert.ExecSQL;
    quCompanyToGroupSotrud.Close;
    quCompanyToGroupSotrud.Open;
   end;
 end;

 if PageControl1.ActivePage = TabSheet2 then begin
  ListTovar:=TovarMultiSelect;
  if ListTovar.Count >0 then
   begin
    if fmGroupSotrud.quGroupSotrud.State=dsInsert then
     fmGroupSotrud.quGroupSotrud.Post;
     for i:=0 to ListTovar.Count-1 do
      begin
       TovarItem := ListTovar[i];
       quTovarToGroupSotrud.Append;
       quTovarToGroupSotrudTovarNo.AsInteger:=TovarItem.TovarNo;
       quTovarToGroupSotrudGroupSotrudNo.AsInteger:=fmGroupSotrud.quGroupSotrudGroupSotrudNo.AsInteger;
       quTovarToGroupSotrud.Post;
      end;

    quTovarToGroupSotrud.Close;
    quTovarToGroupSotrud.Open;
   end;
 end;

end;

procedure TfmEditGroupSotrud.acDelExecute(Sender: TObject);
begin
 if PageControl1.ActivePage = TabSheet1 then
  if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
   quCompanyToGroupSotrud.Delete;

 if PageControl1.ActivePage = TabSheet2 then
  if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
   quTovarToGroupSotrud.Delete;

end;

procedure TfmEditGroupSotrud.quCompanyToGroupSotrudBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateCompanyToGroupSotrud.Apply(ukDelete);
end;

procedure TfmEditGroupSotrud.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 if PageControl1.ActivePage = TabSheet1 then
  acDel.Enabled:=not quCompanyToGroupSotrud.IsEmpty;

 if PageControl1.ActivePage = TabSheet2 then
  acDel.Enabled:=not quTovarToGroupSotrud.IsEmpty;
end;

procedure TfmEditGroupSotrud.acPrintExecute(Sender: TObject);
begin
 quCompanyToGroupSotrud.DisableControls;
 try
 frxReport1.LoadFromFile(PathFR3+'CompanyToGroupSotrud0.fr3');
 frxReport1.ShowReport;
 finally
 quCompanyToGroupSotrud.EnableControls;
 end;
end;

procedure TfmEditGroupSotrud.quTovarToGroupSotrudBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateTovarToGroupSotrud.Apply(ukDelete);
end;

procedure TfmEditGroupSotrud.quTovarToGroupSotrudBeforePost(
  DataSet: TDataSet);
begin
 if quTovarToGroupSotrud.State=dsInsert then
  UpdateTovarToGroupSotrud.Apply(ukInsert)
 else
  UpdateTovarToGroupSotrud.Apply(ukModify)
end;

procedure TfmEditGroupSotrud.ComboEdit1ButtonClick(Sender: TObject);
var RetGroupEmployee:TRetGroupEmployee;
begin
  RetGroupEmployee:= EnterGroupEmployee(True);
  if RetGroupEmployee.GroupEmployeeNo <> 0 then
    begin
      ComboEdit1.Text := RetGroupEmployee.GroupEmployeeName;
      if not (fmGroupSotrud.quGroupSotrud.State in [dsEdit,dsInsert]) then fmGroupSotrud.quGroupSotrud.Edit;
      fmGroupSotrud.quGroupSotrudGroupEmployeeNo.AsInteger := RetGroupEmployee.GroupEmployeeNo;
    end;
end;

procedure TfmEditGroupSotrud.ComboEdit1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
if Key = VK_DELETE then
    begin
      ComboEdit1.Text := '';
      if not (fmGroupSotrud.quGroupSotrud.State in [dsEdit,dsInsert]) then fmGroupSotrud.quGroupSotrud.Edit;
      fmGroupSotrud.quGroupSotrudGroupEmployeeNo.AsInteger := 0;
    end;
end;

end.
