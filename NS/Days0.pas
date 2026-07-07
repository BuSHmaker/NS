unit Days0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ImgList, ComCtrls, ToolWin, ActnList, Db, DBTables, RxQuery, Grids,
  DBGrids, RXDBCtrl, DBGridEh, Menus, StdCtrls, Buttons;

type
  TfmDays = class(TForm)
    quDaysM: TRxQuery;
    ActionList1: TActionList;
    acNewDay: TAction;
    acOpenDay: TAction;
    acCloseDay: TAction;
    ImageList1: TImageList;
    DBGridEh1: TDBGridEh;
    quDaysMDateDay: TDateTimeField;
    quDaysMClosed: TBooleanField;
    dsDaysM: TDataSource;
    acExit: TAction;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    UpdateDaysM: TUpdateSQL;
    quWork: TQuery;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    ImageList2: TImageList;
    quDaysMClosedAsInt: TIntegerField;
    acInfoDay: TAction;
    N4: TMenuItem;
    N5: TMenuItem;
    procedure acNewDayExecute(Sender: TObject);
    procedure quDaysMBeforePost(DataSet: TDataSet);
    procedure acExitExecute(Sender: TObject);
    procedure acCloseDayExecute(Sender: TObject);
    procedure acOpenDayExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure quDaysMCalcFields(DataSet: TDataSet);
    procedure acInfoDayExecute(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDays: TfmDays;
  procedure ControlDays;
implementation

uses GetDate0, data, InfoDays0;

{$R *.DFM}
procedure ControlDays;
begin
 fmDays:=TfmDays.Create(Application);
 try
 with dmDataModule do
 begin
  quGetUsers.ParamByName('UserNo').AsInteger := UserNo;
  quGetUsers.Open;
 end;
 fmDays.quDaysM.Open;
 fmDays.quDaysM.Last;
 fmDays.ShowModal;
 finally
 fmDays.quDaysM.Close;
 dmDataModule.quGetUsers.Close;
 fmDays.Free;
 end;
end;

procedure TfmDays.acNewDayExecute(Sender: TObject);
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(1);
 if Period[1]>0 then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select DateDay from DaysM where DateDay=:DateDay');
   quWork.ParamByName('DateDay').AsDate:=Period[1];
   quWork.Open;
   if quWork.IsEmpty then
    begin
     quWork.Close;
     quDaysM.Append;
     quDaysMDateDay.AsDateTime:=Period[1];
     quDaysMClosed.AsBoolean:=False;
     quDaysM.Post;

     quWork.SQL.Clear;
     quWork.SQL.Add('insert into DaysD (DateDay,ItemNo,ActionNo,UserNo,Description) '+
                    ' select :DateDay,(select ISNULL(MAX(ItemNo),0)+1 from DaysD where DateDay=:DateDay),1,:UserNo,''Начальное открытие дня''');
     quWork.ParamByName('DateDay').AsDate:=Period[1];
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
    end
   else
    begin
     quWork.Close;
     ShowMessage('Ошибка открытия дня !');
    end;
  end;
end;

procedure TfmDays.quDaysMBeforePost(DataSet: TDataSet);
begin
 if quDaysM.State=dsInsert then
  begin
   UpdateDaysM.Apply(ukInsert)
  end
 else
  begin
   UpdateDaysM.Apply(ukModify);
  end;
end;

procedure TfmDays.acExitExecute(Sender: TObject);
begin
 fmDays.Close;
end;

procedure TfmDays.acCloseDayExecute(Sender: TObject);
begin
 if Application.MessageBox('Закрыть день ?',PChar(quDaysMDateDay.AsString),MB_YESNO)=ID_YES then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('insert into DaysD (DateDay,ItemNo,ActionNo,UserNo) '+
                  ' select :DateDay,(select ISNULL(MAX(ItemNo),0)+1 from DaysD where DateDay=:DateDay),2,:UserNo');
   quWork.ParamByName('DateDay').AsDate:=quDaysMDateDay.AsDateTime;
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.ExecSQL;
   quDaysM.Edit;
   quDaysMClosed.AsBoolean:=True;
   quDaysM.Post;
  end;
end;


procedure TfmDays.acOpenDayExecute(Sender: TObject);
var
 S:string;
begin
 if Application.MessageBox('Открыть день ?',PChar(quDaysMDateDay.AsString),MB_YESNO)=ID_YES then
  begin
   if InputQuery(quDaysMDateDay.AsString,'Введите причину открытия',S) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('insert into DaysD (DateDay,ItemNo,ActionNo,UserNo,Description) '+
                    ' select :DateDay,(select ISNULL(MAX(ItemNo),0)+1 from DaysD where DateDay=:DateDay),1,:UserNo,:Description');
     quWork.ParamByName('DateDay').AsDate:=quDaysMDateDay.AsDateTime;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ParamByName('Description').AsString:=S;
     quWork.ExecSQL;
     quDaysM.Edit;
     quDaysMClosed.AsBoolean:=False;
     quDaysM.Post;
    end;
  end;
end;

procedure TfmDays.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 with dmDataModule do
 begin
  acOpenDay.Enabled:=(not quDaysM.IsEmpty) and (quDaysMClosed.AsBoolean) and (quGetUsersEnableOpenDay.AsBoolean);
  acCloseDay.Enabled:=(not quDaysM.IsEmpty) and (not quDaysMClosed.AsBoolean) and (quGetUsersEnableCloseDay.AsBoolean);
  acNewDay.Enabled:=quGetUsersEnableNewDay.AsBoolean;
 end
end;

procedure TfmDays.quDaysMCalcFields(DataSet: TDataSet);
begin
 if quDaysMClosed.AsBoolean then
  quDaysMClosedAsInt.AsInteger:=1
 else
  quDaysMClosedAsInt.AsInteger:=0;
end;

procedure TfmDays.acInfoDayExecute(Sender: TObject);
begin
 InfoDays(quDaysMDateDay.AsDateTime);
end;

procedure TfmDays.FormKeyPress(Sender: TObject; var Key: Char);
begin
 if key = #27 then Close;
end;

end.
