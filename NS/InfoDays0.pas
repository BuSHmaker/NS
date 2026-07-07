unit InfoDays0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, RXDBCtrl, DBTables, ActnList;

type
  TfmInfoDays = class(TForm)
    quDaysD: TQuery;
    RxDBGrid1: TRxDBGrid;
    dsDaysD: TDataSource;
    quDaysDDateTimeAction: TDateTimeField;
    quDaysDUserName: TStringField;
    quDaysDDescription: TStringField;
    quDaysDActionName: TStringField;
    ActionList1: TActionList;
    acExit: TAction;
    procedure acExitExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmInfoDays: TfmInfoDays;
  procedure InfoDays(DateDay:TDate);
implementation

{$R *.DFM}
procedure InfoDays(DateDay:TDate);
begin
 fmInfoDays:=TfmInfoDays.Create(Application);
 try
 fmInfoDays.Caption:=DateToStr(DateDay);
 fmInfoDays.quDaysD.ParamByName('DateDay').AsDate:=DateDay;
 fmInfoDays.quDaysD.Open;
 fmInfoDays.ShowModal;
 finally
 fmInfoDays.quDaysD.Close;
 fmInfoDays.Free;
 end;
end;

procedure TfmInfoDays.acExitExecute(Sender: TObject);
begin
 fmInfoDays.Close;
end;

end.
