unit OtchetKassa0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, frxDBSet, frxClass, StdCtrls, Buttons, Mask, ToolEdit;

type
  TfmOtchetKassa = class(TForm)
    frxDBPlatP: TfrxDBDataset;
    dsPlatP: TDataSource;
    quPlatR: TQuery;
    frxDBPlatR: TfrxDBDataset;
    dsPlatR: TDataSource;
    quPlatP: TStoredProc;
    quSaleCash: TStoredProc;
    quSaleCashSumma: TBCDField;
    quLastPotr: TStoredProc;
    frxDBLastPotr: TfrxDBDataset;
    frxDBSaleCash: TfrxDBDataset;
    quPlatPSumma: TBCDField;
    quPlatPName: TStringField;
    quPlatPSpravka: TStringField;
    quPlatPDatePlat: TDateTimeField;
    quPlatPNom: TIntegerField;
    quPlatPNameBuh: TStringField;
    quPlatRSumma: TBCDField;
    quPlatRName: TStringField;
    quPlatRSpravka: TStringField;
    quPlatRDatePlat: TDateTimeField;
    quPlatRNom: TIntegerField;
    deDateBegin: TDateEdit;
    deDateEnd: TDateEdit;
    cbFinCentre: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quPlatRFinCentreNo: TSmallintField;
    quPlatRFinCentreName: TStringField;
    quPlatPFinCentreNo: TSmallintField;
    quPlatPFinCentreName: TStringField;
    frxReport1: TfrxReport;
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure bbOkClick(Sender: TObject);
  private
    { Private declarations }
    RepTitle:string;
    pBuh:SmallInt;
  public
    { Public declarations }

  end;

var
  fmOtchetKassa: TfmOtchetKassa;
  procedure OtchetKassa(Buh:SmallInt);
implementation

uses IniFiles, data;

{$R *.DFM}
procedure OtchetKassa(Buh:SmallInt);
begin

 fmOtchetKassa:=TfmOtchetKassa.Create(Application);
 try
 with fmOtchetKassa do
  begin
   fmOtchetKassa.pBuh:=Buh;
   fmOtchetKassa.Height:=139;
   deDateBegin.Date:=Date();
   deDateEnd.Date:=Date();
   dmDataModule.quFinCentre.Open;
   dmDataModule.quFinCentre.First;
   if dmDataModule.FinCentreNo=0 then
    cbFinCentre.AddItem('All',TObject(0));
   while not dmDataModule.quFinCentre.Eof do
    begin
     if (dmDataModule.quFinCentreFinCentreNo.Asinteger=dmDataModule.FinCentreNo) or
        (dmDataModule.FinCentreNo=0) then
      cbFinCentre.AddItem(dmDataModule.quFinCentreFinCentreName.AsString,TObject(dmDataModule.quFinCentreFinCentreNo.Asinteger));
     dmDataModule.quFinCentre.Next;
    end;
   dmDataModule.quFinCentre.Close;
   cbFinCentre.ItemIndex:=0;
   fmOtchetKassa.ShowModal;
  end
 finally
 Screen.Cursor:=crDefault;
 fmOtchetKassa.Free;
 end;
end;

procedure TfmOtchetKassa.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure TfmOtchetKassa.bbOkClick(Sender: TObject);
var
 Ini:TIniFile;
 FinCentreNo:SmallInt;
begin
 FinCentreNo:=Integer(cbFinCentre.Items.Objects[cbFinCentre.ItemIndex]);
   case pBuh of
    1:RepTitle:='Отчет по кассе за ';
    2:RepTitle:='Отчет по банку за ';
    3:RepTitle:='Отчет по КАССЕ за ';
   end;
   if deDateBegin.Date=deDateEnd.Date then
    RepTitle:=RepTitle+DateToStr(deDateBegin.Date)
   else
    RepTitle:=RepTitle+'период с '+DateToStr(deDateBegin.Date)+' по '+DateToStr(deDateEnd.Date);

   quPlatP.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
   quPlatP.ParamByName('@DateEnd').AsDate:=deDateEnd.Date;
   quPlatP.ParamByName('@Buh').AsSmallInt:=pBuh;
   quPlatP.Open;

   quPlatR.ParamByName('DateBegin').AsDate:=deDateBegin.Date;
   quPlatR.ParamByName('DateEnd').AsDate:=deDateEnd.Date;
   quPlatR.ParamByName('Buh').AsSmallInt:=pBuh;
   quPlatR.Open;

   if FinCentreNo<>0 then
    begin
     quPlatR.Filter:='FinCentreNo='+IntToStr(FinCentreNo);
     quPlatR.Filtered:=True;
     quPlatP.Filter:='FinCentreNo='+IntToStr(FinCentreNo);
     quPlatP.Filtered:=True;
    end;

   quLastPotr.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
   quLastPotr.ParamByName('@DateEnd').AsDate:=deDateEnd.Date;
   quLastPotr.ParamByName('@Buh').AsSmallInt:=pBuh;

   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   quLastPotr.ParamByName('@LastPostNo').AsInteger:=Ini.ReadInteger('Options','LastPotr',0);
   quLastPotr.Open;
   Ini.Free;

   quSaleCash.ParamByName('@DateBegin').AsDate:=deDateBegin.Date;
   quSaleCash.ParamByName('@DateEnd').AsDate:=deDateEnd.Date+1;
   quSaleCash.Open;
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile(PathFR3+'OtchetKassa0.fr3');
   Screen.Cursor:=crDefault;
   frxReport1.ShowReport;
   fmOtchetKassa.quPlatP.Close;
   fmOtchetKassa.quPlatR.Close;
   fmOtchetKassa.quLastPotr.Close;
   fmOtchetKassa.quSaleCash.Close;
end;

end.
