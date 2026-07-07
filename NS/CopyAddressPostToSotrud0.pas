unit CopyAddressPostToSotrud0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Mask, ToolEdit,SelectSotrud0, Sotrud,
  DB, DBTables;

type
  TfmCopyAddressPostToSotrud = class(TForm)
    GroupBox2: TGroupBox;
    RadioGroup1: TRadioGroup;
    rbCopy: TRadioButton;
    rbDel: TRadioButton;
    Panel1: TPanel;
    bbRun: TBitBtn;
    bbCancel: TBitBtn;
    cbOld: TComboEdit;
    cbNew: TComboEdit;
    Label1: TLabel;
    Label2: TLabel;
    quCopy: TQuery;
    quDel: TQuery;
    procedure cbOldButtonClick(Sender: TObject);
    procedure cbNewButtonClick(Sender: TObject);
    procedure rbCopyClick(Sender: TObject);
    procedure rbDelClick(Sender: TObject);
    procedure bbRunClick(Sender: TObject);
  private
    { Private declarations }
    SotrudOld, SotrudNew: integer;
    RetSotrud:TRetSotrud;

  public
    { Public declarations }
  end;

var
  fmCopyAddressPostToSotrud: TfmCopyAddressPostToSotrud;
  procedure CopyAddressPostToSotrud;

implementation
uses data;

{$R *.dfm}
procedure CopyAddressPostToSotrud  ;
begin
 fmCopyAddressPostToSotrud:=TfmCopyAddressPostToSotrud.Create(Application);
 fmCopyAddressPostToSotrud.SotrudOld:=0;
 fmCopyAddressPostToSotrud.SotrudNew:=0;
 fmCopyAddressPostToSotrud.rbCopy.Checked:=true;
 try
 fmCopyAddressPostToSotrud.ShowModal;

 finally
 fmCopyAddressPostToSotrud.quCopy.Close;
 fmCopyAddressPostToSotrud.quDel.Close;
 fmCopyAddressPostToSotrud.Free;
 end;

end;


procedure TfmCopyAddressPostToSotrud.cbOldButtonClick(Sender: TObject);
begin
 RetSotrud:=EditSotrud(True);
 SotrudOld:=RetSotrud.SotrudNo;
 cbOld.Text:= RetSotrud.SotrudName;

end;

procedure TfmCopyAddressPostToSotrud.cbNewButtonClick(Sender: TObject);
begin
 RetSotrud:=EditSotrud(True);
 SotrudNew:=RetSotrud.SotrudNo;
 cbNew.Text:= RetSotrud.SotrudName;

end;

procedure TfmCopyAddressPostToSotrud.rbCopyClick(Sender: TObject);
begin
 if (rbCopy.Checked = true) then
  begin
   cbNew.Enabled := true;
   cbNew.Color:= clWindow;
  end
 else
  begin
   cbNew.Enabled := false;
   cbNew.Color:=clMenuBar;
  end;
end;

procedure TfmCopyAddressPostToSotrud.rbDelClick(Sender: TObject);
begin
 if (rbDel.Checked = true) then
  begin
   cbNew.Enabled := false;
   cbNew.Color:= clMenuBar;
  end
 else
  begin
   cbNew.Enabled := true;
   cbNew.Color:=clWindow;
  end;
end;



procedure TfmCopyAddressPostToSotrud.bbRunClick(Sender: TObject);
begin
 if (SotrudOld=0) then begin
   Application.MessageBox('Не выбран старый сотрудник','!',MB_OK);
   exit;
 end;
 if ((SotrudNew=0) and rbCopy.Checked) then begin
   Application.MessageBox('Не выбран новый сотрудник','!',MB_OK);
   exit;
 end;

 if (rbCopy.Checked) then begin
   if Application.MessageBox(PChar('Вы действительно хотите выполнить копирование торговых точек с ТП '+#10+
                             '"'+cbOld.Text+'"'+' на ТП "'+ cbNew.Text+'"'),'Внимание!',MB_YESNO or MB_DEFBUTTON2) = IDYES then
   begin
    quCopy.Close;
    quCopy.ParamByName('NewSotrudNo').AsInteger:=SotrudNew;
    quCopy.ParamByName('OldSotrudNo').AsInteger:=SotrudOld;
    quCopy.ExecSQL;
    quCopy.Close;
    Application.MessageBox('Копирование выполнено','Копирование',MB_OK);
   end;
 end;

 if (rbDel.Checked) then begin
   if Application.MessageBox(PChar('Вы действительно хотите удалить ТП '+
                             '"'+cbOld.Text+'"'+' со всех торговых точек '),'Внимание!',MB_YESNO or MB_DEFBUTTON2) = IDYES then
   begin
    quDel.Close;
    quDel.ParamByName('OldSotrudNo').AsInteger:=SotrudOld;
    quDel.ExecSQL;
    quDel.Close;
    Application.MessageBox('Удаление выполнено','Удаление',MB_OK);
   end;
 end;

end;

end.
