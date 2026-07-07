unit HistoryHodki0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, Buttons, DB, DBTables;

type
  TfmHistoryHodki = class(TForm)
    BitBtn1: TBitBtn;
    DBText1: TDBText;
    Label1: TLabel;
    DBText2: TDBText;
    Label2: TLabel;
    DBText3: TDBText;
    DBText4: TDBText;
    Label3: TLabel;
    DBText5: TDBText;
    DBText6: TDBText;
    Label4: TLabel;
    DBText7: TDBText;
    DBText8: TDBText;
    dsHistoryHodki: TDataSource;
    quHistoryHodki: TQuery;
    quHistoryHodkiHodkaNo: TIntegerField;
    quHistoryHodkiDateHodka: TDateTimeField;
    quHistoryHodkiNom: TIntegerField;
    quHistoryHodkiCarNo: TSmallintField;
    quHistoryHodkiDateBegin: TDateTimeField;
    quHistoryHodkiDateEnd: TDateTimeField;
    quHistoryHodkiExpeditorNo: TSmallintField;
    quHistoryHodkiSpravka: TStringField;
    quHistoryHodkiLocked: TBooleanField;
    quHistoryHodkiLoadBegin: TDateTimeField;
    quHistoryHodkiLoadEnd: TDateTimeField;
    quHistoryHodkiCNT_Left: TIntegerField;
    quHistoryHodkiCNT_Top: TIntegerField;
    quHistoryHodkiDriverNo: TSmallintField;
    quHistoryHodkiSalaryDriver: TBCDField;
    quHistoryHodkiCostHodka: TBCDField;
    quHistoryHodkiTipNo: TSmallintField;
    quHistoryHodkiDistanceKM: TBCDField;
    quHistoryHodkiSumma: TBCDField;
    quHistoryHodkiTipHodkaNo: TSmallintField;
    quHistoryHodkiSalaryExpeditor: TBCDField;
    quHistoryHodkiCostExpedition: TBCDField;
    quHistoryHodkiWorkHours: TSmallintField;
    quHistoryHodkiUserInsertNo: TSmallintField;
    quHistoryHodkiUserLockedNo: TSmallintField;
    quHistoryHodkiUserUpdateNo: TSmallintField;
    quHistoryHodkiUserUnLockedNo: TSmallintField;
    quHistoryHodkiDateTimeInsert: TDateTimeField;
    quHistoryHodkiDateTimeLocked: TDateTimeField;
    quHistoryHodkiDateTimeUpdate: TDateTimeField;
    quHistoryHodkiDateTimeUnLocked: TDateTimeField;
    quHistoryHodkiUserInsertName: TStringField;
    quHistoryHodkiUserUpdateName: TStringField;
    quHistoryHodkiUserUnLockName: TStringField;
    quHistoryHodkiUserLockName: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmHistoryHodki : TfmHistoryHodki;
procedure HistoryHodki(HodkaNo : integer);
implementation

{$R *.dfm}
procedure HistoryHodki(HodkaNo : integer);
begin
 fmHistoryHodki := TfmHistoryHodki.Create(Application);
 try
   fmHistoryHodki.quHistoryHodki.ParamByName('HodkaNo').AsInteger :=HodkaNo;
   fmHistoryHodki.quHistoryHodki.Open;
   fmHistoryHodki.ShowModal;
 finally
   fmHistoryHodki.quHistoryHodki.Close;
   fmHistoryHodki.Free;
 end;

end;
end.
