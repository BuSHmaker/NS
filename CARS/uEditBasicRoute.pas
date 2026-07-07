unit uEditBasicRoute;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, Buttons, DB, ToolEdit, CurrEdit,
  RXDBCtrl, DBTables, RxQuery, Grids, DBGrids, DBGridEh, ActnList, Menus,
  DBCtrlsEh;

type
  TfmEditBasicRoute = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deRouteID: TDBEdit;
    deName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deComment: TDBEdit;
    Label4: TLabel;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    DBCheckBox3: TDBCheckBox;
    DBCheckBox4: TDBCheckBox;
    DBCheckBox5: TDBCheckBox;
    DBCheckBox6: TDBCheckBox;
    DBCheckBox7: TDBCheckBox;
    DBCheckBox8: TDBCheckBox;
    Label3: TLabel;
    quBasicRoutesTP: TRxQuery;
    dsBasicRoutesTP: TDataSource;
    UpdateBasicRoutesTP: TUpdateSQL;
    DBGridEh1: TDBGridEh;
    quBasicRoutesTPTradePointNo: TIntegerField;
    quBasicRoutesTPTradePointName: TStringField;
    quBasicRoutesTPAddress: TStringField;
    quBasicRoutesTPNotWork: TBooleanField;
    quBasicRoutesTPRouteID: TIntegerField;
    quBasicRoutesTPPlanTime: TDateTimeField;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    acAdd: TAction;
    acDel: TAction;
    quWork: TQuery;
    N1: TMenuItem;
    N2: TMenuItem;
    quBasicRoutesTPOrderNo: TBCDField;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    dePlanTimeBegin: TDBEditEh;
    dePlanTimeEnd: TDBEditEh;
    dePlanDistance: TDBEditEh;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quBasicRoutesTPBeforeDelete(DataSet: TDataSet);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure quBasicRoutesTPBeforePost(DataSet: TDataSet);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditBasicRoute: TfmEditBasicRoute;
  procedure EditBasicRoute;
implementation

uses uBasicRoutes, SelectTradePoint0, iUtils, data0;

{$R *.DFM}

procedure EditBasicRoute;
begin
  fmEditBasicRoute:=TfmEditBasicRoute.Create(Application);
  try
    fmEditBasicRoute.acDel.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.acAdd.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.deName.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.deComment.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.DBCheckBox1.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.DBCheckBox2.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.DBCheckBox3.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.DBCheckBox4.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.DBCheckBox5.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.DBCheckBox6.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.DBCheckBox7.Enabled:= data0.EnableChangeRoute;
    fmEditBasicRoute.DBCheckBox8.Enabled:= data0.EnableChangeRoute;

    fmEditBasicRoute.bbOk.Default:=True;
    fmEditBasicRoute.quBasicRoutesTP.MacroByName('_OrderBy').AsString:= ' PlanTime, TradePointName ';
    fmEditBasicRoute.quBasicRoutesTP.ParamByName('RouteId').Value := fmBasicRoutes.quBasicRoutesRouteID.AsInteger;
    fmEditBasicRoute.quBasicRoutesTP.Open;
    if fmEditBasicRoute.ShowModal=mrOk then
    begin
      if fmEditBasicRoute.quBasicRoutesTP.State in [dsInsert,dsEdit] then
       fmEditBasicRoute.quBasicRoutesTP.Post;
      if fmBasicRoutes.quBasicRoutes.State in [dsInsert,dsEdit] then
      begin
        fmBasicRoutes.quBasicRoutes.Post;
      end;
    end
    else
    begin
      if fmBasicRoutes.quBasicRoutes.State in [dsInsert,dsEdit] then
       fmBasicRoutes.quBasicRoutes.Cancel;
      if fmEditBasicRoute.quBasicRoutesTP.State in [dsInsert,dsEdit] then
       fmEditBasicRoute.quBasicRoutesTP.Cancel;
    end;
  finally
    fmEditBasicRoute.quBasicRoutesTP.Close;
    fmEditBasicRoute.Free;
  end;

end;
procedure TfmEditBasicRoute.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 {
  end;
  }
end;

procedure TfmEditBasicRoute.quBasicRoutesTPBeforeDelete(DataSet: TDataSet);
begin
  UpdateBasicRoutesTP.Apply(ukDelete);
end;

procedure TfmEditBasicRoute.acAddExecute(Sender: TObject);
var ListTradePoint : TList;
    TradePoint : TTradePoint;
    i:integer;

begin
 try
 if fmBasicRoutes.quBasicRoutes.State in [dsInsert] then
       fmBasicRoutes.quBasicRoutes.Post;
 ListTradePoint:=BasicRouteAddTP(fmBasicRoutes.quBasicRoutesRouteID.AsInteger);
 for i:=0 to ListTradePoint.Count-1 do
  begin
   TradePoint := ListTradePoint[i];
   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO BasicRoutesTP(RouteId,TradePointNo,PlanTime) VALUES(:RouteId,:TradePointNo,:PlanTime)');
   quWork.ParamByName('RouteId').AsInteger :=fmBasicRoutes.quBasicRoutesRouteID.AsInteger;
   quWork.ParamByName('TradePointNo').AsInteger := TradePoint.TradePointNo;
   quWork.ParamByName('PlanTime').AsDateTime := 0;
   quWork.ExecSQL;
  end;
 quBasicRoutesTP.Close;
 quBasicRoutesTP.ParamByName('RouteId').Value := fmBasicRoutes.quBasicRoutesRouteID.AsInteger;
 quBasicRoutesTP.Open;
 finally
 end;
end;

procedure TfmEditBasicRoute.acDelExecute(Sender: TObject);
begin
 if DBGridEh1.Focused then
  if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
   quBasicRoutesTP.Delete;

end;

procedure TfmEditBasicRoute.quBasicRoutesTPBeforePost(DataSet: TDataSet);
begin
  UpdateBasicRoutesTP.Apply(ukModify);
end;

procedure TfmEditBasicRoute.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quBasicRoutesTP, DBGridEh1, ACol, 'TradePointNo', quBasicRoutesTPTradePointNo.AsInteger);
end;

end.
