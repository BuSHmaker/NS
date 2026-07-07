unit EditTimetableOfDelivery;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, Buttons,  DBCtrls, DB, RxMemDS;

type
  TfmEditTimetableOfDelivery = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    meTime: TMaskEdit;
    Label1: TLabel;
    Label2: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    Label3: TLabel;
    DBLookupComboBox2: TDBLookupComboBox;
    mdTimetableOfDelivery2: TRxMemoryData;
    mdTimetableOfDelivery2DayofWeekNo: TIntegerField;
    mdTimetableOfDelivery2DayofWeekName: TStringField;
    mdTimetableOfDelivery2GroupDistributionNo: TSmallintField;
    mdTimetableOfDelivery2GroupDistributionName: TStringField;
    mdTimetableOfDelivery2TimeDelivery: TStringField;
    dsTimetableOfDelivery2: TDataSource;
    procedure meTimeExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
 type
  TRetTimetableOfDelivery=record
   DayOfWeekNo:integer;
   DayOfWeekName:string;
   GroupDistributionNo:integer;
   GroupDistributionName:string;
   Time : string;
end;
var
  fmEditTimetableOfDelivery: TfmEditTimetableOfDelivery;

   procedure EnterEditTimetableOfDelivery(var RetTimetableOfDelivery: TRetTimetableOfDelivery);

implementation
 uses data_tp;
 {$R *.dfm}
procedure EnterEditTimetableOfDelivery(var RetTimetableOfDelivery: TRetTimetableOfDelivery);
begin

 fmEditTimetableOfDelivery:= TfmEditTimetableOfDelivery.Create(Application);
 with fmEditTimetableOfDelivery do
  begin
    try
      DataProject.quDayOfWeek.Close;
      DataProject.quDayOfWeek.MacroByName('_Where').AsString := '0=0';
      DataProject.quDayOfWeek.Open;
      DataProject.quGroupDistribution.Close;
      DataProject.quGroupDistribution.Open;
      mdTimetableOfDelivery2.Open;
      if RetTimetableOfDelivery.DayOfWeekNo <> -1 then
        begin
          meTime.Text :=  RetTimetableOfDelivery.Time;
          mdTimetableOfDelivery2.Append;
          mdTimetableOfDelivery2DayofWeekNo.AsInteger :=RetTimetableOfDelivery.DayOfWeekNo;
          mdTimetableOfDelivery2GroupDistributionNo.AsInteger :=RetTimetableOfDelivery.GroupDistributionNo;
          DataProject.quDayOfWeek.Locate('DayofWeekNo', RetTimetableOfDelivery.DayOfWeekNo, []);
          DataProject.quGroupDistribution.Locate('GroupDistributionNo', RetTimetableOfDelivery.GroupDistributionNo, []);
        end;
      if ShowModal=mrOk then
      begin
        RetTimetableOfDelivery.DayOfWeekNo            := DataProject.quDayOfWeekDayofWeekNo.AsInteger;
        RetTimetableOfDelivery.DayOfWeekName          := DataProject.quDayOfWeekDayofWeekName.AsString;
        RetTimetableOfDelivery.GroupDistributionNo    := DataProject.quGroupDistributionGroupDistributionNo.AsInteger;
        RetTimetableOfDelivery.GroupDistributionName  := DataProject.quGroupDistributionGroupDistributionName.AsString;
        RetTimetableOfDelivery.Time                   := meTime.Text;
      end
      else
      begin
        RetTimetableOfDelivery.DayOfWeekNo            := -1;
      end;
    finally
      fmEditTimetableOfDelivery.mdTimetableOfDelivery2.Close;
      DataProject.quDayOfWeek.Close;
      DataProject.quGroupDistribution.Close;
      fmEditTimetableOfDelivery.Free;
    end;
  end;
end;
procedure TfmEditTimetableOfDelivery.meTimeExit(Sender: TObject);
var t : Tdatetime;
begin
  if not TryStrToTime(meTime.Text, T)
    then
      begin
        Application.MessageBox('Время доставки введено не правильно!','Внимание',MB_OK);
        meTime.SetFocus;
      end;
end;

end.
