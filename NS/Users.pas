unit Users;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, Db, DBTables,
  RxQuery, ActnList, ComCtrls, ToolWin, Menus;

type
  TfmUsers = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quUsers: TRxQuery;
    dsUsers: TDataSource;
    UpdateSQL1: TUpdateSQL;
    quMaxUserNo: TQuery;
    quMaxUserNoUserNo: TSmallintField;
    quWork: TQuery;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acExit: TAction;
    acAdd: TAction;
    acDel: TAction;
    ToolButton1: TToolButton;
    StatusBar1: TStatusBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    quUsersUserNo: TSmallintField;
    quUsersUserName: TStringField;
    quUsersCodeAccess: TSmallintField;
    quUsersPassword: TStringField;
    quUsersPassword2: TStringField;
    quUsersColorLocked: TIntegerField;
    quUsersFIO: TStringField;
    quUsersNotWork: TBooleanField;
    quUsersDateNotWork: TDateTimeField;
    quUsersEnableEditPost: TBooleanField;
    quUsersEnableEditColnPrice: TBooleanField;
    quUsersEnableEditCode: TBooleanField;
    quUsersEnableOpenDay: TBooleanField;
    quUsersEnableCloseDay: TBooleanField;
    quUsersEnableNewDay: TBooleanField;
    quUsersGroupNo: TSmallintField;
    quUsersEnableUnlock: TBooleanField;
    quUsersEnableChangePrice: TBooleanField;
    quUsersEnableNaklRForDebtor: TBooleanField;
    quUsersEnableDiscount: TBooleanField;
    quUsersGroups: TStringField;
    quUsersEnableEditAddressPost: TBooleanField;
    quUsersEnableOnlyReadPlatKassa: TBooleanField;
    quUsersEnableLockOrder: TBooleanField;
    quUsersEnableEditDelay: TBooleanField;
    quUsersEnableEditPostColnPrice: TBooleanField;
    quUsersEnableEditCountNotCloseNaklR: TBooleanField;
    quUsersFinCentreNo: TSmallintField;
    quUsersEnableEditTovar: TBooleanField;
    quUsersSotrudNo: TIntegerField;
    quUsersEnableEditNaklR: TBooleanField;
    quUsersEnableEditNaklP: TBooleanField;
    quUsersEnableEditNaklRRet: TBooleanField;
    quUsersEnableEditAct: TBooleanField;
    quUsersEnableCreateSvodNalog: TBooleanField;
    quUsersEnableEditLimitDolg: TBooleanField;
    quUsersEnableEditContractMerch: TBooleanField;
    quUsersEnableEditSotrudPassword: TBooleanField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quUsersBeforePost(DataSet: TDataSet);
    procedure quMaxUserNoBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure quUsersNewRecord(DataSet: TDataSet);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure acExitExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure quUsersBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmUsers: TfmUsers;
  procedure ShowUsers;
implementation

uses EditUser0, data;

{$R *.DFM}
procedure ShowUsers;
begin
 fmUsers:=TfmUsers.Create(Application);
 try
 fmUsers.quUsers.Open;
 fmUsers.RxDBGrid1.Col:=2;
 fmUsers.ShowModal;
 finally
 fmUsers.quUsers.Close;
 fmUsers.Free;
 end;
end;

procedure TfmUsers.RxDBGrid1DblClick(Sender: TObject);
begin
 EditUser
end;

procedure TfmUsers.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:EditUser;
  VK_UP,VK_DOWN:SearchString:='';           
 end;
end;

procedure TfmUsers.quUsersBeforePost(DataSet: TDataSet);
begin
 if quUsers.State =dsInsert then
  begin
   quMaxUserNo.Open;
   quUsersUserNo.AsInteger:=quMaxUserNoUserNo.AsInteger+1;
   quMaxUserNo.Close;

   {quWork.SQL.Clear;
   quWork.SQL.Add('execute sp_addlogin '''+quUsersUserName.AsString+''','''+
                                          quUsersPassword.AsString+''','+
                                          '''NS''');
   quWork.ExecSQL;

   quWork.SQL.Clear;
   quWork.SQL.Add('execute sp_adduser '''+quUsersUserName.AsString+''', '+
                                      ''''+quUsersUserName.AsString+''', '+
                                      '''db_owner'''                      );
    quWork.ExecSQL;
    }
   {quWork.SQL.Clear;
   quWork.SQL.Add('execute sp_addrolemember ''db_owner'', '''+quUsersUserName.AsString+'''');
   quWork.ExecSQL;}

   UpdateSQL1.Apply(ukInsert);
  end
 else
  UpdateSQL1.Apply(ukModify);
end;

procedure TfmUsers.quMaxUserNoBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
end;

procedure TfmUsers.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 UserNo:SmallInt;
begin
 UserNo:=quUsersUserNo.AsInteger;
 quUsers.Close;
 case ACol of
  0:quUsers.MacroByName('_order').AsString:='UserNo';
  1:quUsers.MacroByName('_order').AsString:='UserName';
  2:quUsers.MacroByName('_order').AsString:='CodeAccess,UserName';
 end;
 quUsers.Open;
 quUsers.Locate('UserNo',UserNo,[]);
end;

procedure TfmUsers.quUsersNewRecord(DataSet: TDataSet);
begin
 quUsersEnableEditPost.AsBoolean:=False;
 quUsersEnableEditAddressPost.AsBoolean:=False;
 quUsersNotWork.AsBoolean:=False;
 quUsersEnableEditDelay.AsBoolean:=False;
 quUsersEnableEditPostColnPrice.AsBoolean:=False;
 quUsersEnableEditCountNotCloseNaklR.AsBoolean:=False;
 quUsersEnableEditCode.AsBoolean:=False;
 quUsersEnableNewDay.AsBoolean:=False;
 quUsersEnableCloseDay.AsBoolean:=False;
 quUsersEnableOpenDay.AsBoolean:=False;
 quUsersEnableUnlock.AsBoolean:=False;
 quUsersEnableChangePrice.AsBoolean:=False;
 quUsersEnableDiscount.AsBoolean:=False;
 quUsersEnableNaklRForDebtor.AsBoolean:=False;
 quUsersEnableLockOrder.AsBoolean:=False;
 quUsersEnableEditTovar.AsBoolean:=False;
 quUsersEnableEditNaklR.AsBoolean:=True;
 quUsersEnableEditNaklP.AsBoolean:=True;
 quUsersEnableEditNaklRRet.AsBoolean:=True;
 quUsersEnableEditAct.AsBoolean:=True;
 quUsersEnableCreateSvodNalog.AsBoolean:=False;
 quUsersEnableEditLimitDolg.AsBoolean:=False;
 quUsersEnableEditContractMerch.AsBoolean:=False;
 quUsersEnableEditSotrudPassword.AsBoolean:= false;
end;

procedure TfmUsers.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in Data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=CHR(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive, loPartialKey]);
   except
   Found:=False;
   SearchString:='';
   end;
   if (not Found) and (RxDbGrid1.Columns[RxDbGrid1.Col-1].Field.DataType=ftString) then
    SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end;
end;

procedure TfmUsers.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (quUsersNotWork.AsBoolean) then
  AFont.Color:=clRed;
end;

procedure TfmUsers.acExitExecute(Sender: TObject);
begin
 fmUsers.Close;
end;

procedure TfmUsers.acAddExecute(Sender: TObject);
begin
 quUsers.Append;
 EditUser;
end;

procedure TfmUsers.acDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
  quUsers.Delete;
end;

procedure TfmUsers.quUsersBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQL1.Apply(ukDelete);
end;

end.
