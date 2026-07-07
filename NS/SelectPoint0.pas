unit SelectPoint0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, RXDBCtrl;

type
  TfmSelectPoint = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type
  TRetPoint=record
   PointNo:SmallInt;
   PointName:string;
end;

var
  fmSelectPoint: TfmSelectPoint;
  function SelectPoint:TRetPoint;
implementation

uses data;

{$R *.DFM}
function SelectPoint:TRetPoint;
begin
 Result.PointNo:=0;
 Result.PointName:='';
 fmSelectPoint:=TfmSelectPoint.Create(Application);
 try
 dmDataModule.quPoints.Open;
 if fmSelectPoint.ShowModal=mrOk then
  begin
   Result.PointNo:=dmDataModule.quPointsPointNo.AsInteger;
   Result.PointName:=dmDataModule.quPointsPointName.AsString;
  end;
 finally
 fmSelectPoint.Free;
 end;
end;

end.
