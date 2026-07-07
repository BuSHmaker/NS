unit CorrParty0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ComCtrls, ToolWin, ActnList, StdCtrls, Mask,
  ToolEdit,Tovar0, DB, DBTables, RxQuery, iUtils;

type
  TfmCorrParty = class(TForm)
    DBGridEh1: TDBGridEh;
    ActionList1: TActionList;
    acExit: TAction;
    CoolBar1: TCoolBar;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acPrint: TAction;
    ToolButton3: TToolButton;
    acRefresh: TAction;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    Label2: TLabel;
    CEdit: TComboEdit;
    Edit1: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    acCorr: TAction;
    ToolButton4: TToolButton;
    quCorrParty: TRxQuery;
    dsCorrParty: TDataSource;
    quCorrPartyDateCorr: TDateTimeField;
    quCorrPartyTovarNo: TSmallintField;
    quCorrPartyPartyNo: TStringField;
    quCorrPartyNameTovar: TStringField;
    quCorrPartyPartyAdd: TBCDField;
    quCorrPartyPartyDel: TBCDField;
    spCorrParty: TStoredProc;
    procedure acExitExecute(Sender: TObject);
    procedure CEditButtonClick(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acCorrExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    RetTovar:TRetTovar;
  end;

var
  fmCorrParty: TfmCorrParty;
  procedure CorrParty;

implementation

uses data,GetDate0;
{$R *.dfm}

procedure CorrParty;
var  Year,Month,Day:word;
begin
 fmCorrParty:=TfmCorrParty.Create(Application);
 try
 DecodeDate(Date(),Year,Month,Day);
 fmCorrParty.DateTimePicker1.Date:= EncodeDate(Year,1,1);
 if Month=12 then
  fmCorrParty.DateTimePicker2.Date:=EncodeDate(Year+1,1,1)-1
 else
  fmCorrParty.DateTimePicker2.Date:=EncodeDate(Year,Month+1,1)-1;

 fmCorrParty.quCorrParty.Close;
 fmCorrParty.quCorrParty.ParamByName('DateBegin').AsDateTime:= fmCorrParty.DateTimePicker1.Date;
 fmCorrParty.quCorrParty.ParamByName('DateEnd'  ).AsDateTime:= fmCorrParty.DateTimePicker2.Date;
 fmCorrParty.quCorrParty.Open;
 fmCorrParty.ShowModal;
 finally
 fmCorrParty.quCorrParty.Close;
 fmCorrParty.Free;
 end;
end;

procedure TfmCorrParty.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmCorrParty.CEditButtonClick(Sender: TObject);
begin
 RetTovar:=Tovar(True);
 if RetTovar.TovarNo<> 0 then
  CEdit.Text:=RetTovar.NameTovar;
end;

procedure TfmCorrParty.acRefreshExecute(Sender: TObject);
begin
 try
 quCorrParty.Close;
 quCorrParty.ParamByName('DateBegin').AsDateTime:= fmCorrParty.DateTimePicker1.Date;
 quCorrParty.ParamByName('DateEnd'  ).AsDateTime:= fmCorrParty.DateTimePicker2.Date;
 quCorrParty.MacroByName('_where').AsMemo := 'T.NameTovar like ''%'+CEdit.Text+'%''  and ISNULL(CP.PartyNo,'''') like ''%'+Edit1.Text+'%''';
 quCorrParty.Open;
 finally
 end;

end;

procedure TfmCorrParty.acPrintExecute(Sender: TObject);
begin
 try
 quCorrParty.DisableControls;
 CreateAndShowExcel('Корректировка партий','1',quCorrParty);
 finally
 quCorrParty.EnableControls;
 end;

end;

procedure TfmCorrParty.acCorrExecute(Sender: TObject);
var
 Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1]=0 then exit;
 try
 Screen.Cursor:=crHourGlass;
 spCorrParty.ParamByName('@Date').AsDate:=Period[1];
 spCorrParty.ExecProc;
 acRefresh.Execute;
 finally
 Screen.Cursor:=crDefault;
 spCorrParty.Close;
 end;
end;

end.
