unit EditOrderHodkaForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, Mask, DBCtrls, RxLookup, ToolEdit, RXDBCtrl;

type
  TfmEditOrderHodka = class(TForm)
    pnButton: TPanel;
    bbtnOK: TBitBtn;
    bbtnCancel: TBitBtn;
    Label1: TLabel;
    dbedOrderNo: TDBEdit;
    Label2: TLabel;
    grpboxCustomer: TGroupBox;
    Label3: TLabel;
    dbedKol: TDBEdit;
    dblookcboxCustomerName: TDBLookupComboBox;
    Label4: TLabel;
    Label5: TLabel;
    cboxCustomerAddress: TComboBox;
    rxdbedDateOrder: TDBDateEdit;
    Label7: TLabel;
    edRegionName: TEdit;
    DBLucbPointName: TDBLookupComboBox;
    Label6: TLabel;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dblookcboxCustomerNameClick(Sender: TObject);
    procedure bbtnOKClick(Sender: TObject);
    procedure chboxRunOrderClick(Sender: TObject);
    procedure dblookcboxCustomerNameEnter(Sender: TObject);
    procedure dblookcboxCustomerNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cboxCustomerAddressEnter(Sender: TObject);
    procedure cboxCustomerAddressKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cboxCustomerAddressChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditOrderHodka: TfmEditOrderHodka;

  procedure EditOrderHodka(const CaptionText: String; InputDate: TDateTime);

implementation

{$R *.DFM}

uses SysTools, Db, Data0, OrderHodkaForm, CustomerDirectForm, CustomerAddressDirectForm;

var
  AddressNo: Integer;
  NewList: TStringList;
  EditType: TEditType;

procedure EditOrderHodka(const CaptionText: String; InputDate: TDateTime);
begin
  with TfmEditOrderHodka.Create(Application) do
    try
      Caption:= CaptionText;

      if InputDate > 0 then
        dmDataModule.rxqryOrderHodkaDateOrder.Value:= InputDate;

      EditType:= etAppend;
      
      if dmDataModule.rxqryOrderHodka.State in [dsEdit] then
      begin
        EditType:= etEdit;
        //строим список для заказчика
        NewList:= TStringList.Create;
        try
          SelectFromAddressPost(NewList, dmDataModule.rxqryOrderHodkaPostNo.AsInteger);
          cboxCustomerAddress.Items.Assign(NewList);
          cboxCustomerAddress.ItemIndex:= cboxCustomerAddress.Items.IndexOf(dmDataModule.rxqryOrderHodkaAddress.AsString);
          if cboxCustomerAddress.ItemIndex >= 0 then
            edRegionName.Text:= TPostAddress(cboxCustomerAddress.Items.Objects[cboxCustomerAddress.ItemIndex]).RegionName;
        finally
          NewList.Free;
        end;
        //
        {chboxRunOrder.Checked:= dmDataModule.rxqryOrderHodkaMarked.AsBoolean;
        if dmDataModule.rxqryOrderHodkaMarked.AsBoolean then
        begin
          sttxtRunOrder.Caption:= ' ЗАКАЗ ВЫПОЛНЕН ';
          sttxtRunOrder.Color:= clWindow;
        end
          else
            begin
              sttxtRunOrder.Caption:= ' ЗАКАЗ НЕ ВЫПОЛНЕН ';
              sttxtRunOrder.Color:= clBtnFace;
            end;}
      end;
      if ShowModal = mrCancel then
      begin
        if dmDataModule.rxqryOrderHodka.State in [dsInsert,dsEdit] then
        begin
          dmDataModule.rxqryOrderHodka.Cancel;
          dmDataModule.rxqryOrderHodka.Locate('OrderNo', OrderNo, []);
        end;
      end;
    finally
      Free;
    end;
end;

//Переходим по полям
procedure TfmEditOrderHodka.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key:= #0;
    Perform(CM_DialogKey, VK_Tab, 0);
  end;
end;

//определяем список адресов для данного заказчика
procedure TfmEditOrderHodka.dblookcboxCustomerNameClick(Sender: TObject);
begin
  NewList:= TStringList.Create;
  try
    SelectFromAddressPost(NewList, dmDataModule.rxqryOrderHodkaPostNo.Value);
    cboxCustomerAddress.Items.Assign(NewList);
    //if cboxCustomerAddress.Items.Count > 0 then
    //  cboxCustomerAddress.ItemIndex:= 0;
  finally
    NewList.Free;
  end;
end;

