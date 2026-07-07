unit EditAddressPost0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl, DBGridEh, Menus,
  ActnList, ComCtrls, ToolWin;

type
  TfmEditAddressPost = class(TForm)
    RxDBGrid1: TDBGridEh;
    ActionList1: TActionList;
    acCopyAddressPost: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acDel: TAction;
    N2: TMenuItem;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    acClose: TAction;
    ToolButton1: TToolButton;
    acOK: TAction;
    ToolButton2: TToolButton;
    acIns: TAction;
    N3: TMenuItem;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acCopyAddressPostExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure acOKExecute(Sender: TObject);
    procedure acInsExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditAddressPost: TfmEditAddressPost;
implementation

uses post, EditAddressPostEx0, data;

{$R *.DFM}

procedure TfmEditAddressPost.RxDBGrid1DblClick(Sender: TObject);
begin
 EditAddressPostEx;
end;

procedure TfmEditAddressPost.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditAddressPostEx;
            end;
 end;
end;

procedure TfmEditAddressPost.acCopyAddressPostExecute(Sender: TObject);
var
 Address,RegionName,WorkTime:String;
begin
 Address:=fmPost.quAddressPostAddress.AsString;
 RegionName:=fmPost.quAddressPostRegionName.AsString;
 WorkTime:=fmPost.quAddressPostWorkTime.AsString;
 fmPost.quAddressPost.Append;
 fmPost.quAddressPostAddress.AsString:=Address;
 fmPost.quAddressPostRegionName.AsString:=RegionName;
 fmPost.quAddressPostWorkTime.AsString:=WorkTime;
 EditAddressPostEx;
end;

procedure TfmEditAddressPost.acDelExecute(Sender: TObject);
begin
if  dmDataModule.quGetUsersEnableEditPost.AsBoolean then
 if Application.MessageBox('Удалить фактический адрес ?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES then
   fmPost.quAddressPost.Delete;
end;

procedure TfmEditAddressPost.acCloseExecute(Sender: TObject);
begin
 fmEditAddressPost.Close;
 fmEditAddressPost.ModalResult:=mrCancel;
end;

procedure TfmEditAddressPost.acOKExecute(Sender: TObject);
begin
 fmEditAddressPost.Close;
 fmEditAddressPost.ModalResult:=mrOk;
end;

procedure TfmEditAddressPost.acInsExecute(Sender: TObject);
begin
 fmPost.quAddressPost.Append;
 EditAddressPostEx;
end;

procedure TfmEditAddressPost.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 acIns.Enabled:=dmDataModule.quGetUsersEnableEditPost.AsBoolean;
 acDel.Enabled:=dmDataModule.quGetUsersEnableEditPost.AsBoolean;
 acCopyAddressPost.Enabled:=dmDataModule.quGetUsersEnableEditPost.AsBoolean;
end;

end.
