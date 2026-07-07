unit KartTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxDBSet, Db, DBTables, frxClass, ComCtrls, ActnList, Grids,
  DBGrids, RXDBCtrl, ToolWin, StdCtrls, DBGridEh;

type
  TfmKartTara = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    ActionList1: TActionList;
    acExit: TAction;
    ToolButton1: TToolButton;
    spGetKartTara: TStoredProc;
    dsGetKartTara: TDataSource;
    spGetKartTaraDateDoc: TDateTimeField;
    spGetKartTaraNomDoc: TStringField;
    spGetKartTaraNamePost: TStringField;
    spGetKartTaraKolPrih: TBCDField;
    spGetKartTaraKolRas: TBCDField;
    spGetKartTaraKolOst: TBCDField;
    quWork: TQuery;
    cbSklads: TComboBox;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    Label1: TLabel;
    spGetKartTaraPrice: TBCDField;
    spGetKartTaraTipDoc: TSmallintField;
    DBGridEh1: TDBGridEh;
    ToolButton4: TToolButton;
    acPrint: TAction;
    frxDBGetKartTara: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure acExitExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cbSkladsChange(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
    pTaraNo,pOtdelNo:SmallInt;
    pDateBegin,pDateEnd:TDate;

  end;

var
  fmKartTara: TfmKartTara;
  procedure KartTaraNew(OtdelNo,TaraNo:integer;DateBegin,DateEnd:TDate);
implementation

uses data, Tara0, GetDate0;

{$R *.DFM}

type
 TSklad = class(TObject)
  SkladNo:SmallInt;
  constructor Create(fSkladNo:SmallInt);
end;

constructor TSklad.Create(fSkladNo:SmallInt);
begin
 SkladNo:=fSkladNo;
end;

procedure KartTaraNew(OtdelNo,TaraNo:integer;DateBegin,DateEnd:TDate);
var
 i:integer;
 RetTara:TRetTara;
 Period:TPeriodDate;
begin
 if TaraNo=-1 then
  begin
   RetTara:=Tara(True);
   TaraNo:=RetTara.TaraNo;
  end;
 if TaraNo<=0 then exit;

 if DateBegin=0 then
  begin
   Period:=ZapDate(4);
   DateBegin:=Period[1];
   DateEnd:=Period[2];
  end;
 if Period[1]=0 then exit;

 Screen.Cursor:=crHourGlass;
 fmKartTara:=TfmKartTara.Create(Application);
 try
 with fmKartTara do
  begin
   cbSklads.Items.Clear;
   dmDataModule.quSkladsTara.Open;
   dmDataModule.quSkladsTara.First;
   while not dmDataModule.quSkladsTara.Eof do
    begin
     pTaraNo:=TaraNo;
     pOtdelNo:=OtdelNo;
     pDateBegin:=DateBegin;
     pDateEnd:=DateEnd;

     i:=cbSklads.Items.AddObject(dmDataModule.quSkladsTaraNameOtdel.AsString,TSklad.Create(dmDataModule.quSkladsTaraOtdelNo.AsInteger));
     if (OtdelNo>0) and
        (dmDataModule.quSkladsTaraOtdelNo.AsInteger=OtdelNo) then
      cbSklads.ItemIndex:=i;
     dmDataModule.quSkladsTara.Next;
    end;

   if cbSklads.ItemIndex=-1 then
    cbSklads.ItemIndex:=0;

   cbSkladsChange(nil);
   Screen.Cursor:=crDefault;
   fmKartTara.ShowModal;
  end;
 finally
 Screen.Cursor:=crDefault;
 fmKartTara.spGetKartTara.Close;
 fmKartTara.Free;
 end;
end;

procedure TfmKartTara.acExitExecute(Sender: TObject);
begin
 fmKartTara.Close;
end;

procedure TfmKartTara.FormDestroy(Sender: TObject);
var
 i:integer;
begin
 for i:=0 to cbSklads.Items.Count-1 do
  begin
   if Assigned(cbSklads.Items.Objects[i]) then
    TSklad(cbSklads.Items.Objects[i]).Free;
  end;
end;

procedure TfmKartTara.cbSkladsChange(Sender: TObject);
begin
 pOtdelNo:=TSklad(cbSklads.Items.Objects[cbSklads.ItemIndex]).SkladNo;
 spGetKartTara.Close;
 spGetKartTara.ParamByName('@DateBegin').AsDate:=pDateBegin;
 spGetKartTara.ParamByName('@DateEnd').AsDate:=pDateEnd;
 spGetKartTara.ParamByName('@OtdelNo').AsInteger:=pOtdelNo;
 spGetKartTara.ParamByName('@TaraNo').AsInteger:=pTaraNo;
 spGetKartTara.Open;

 quWork.SQL.Clear;
 quWork.SQL.Add('select NameTara from Tara where TaraNo=:TaraNo');
 quWork.ParamByName('TaraNo').AsInteger:=pTaraNo;
 quWork.Open;
 fmKartTara.Caption:=quWork.FieldByName('NameTara').AsString+' '+
                     DateToStr(pDateBegin)+' - '+DateToStr(pDateEnd);
 quWork.Close;

end;

procedure TfmKartTara.acPrintExecute(Sender: TObject);
begin
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'KartTara1.fr3');
   frxReport1.ShowReport;
end;

procedure TfmKartTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName = 'RepTitle' then ParValue := fmKartTara.Caption;
end;

end.
