unit CopyColnPrice0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Mask, ToolEdit, DB, DBTables;

type
  TfmCopyColnPrice = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbRun: TBitBtn;
    bbCancel: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    cbOld: TComboEdit;
    cbNew: TComboEdit;
    quCompany: TQuery;
    quCompanyCompanyName: TStringField;
    quCopy: TQuery;
    procedure cbOldButtonClick(Sender: TObject);
    procedure cbNewButtonClick(Sender: TObject);
    procedure bbRunClick(Sender: TObject);
  private
    { Private declarations }
    CompanyOld, CompanyNew: integer;
  public
    { Public declarations }
  end;

var
  fmCopyColnPrice: TfmCopyColnPrice;
  procedure CopyColnPrice;

implementation
uses SelectCompany0, data;

{$R *.dfm}
procedure CopyColnPrice;
begin
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if not dmDataModule.quGetUsersEnableEditPostColnPrice.AsBoolean then begin
  Application.MessageBox('Запрещено менять колонки цен по партнерам','Запрет',MB_OK+MB_ICONERROR);
  Exit;
 end;
 fmCopyColnPrice:=TfmCopyColnPrice.Create(Application);
 fmCopyColnPrice.CompanyOld:=-1;
 fmCopyColnPrice.CompanyNew:=-1;
 try
 fmCopyColnPrice.ShowModal;

 finally
 fmCopyColnPrice.quCompany.Close;
 fmCopyColnPrice.quCopy.Close;
 dmDataModule.quGetUsers.Close;
 fmCopyColnPrice.Free;
 end;
end;

procedure TfmCopyColnPrice.cbOldButtonClick(Sender: TObject);
begin
 CompanyOld:=SelectOneCompany;
 if CompanyOld <> -1 then
  begin
   quCompany.Close;
   quCompany.ParamByName('CompanyNo').AsInteger:=CompanyOld;
   quCompany.Open;
   cbOld.Text:= quCompanyCompanyName.AsString;
   quCompany.Close;
  end;
end;

procedure TfmCopyColnPrice.cbNewButtonClick(Sender: TObject);
begin
 CompanyNew:=SelectOneCompany;
 if CompanyNew <> -1 then
  begin
   quCompany.Close;
   quCompany.ParamByName('CompanyNo').AsInteger:=CompanyNew;
   quCompany.Open;
   cbNew.Text:= quCompanyCompanyName.AsString;
   quCompany.Close;
  end;

end;

procedure TfmCopyColnPrice.bbRunClick(Sender: TObject);
begin
 if ((fmCopyColnPrice.CompanyOld = -1) or (fmCopyColnPrice.CompanyNew=-1)) then
  begin
   Application.MessageBox('Не выбран старый и(или) новый производитель','!',MB_OK);
   exit;
  end;
  if Application.MessageBox(PChar('Вы действительно хотите выполнить копирование колонок цен с производителя'+#10+
                             '"'+cbOld.Text+'"'+' на производителя "'+ cbNew.Text+'"'),'Внимание!',MB_YESNO or MB_DEFBUTTON2) = IDYES then
   begin
    quCopy.Close;
    quCopy.ParamByName('NewComapnyNo').AsInteger:=CompanyNew;
    quCopy.ParamByName('OldComapnyNo').AsInteger:=CompanyOld;
    quCopy.ExecSQL;
    quCopy.Close;
    Application.MessageBox('Копирование выполнено','Копирование',MB_OK);
   end;
end;

end.
