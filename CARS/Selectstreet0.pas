unit Selectstreet0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, DBGridEh, ExtCtrls;

type
  TStreet = record
             ID : string;
             Name : string;
            end;
  TfmSelectStreet = class(TForm)
    Panel1: TPanel;
    DBGridEh1: TDBGridEh;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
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
  fmSelectStreet: TfmSelectStreet;
function SelectStreet:TStreet;
implementation

uses DB,AddressPostStreet0, IUtils;

{$R *.dfm}

function SelectStreet:TStreet;
begin
  Result.ID := '-1';
  fmSelectStreet := TfmSelectStreet.Create(Application);
  try
    if fmSelectStreet.ShowModal = mrOk then
       begin
         Result.ID := fmSelectStreet.DBGridEh1.DataSource.DataSet.FieldByName('StreetID').AsString;
         Result.Name := fmSelectStreet.DBGridEh1.DataSource.DataSet.FieldByName('StrName').AsString;
       end;
  finally
    fmSelectStreet.Free;
  end;
end;

procedure TfmSelectStreet.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmSelectStreet.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString,True);
end;

end.
