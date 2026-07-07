unit selectbuild0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, StdCtrls, Buttons, ExtCtrls;

type
  TBuild = record
            ID    : string;
            Name  : string;
           end;
  TfmSelectBuild = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGridEh1: TDBGridEh;
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
  private
   SearchString:string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectBuild: TfmSelectBuild;

function SelectBuild:TBuild;
implementation

uses AddressPostStreet0, IUtils;

{$R *.dfm}
function SelectBuild:TBuild;
begin
  Result.ID := '-1';
  fmSelectBuild := TfmSelectBuild.Create(Application);
  try
    if fmSelectBuild.ShowModal = mrOk then
       begin
         Result.ID := fmSelectBuild.DBGridEh1.DataSource.DataSet.FieldByName('BuildID').AsString;
         Result.Name := fmSelectBuild.DBGridEh1.DataSource.DataSet.FieldByName('BuildName').AsString;
       end;
  finally
    fmSelectBuild.Free;
  end;
end;

procedure TfmSelectBuild.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmSelectBuild.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString,True);
end;

end.
