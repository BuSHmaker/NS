unit UnitsAssemble0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Grids, DBGridEh, ComCtrls, DB, DBTables, StdCtrls,
  ActnList, ToolWin, Menus;

type
  TfmUnitA = class(TForm)
    Panel1: TPanel;
    quUnitM: TStoredProc;
    HeaderControl2: THeaderControl;
    StatusBar1: TStatusBar;
    HeaderControl1: THeaderControl;
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    acExit: TAction;
    acRefresh: TAction;
    Panel2: TPanel;
    RadioGroup1: TRadioGroup;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    DateTimePicker1: TDateTimePicker;
    Label2: TLabel;
    DateTimePicker2: TDateTimePicker;
    Panel3: TPanel;
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    dsUnitM: TDataSource;
    quUnitMUnitNo: TIntegerField;
    quUnitMDateUnit: TDateTimeField;
    quUnitMSpravka: TStringField;
    quUnitMLocked: TBooleanField;
    quUnitMSumma: TBCDField;
    quUnitMUserInsertNo: TSmallintField;
    quUnitMUserLockedNo: TSmallintField;
    quUnitMUserUpdateNo: TSmallintField;
    quUnitMUserUnLockedNo: TSmallintField;
    quUnitMDateTimeInsert: TDateTimeField;
    quUnitMDateTimeLocked: TDateTimeField;
    quUnitMDateTimeUpdate: TDateTimeField;
    quUnitMDateTimeUnLocked: TDateTimeField;
    quUnitMIsReadyToAssemble: TBooleanField;
    quUnitMIsReady: TBooleanField;
    quUnitMHodkaNo: TIntegerField;
    quUnitMDateHodka: TDateTimeField;
    quUnitMCarName: TStringField;
    quUnitMKolPoint: TIntegerField;
    quUnitMKolKeg: TBCDField;
    quUnitMWeightUnit: TBCDField;
    quUnitMPalletPlan: TSmallintField;
    quUnitMPalletFact: TSmallintField;
    quWork: TQuery;
    acInsert: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    UpdateUnitM: TUpdateSQL;
    acEdit: TAction;
    N2: TMenuItem;
    acDelete: TAction;
    procedure acExitExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure quUnitMNewRecord(DataSet: TDataSet);
    procedure quUnitMBeforePost(DataSet: TDataSet);
    procedure quUnitMBeforeDelete(DataSet: TDataSet);
    procedure quUnitMAfterPost(DataSet: TDataSet);
    procedure acInsertExecute(Sender: TObject);
    procedure acEditExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmUnitA: TfmUnitA;
  procedure UnitA();
  function CheckNaklRInUnit(UnitNo:integer):Boolean;

implementation
uses Data0,EditUnit0;

{$R *.dfm}
procedure UnitA();
//var
// Year,Month,Day:word;
begin
 fmUnitA:=TfmUnitA.Create(Application);
 try
 with fmUnitA do
  begin
   DateTimePicker1.Date:= Date-1;
   DateTimePicker2.Date:= Date+1;
   RadioGroup1.ItemIndex:=2;

   quUnitM.ParamByName('@where').AsString := ' HodkaM.HodkaNo is null ';
   quUnitM.ParamByName('@order').AsString := ' UnitM.UnitNo ';
   quUnitM.ParamByName('@DateBegin').AsDate := DateTimePicker1.Date;
   quUnitM.ParamByName('@DateEnd').AsDate := DateTimePicker2.Date;

   quUnitM.Open;

//   EnableEditHodka;

  end;
 fmUnitA.ShowModal;
 finally
 fmUnitA.quUnitM.Close;
 fmUnitA.Free;
 end;

end;

procedure TfmUnitA.acExitExecute(Sender: TObject);
begin
  fmUnitA.close;
end;

procedure TfmUnitA.acRefreshExecute(Sender: TObject);
var
 tmpstr:string;
begin
 case RadioGroup1.ItemIndex   of
  0: tmpstr:= ' 0=0';
  1: tmpstr:= ' HodkaM.HodkaNo is not null ';
  2: tmpstr:= ' HodkaM.HodkaNo is null ';
 end;
 quUnitM.Close;
 quUnitM.ParamByName('@where').AsString := tmpstr;
 quUnitM.ParamByName('@order').AsString := ' UnitM.UnitNo ';
 quUnitM.ParamByName('@DateBegin').AsDate := DateTimePicker1.Date;
 quUnitM.ParamByName('@DateEnd').AsDate := DateTimePicker2.Date;

 quUnitM.Open;
end;

procedure TfmUnitA.DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
  Column: TColumnEh);
