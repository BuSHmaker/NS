unit InfoUnit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, DBGridEh;

type
  TfrmInfo = class(TForm)
    DBGridEh1: TDBGridEh;
    procedure DBGridEh1GetBtnParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; var SortMarker: TSortMarkerEh;
      IsDown: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInfo: TfrmInfo;

implementation

uses PrognozOplatPeriod0;

{$R *.DFM}

procedure TfrmInfo.DBGridEh1GetBtnParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  var SortMarker: TSortMarkerEh; IsDown: Boolean);
begin
 if Pos('.',Column.Field.FieldName)>0 then
  begin
   if DayOfWeek(StrToDate(Column.Field.FieldName))=1 then
    AFont.Color:=clRed;
  end
end;

end.
