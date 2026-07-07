unit LastPrihod0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, RxQuery, ComCtrls;

type
  TfmLastPrihod = class(TForm)
    RxDBGrid1: TRxDBGrid;
    dsPrihod: TDataSource;
    quPrihod: TRxQuery;
    quPrihodName: TStringField;
    quPrihodDateNakl: TDateTimeField;
    quPrihodKol: TBCDField;
    quPrihodPrice: TBCDField;
    quPrihodExpDate: TDateTimeField;
    StatusBar1: TStatusBar;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmLastPrihod: TfmLastPrihod;
  procedure LastPrihod(PointNo:integer;BarCode:string);
implementation

uses Data0;

{$R *.DFM}

procedure LastPrihod(PointNo:integer;BarCode:string);
var Tovar : TTovar;
    BaseName : string;
begin
 fmLastPrihod:=TfmLastPrihod.Create(Application);
 try
 with fmLastPrihod do
  begin
   BaseName := GetPointBase(PointNo);
   Tovar := GetTovar(BaseName, BarCode); Screen.Cursor:=crHourGlass;
   Caption:=  Tovar.Name;
   StatusBar1.Panels[0].Text:='Филиал '+GetPointName(PointNo);
   StatusBar1.Panels[1].Text:='Срок хранения '+format('%.0f',[Tovar.TimeLife]);
   quPrihod.MacroByName('Base').AsString := BaseName;
   quPrihod.ParamByName('TovarNo').AsInteger:=Tovar.No;
   quPrihod.Open;
   quPrihod.Last;
  end;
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
