unit EditPlanTimeDemand;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, Db, Grids, DBGridEh, DBTables, Mask,
  DBCtrlsEh, DateUtil, Spin, IniFiles;

Const _TIMEUNLOAD=60;
type
  TfmEditDateTimeDemends = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    dbDateBegin: TDBDateTimeEditEh;
    dbTimeBegin: TDBDateTimeEditEh;
    dbTimeEnd: TDBDateTimeEditEh;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dsTimeDemand: TDataSource;
    quTimeDemand: TQuery;
    Panel3: TPanel;
    DBGridEh1: TDBGridEh;
    quTimeDemandNom: TIntegerField;
    quTimeDemandDateTimeBegin: TDateTimeField;
    quTimeDemandDateTimeEnd: TDateTimeField;
    quTimeDemandName: TStringField;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    Label4: TLabel;
    seUnLoad: TSpinEdit;
    Label5: TLabel;
    BitBtn2: TBitBtn;
    procedure BitBtn3Click(Sender: TObject);
    procedure dbTimeBeginExit(Sender: TObject);
    procedure dbTimeEndExit(Sender: TObject);
    procedure dbDateBeginExit(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    procedure RefreshTime;
    procedure SetUnLoadtime; 
    { Public declarations }
  end;

var
  fmEditDateTimeDemends: TfmEditDateTimeDemends;
procedure EditDateTimeDemends;
implementation

uses Demand0;

{$R *.DFM}
procedure EditDateTimeDemends;
begin
  fmEditDateTimeDemends:= TfmEditDateTimeDemends.Create(Application);
  try
      with fmEditDateTimeDemends do
        begin
         quTimeDemand.ParamByName('SelectDate').AsDate := fmDemand.quDemandMDateTimeBegin.AsDateTime;
         quTimeDemand.ParamByName('NextSelectDate').AsDate := fmDemand.quDemandMDateTimeBegin.AsDateTime+1;
         quTimeDemand.Open;
         SetUnLoadTime;
         ShowModal;
       end;
   finally
      fmEditDateTimeDemends.quTimeDemand.Close;
      fmEditDateTimeDemends.Free;
   end;
end;
procedure TfmEditDateTimeDemends.BitBtn3Click(Sender: TObject);
begin
if fmDemand.quDemandM.State in [dsInsert,dsEdit] then
 if quTimeDemand.RecordCount > 0 then
  begin
   fmDemand.quDemandMDateTimeBegin.AsDateTime :=  IncMinute(quTimeDemandDateTimeEnd.AsDateTime,0);
   fmDemand.quDemandMDateTimeEnd.AsDateTime :=  IncMinute(quTimeDemandDateTimeEnd.AsDateTime,seUnLoad.Value);
   RefreshTime;
  end; 
end;

procedure TfmEditDateTimeDemends.dbTimeBeginExit(Sender: TObject);
begin
RefreshTime;
end;

procedure TfmEditDateTimeDemends.RefreshTime;
begin
if (not fmDemand.quDemandMDateTimeBegin.IsNull ) and
   (not fmDemand.quDemandMDateTimeEnd.IsNull) then
   begin
     fmDemand.quDemandM.post;
     fmDemand.quDemandM.Edit;
     quTimeDemand.ParamByName('SelectDate').AsDate := fmDemand.quDemandMDateTimeBegin.AsDateTime;
     quTimeDemand.ParamByName('NextSelectDate').AsDate := fmDemand.quDemandMDateTimeBegin.AsDateTime+1;
     quTimeDemand.Close;
     quTimeDemand.Open;
   end;
end;

procedure TfmEditDateTimeDemends.dbTimeEndExit(Sender: TObject);
begin
 RefreshTime;
end;

procedure TfmEditDateTimeDemends.dbDateBeginExit(Sender: TObject);
begin
 if fmDemand.quDemandM.State in [dsInsert,dsEdit] then
  if fmDemand.quDemandMDateTimeEnd.isNull then
    fmDemand.quDemandMDateTimeEnd.AsDateTime :=fmDemand.quDemandMDateTimeBegin.AsDateTime;
RefreshTime;
end;

procedure TfmEditDateTimeDemends.SetUnLoadtime;
var
 Hour1, Min1, Sec1, MSec1: Word;
 Hour2, Min2, Sec2, MSec2: Word;
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 seUnLoad.Value:=Ini.ReadInteger('Options','TimeUnLoad',_TIMEUNLOAD);
 Ini.Free;
 if (not fmDemand.quDemandMDateTimeBegin.IsNull ) and
    (not fmDemand.quDemandMDateTimeEnd.IsNull) then
    begin
     DecodeTime(fmDemand.quDemandMDateTimeBegin.AsDateTime, Hour1, Min1, Sec1, MSec1);
     DecodeTime(fmDemand.quDemandMDateTimeEnd.AsDateTime, Hour2, Min2, Sec2, MSec2);
     seUnLoad.Value := (Hour2-Hour1) * 60 + Min2-Min1;
    end;
end;

procedure TfmEditDateTimeDemends.DBGridEh1DblClick(Sender: TObject);
begin
 if quTimeDemand.RecordCount > 0 then
  begin
   if fmDemand.quDemandM.State in [dsInsert,dsEdit] then
      begin
       fmDemand.quDemandMDateTimeBegin.AsDateTime :=  IncMinute(quTimeDemandDateTimeEnd.AsDateTime,0);
       fmDemand.quDemandMDateTimeEnd.AsDateTime :=  IncMinute(quTimeDemandDateTimeEnd.AsDateTime,seUnLoad.Value);
      end;
   RefreshTime;
  end;
end;

end.
