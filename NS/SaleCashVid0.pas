unit SaleCashVid0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxClass, frxDBSet, Db, DBTables;

type
  TfmSaleCashVid = class(TForm)
    quSaleCash: TQuery;
    dsSaleCash: TDataSource;
    frxDBSaleCash: TfrxDBDataset;
    quSaleCashVidName: TStringField;
    quSaleCashSumma: TBCDField;
    frxReport1: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
    RepTitle:string;
  public
    { Public declarations }
  end;

var
  fmSaleCashVid: TfmSaleCashVid;
  procedure SaleCashVid;
implementation

uses GetDate0, data;

{$R *.DFM}
procedure SaleCashVid;
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(4);
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmSaleCashVid:=TfmSaleCashVid.Create(Application);
 try
 with fmSaleCashVid do
  begin
   RepTitle:='ќплачено ч/к кассу за период с '+DateToStr(Period[1])+' по '+DateToStr(Period[2]);
   quSaleCash.ParamByName('DateBegin').AsDateTime:=Period[1];
   quSaleCash.ParamByName('DateEnd').AsDateTime:=Period[2]+1;
   quSaleCash.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'SaleCashVid0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmSaleCashVid.quSaleCash.Close;
 fmSaleCashVid.Free;
 end;

end;

procedure TfmSaleCashVid.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

end.
