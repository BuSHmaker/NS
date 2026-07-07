unit GetDateFromPere0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, Buttons, DBTables;

type
  TfmGetDateFromPere = class(TForm)
    spGetDatePere: TStoredProc;
    cbDate: TComboBox;
    Label1: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    spGetDatePereDatePere: TDateTimeField;
    procedure bbOkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetDateFromPere: TfmGetDateFromPere;
  function GetDateFromPere:TDate;
implementation

{$R *.DFM}
function GetDateFromPere:TDate;
begin
 Result:=0;
 Screen.Cursor:=crHourGlass;
 fmGetDateFromPere:=TfmGetDateFromPere.Create(Application);
 try
 with fmGetDateFromPere do
  begin
   spGetDatePere.Open;
   cbDate.Items.Clear;
   while not spGetDatePere.Eof do
    begin
     cbDate.Items.Add(spGetDatePereDatePere.AsString);
     spGetDatePere.Next;
    end;
   spGetDatePere.Close;
   cbDate.ItemIndex:=cbDate.Items.Count-1;
   Screen.Cursor:=crDefault;
   if fmGetDateFromPere.ShowModal=mrOk then
    Result:=StrToDate(cbDate.Text);
  end;
 finally
 Screen.Cursor:=crDefault;
 fmGetDateFromPere.Free;
 end;

end;
procedure TfmGetDateFromPere.bbOkClick(Sender: TObject);
begin
 {try
 StrToDate(cbDate.Text);
 except
 ShowMessage('Неверная дата!');
 exit;
 end;}
 fmGetDateFromPere.Close;
 fmGetDateFromPere.ModalResult:=mrOk;
end;

end.
