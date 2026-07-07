unit dataPrint;

interface

uses
  SysUtils, Classes, frxClass, frxDBSet, ZReport, frxBarcode;

type
  TdmPrint = class(TDataModule)
    frxDBData1: TfrxDBDataset;
    frxDBData2: TfrxDBDataset;
    frxDBData3: TfrxDBDataset;
    frxDBData4: TfrxDBDataset;
    frxDBRashod: TfrxDBDataset;
    frxDBNaklR: TfrxDBDataset;
    frxDBRashodTara: TfrxDBDataset;
    frDBTaraPak: TfrxDBDataset;
    frxDBNaklRTara: TfrxDBDataset;
    frxDBDataset1: TfrxDBDataset;
    frxDBDataset2: TfrxDBDataset;
    frxDBDataset3: TfrxDBDataset;
    frxDBDataset4: TfrxDBDataset;
    frxReport1: TfrxReport;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPrint: TdmPrint;

implementation

{$R *.dfm}

end.
