unit PlanPereocenki0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, StdCtrls, Mask, ToolEdit, Db, ComCtrls, ToolWin, Grids,
  DBGrids, RXDBCtrl, DBTables, Menus, frxDBSet, frxClass;

type
  TfmPlanPereocenki = class(TForm)
    quContractAppendixTovar: TQuery;
    dsContractAppendixTovar: TDataSource;
    RxDBGrid1: TRxDBGrid;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    quContractAppendixTovarNameTovar: TStringField;
    quContractAppendixTovarPriceOut0New: TBCDField;
    quContractAppendixTovarPriceOut1New: TBCDField;
    quContractAppendixTovarPriceOut2New: TBCDField;
    quContractAppendixTovarPriceOut3New: TBCDField;
    quContractAppendixTovarPriceOut4New: TBCDField;
    quContractAppendixTovarPriceOut5New: TBCDField;
    quContractAppendixTovarPriceOut6New: TBCDField;
    quContractAppendixTovarPriceOut7New: TBCDField;
    quContractAppendixTovarPriceOut8New: TBCDField;
    quContractAppendixTovarPriceOut0Old: TBCDField;
    quContractAppendixTovarPriceOut1Old: TBCDField;
    quContractAppendixTovarPriceOut2Old: TBCDField;
    quContractAppendixTovarPriceOut3Old: TBCDField;
    quContractAppendixTovarPriceOut4Old: TBCDField;
    quContractAppendixTovarPriceOut5Old: TBCDField;
    quContractAppendixTovarPriceOut6Old: TBCDField;
    quContractAppendixTovarPriceOut7Old: TBCDField;
    quContractAppendixTovarPriceOut8Old: TBCDField;
    quContractAppendixTovarTovarNo: TSmallintField;
    deDatePereoc: TDateEdit;
    ToolButton5: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acPrint: TAction;
    acPereocenka: TAction;
    ToolButton3: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    spPereocenkaFromContract: TStoredProc;
    frxDBContractAppendixTovar: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure deDatePereocChange(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acPereocenkaExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
  private
    { Private declarations }
  public
   TitleCol0,
   TitleCol1,
   TitleCol2,
   TitleCol3,
   TitleCol4,
   TitleCol5,
   TitleCol6,
   TitleCol7,
   TitleCol8 : string;
    { Public declarations }
  end;

var
  fmPlanPereocenki: TfmPlanPereocenki;
  procedure PlanPereocenki;
implementation

uses data;

{$R *.DFM}
procedure PlanPereocenki;
begin
 fmPlanPereocenki:=TfmPlanPereocenki.Create(Application);
 try
 fmPlanPereocenki.deDatePereoc.Date:=Date();
 fmPlanPereocenki.deDatePereocChange(nil);
 fmPlanPereocenki.ShowModal;
 finally
 fmPlanPereocenki.Free;
 end;
end;

procedure TfmPlanPereocenki.deDatePereocChange(Sender: TObject);
begin
 quContractAppendixTovar.Close;
 quContractAppendixTovar.ParamByName('DatePere').AsDate:=deDatePereoc.Date;
 quContractAppendixTovar.Open;
end;

procedure TfmPlanPereocenki.acExitExecute(Sender: TObject);
begin
 fmPlanPereocenki.Close;
end;

procedure TfmPlanPereocenki.acPereocenkaExecute(Sender: TObject);
begin
 if Application.MessageBox('Произвести переоценку данных товаров ?','Внимание!!!',MB_YESNO)=IDYES then
  begin
    spPereocenkaFromContract.ParamByName('@DatePere').asDate := deDatePereoc.Date;
    spPereocenkaFromContract.ParamByName('@UserNo').asInteger := Data.UserNo;
    spPereocenkaFromContract.Prepare;
    spPereocenkaFromContract.ExecProc;
  end;
end;

procedure TfmPlanPereocenki.acPrintExecute(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 dmDataModule.quColnPrice.Open;
 if dmDataModule.quColnPrice.Locate('ColnPriceNo',0,[]) then
  TitleCol0:=dmDataModule.quColnPriceColnPriceName.AsString;

 if dmDataModule.quColnPrice.Locate('ColnPriceNo',1,[]) then
  TitleCol1:=dmDataModule.quColnPriceColnPriceName.AsString;

 if dmDataModule.quColnPrice.Locate('ColnPriceNo',2,[]) then
  TitleCol2:=dmDataModule.quColnPriceColnPriceName.AsString;

 if dmDataModule.quColnPrice.Locate('ColnPriceNo',3,[]) then
  TitleCol3:=dmDataModule.quColnPriceColnPriceName.AsString;

 if dmDataModule.quColnPrice.Locate('ColnPriceNo',4,[]) then
  TitleCol4:=dmDataModule.quColnPriceColnPriceName.AsString;

 if dmDataModule.quColnPrice.Locate('ColnPriceNo',5,[]) then
  TitleCol5:=dmDataModule.quColnPriceColnPriceName.AsString;

 if dmDataModule.quColnPrice.Locate('ColnPriceNo',6,[]) then
  TitleCol6:=dmDataModule.quColnPriceColnPriceName.AsString;

 if dmDataModule.quColnPrice.Locate('ColnPriceNo',7,[]) then
  TitleCol7:=dmDataModule.quColnPriceColnPriceName.AsString;

 if dmDataModule.quColnPrice.Locate('ColnPriceNo',8,[]) then
  TitleCol8:=dmDataModule.quColnPriceColnPriceName.AsString;
 dmDataModule.quColnPrice.Close;

 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'PlanPereocenki0.fr3');
 Screen.Cursor:=crDefault;
 frxReport1.ShowReport;

end;

procedure TfmPlanPereocenki.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='DATE' then ParValue :=  DateToStr(deDatePereoc.Date);
 if ParName='TitleCol0' then ParValue :=  TitleCol0;
 if ParName='TitleCol1' then ParValue :=  TitleCol1;
 if ParName='TitleCol2' then ParValue :=  TitleCol2;
 if ParName='TitleCol3' then ParValue :=  TitleCol3;
 if ParName='TitleCol4' then ParValue :=  TitleCol4;
 if ParName='TitleCol5' then ParValue :=  TitleCol5;
 if ParName='TitleCol6' then ParValue :=  TitleCol6;
 if ParName='TitleCol7' then ParValue :=  TitleCol7;
 if ParName='TitleCol8' then ParValue :=  TitleCol8;
end;

end.
