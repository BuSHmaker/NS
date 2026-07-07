unit LastPrihod0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl;

type
  TfmLastPrihod = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quPrihod: TQuery;
    dsPrihod: TDataSource;
    quPrihodName: TStringField;
    quPrihodKol: TBCDField;
    quPrihodPrice: TBCDField;
    quPrihodDateNakl: TDateTimeField;
    quPrihodExpDate: TDateTimeField;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmLastPrihod: TfmLastPrihod;
  procedure LastPrihod(TovarNo:integer);
implementation

{$R *.DFM}

procedure LastPrihod(TovarNo:integer);
begin
 Screen.Cursor:=crHourGlass;
 fmLastPrihod:=TfmLastPrihod.Create(Application);
 try
 fmLastPrihod.quPrihod.ParamByName('TovarNo').AsInteger:=TovarNo;
 fmLastPrihod.quPrihod.Open;
 fmLastPrihod.quPrihod.Last;
 Screen.Cursor:=crDefault;
 fmLastPrihod.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmLastPrihod.quPrihod.Close;
 fmLastPrihod.Free;
 end;
end;

procedure TfmLastPrihod.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_ESCAPE then
  fmLastPrihod.Close;
end;

end.
