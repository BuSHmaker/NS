unit FromPointToPoint0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBTables, Buttons, RxLookup, RxDBComb, DBCtrls;

type
  TfmFromPointToPoint = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    quPoints: TQuery;
    quPointsPointNo: TSmallintField;
    quPointsPointName: TStringField;
    cbFromPoints: TComboBox;
    cbToPoints: TComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmFromPointToPoint: TfmFromPointToPoint;
procedure FromPointToPoint(var FromPointNo, ToPointNo : integer);
implementation

{$R *.dfm}
procedure FromPointToPoint(var FromPointNo, ToPointNo : integer);
var i : integer;
begin
  fmFromPointToPoint:= TfmFromPointToPoint.Create(Application);
  try
    with fmFromPointToPoint do
    begin
      quPoints.Open;
      i:=0;
      while not quPoints.eof do
        begin
          cbFromPoints.Items.Add(quPointsPointName.AsString);
          cbToPoints.Items.Add(quPointsPointName.AsString);
          if FromPointNo = quPointsPointNo.AsInteger then
             begin
              cbFromPoints.ItemIndex := i;
              cbFromPoints.Text := quPointsPointName.AsString;
             end;
          if ToPointNo   = quPointsPointNo.AsInteger then
             begin
              cbToPoints.ItemIndex := i;
              cbToPoints.Text := quPointsPointName.AsString;
             end;
          quPoints.Next;
          i:=i+1;
        end;
      if ShowModal = mrOK then
        begin
          if quPoints.Locate('PointName',cbFromPoints.Items[cbFromPoints.ItemIndex],[])
             then FromPointNo := quPointsPointNo.AsInteger;
          if quPoints.Locate('PointName',cbToPoints.Items[cbToPoints.ItemIndex],[])
             then ToPointNo := quPointsPointNo.AsInteger;
        end;
    end;
  finally
    fmFromPointToPoint.quPoints.Close;
    fmFromPointToPoint.Free;
  end;
end;
end.
