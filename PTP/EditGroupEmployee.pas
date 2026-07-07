unit EditGroupEmployee;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, Menus;

type
  TfmEditGroupEmployee = class(TForm)
    DBEdit1: TDBEdit;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBLookupCombo1: TRxDBLookupCombo;
    Label2: TLabel;
    Label3: TLabel;
    DBText1: TDBText;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    procedure RxDBLookupCombo1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure N1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditGroupEmployee: TfmEditGroupEmployee;
   procedure EnterEditGroupEmployee;

implementation
 uses  data_tp,iutils;
{$R *.dfm}
procedure EnterEditGroupEmployee;
begin
 fmEditGroupEmployee:= TfmEditGroupEmployee.Create(Application);
 try
  DataProject.quSupervisorEmployee.Close;
  DataProject.quSupervisorEmployee.Open;
  PostWithMessage(DataProject.quGroupEmployee,fmEditGroupEmployee.ShowModal=mrOk);
 finally
 DataProject.quSupervisorEmployee.Close;
 fmEditGroupEmployee.Free;
 end;
end;
procedure TfmEditGroupEmployee.RxDBLookupCombo1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
    begin
        N1Click(Sender);
    end;
end;

procedure TfmEditGroupEmployee.N1Click(Sender: TObject);
begin
//   RxDBLookupCombo1.Text := '';
   if not (DataProject.quGroupEmployee.State in [dsEdit,dsInsert]) then DataProject.quGroupEmployee.Edit;
   DataProject.quGroupEmployeeSupervisoryEmployeeNo.AsInteger := 0;
end;

end.
