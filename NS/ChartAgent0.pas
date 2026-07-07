unit ChartAgent0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, TeeProcs, TeEngine, Chart, DBChart, Series, DBTables, Db,
  ActnList, Menus, StdCtrls;

type
  TfmChartAgent = class(TForm)
    DBChart1: TDBChart;
    spChartAgent: TStoredProc;
    spChartAgentDate_: TDateTimeField;
    spChartAgentSummaNaklR: TBCDField;
    spChartAgentSummaPlatP: TBCDField;
    spChartAgentKolPostNo: TBCDField;
    spChartAgentPlanPerDay: TBCDField;
    quWork: TQuery;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Series3: TPointSeries;
    Series4: TLineSeries;
    ActionList1: TActionList;
    acPrint: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    procedure acPrintExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmChartAgent: TfmChartAgent;
  procedure ChartAgentNew;

implementation

uses Sotrud, GetDate0, GetMonth0;

{$R *.DFM}
procedure ChartAgentNew;
var
 RetSotrud:TRetSotrud;
 Period:TPeriodDate;
 PercentCalc:Currency;
begin
 Period:=GetMonth();
 if Period[1]=0 then exit;

 RetSotrud:=EditSotrud(True);
 if RetSotrud.SotrudNo=-1 then exit;

 fmChartAgent:=TfmChartAgent.Create(Application);
 try
 with fmChartAgent do
  begin
   fmChartAgent.Caption:=RetSotrud.SotrudName+' '+DateToStr(Period[1])+' - '+DateToStr(Period[2]);
   DBChart1.Title.Text.Clear;
   DBChart1.Title.Text.Add(fmChartAgent.Caption);
   spChartAgent.ParamByName('@SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   spChartAgent.ParamByName('@DateBegin').AsDate:=Period[1];
   spChartAgent.ParamByName('@DateEnd').AsDate:=Period[2];
   spChartAgent.Open;

   quWork.SQL.Clear;
   quWork.SQL.Add('select SUM(Summa) Summa '+
                  'from PlanSotrud '+
                  'where SotrudNo=:SotrudNo and '+
                  '      DatePlan>=:DateBegin and '+
                  '      DatePlan<=:DateEnd ');
   quWork.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quWork.ParamByName('DateBegin').AsDate:=Period[1];
   quWork.ParamByName('DateEnd').AsDate:=Period[2];
   quWork.Open;
   Label1.Caption:=format('План %.2n',[quWork.FieldByName('Summa').AsFloat]);
   PercentCalc:=(Date()-Period[1]+1)/(Period[2]-Period[1]+1);
   if PercentCalc>1 then PercentCalc:=1;
   Label4.Caption:=format('НАДО %.2n',[quWork.FieldByName('Summa').AsFloat*PercentCalc]);
   quWork.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('select SUM(Summa) Summa '+
                  'from NaklR '+
                  'where SotrudNo=:SotrudNo and '+
                  '      DateNakl>=:DateBegin and '+
                  '      DateNakl<=:DateEnd ');
   quWork.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quWork.ParamByName('DateBegin').AsDate:=Period[1];
   quWork.ParamByName('DateEnd').AsDate:=Period[2];
   quWork.Open;
   Label2.Caption:=format('Отгрузка %.2n',[quWork.FieldByName('Summa').AsFloat]);
   quWork.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('select SUM(PlatToNakl.Summa) Summa '+
                  'FROM PlatP_,PlatToNakl,NaklR '+
                  'WHERE PlatP_.DatePlat>=:DateBegin and '+
                  '      PlatP_.DatePlat<=:DateEnd   and '+
                  '      PlatToNakl.Tip=1            and '+
                  '      PlatP_.PlatNo=PlatToNakl.PlatNo and '+
                  '      PlatToNakl.NaklNo=NaklR.NaklNo and  '+
                  '      NaklR.SotrudNo=:SotrudNo            ');
   quWork.ParamByName('SotrudNo').AsInteger:=RetSotrud.SotrudNo;
   quWork.ParamByName('DateBegin').AsDate:=Period[1];
   quWork.ParamByName('DateEnd').AsDate:=Period[2];
   quWork.Open;
   Label3.Caption:=format('Приход денег %.2n',[quWork.FieldByName('Summa').AsFloat]);
   quWork.Close;




   //qrChartAgent.Preview;
   fmChartAgent.ShowModal;
  end;
 finally
 fmChartAgent.spChartAgent.Close;
 fmChartAgent.Free;
 end;
end;

procedure TfmChartAgent.acPrintExecute(Sender: TObject);
begin
 DBChart1.PrintMargins.Left:=10;
 DBChart1.PrintMargins.Right:=10;
 DBChart1.PrintMargins.Top:=10;
 DBChart1.PrintMargins.Bottom:=10;
 DBChart1.PrintLandscape;
end;

end.
