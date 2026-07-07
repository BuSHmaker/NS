unit ContractAppendixColumnAdd0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Buttons, Grids, DBGrids, RXDBCtrl;

type
  TfmContractAppendixColumnAdd = class(TForm)
    quColumns: TQuery;
    dsColumns: TDataSource;
    quColumnsSummaOplat: TSmallintField;
    UpdateSQL1: TUpdateSQL;
    RxDBGrid1: TRxDBGrid;
    bbOK: TBitBtn;
    bbCancel: TBitBtn;
    quUpdateColumns: TQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmContractAppendixColumnAdd: TfmContractAppendixColumnAdd;

implementation

{$R *.dfm}

end.
