unit NaklPBuh;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids;

type
  TfmNaklPBuh = class(TForm)
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmNaklPBuh: TfmNaklPBuh;

implementation

uses DataBuh;

{$R *.DFM}

end.