//Внести изменения
procedure TfmEditOrderHodka.bbtnOKClick(Sender: TObject);
begin
  AddressNo:= 0;
  if dmDataModule.rxqryOrderHodka.State in [dsInsert] then
  begin
    if cboxCustomerAddress.ItemIndex >= 0 then
    AddressNo:= TPostAddress(cboxCustomerAddress.Items.Objects[cboxCustomerAddress.ItemIndex]).AddressNo;
    dmDataModule.rxqryOrderHodkaAddressNo.Value:= AddressNo;
    dmDataModule.rxqryOrderHodkaMarked.Value:= False;
    dmDataModule.rxqryOrderHodkaExpense.Value:= False;
    dmDataModule.rxqryOrderHodkaExpDate.Value:= Date();
    try
      dmDataModule.quWork.Close;
      dmDataModule.quWork.SQL.Clear;
      dmDataModule.quWork.SQL.Add('SELECT ISNULL(MAX(OrderNo),0) OrderNo FROM OrderHodka');
      dmDataModule.quWork.Open;
      dmDataModule.rxqryOrderHodkaOrderNo.AsInteger := dmDataModule.quWork.FieldByName('OrderNo').AsInteger +1;
      dmDataModule.quWork.Close;
      dmDataModule.rxqryOrderHodka.Post;
      dmDataModule.UpdateSQLOrderHodka.Apply(ukInsert);
      dmDataModule.rxqryOrderHodka.Close;
      dmDataModule.rxqryOrderHodka.Open;
      dmDataModule.rxqryOrderHodka.Last;
      ModalResult:= mrOK;
      Exit;
    except
      on E: EDataBaseError do
      begin
        MessageDlg(E.Message, mtError, [mbOK], 0);
        Exit;
      end;
    end;
  end;

  if dmDataModule.rxqryOrderHodka.State in [dsEdit] then
  begin
    if cboxCustomerAddress.ItemIndex >= 0 then
      AddressNo:= TPostAddress(cboxCustomerAddress.Items.Objects[cboxCustomerAddress.ItemIndex]).AddressNo;
    dmDataModule.rxqryOrderHodkaAddressNo.Value:= AddressNo;
    dmDataModule.rxqryOrderHodkaMarked.Value:= False;
    try
      dmDataModule.rxqryOrderHodka.Post;
      dmDataModule.UpdateSQLOrderHodka.Apply(ukModify);
      dmDataModule.rxqryOrderHodka.Close;
      dmDataModule.rxqryOrderHodka.Open;
      dmDataModule.rxqryOrderHodka.Locate('OrderNo', OrderNo, []);
      ModalResult:= mrOK;
    except
      on E: EDataBaseError do
      begin
        MessageDlg(E.Message, mtError, [mbOK], 0);
        Exit;
      end;
    end;
  end;
end;

//Выполнить заказ
procedure TfmEditOrderHodka.chboxRunOrderClick(Sender: TObject);
begin
{  if chboxRunOrder.Checked then
  begin
    sttxtRunOrder.Caption:= ' ЗАКАЗ ВЫПОЛНЕН ';
    sttxtRunOrder.Color:= clWindow;
  end
    else
      begin
        sttxtRunOrder.Caption:= ' ЗАКАЗ НЕ ВЫПОЛНЕН ';
        sttxtRunOrder.Color:= clBtnFace;
      end;}
end;

procedure TfmEditOrderHodka.dblookcboxCustomerNameKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  CustID: Integer;

begin
  if (Key = 13) AND (Shift = [ssCtrl]) then
  begin
    if ShowCustomerDirectForm(CustID, dmDataModule.rxqryOrderHodkaName.AsString, EditType) then
    begin
      dmDataModule.rxqryOrderHodkaPostNo.AsInteger:= CustID;
      dblookcboxCustomerNameClick(Self);
    end;
  end;
end;

procedure TfmEditOrderHodka.dblookcboxCustomerNameEnter(Sender: TObject);
var
  CustID: Integer;

begin
  if dmDataModule.rxqryOrderHodkaPostNo.AsInteger = 0 then
  begin
    if ShowCustomerDirectForm(CustID, dmDataModule.rxqryOrderHodkaName.AsString, EditType) then
    begin
      dmDataModule.rxqryOrderHodkaPostNo.AsInteger:= CustID;
      dblookcboxCustomerNameClick(Self);
    end;
  end;
end;

procedure TfmEditOrderHodka.cboxCustomerAddressEnter(Sender: TObject);
var
  NewAddress: String;
  NewPostNo: Integer;
  NewPointNo: Integer;
begin
  if cboxCustomerAddress.ItemIndex < 0 then
  begin
    NewAddress:= dmDataModule.rxqryOrderHodkaAddress.AsString;
    NewPostNo:=  dmDataModule.rxqryOrderHodkaPostNo.AsInteger;
    NewPointNo:= dmDataModule.rxqryOrderHodkaPointNo.AsInteger;
    if ShowCustomerAddressDirectForm(NewPostNo, NewPointNo, dblookcboxCustomerName.Text, NewAddress, EditType) then
    begin
      cboxCustomerAddress.ItemIndex:= cboxCustomerAddress.Items.IndexOf(NewAddress);
      if cboxCustomerAddress.ItemIndex < 0 then
        MessageDlg('Адрес не задан', mtError, [mbOK], 0)
      else
        edRegionName.Text:= TPostAddress(cboxCustomerAddress.Items.Objects[cboxCustomerAddress.ItemIndex]).RegionName;  
    end;
  end;
end;

procedure TfmEditOrderHodka.cboxCustomerAddressKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  NewAddress: String;
  NewPostNo: Integer;
  NewPointNo: Integer;

begin
  if (Key = 13) AND (Shift = [ssCtrl]) then
  begin
    NewAddress:= dmDataModule.rxqryOrderHodkaAddress.AsString;
    NewPostNo:=  dmDataModule.rxqryOrderHodkaPostNo.AsInteger;
    NewPointNo:=  dmDataModule.rxqryOrderHodkaPointNo.AsInteger;
    if ShowCustomerAddressDirectForm(NewPostNo, NewPointNo, dblookcboxCustomerName.Text, NewAddress, EditType) then
    begin
      cboxCustomerAddress.ItemIndex:= cboxCustomerAddress.Items.IndexOf(NewAddress);
      if cboxCustomerAddress.ItemIndex < 0 then
        MessageDlg('Адрес не задан', mtError, [mbOK], 0)
      else
        edRegionName.Text:= TPostAddress(cboxCustomerAddress.Items.Objects[cboxCustomerAddress.ItemIndex]).RegionName;
    end;
  end;
end;

//Отобразить регион
procedure TfmEditOrderHodka.cboxCustomerAddressChange(Sender: TObject);
begin
  if cboxCustomerAddress.ItemIndex >=0 then
    edRegionName.Text:= TPostAddress(cboxCustomerAddress.Items.Objects[cboxCustomerAddress.ItemIndex]).RegionName
  else
    edRegionName.Text:= '';
end;

end.
