unit uBasicRoutes;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, DBGridEh, ActnList, Menus;

type
  TRoute = class
            RouteId : integer;
            RouteName : string;
            constructor Create(No:integer;Name:string);
           end;

  TfmBasicRoutes = class(TForm)
    quBasicRoutes: TRxQuery;
    Panel1: TPanel;
    dsBasicRoutes: TDataSource;
    UpdateBasicRoutes: TUpdateSQL;
    quWork: TQuery;
    bbCancel: TBitBtn;
    quBasicRoutesRouteID: TIntegerField;
    quBasicRoutesName: TStringField;
    quBasicRoutesComment: TStringField;
    quBasicRoutesEnabled: TBooleanField;
    quBasicRoutesoptSun: TBooleanField;
    quBasicRoutesoptMon: TBooleanField;
    quBasicRoutesoptTue: TBooleanField;
    quBasicRoutesoptWed: TBooleanField;
    quBasicRoutesoptThu: TBooleanField;
    quBasicRoutesoptFri: TBooleanField;
    quBasicRoutesoptSat: TBooleanField;
    DBGridEh1: TDBGridEh;
    PopupMenu1: TPopupMenu;
    ActionList1: TActionList;
    acDel: TAction;
    acAdd: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    bbOk: TBitBtn;
    quBasicRoutesPlanTimeBegin: TDateTimeField;
    quBasicRoutesPlanTimeEnd: TDateTimeField;
    quBasicRoutesPlanDistanceKM: TBCDField;
    procedure quBasicRoutesBeforePost(DataSet: TDataSet);
    procedure quBasicRoutesBeforeDelete(DataSet: TDataSet);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumnEh; State: TGridDrawState);
    procedure quBasicRoutesNewRecord(DataSet: TDataSet);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

//procedure EditCarEx(CarNo : integer);

var
  fmBasicRoutes: TfmBasicRoutes;
  function BasicRoutes(select: boolean):TRoute;
  function  BasicRouteAdd(SupplyPlanNo:integer):TList;
  
implementation

uses uEditBasicRoute, iUtils, data0;

{$R *.DFM}

function BasicRoutes(select: boolean):TRoute;
var Route: TRoute;
begin
  fmBasicRoutes:=TfmBasicRoutes.Create(Application);
  with fmBasicRoutes do begin
   try
     Route:=TRoute.Create(0,'');
     Result:=Route;
     Result.RouteId:=0;
     bbOk.Default:=Select;
     acDel.Enabled:= data0.EnableChangeRoute;
     acAdd.Enabled:= data0.EnableChangeRoute;

     if select then
       quBasicRoutes.MacroByName('_where').AsString:= ' Enabled=1'
      else
       quBasicRoutes.MacroByName('_where').AsString:=' 0=0' ;
     quBasicRoutes.Open;
     if ShowModal=mrOk then
      begin
       Result.RouteId:= quBasicRoutesRouteID.AsInteger;
       Result.RouteName:= quBasicRoutesName.AsString;
      end;
   finally
     quBasicRoutes.Close;
     Free;
   end;
  end;
end;

function  BasicRouteAdd(SupplyPlanNo:integer):TList;
var i:integer;
begin
  fmBasicRoutes:=TfmBasicRoutes.Create(Application);
  with fmBasicRoutes do begin
   try
    Result := TList.Create;
    acDel.Enabled:= data0.EnableChangeRoute;
    acAdd.Enabled:= data0.EnableChangeRoute;

    quBasicRoutes.MacroByName('_where').AsString:= ' RouteId not in (select RouteId from SupplyPlanDetail where SupplyPlanNo=:SupplyPlanNo) ';
    quBasicRoutes.Prepare;
    quBasicRoutes.ParamByName('SupplyPlanNo').AsInteger:=SupplyPlanNo;
    quBasicRoutes.Open;
    if ShowModal=mrOk then
     begin
      for i:=0 to DBGridEh1.SelectedRows.Count-1 do
        begin
          quBasicRoutes.Bookmark:=DBGridEh1.SelectedRows[i];
          Result.Add(TRoute.Create(quBasicRoutesRouteID.AsInteger,quBasicRoutesName.AsString));
        end;

     end;
   finally
    quBasicRoutes.Close;
    fmBasicRoutes.Free;
   end;
  end;
