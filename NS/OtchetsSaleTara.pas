unit OtchetsSaleTara;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frxClass, frxDBSet, DB, DBTables, RxQuery, StdCtrls;

type
  TfmOtchetsSaleTara = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    quAllPosts: TRxQuery;
    RxQuery1: TRxQuery;
    RxQuery2: TRxQuery;
    frxReport1: TfrxReport;
    frxReport2: TfrxReport;
    frxReport3: TfrxReport;
    frxReport4: TfrxReport;
    frxDBDataset1: TfrxDBDataset;
    frxDBDataset2: TfrxDBDataset;
    frxDBDataset3: TfrxDBDataset;
    frxDBDataset4: TfrxDBDataset;
    frxUserDataSet1: TfrxUserDataSet;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOtchetsSaleTara: TfmOtchetsSaleTara;

implementation

uses data;

{$R *.dfm}

end.
