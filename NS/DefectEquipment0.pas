unit DefectEquipment0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ExtCtrls, ActnList, ComCtrls, ToolWin,
  StdCtrls, Mask, ToolEdit, DBTables, DB, RxQuery,Tovar0, cxGraphics,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCheckComboBox, iUtils;

type
  TfmDefectEquipment = class(TForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    Panel1: TPanel;
    DBGridEh1: TDBGridEh;
    CEdit: TComboEdit;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Edit2: TEdit;
    GroupBox1: TGroupBox;
    quEquip: TRxQuery;
    dsEquip: TDataSource;
    uEquip: TUpdateSQL;
    ToolButton3: TToolButton;
    acRefresh: TAction;
    rbIsDefect_0: TRadioButton;
    rbIsDefect_1: TRadioButton;
    acExcel: TAction;
    quEquipTovarNo: TSmallintField;
    quEquipNameTovar: TStringField;
    quEquipSeriesNumber: TStringField;
    quEquipInventoryNumber: TStringField;
    quEquipPartyNo: TStringField;
    quEquipIsDefective: TBooleanField;
    quEquipNaklNo: TIntegerField;
    quEquipPrihNo: TSmallintField;
    quEquipIsOff: TBooleanField;
    quEquipCompanyName: TStringField;
    GroupBox2: TGroupBox;
    rbIsOff_0: TRadioButton;
    rbIsOff_1: TRadioButton;
    rbIsOff_01: TRadioButton;
    rbIsDefect_01: TRadioButton;
    ccbCompany: TcxCheckComboBox;
    Label4: TLabel;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName: TStringField;
    quCompanyIsEquip: TBooleanField;
    StatusBar1: TStatusBar;
    procedure acExitExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure quEquipBeforePost(DataSet: TDataSet);
    procedure CEditButtonClick(Sender: TObject);
    procedure acExcelExecute(Sender: TObject);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SearchString:string;
    qcCompany : TDBCheckComboBox;

  public
    { Public declarations }
     RetTovar:TRetTovar;
  end;

var
  fmDefectEquipment: TfmDefectEquipment;
  procedure DefectEquipment;

implementation
uses cxCheckBox;

{$R *.dfm}

procedure DefectEquipment;
var i:integer;
begin
 fmDefectEquipment:=TfmDefectEquipment.Create(Application);
 try
 with fmDefectEquipment do
  begin
   quCompany.Open;
   rbIsDefect_01.Checked:= true;
   rbIsDefect_0.Checked := false;
   rbIsDefect_1.Checked := false;
   rbIsOff_01.Checked:= true;
   rbIsOff_0.Checked := false;
   rbIsOff_1.Checked := false;
   qcCompany := TDBCheckComboBox.Create(ccbCompany,TDataSet(quCompany),'CompanyNo','CompanyName',1, false);
   quCompany.First;
   i:=0;
   while not quCompany.Eof do
    begin
     if quCompanyIsEquip.AsBoolean then
      ccbCompany.States[i]:=cbsChecked;
     quCompany.Next;
     inc(i);
    end;

   ShowModal;
  end;
 finally
 fmDefectEquipment.qcCompany.Free;
 fmDefectEquipment.quCompany.Close;
 fmDefectEquipment.quEquip.Close;
 fmDefectEquipment.Free;
 end;
end;

procedure TfmDefectEquipment.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmDefectEquipment.acRefreshExecute(Sender: TObject);
var tmp:string;
begin
 try
 tmp:='';
 if rbIsDefect_01.Checked then tmp:= ''   ;
 if rbIsDefect_0.Checked then tmp:= ' and P.IsDefective=0 ';
 if rbIsDefect_1.Checked then tmp:= ' and P.IsDefective=1 ';
 if rbIsOff_01.Checked then tmp:= tmp+ ''   ;
 if rbIsOff_0.Checked  then tmp:= tmp+' and P.IsOff=0 ';
 if rbIsOff_1.Checked  then tmp:= tmp+' and P.IsOff=1 ';

 if qcCompany.GetMarkResult = '' then
   begin
    ShowMessage('Не выбраны производители');
    exit;
   end;
 tmp:= tmp + ' and C.CompanyNo in '+ qcCompany.GetMarkResult;

 quEquip.Close;
 quEquip.MacroByName('_where').AsMemo := 'T.NameTovar like ''%'+CEdit.Text+'%''  and ISNULL(P.SeriesNumber,'''') like ''%'+Edit2.Text+
                                         '%''  and ISNULL(P.InventoryNumber,'''') like ''%'+Edit1.Text+'%'''+tmp;
// ShowMessage(quEquip.MacroByName('_where').AsMemo);
 quEquip.Open;
 Statusbar1.Panels[0].Text:='Всего: '+IntToStr(quEquip.RecordCount); 
 finally
 end;
end;

procedure TfmDefectEquipment.quEquipBeforePost(DataSet: TDataSet);
begin
 uEquip.Apply(ukModify);
end;


procedure TfmDefectEquipment.CEditButtonClick(Sender: TObject);
begin
 RetTovar:=Tovar(True);
 if RetTovar.TovarNo<> 0 then
  CEdit.Text:=RetTovar.NameTovar;
end;

procedure TfmDefectEquipment.acExcelExecute(Sender: TObject);
begin
 try
 quEquip.DisableControls;
 CreateAndShowExcel('Оборудование','1',quEquip);
 finally
 quEquip.EnableControls;
 end;
end;

procedure TfmDefectEquipment.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmDefectEquipment.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
    SetSortingInDBGridEh(quEquip, DBGridEh1, ACol, 'TovarNo;PartyNo', VarArrayOf([quEquipTovarNo.AsInteger, quEquipPartyNo.AsString]));
end;

procedure TfmDefectEquipment.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

end.