begin
 quUnitM.Close;
 case ACol of
  0:quUnitM.ParamByName('@Order').AsString:='UnitM.UnitNo';
  1:quUnitM.ParamByName('@Order').AsString:='UnitM.DateUnit,UnitM.UnitNo ';
  2:quUnitM.ParamByName('@Order').AsString:='UnitM.Spravka,UnitM.UnitNo';
  3:quUnitM.ParamByName('@Order').AsString:='UnitM.IsReady,UnitM.UnitNo';
  4:quUnitM.ParamByName('@Order').AsString:='UnitM.IsReadyToAssemble,UnitM.UnitNo';
  5:quUnitM.ParamByName('@Order').AsString:='UnitM.Locked,UnitM.UnitNo';
  6:quUnitM.ParamByName('@Order').AsString:='WeightUnit,UnitM.UnitNo';
  7:quUnitM.ParamByName('@Order').AsString:='KolPoint,UnitM.UnitNo';
  8:quUnitM.ParamByName('@Order').AsString:='KolKeg,UnitM.UnitNo';
  9:quUnitM.ParamByName('@Order').AsString:='UnitM.PalletPlan,UnitM.UnitNo';
  10:quUnitM.ParamByName('@Order').AsString:='UnitM.PalletFact,UnitM.UnitNo';
  11:quUnitM.ParamByName('@Order').AsString:='HodkaM.HodkaNo,UnitM.UnitNo';
  12:quUnitM.ParamByName('@Order').AsString:='HodkaM.DateHodka,UnitM.UnitNo';
  13:quUnitM.ParamByName('@Order').AsString:='Cars.CarName,UnitM.UnitNo';
 end;
 quUnitM.Open;

end;

procedure TfmUnitA.quUnitMNewRecord(DataSet: TDataSet);
begin
 quUnitMDateUnit.AsDateTime:=Date();
 quUnitMLocked.AsBoolean:=false;
 quUnitMIsReadyToAssemble.AsBoolean:=false;
 quUnitMIsReady.AsBoolean:=false;
end;

procedure TfmUnitA.quUnitMBeforePost(DataSet: TDataSet);
begin
 try
 if quUnitM.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(UnitNo) UnitNo from UnitM ');
   quWork.Open;
   quUnitMUnitNo.AsInteger:=quWork.FieldByName('UnitNo').AsInteger+1;
   quWork.Close;
   quUnitMUserInsertNo.AsInteger := Data0.UserNo;
   UpdateUnitM.Apply(ukInsert);
  end
 else
   begin
   	 quUnitMUserUpdateNo.AsInteger      := Data0.UserNo;
 	   quUnitMDateTimeUpdate.AsDateTime   := Data0.GetDateTime;
     UpdateUnitM.Apply(ukModify);
   end;
 except
   MessageDlg('Не заданы необходимые значения' + #13'Повторите ввод', mtError, [mbOK], 0);
 end;

end;

procedure TfmUnitA.quUnitMBeforeDelete(DataSet: TDataSet);
begin
 UpdateUnitM.Apply(ukDelete);
end;

procedure TfmUnitA.quUnitMAfterPost(DataSet: TDataSet);
begin
  {if not (fmUnitA.quUnitM.State in [dsInsert,dsEdit]) then
  quUnitM.Edit;
  quUnitMSumma.AsCurrency:=GetSummaUnit(fmUnitA.quUnitMUnitNo.AsInteger);}
end;


procedure TfmUnitA.acInsertExecute(Sender: TObject);
var UnitNo : integer;
begin
  UnitNo:=quUnitMUnitNo.AsInteger;
  quUnitM.Append;
  EditUnit;
  quUnitM.Locate('UnitNo',UnitNo,[]);

end;

procedure TfmUnitA.acEditExecute(Sender: TObject);
var UnitNo : integer;
begin
 UnitNo:=quUnitMUnitNo.AsInteger;
 if UnitNo <= 0 then Exit;
  EditUnit;
//  DBSumList1.RecalcAll;
 quUnitM.Locate('UnitNo',UnitNo,[]);

end;

procedure TfmUnitA.acDeleteExecute(Sender: TObject);
begin
if not (quUnitMLocked.AsBoolean or quUnitMIsReady.AsBoolean or CheckNaklRInUnit(quUnitMUnitNo.asInteger) )then
   begin
    if Application.MessageBox('Удалить сборку? ','Внимание!',MB_YESNO)=ID_YES then
     begin
      quUnitM.Delete;
//      DBSumList1.RecalcAll;
     end;
   end
   else Application.MessageBox('Сборка заблокирована или уже собрана на складе или содержит расходные накладные, удалить ее нельзя! ','Внимание!',MB_OK);

end;

function CheckNaklRInUnit(UnitNo:integer):Boolean;
begin
 Result:=false;
 try
 fmUnitA.quWork.SQL.Clear;
 fmUnitA.quWork.SQL.Add('select DetailNo from UnitD where UnitNo=:UnitNo');
 fmUnitA.quWork.ParamByName('UnitNo').AsInteger:=UnitNo;
 fmUnitA.quWork.Open;
 if fmUnitA.quWork.RecordCount <> 0 then Result:=true;
 finally
 fmUnitA.quWork.Close;
 end;
end;

procedure TfmUnitA.FormShow(Sender: TObject);
begin
   DBGridEh1.Columns[6].Width:=64;
   DBGridEh1.Columns[8].Width:=64;
end;

end.
