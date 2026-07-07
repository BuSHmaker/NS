unit EnterScheduleDemand0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, DB, DBTables;

type
  TfmEnterScheduleDemand = class(TForm)
    DateTimePicker1: TDateTimePicker;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    quWork: TQuery;
    procedure FormCreate(Sender: TObject);
  private
    EnableExit:boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEnterScheduleDemand: TfmEnterScheduleDemand;
  procedure EnterScheduleDemand;

implementation
uses ScheduleDemand0;

{$R *.dfm}
procedure EnterScheduleDemand;
var Day,Month,Year:word;
begin
 fmEnterScheduleDemand:=TfmEnterScheduleDemand.Create(Application);
 try
 with  fmEnterScheduleDemand do
  begin
  if ShowModal=mrOK then
   begin
    EnableExit:=true;
    DecodeDate(DateTimePicker1.Date,Year,Month,Day);
    quWork.Close;
    quWork.SQL.Clear;
    quWork.SQL.Add('SELECT * FROM ScheduleDemand WHERE MonthNo=:MonthNo and YearNo=:YearNo');
    quWork.ParamByName('MonthNo').AsInteger:= Month;
    quWork.ParamByName('YearNo').AsInteger:= Year;
    quWork.Open;
    if quWork.RecordCount > 0  then
     begin
      ShowMessage('–асписание на эту дату уже существует');
      EnableExit:=false;
     end
    else
     begin
      fmScheduleDemand.quScDemandMonthNo.AsInteger:=Month;
      fmScheduleDemand.quScDemandYearNo.AsInteger:=Year;
      fmScheduleDemand.quScDemand.Post;
     end;
   end;
  end;
 finally
 fmEnterScheduleDemand.Free;
 end
end;

procedure TfmEnterScheduleDemand.FormCreate(Sender: TObject);
begin
 DateTimePicker1.Date:= StrToDate(FormatDateTime('01.mm.yyyy', Date));
end;

end.
