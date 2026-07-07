unit UExportNalogNaklToExel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, frxClass, frxDBSet;

type
  TfmExportNakogNaklToExel = class(TForm)
    QExport: TRxQuery;
    frxDBDataset1: TfrxDBDataset;
    frxReport1: TfrxReport;
  private
    { Private declarations }
  public
    procedure ExportExel_NalogNakl;
    { Public declarations }
  end;

var
  fmExportNakogNaklToExel: TfmExportNakogNaklToExel;

implementation

uses data, GetDate0;

{$R *.dfm}

procedure TfmExportNakogNaklToExel.ExportExel_NalogNakl;
var
  Period:TPeriodDate;
  DateBegin, DateEnd: TDateTime;
begin
  fmExportNakogNaklToExel:=TfmExportNakogNaklToExel.Create(Application);
  Period:=ZapDate(4);
  if Period[1]=0 then
    exit;
  DateBegin:=Period[1];
  DateEnd:=Period[2];
  fmExportNakogNaklToExel.QExport.Close;
  fmExportNakogNaklToExel.QExport.ParamByName('DateBegin').AsDateTime:=DateBegin;
  fmExportNakogNaklToExel.QExport.ParamByName('DateEnd').AsDateTime:=DateEnd;
  fmExportNakogNaklToExel.QExport.Open;

  fmExportNakogNaklToExel.frxReport1.LoadFromFile(PathFR3+'ExoprtNalogNaklToExel.fr3');
  fmExportNakogNaklToExel.frxReport1.ShowReport(true);
  fmExportNakogNaklToExel.Close;
end;
end.
