unit SelectGroupSotrud0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, CheckLst, Db, DBTables, ActnList, Menus, RxQuery;

type
  TfmSelectGroupSotrud = class(TForm)
    CheckListBox1: TCheckListBox;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quGroupSotrud1: TQuery;
    quGroupSotrud1GroupSotrudNo: TSmallintField;
    quGroupSotrud1GroupSotrudName: TStringField;
    ActionList1: TActionList;
    acEdit: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    quWork: TQuery;
    acAdd: TAction;
    N2: TMenuItem;
    acDel: TAction;
    N3: TMenuItem;
    quGroupSotrud2: TQuery;
    qGroups: TQuery;
    qGroupsGroups: TStringField;
    quGroupSotrud2GroupSotrudNo: TSmallintField;
    quGroupSotrud2GroupSotrudName: TStringField;
    quGroupSotrud: TRxQuery;
    quGroupSotrudGroupSotrudNo: TSmallintField;
    quGroupSotrudGroupSotrudName: TStringField;
    procedure CheckListBox1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acEditExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectGroupSotrud: TfmSelectGroupSotrud;
  function SelectGroupSotrud:string;
  function SelectGroupSotrud2:string; //убирает недоступные группы
implementation

uses data;

{$R *.DFM}
function SelectGroupSotrud:string;
var
 i:integer;
begin
 Result:='';
 fmSelectGroupSotrud:=TfmSelectGroupSotrud.Create(Application);
 try
 with fmSelectGroupSotrud do
  begin

 // dmDataModule.UsersGroups:= Trim(data.Groups);
  If data.UsersGroups = '' Then
   begin
    If (IntToStr(Data.GroupNo) <> '') and (Data.GroupNo <> 0) Then
    begin
     quGroupSotrud.MacroByName('Where').AsString:='where GroupSotrudNo   in ('+IntToStr(Data.GroupNo)+')' ;
    end
       else
           begin
            quGroupSotrud.MacroByName('Where').AsString:='';
           end;
 end
    else
        begin
         quGroupSotrud.MacroByName('Where').AsString:='where GroupSotrudNo   in '+data.UsersGroups;
        end;

   quGroupSotrud.Open;
   while not quGroupSotrud.Eof do
    begin
     i:=CheckListBox1.Items.AddObject(quGroupSotrudGroupSotrudName.AsString,TObject(quGroupSotrudGroupSotrudNo.AsInteger));
     CheckListBox1.Checked[i]:=True;
     quGroupSotrud.Next;
    end;
   quGroupSotrud.Close;
  end;
 if fmSelectGroupSotrud.ShowModal=mrOK then
  begin
   for i:=0 to fmSelectGroupSotrud.CheckListBox1.Items.Count-1 do
    begin
     if fmSelectGroupSotrud.CheckListBox1.Checked[i] then
      Result:=Result+IntToStr(Integer(fmSelectGroupSotrud.CheckListBox1.Items.Objects[i]))+',';
    end;
   if Length(Result)>0 then
    begin
     Result:='('+Result;
     Result[Length(Result)]:=')';
    end;
  end;
 finally
 fmSelectGroupSotrud.Free;
 end;
end;

function SelectGroupSotrud2:string;
var
 i:integer;
