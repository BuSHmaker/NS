unit EditCompany0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Buttons, DB, DBTables, ExtDlgs, Menus, ExtCtrls,
  Grids, DBGrids, RXDBCtrl;

type
  TfmEditCompany = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    deCompanyName: TDBEdit;
    cbIsBrand: TDBCheckBox;
    cbToPrice: TDBCheckBox;
    cbNotDiscount: TDBCheckBox;
    lcCompanyGroupNameLC: TDBLookupComboBox;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    lcDelayNo: TDBLookupComboBox;
    deDelayName: TDBEdit;
    deDefaultDayDelayBank: TDBEdit;
    deDefaultDayDelayKASSA: TDBEdit;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quCompanyColnPrice: TQuery;
    quCompanyColnPriceCompanyNo: TSmallintField;
    quCompanyColnPriceColnPriceNo: TSmallintField;
    quCompanyColnPricePercentSalary: TBCDField;
    quCompanyColnPriceColnPriceName: TStringField;
    RxDBGrid1: TRxDBGrid;
    dsCompanyColnPrice: TDataSource;
    UpdateCompanyColnPrice: TUpdateSQL;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    DBCheckBox3: TDBCheckBox;
    procedure lcCompanyGroupNameLCKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure deCompanyNameExit(Sender: TObject);
    procedure quCompanyColnPriceNewRecord(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditCompany: TfmEditCompany;
  function EditCompany:integer;
implementation

uses Company0, data;

{$R *.DFM}
function EditCompany:integer;
begin
 Result:=0;
 fmEditCompany:=TfmEditCompany.Create(Application);
 try
 with fmEditCompany do
  begin
   fmEditCompany.quCompanyColnPrice.ParamByName('CompanyNo').AsInteger:=dmDataModule.quCompanyCompanyNo.AsInteger;
   fmEditCompany.quCompanyColnPrice.Open;
   fmEditCompany.RxDBGrid1.ReadOnly:=data.CodeAccess<>1;
   if fmEditCompany.ShowModal=mrOk then
    begin
     if dmDataModule.quCompany.State in [dsInsert,dsEdit] then
      dmDataModule.quCompany.Post;
     Result:=dmDataModule.quCompanyCompanyNo.AsInteger;

     quCompanyColnPrice.First;
     while not quCompanyColnPrice.Eof do
      begin
       if quCompanyColnPriceCompanyNo.AsInteger=0 then
        begin
         quCompanyColnPrice.Edit;
         quCompanyColnPriceCompanyNo.AsInteger:=dmDataModule.quCompanyCompanyNo.AsInteger;
         quCompanyColnPrice.Post;
        end;
       quCompanyColnPrice.Next;
      end;
     quCompanyColnPrice.ApplyUpdates;
    end
   else
    begin
     if dmDataModule.quCompany.State in [dsInsert,dsEdit] then
      dmDataModule.quCompany.Cancel;
    end;
  end;
 finally
 fmEditCompany.quCompanyColnPrice.Close;
 fmEditCompany.Free;
 end;

end;

procedure TfmEditCompany.lcCompanyGroupNameLCKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if Key = VK_DELETE then
  begin
   if not (dmDataModule.quCompany.State in [dsInsert,dsEdit]) then
    dmDataModule.quCompany.Edit;
   dmDataModule.quCompanyCompanyGroupNo.Clear;//set null
  end;
end;

procedure TfmEditCompany.deCompanyNameExit(Sender: TObject);
begin
 if dmDataModule.quCompany.State=dsInsert then
  begin
   dmDataModule.quColnPrice.Open;
   dmDataModule.quColnPrice.First;
   while not dmDataModule.quColnPrice.Eof do
    begin
     if dmDataModule.quColnPriceColnPriceNo.AsInteger<>-1 then
      begin
       quCompanyColnPrice.Append;
       quCompanyColnPriceCompanyNo.AsInteger:=0;
       quCompanyColnPriceColnPriceNo.AsInteger:=dmDataModule.quColnPriceColnPriceNo.AsInteger;
       quCompanyColnPriceColnPriceName.AsString:=dmDataModule.quColnPriceColnPriceName.AsString;
       quCompanyColnPrice.Post;
      end;
     dmDataModule.quColnPrice.Next;
    end;
   quCompanyColnPrice.First;
  end;
end;

procedure TfmEditCompany.quCompanyColnPriceNewRecord(DataSet: TDataSet);
begin
 quCompanyColnPricePercentSalary.AsCurrency:=0;
end;

procedure TfmEditCompany.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
 if (dmDataModule.quCompanyDelayNo.AsString = '') and (fmEditCompany.ModalResult = mrOk) then begin
  ShowMessage('Заполните группу отсрочки');
  CanClose := False;
 end;

end;

end.
