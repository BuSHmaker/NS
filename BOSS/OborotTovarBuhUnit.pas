unit OborotTovarBuhUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, DB, DBTables, Grids, DBGridEh, ToolWin, ActnList;

type
  TfrmOborotTovarBuh = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    DBGridEh1: TDBGridEh;
    dsOborotTovarBuh: TDataSource;
    spOborotTovarBuh: TStoredProc;
    DateEd: TDateTimePicker;
    spOborotTovarBuhPointNo: TSmallintField;
    spOborotTovarBuhTovarNo: TSmallintField;
    spOborotTovarBuhNameTovar: TStringField;
    spOborotTovarBuhPartyNo: TStringField;
    spOborotTovarBuhPriceIn: TBCDField;
    spOborotTovarBuhDateParty: TDateTimeField;
    spOborotTovarBuhKolOstBuh: TBCDField;
    spOborotTovarBuhSumOst: TCurrencyField;
    ActionList1: TActionList;
    AcExec: TAction;
    AcExit: TAction;
    ToolButton3: TToolButton;
    AcPrint: TAction;
    procedure spOborotTovarBuhCalcFields(DataSet: TDataSet);
    procedure AcExecExecute(Sender: TObject);
    procedure AcExitExecute(Sender: TObject);
    procedure AcPrintExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOborotTovarBuh: TfrmOborotTovarBuh;
  procedure OborotTovarBuh;
implementation

uses Data0, PrintUniversalUnit;

{$R *.dfm}

Procedure OborotTovarBuh;
Begin
try
 frmOborotTovarBuh:=TfrmOborotTovarBuh.Create(Application);
 frmOborotTovarBuh.DateEd.Date:=Now;
 frmOborotTovarBuh.ShowModal;
finally
 frmOborotTovarBuh.Free;
end;
end;

procedure TfrmOborotTovarBuh.spOborotTovarBuhCalcFields(DataSet: TDataSet);
begin
spOborotTovarBuhSumOst.AsCurrency:=spOborotTovarBuhKolOstBuh.AsCurrency*spOborotTovarBuhPriceIn.AsCurrency;
end;

procedure TfrmOborotTovarBuh.AcExecExecute(Sender: TObject);
begin
//try
//// spOborotTovarBuh.DisableControls;
 spOborotTovarBuh.Close;
 spOborotTovarBuh.ParamByName('@DateEnd').AsDate:=DateEd.Date;
 spOborotTovarBuh.Open;
//finally
//// spOborotTovarBuh.EnableConstraints;
//end;
end;

procedure TfrmOborotTovarBuh.AcExitExecute(Sender: TObject);
begin
frmOborotTovarBuh.Close;
end;

procedure TfrmOborotTovarBuh.AcPrintExecute(Sender: TObject);
begin
 PrintToFr3(DBGridEh1,'Бухгалтерские остатки товара','на  '+DateToStr(spOborotTovarBuh.paramByName('@DateEnd').AsDate));
end;

end.