begin
 Result:='';
 fmSelectGroupSotrud:=TfmSelectGroupSotrud.Create(Application);
 try
  with fmSelectGroupSotrud do
  begin
   qGroups.Close;
   qGroups.ParamByName('UserNo').AsInteger:=UserNo;
   qGroups.Open;
   if qGroupsGroups.AsString<>'' then
    quGroupSotrud2.SQL.Text:='Select * from GroupSotrud where GroupSotrudNo in '+qGroupsGroups.AsString
   Else
    quGroupSotrud2.SQL.Text:='Select * from GroupSotrud';
   qGroups.Close;
   quGroupSotrud2.Open;
   while not quGroupSotrud2.Eof do
   begin
    i:=CheckListBox1.Items.AddObject(quGroupSotrud2GroupSotrudName.AsString,TObject(quGroupSotrud2GroupSotrudNo.AsInteger));
    CheckListBox1.Checked[i]:=True;
    quGroupSotrud2.Next;
   end;
   quGroupSotrud2.Close;
  end;
  if fmSelectGroupSotrud.ShowModal=mrOK then
  begin
   for i:=0 to fmSelectGroupSotrud.CheckListBox1.Items.Count-1 do
    begin
    if fmSelectGroupSotrud.CheckListBox1.Checked[i] then
     Result:=Result+IntToStr(Integer(fmSelectGroupSotrud.CheckListBox1.Items.Objects[i]))+',';
   end;
   if Length(Result)>0 then
   begin
    Result:='('+Result;
    Result[Length(Result)]:=')';
   end;
  end;
 finally
  fmSelectGroupSotrud.Free;
 end;
end;

procedure TfmSelectGroupSotrud.CheckListBox1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_ADD:begin
          for i:=0 to CheckListBox1.Items.Count-1 do
           begin
            CheckListBox1.Checked[i]:=True;
           end;
         end;
  VK_SUBTRACT:begin
          for i:=0 to CheckListBox1.Items.Count-1 do
           begin
            CheckListBox1.Checked[i]:=False;
           end;
         end;
 end;
end;

procedure TfmSelectGroupSotrud.acEditExecute(Sender: TObject);
var
 S:string;
begin
 S:=CheckListBox1.Items[CheckListBox1.ItemIndex];
 if InputQuery('Группа агентов','Группа агентов',S) then
  begin
   if (S<>CheckListBox1.Items[CheckListBox1.ItemIndex]) and
      (Application.MessageBox('Сохранить изменения ?','Редактирование',MB_YESNO)=ID_YES) then
    begin
     CheckListBox1.Items[CheckListBox1.ItemIndex]:=S;
     quWork.SQL.Clear;
     quWork.SQL.Add('update GroupSotrud set GroupSotrudName=:GroupSotrudName where GroupSotrudNo=:GroupSotrudNo');
     quWork.ParamByName('GroupSotrudNo').AsInteger:=Integer(fmSelectGroupSotrud.CheckListBox1.Items.Objects[CheckListBox1.ItemIndex]);
     quWork.ParamByName('GroupSotrudName').AsString:=S;
     quWork.ExecSQL;
    end;
  end;
end;

procedure TfmSelectGroupSotrud.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acEdit.Enabled:=(CheckListBox1.ItemIndex<>-1);
end;

procedure TfmSelectGroupSotrud.acAddExecute(Sender: TObject);
var
 S:string;
 GroupSotrudNo:integer;
begin
 S:='Новая группа';
 if InputQuery('Группа агентов','Группа агентов',S) then
  begin
   if (Application.MessageBox('Сохранить изменения ?','Добавление',MB_YESNO)=ID_YES) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('select max(GroupSotrudNo) from GroupSotrud');
     quWork.Open;
     GroupSotrudNo:=quWork.Fields[0].AsInteger+1;
     quWork.Close;

     quWork.SQL.Clear;
     quWork.SQL.Add('insert into GroupSotrud (GroupSotrudNo,GroupSotrudName) '+
                    ' values (:GroupSotrudNo,:GroupSotrudName) ');
     quWork.ParamByName('GroupSotrudNo').AsInteger:=GroupSotrudNo;
     quWork.ParamByName('GroupSotrudName').AsString:=S;
     quWork.ExecSQL;

     CheckListBox1.Items.AddObject(S,TObject(GroupSotrudNo));
    end;

  end;

end;

procedure TfmSelectGroupSotrud.acDelExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('delete from GroupSotrud where GroupSotrudNo=:GroupSotrudNo');
   quWork.ParamByName('GroupSotrudNo').AsInteger:=Integer(fmSelectGroupSotrud.CheckListBox1.Items.Objects[CheckListBox1.ItemIndex]);
   quWork.ExecSQL;
   CheckListBox1.Items.Delete(CheckListBox1.ItemIndex);
  end;
end;

end.
