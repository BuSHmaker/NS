unit ScheduleDemand0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ComCtrls, StdCtrls, ExtCtrls, ToolWin, ActnList,
  Menus, DB, DBTables, RxQuery, IUtils;

type
  TfmScheduleDemand = class(TForm)
    ActionList1: TActionList;
    aAdd: TAction;
    aEdit: TAction;
    aDel: TAction;
    aExit: TAction;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    DBGridEh1: TDBGridEh;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    quScDemand: TRxQuery;
    dsScDemand: TDataSource;
    quScDemandScheduleDemandNo: TIntegerField;
    quScDemandMonthName: TStringField;
    quScDemandYearNo: TSmallintField;
    UpdateScDemand: TUpdateSQL;
    quScDemandMonthNo: TSmallintField;
    quWork: TQuery;
    procedure aAddExecute(Sender: TObject);
    procedure quScDemandBeforePost(DataSet: TDataSet);
    procedure aExitExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure quScDemandBeforeDelete(DataSet: TDataSet);
    procedure aEditExecute(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmScheduleDemand: TfmScheduleDemand;
  procedure ScheduleDemand;

implementation
uses data0, EnterScheduleDemand0,ScheduleDemandDetail0;

{$R *.dfm}
procedure ScheduleDemand;
begin
 fmScheduleDemand:=TfmScheduleDemand.Create(Application);
 try
 fmScheduleDemand.quScDemand.Open;
 fmScheduleDemand.ShowModal;
 finally
 fmScheduleDemand.quScDemand.Close;
 fmScheduleDemand.Free;
 end
end;

procedure TfmScheduleDemand.aAddExecute(Sender: TObject);
begin
 quScDemand.Append;
 EnterScheduleDemand;
 SetSortingInDBGridEh(quScDemand, DBGridEh1, -1, 'ScheduleDemandNo', quScDemandScheduleDemandNo.AsInteger);
 quScDemand.Last;
end;

procedure TfmScheduleDemand.quScDemandBeforePost(DataSet: TDataSet);
begin
 if quScDemand.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(ScheduleDemandNo) ScheduleDemandNo from ScheduleDemand ');
   quWork.Open;
   quScDemandScheduleDemandNo.AsInteger:=quWork.FieldByName('ScheduleDemandNo').AsInteger+1;
   quWork.Close;
   UpdateScDemand.Apply(ukInsert);
  end
 else
  begin
   UpdateScDemand.Apply(ukModify);
  end;

end;

procedure TfmScheduleDemand.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmScheduleDemand.aDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Удалить расписание?','Внимание',mb_YesNo+mb_IconExclamation ) = idYes then
  quScDemand.Delete;  
end;

procedure TfmScheduleDemand.quScDemandBeforeDelete(DataSet: TDataSet);
begin
 UpdateScDemand.Apply(ukDelete);
end;

procedure TfmScheduleDemand.aEditExecute(Sender: TObject);
begin
 ScheduleDemandDetail;
end;

procedure TfmScheduleDemand.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key  = VK_RETURN)  then   ScheduleDemandDetail;
end;

procedure TfmScheduleDemand.DBGridEh1DblClick(Sender: TObject);
begin
  ScheduleDemandDetail;
end;

end.
