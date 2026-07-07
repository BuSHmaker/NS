unit DolgPodo0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, Grids, DBGrids, RXDBCtrl;

type
  TfmDolgPodo = class(TForm)
    RxDBGrid1: TRxDBGrid;
    RxDBGrid2: TRxDBGrid;
    quDolg: TQuery;
    quDolgName: TStringField;
    dsDolg: TDataSource;
    quPlatR: TQuery;
    dsPlatR: TDataSource;
    quPlatRNom: TIntegerField;
    bbCancel: TBitBtn;
    quDolgPostNo: TSmallintField;
    quDolgDolg: TBCDField;
    quPlatRSumma: TBCDField;
    quPlatRSummaDolg: TBCDField;
    quPlatRDatePLat: TDateTimeField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDolgPodo: TfmDolgPodo;
  procedure DolgPodo;
implementation

{$R *.DFM}
procedure DolgPodo;
begin
 fmDolgPodo:=TfmDolgPodo.Create(Application);
 try
 Screen.Cursor:=crHourGlass;
 fmDolgPodo.quDolg.Open;
 fmDolgPodo.quPlatR.Open;
 fmDolgPodo.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmDolgPodo.quDolg.Close;
 fmDolgPodo.quPlatR.Close;
 fmDolgPodo.Free;
 end;
end;
end.
