unit NevipolnZakazDetailUnit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEh, Db;

type
  TfrmDetail = class(TForm)
    DataSource1: TDataSource;
    DBGridEh2: TDBGridEh;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDetail: TfrmDetail;

implementation

uses NevipolnZakUnit;

{$R *.DFM}

end.
