unit EquipmentList0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, ActnList, cxGraphics, DB, DBTables, RxQuery,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCheckComboBox, StdCtrls, ExtCtrls, Grids, DBGridEh,IUtils, RxMemDS;

type
  TfmEquipmentList = class(TForm)
    ActionList1: TActionList;
    acExit: TAction;
    acRefresh: TAction;
    acExcel: TAction;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton1: TToolButton;
    DBGridEh1: TDBGridEh;
    Panel1: TPanel;
    Label4: TLabel;
    ccbCompany: TcxCheckComboBox;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName: TStringField;
    quCompanyIsEquip: TBooleanField;
    spLocationEquipment: TStoredProc;
    spLocationEquipmentTovarNo: TSmallintField;
    spLocationEquipmentBarCode: TStringField;
    spLocationEquipmentAddressNo: TSmallintField;
    spLocationEquipmentNameTovar: TStringField;
    spLocationEquipmentPostName: TStringField;
    spLocationEquipmentAddress: TStringField;
    spLocationEquipmentKol: TBCDField;
    spLocationEquipmentSeriesNumber: TStringField;
    spLocationEquipmentInventoryNumber: TStringField;
    spLocationEquipmentSotrudName: TStringField;
    spLocationEquipmentPartyNo: TStringField;
    spLocationEquipmentInputPostName: TStringField;
    spLocationEquipmentNomContract: TStringField;
    spLocationEquipmentPostNo: TSmallintField;
    spLocationEquipmentBDEDesigner: TIntegerField;
    spLocationEquipmentBDEDesigner2: TIntegerField;
    dsAddressPost: TDataSource;
    quAddressPost: TRxMemoryData;
    quAddressPostPostNo: TIntegerField;
    quAddressPostAddressNo: TIntegerField;
    quAddressPostPostName: TStringField;
    quAddressPostAddress: TStringField;
    spLocationEquipmentPriceIn: TBCDField;
    procedure acExitExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure acExcelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
  private
    { Private declarations }
    qcCompany : TDBCheckComboBox;
    SearchString:string;
  public
    { Public declarations }
  end;

var
  fmEquipmentList: TfmEquipmentList;
  procedure EquipmentList;

implementation
uses EquipmentListAP0;
{$R *.dfm}

procedure EquipmentList;
begin
 fmEquipmentList:=TfmEquipmentList.Create(Application);
 with fmEquipmentList do
  begin
   try
   quCompany.Open;
   qcCompany := TDBCheckComboBox.Create(ccbCompany,TDataSet(quCompany),'CompanyNo','CompanyName',1, true);

   ShowModal;
   finally
   spLocationEquipment.Close;
   quAddressPost.Close;
   //fmEquipmentList.quCorrParty.Close;
   Free;
   end;
  end;
end;


procedure TfmEquipmentList.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmEquipmentList.acRefreshExecute(Sender: TObject);
var     IsPresent: boolean;
begin
 if qcCompany.GetMarkResult = '' then
   begin
    ShowMessage('Не выбраны производители');
    exit;
   end;
 try
 quAddressPost.DisableControls;
 Screen.Cursor:=crHourGlass;
 quAddressPost.Close;
 spLocationEquipment.Close;
 spLocationEquipment.ParamByName('@Companies').AsString :=  qcCompany.GetMarkResult;
 spLocationEquipment.Open;

 quAddressPost.Open;
 while not spLocationEquipment.Eof do
  begin
   IsPresent:= false;
   quAddressPost.First;
   while not quAddressPost.Eof do
    begin
     if (spLocationEquipmentPostNo.AsInteger = quAddressPostPostNo.AsInteger) and (spLocationEquipmentAddressNo.AsInteger = quAddressPostAddressNo.AsInteger) then
      IsPresent:=true;
     quAddressPost.Next;
    end;
   if not IsPresent then
    begin
     quAddressPost.Append;
     quAddressPostPostNo.AsInteger:= spLocationEquipmentPostNo.AsInteger;
     quAddressPostAddressNo.AsInteger:= spLocationEquipmentAddressNo.AsInteger ;
     quAddressPostPostName.AsString:= spLocationEquipmentPostName.AsString;
     quAddressPostAddress.AsString:= spLocationEquipmentAddress.AsString;
     quAddressPost.Post;
    end;
   spLocationEquipment.Next;
  end
 finally
 quAddressPost.SortOnFields('PostName',True,false);
 quAddressPost.First;
 quAddressPost.EnableControls;
 Screen.Cursor:=crDefault;
// spLocationEquipment.Close;
 end
end;

procedure TfmEquipmentList.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
  case Key of
  VK_RETURN:begin
             EquipmentListAddressPost;
             Key:=0;
            end;
  end;          

end;

procedure TfmEquipmentList.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmEquipmentList.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
var Sort: boolean;
    FieldNames:string;
begin
 Sort:= False;
 case Column.Title.SortMarker of
//    smNoneEh: Sort:= True;
   smDownEh: Sort:= False;
   smUpEh:   Sort:= True;
  end;
  FieldNames:=Column.FieldName;
  if FieldNames = 'PostName' then
   FieldNames:=FieldNames+';Address' ;
  quAddressPost.SortOnFields(FieldNames,True,Sort);
end;

procedure TfmEquipmentList.DBGridEh1DblClick(Sender: TObject);
begin
 EquipmentListAddressPost;
end;

procedure TfmEquipmentList.acExcelExecute(Sender: TObject);
begin
  try
  quAddressPost.DisableControls;
  CreateAndShowExcel('Список точек с оборудованием', 'ТТ',quAddressPost);
  finally
  quAddressPost.EnableControls;
  end;
end;

procedure TfmEquipmentList.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acExcel.Enabled:=  (quAddressPost.Active) and (not quAddressPost.IsEmpty) ;
end;

end.
