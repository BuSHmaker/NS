unit test0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, Grids, DBGridEh;

type
  TfmTest = class(TForm)
    DBGridEh1: TDBGridEh;
    quTP: TRxQuery;
    DataSource1: TDataSource;
    quTPTradePointNo: TSmallintField;
    quTPTradePointName: TStringField;
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
   SearchString: string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTest: TfmTest;
  procedure test123;

implementation
uses iUtils;

{$R *.dfm}
procedure test123;
begin
 try
 fmTest:=TfmTest.Create(Application);
 fmTest.quTP.Open;
 fmTest.ShowModal
 finally
 fmTest.Free;
 end;
end;

procedure TfmTest.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmTest.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

end.
