unit Tara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons, DB;

type
  TfmTara = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    BitBtn2: TBitBtn;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
   SearchString:string;
  public
    { Public declarations }
  end;

type
  TRetTara=record
   TaraNo:SmallInt;
   NameTara:string;
   Price:Currency;
end;

var
  fmTara: TfmTara;
  EnableEdit: boolean;
  function Tara(Select:boolean):TRetTara;
implementation

uses data, EditTara0;

{$R *.DFM}
function Tara(Select:boolean):TRetTara;
begin
 Result.TaraNo:=0;
 fmTara:=TfmTara.Create(Application);
 try
 dmDataModule.quGetUsers.Close;
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (not dmDataModule.quGetUsersEnableEditTovar.AsBoolean) then
  EnableEdit:= false
 else
  EnableEdit:= True;;

 fmTara.bbOk.Default:=Select;
 dmDataModule.quTara.Open;
 fmTara.RxDBGrid1.Col:=2;
 if fmTara.ShowModal=mrOk then
  begin
   Result.TaraNo:=dmDataModule.quTaraTaraNo.AsInteger;
   Result.NameTara:=dmDataModule.quTaraNameTara.AsString;
   Result.Price:=dmDataModule.quTaraPrice.AsCurrency;
  end;
 finally
 dmDataModule.quGetUsers.Close;
 dmDataModule.quTara.Close;
 fmTara.Free;
 end;
end;

procedure TfmTara.RxDBGrid1DblClick(Sender: TObject);
begin
 EditTara;
end;

procedure TfmTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_INSERT:begin
             if (EnableEdit) then
              begin
               Key:=0;
               dmDataModule.quTara.Append;
               EditTara;
              end;
            end;
  VK_RETURN:begin
             Key:=0;
             EditTara;
            end;
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

procedure TfmTara.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   if not dmDataModule.quTara.Locate('NameTara',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end;
end;

end.
