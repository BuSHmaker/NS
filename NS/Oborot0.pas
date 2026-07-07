unit Oborot0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, ExtCtrls, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons;

type
  TfmOborot = class(TForm)
    quWork: TQuery;
    RxDBGrid1: TRxDBGrid;
    quTMP: TRxQuery;
    dsTMP: TDataSource;
    Panel1: TPanel;
    quTMPPostNo: TSmallintField;
    quTMPSaldoIn: TFloatField;
    quTMPSummaPrih: TFloatField;
    quTMPSummaRas: TFloatField;
    quTMPSummaRasPlat: TFloatField;
    quTMPSummaPrihPlat: TFloatField;
    quTMPSaldoOut: TFloatField;
    quTMPName: TStringField;
    bbOk: TBitBtn;
    UpdateSQL1: TUpdateSQL;
    procedure bbOkClick(Sender: TObject);
  private
    { Private declarations }
   DateBegin,DateEnd:TDate;
   NameTmpTable:string;
  public
    { Public declarations }
  end;

var
  fmOborot: TfmOborot;
  procedure Oborot;
implementation

uses GetMonth0, GetDate0, Utils;

{$R *.DFM}
procedure Oborot;
var
 Period:TPeriodDate;
begin
 Period:=GetMonth;
 //Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmOborot:=TfmOborot.Create(Application);
 try
 with fmOborot do
  begin
   DateBegin:=Period[1];
   DateEnd:=Period[2];
   NameTmpTable:=Session.PrivateDir;
  NameTmpTable:='d:\';
   if NameTmpTable[length(NameTmpTable)]<>'\' then NameTmpTable:=NameTmpTable+'\';
   NameTmpTable:=NameTmpTable+'SaldoTmp';
   quTMP.MacroByName('NameTmpTable').AsString:=''''+NameTmpTable+'''';
   quWork.SQL.Clear;
   quWork.SQL.Add('CREATE TABLE '''+NameTmpTable+''' '+
                  '(PostNo        SMALLINT         ,'+
                  ' SaldoIn       FLOAT default 0  ,'+
                  ' SummaPrih     FLOAT default 0  ,'+
                  ' SummaRas      FLOAT default 0  ,'+
                  ' SummaPrihPlat FLOAT default 0  ,'+
                  ' SummaRasPlat  FLOAT default 0  )');
   quWork.ExecSQL;
   //Вх сальдо
   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO '''+NameTmpTable+''' (PostNo,SaldoIn) '+
                  ' select PostNo,Summa '+
                  ' from Saldo          '+
                  ' where (DateBegin=:DateBegin) ');
   quWork.ParamByName('DateBegin').AsDate:=DateBegin;
   quWork.ExecSQL;
   //Приходы
   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO '''+NameTmpTable+''' (PostNo,SummaPrih) '+
                  ' select PostNo,SUM(Summa-SummaBreak) Summa '+
                  ' from NaklP          '+
                  ' where (DateNakl>=:DateBegin) and '+
                  '       (DateNakl<=:DateEnd)       '+
                  ' group by PostNo                  ');
   quWork.ParamByName('DateBegin').AsDate:=DateBegin;
   quWork.ParamByName('DateEnd').AsDate:=DateEnd;
   quWork.ExecSQL;
   //Расходы
   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO '''+NameTmpTable+''' (PostNo,SummaRas) '+
                  ' select PostNo,SUM(Summa-SummaBreak) Summa '+
                  ' from NaklR          '+
                  ' where (DateNakl>=:DateBegin) and '+
                  '       (DateNakl<=:DateEnd)       '+
                  ' group by PostNo                  ');
   quWork.ParamByName('DateBegin').AsDate:=DateBegin;
   quWork.ParamByName('DateEnd').AsDate:=DateEnd;
   quWork.ExecSQL;

   //Приходы денег
   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO '''+NameTmpTable+''' (PostNo,SummaPrihPlat) '+
                  ' select PostNo,SUM(Summa)  '+
                  ' from PlatP                '+
                  ' where (DatePlat>=:DateBegin) and '+
                  '       (DatePlat<=:DateEnd)       '+
                  ' group by PostNo                  ');
   quWork.ParamByName('DateBegin').AsDate:=DateBegin;
   quWork.ParamByName('DateEnd').AsDate:=DateEnd;
   quWork.ExecSQL;

   //Расходы денег
   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO '''+NameTmpTable+''' (PostNo,SummaRasPlat) '+
                  ' select PostNo,SUM(Summa)  '+
                  ' from PlatR              '+
                  ' where (DatePlat>=:DateBegin) and '+
                  '       (DatePlat<=:DateEnd)       '+
                  ' group by PostNo                  ');
   quWork.ParamByName('DateBegin').AsDate:=DateBegin;
   quWork.ParamByName('DateEnd').AsDate:=DateEnd;
   quWork.ExecSQL;


   quWork.SQL.Clear;
   quWork.SQL.Add('update '''+NameTmpTable+''' set SaldoIn=0 where SaldoIn is null ');
   quWork.ExecSQL;

   quWork.SQL.Clear;
   quWork.SQL.Add('update '''+NameTmpTable+''' set SummaPrih=0 where SummaPrih  is null ');
   quWork.ExecSQL;

   quWork.SQL.Clear;
   quWork.SQL.Add('update '''+NameTmpTable+''' set SummaPrihPlat=0 where SummaPrihPlat  is null ');
   quWork.ExecSQL;

   quWork.SQL.Clear;
   quWork.SQL.Add('update '''+NameTmpTable+''' set SummaRas=0 where SummaRas  is null ');
   quWork.ExecSQL;

   quWork.SQL.Clear;
   quWork.SQL.Add('update '''+NameTmpTable+''' set SummaRasPlat=0 where SummaRasPlat  is null ');
   quWork.ExecSQL;

   quWork.SQL.Clear;
   quWork.SQL.Add('delete from '''+NameTmpTable+''' where PostNo  is null ');
   quWork.ExecSQL;


   quTmp.Open;

  end;
 Screen.Cursor:=crDefault;
 fmOborot.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmOborot.quTMP.Close;
 fmOborot.quWork.SQL.Clear;
 fmOborot.quWork.SQL.Add('drop table '''+fmOborot.NameTmpTable+''' ');
 try
 fmOborot.quWork.ExecSQL;
 except
 end;
 fmOborot.Free;
 end;
end;

procedure TfmOborot.bbOkClick(Sender: TObject);
var
 Year,Month,Day:word;
begin
 Decodedate(DateEnd+1,Year,Month,Day);
 Screen.Cursor:=crHourGlass;
 quWork.SQL.Clear;
 quWork.SQL.Add('delete from Saldo where DateBegin=:DateBegin');
 quWork.ParamByName('DateBegin').AsDate:=DateEnd+1;
 quWork.ExecSQL;
 quTmp.DisableControls;
 quTmp.First;
 quWork.SQL.Clear;
 quWork.SQL.Add('insert into Saldo                '+
                '     (DateBegin,PostNo,Summa,SummaCalc)    '+
                ' values                          '+
                '     (:DateBegin,:PostNo,:Summa,:SummaCalc) ');
 while not quTmp.Eof do
  begin
   quWork.ParamByName('DateBegin').AsDate:=DateEnd+1;
   quWork.ParamByName('PostNo').AsSmallInt:=quTMPPostNo.AsInteger;
   quWork.ParamByName('Summa').AsFloat:=quTMPSaldoOut.AsFloat;
   quWork.ParamByName('SummaCalc').AsFloat:=quTMPSaldoOut.OldValue;
   quWork.ExecSQL;
   quTmp.Next;
  end;
 Screen.Cursor:=crDefault;
end;

end.
