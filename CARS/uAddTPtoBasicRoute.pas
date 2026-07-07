unit uAddTPtoBasicRoute;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, DBCtrls, Mask, RxDBComb, RxLookup;

type
  TfmAddTPToBasicRoute = class(TForm)
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quTP: TRxQuery;
    dsTP: TDataSource;
    quTPCode: TStringField;
    quTPName: TStringField;
    RxDBLookupCombo1: TRxDBLookupCombo;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

procedure AddTPToBasicRoute(routeCode: string);

var
  fmAddTPToBasicRoute: TfmAddTPToBasicRoute;

implementation

uses uEditBasicRoute;

{$R *.DFM}

procedure AddTPToBasicRoute(routeCode: string);
begin
  fmAddTPToBasicRoute:=TfmAddTPToBasicRoute.Create(Application);
{
  try
    fmAddTPToBasicRoute.bbOk.Default:=True;
    fmAddTPToBasicRoute.quTP.Open;
    if fmAddTPToBasicRoute.ShowModal=mrOk then
    begin
      if fmEditBasicRoute.quBasicRoutesTP.State=dsInsert then
      begin
        fmEditBasicRoute.quBasicRoutesTPCode.Value:= fmAddTPToBasicRoute.quTPCode.Value;
        fmEditBasicRoute.quBasicRoutesTPDescription.Value:= fmAddTPToBasicRoute.quTPName.value;
        fmEditBasicRoute.quBasicRoutesTPBasicRoutes_ID.asString:= routeCode;//fmAddTPToBasicRoute.quTPBasicRoutes_ID.value;
        fmEditBasicRoute.UpdateBasicRoutesTP.Apply(ukInsert);
        fmEditBasicRoute.quBasicRoutesTP.Post;
      end
      else
        fmEditBasicRoute.UpdateBasicRoutesTP.Apply(ukModify);
    end
    else

  finally
    fmAddTPToBasicRoute.quTP.Close;
    fmAddTPToBasicRoute.Free;
  end;
  }
end;

end.