end;

procedure TfmBasicRoutes.quBasicRoutesBeforePost(DataSet: TDataSet);
begin
 if quBasicRoutes.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(RouteId) Code from BasicRoutes');
   quWork.Open;
   quBasicRoutesRouteID.AsInteger:=quWork.FieldByName('Code').AsInteger+1;
   quWork.Close;
   UpdateBasicRoutes.Apply(ukInsert);
  end
 else
  UpdateBasicRoutes.Apply(ukModify);
end;

procedure TfmBasicRoutes.quBasicRoutesBeforeDelete(DataSet: TDataSet);
begin
 UpdateBasicRoutes.Apply(ukDelete);
end;



procedure TfmBasicRoutes.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             if not data0.EnableViewRoute then exit;
             EditBasicRoute;
            end;
  VK_INSERT:begin
             Key:=0;
            end;
  VK_DELETE:begin
             Key:=0;
            end;
 end;

end;

procedure TfmBasicRoutes.DBGridEh1DblClick(Sender: TObject);
begin
  if not data0.EnableViewRoute then exit;
  EditBasicRoute;
end;

procedure TfmBasicRoutes.DBGridEh1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumnEh;
  State: TGridDrawState);
begin
{  if quBasicRoutes.FieldByName('Enabled').AsBoolean = false then
  //RxDBGrid1.Canvas.Font.Color:=clGray;
   DBGridEh1.Canvas.Brush.Color:=clGray;
  DBGridEh1.DefaultDrawColumnCell(Rect, DataCol, Column, State);
 }
end;

procedure TfmBasicRoutes.quBasicRoutesNewRecord(DataSet: TDataSet);
begin
  quBasicRoutesEnabled.AsBoolean  := true;
  quBasicRoutesOptSun.AsBoolean := false;
  quBasicRoutesOptMon.AsBoolean := false;
  quBasicRoutesOptTue.AsBoolean := false;
  quBasicRoutesOptWed.AsBoolean := false;
  quBasicRoutesOptThu.AsBoolean := false;
  quBasicRoutesOptFri.AsBoolean := false;
  quBasicRoutesOptSat.AsBoolean := false;
  quBasicRoutesPlanTimeBegin.AsDateTime := 2;
  quBasicRoutesPlanTimeEnd.AsDateTime   := 2;
end;

procedure TfmBasicRoutes.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quBasicRoutes, DBGridEh1, ACol, 'RouteId', quBasicRoutesRouteID.AsInteger);
end;

procedure TfmBasicRoutes.acAddExecute(Sender: TObject);
begin
 quBasicRoutes.Append;
 EditBasicRoute;
end;

procedure TfmBasicRoutes.acDelExecute(Sender: TObject);
begin
 if DBGridEh1.Focused then
  if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then  begin
   try
   quBasicRoutes.Delete;
   except
     on E: Exception do
      if Pos('FK_SupplyPlanDetail_BasicRoutes',E.Message) <> 0 then
       MessageDlg('Ошибка удаления маршрута.' + #13''+'Маршрут присутствует в расписании, удаление невозможно.' , mtError, [mbOK], 0)
      else
       if Pos('FK_HodkaM_BasicRoutes',E.Message) <> 0 then
        MessageDlg('Ошибка удаления маршрута.' + #13''+'Маршрут привязан к одной или нескольким ходкам, удаление невозможно.' , mtError, [mbOK], 0)
       else
         MessageDlg('Ошибка удаления маршрута.' + #13''+E.Message , mtError, [mbOK], 0);
   end;
  end;
end;

constructor TRoute.Create(No: integer; Name: string);
begin
  RouteId := No;
  RouteName := Name;
end;

end.
