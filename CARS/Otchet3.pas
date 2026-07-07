unit Otchet3;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, frxClass, frxDBSet, DBTables, StdCtrls;

type
  TfmOtchet3 = class(TForm)
    GroupBox1: TGroupBox;
    Query1: TQuery;
    DataSource1: TDataSource;
    frxDBDataset1: TfrxDBDataset;
    Query1carname: TStringField;
    Query1our: TBooleanField;
    frxReport1: TfrxReport;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOtchet3: TfmOtchet3;

procedure AddressPostWeekDay( TipSort : integer);
implementation

{$R *.dfm}
procedure AddressPostWeekDay( TipSort : integer);
begin
fmOtchet3 := TfmOtchet3.Create(Application);
try
 fmOtchet3.Query1.Open;
 fmOtchet3.frxReport1.LoadFromFile('rep4.fr3');
 fmOtchet3.frxReport1.ShowReport;
finally
 fmOtchet3.Query1.Close;
 fmOtchet3.Free;
end;

end;

end.
