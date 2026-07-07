unit tariffs0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, ExtCtrls, ActnList, Grids, DBGridEh, frxClass,
   frxDBSet, frxExportXML, frxExportXLS;

type
  TfmTariffs = class(TForm)
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acNew: TAction;
    acEdit: TAction;
    acDel: TAction;
    acExit: TAction;
    acPrint: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    DBGridEh1: TDBGridEh;
    frxDBDataset1: TfrxDBDataset;
    frxXLSExport1: TfrxXLSExport;
    frxXMLExport1: TfrxXMLExport;
    frxReport1: TfrxReport;
    procedure acExitExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acEditExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure acPrintExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTariffs: TfmTariffs;
procedure Tariffs;
implementation

uses Data0, EditTariff0;

{$R *.DFM}

procedure Tariffs;
begin
 fmTariffs:= TfmTariffs.Create(Application);
 try
 with  dmDataModule do
    begin
     quCars.Open;
     quDrivers.Open;
     quTariffs.Open;
     fmTariffs.ShowModal;
    end;
 finally
 with  dmDataModule do
    begin
     quTariffs.Close;
     quDrivers.Close;
     quCars.Close;
     fmTariffs.Free;
    end; 
 end;
end;

procedure TfmTariffs.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmTariffs.acNewExecute(Sender: TObject);
begin
  dmDataModule.quTariffs.Insert;
  EditTariff;
end;

procedure TfmTariffs.acEditExecute(Sender: TObject);
begin
  dmDataModule.quTariffs.Edit;
  EditTariff;
end;

procedure TfmTariffs.acDelExecute(Sender: TObject);
begin
if Application.MessageBox('Вы уверены ? ','Удаление',MB_YESNO)=ID_YES then
   dmDataModule.quTariffs.Delete;
end;

procedure TfmTariffs.DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
  Column: TColumnEh);
var
 CarNo:integer;
begin
 with dmDataModule do
  begin
     Screen.Cursor:=crHourGlass;
     CarNo:=quTariffsCarNo.AsInteger;
     quTariffs.Close;
     with quTariffs do
     case ACol of
      0:MacroByName('_order').AsString:='Cars.CarName, Drivers.DriverName';
      1:MacroByName('_order').AsString:='Drivers.DriverName, Cars.CarName';
     end;
     quTariffs.Open;
     quTariffs.Locate('CarNo',CarNo,[]);
     Screen.Cursor:=crDefault;
  end;
end;

procedure TfmTariffs.acPrintExecute(Sender: TObject);
begin
   ChDir(ExtractFilePath(ParamStr(0)));
   frxReport1.LoadFromFile('Tariffs0.fr3');
   frxReport1.ShowReport;
end;

end.
