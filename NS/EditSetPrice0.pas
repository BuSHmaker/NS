unit EditSetPrice0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, ComCtrls, Buttons, ExtCtrls,
  cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCheckComboBox, ToolEdit, ToolWin, ActnList, DB,
  DBTables, RxQuery, IUtils, cxCheckBox, Grids, DBGridEh, Menus;

type
  TfmEditSetPrice = class(TForm)
    PageControl1: TPageControl;
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    tsMain: TTabSheet;
    tsTovar: TTabSheet;
    Panel3: TPanel;
    Panel4: TPanel;
    deDocNo: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    deDateDoc: TDBEdit;
    ccbColnPrice: TcxCheckComboBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    deSpravka: TDBEdit;
    Label7: TLabel;
    deDateSetPrice: TDBEdit;
    Label8: TLabel;
    deUserSetPrice: TDBEdit;
    deDateInsert: TDBEdit;
    deUserName: TDBEdit;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    ToolButton2: TToolButton;
    cbIsReady: TDBCheckBox;
    quColnPrice: TRxQuery;
    quColnPriceColnPriceNo: TSmallintField;
    quColnPriceColnPricename: TStringField;
    quColnPriceOrder_: TSmallintField;
    quColnPriceEnabled: TBooleanField;
    quColnPriceActivePrice: TIntegerField;
    quUpdateColnPrice: TRxQuery;
    quWork: TQuery;
    dePostName: TDBEdit;
    Button1: TButton;
    deDateAppendix: TDBEdit;
    Button2: TButton;
    DBGridEh1: TDBGridEh;
    pmTovar: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    spSetPrice: TStoredProc;
    dsSetPrice: TDataSource;
    UpdateSQL1: TUpdateSQL;
    quAppendixTovar: TQuery;
    quAppendixTovarTovarNo: TSmallintField;
    quAppendixTovarPriceIn: TBCDField;
    ToolButton3: TToolButton;
    pmPrice: TPopupMenu;
    N3: TMenuItem;
    N4: TMenuItem;
    quCurrentPrice: TQuery;
    quWork2: TQuery;
    quInsertPrice: TQuery;
    OpenDialog1: TOpenDialog;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    acPereocenka: TAction;
    spPereocenka: TStoredProc;
    ToolButton6: TToolButton;
    SaveDialog1: TSaveDialog;
    Label10: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    procedure ccbColnPriceKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ccbColnPricePropertiesClickCheck(Sender: TObject;
      ItemIndex: Integer; var AllowToggle: Boolean);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure dePostNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tsTovarShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure spSetPriceAfterOpen(DataSet: TDataSet);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure spSetPriceBeforePost(DataSet: TDataSet);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    function GetListTovarInSetPrice:string;
    procedure spSetPriceBeforeDelete(DataSet: TDataSet);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure acPereocenkaExecute(Sender: TObject);
    procedure acPereocenkaUpdate(Sender: TObject);
    procedure ToolButton6Click(Sender: TObject);

  private
//    DayClosed : Boolean;
    qcColnPrice : TDBCheckComboBox;
    function GetPriceName(ColnPriceNo:string): string ;
   { Private declarations }
  public
   SearchString: string;
   { Public declarations }
  end;

var
  fmEditSetPrice: TfmEditSetPrice;
  procedure EditSetPrice;

implementation
uses data, SetPrice0,Supplier0,Appendix0,Tovar0,CalcPrice0,SelectColnPrice,ComObj,
     SelectColnPrice0,StrUtils,DBGridEhImpExp;
{$R *.dfm}

procedure EditSetPrice;
var i: integer;
begin
 fmEditSetPrice:=TfmEditSetPrice.Create(Application);

 try


 with fmEditSetPrice do
  begin
   if not ((data.UserNo = fmSetPrice.quSetPriceUserNo.AsInteger) or (data.CodeAccess = 1)) then
    begin
     deDateDoc.Enabled := false;
     ccbColnPrice.Enabled:=false;
     Button1.Enabled:=false;
     Button2.Enabled:=false;
     deSpravka.Enabled:=false;
     cbIsReady.Enabled:= false;
     ToolButton1.Enabled:=false;
     ToolButton2.Enabled:=false;
     ToolButton3.Enabled:=false;
     DBGridEh1.Enabled:=false;

    end;

   quColnPrice.Close;
   quColnPrice.ParamByName('DocNo').AsInteger:= fmSetPrice.quSetPriceDocNo.AsInteger;
   quColnPrice.Open;
   qcColnPrice := TDBCheckComboBox.Create(ccbColnPrice,TDataSet(quColnPrice),'ColnPriceNo','ColnPriceName',1, False);
   quColnPrice.First;
   i:=0;
   while not quColnPrice.Eof do
    begin
     if (quColnPriceActivePrice.asInteger =1) then
       ccbColnPrice.States[i]:= cbsChecked;
     inc(i);
     quColnPrice.Next;
    end ;

   spSetPrice.Close;
   spSetPrice.ParamByName('@DocNo').AsInteger:=fmSetPrice.quSetPriceDocNo.AsInteger;
   spSetPrice.Open;


   if ShowModal=mrOk then
    begin
     if fmSetPrice.quSetPrice.State in [dsInsert,dsEdit] then
      fmSetPrice.quSetPrice.Post;
     if spSetPrice.State in [dsInsert,dsEdit] then
      spSetPrice.Post;
    end
   else
    begin
     if fmSetPrice.quSetPrice.State in [dsInsert,dsEdit] then
      fmSetPrice.quSetPrice.Cancel;
     if spSetPrice.State in [dsInsert,dsEdit] then
      spSetPrice.Post;
    end;
  end
 finally
 fmEditSetPrice.quColnPrice.Close;
 fmEditSetPrice.spSetPrice.Close;
 fmEditSetPrice.Free;
 end;
end;

procedure TfmEditSetPrice.ccbColnPriceKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
//var i:integer;
begin
{ if spSetPrice.RecordCount = 0 then
  case Key of
   VK_SUBTRACT:begin
                for i:=0 to ccbColnPrice.Properties.Items.Count-1 do
                 ccbColnPrice.States[i]:= cbsUnchecked;
               end;
   VK_ADD     :begin
                for i:=0 to ccbColnPrice.Properties.Items.Count-1 do
                 ccbColnPrice.States[i]:= cbsChecked;
               end;
  end;
}
end;

procedure TfmEditSetPrice.ccbColnPricePropertiesClickCheck(Sender: TObject;
  ItemIndex: Integer; var AllowToggle: Boolean);
begin
 quUpdateColnPrice.Close;
 quUpdateColnPrice.SQL.Clear;
 quUpdateColnPrice.Params.Clear;

 if ccbColnPrice.States[ItemIndex]= cbsChecked then
  begin
   quUpdateColnPrice.SQL.Add('DELETE FROM SetPriceColnPrice WHERE DocNo=:DocNo and ColnPrice= :ColnPrice') ;
   if spSetPrice.RecordCount > 0 then
     if (Application.MessageBox('Все цены по данной колонке будут удалены. Удалить колонку?','Удаление',MB_YESNO)=IDYES) then
      quUpdateColnPrice.SQL.Add(' DELETE FROM SetPriceD WHERE DocNo=:DocNo and ColnPriceNo= :ColnPrice')
     else
      begin
        AllowToggle:=false;
        exit;
      end
  end;

 if ccbColnPrice.States[ItemIndex]= cbsUnchecked then
  begin
   if fmSetPrice.quSetPrice.State = dsInsert then
     fmSetPrice.quSetPrice.Post;
   quUpdateColnPrice.SQL.Add('INSERT INTO SetPriceColnPrice (DocNo,ColnPrice) VALUES (:DocNo,:ColnPrice)')  ;
   if spSetPrice.RecordCount > 0 then
    begin
     spSetPrice.First;
     quInsertPrice.ParamByName('DocNo').AsInteger:= fmSetPrice.quSetPriceDocNo.AsInteger;
     quInsertPrice.ParamByName('ColnPriceNo').AsInteger:= StrToInt(qcColnPrice.GetKeyValue(ItemIndex));
     while not spSetPrice.Eof do
      begin
       quInsertPrice.ParamByName('TovarNo').AsInteger:= spsetPrice.FieldByName('TovarNo').AsInteger;
       quInsertPrice.ExecSQL;
       spSetPrice.Next;
      end;
    end;
  end;

 quUpdateColnPrice.ParamByName('DocNo').AsInteger:= fmSetPrice.quSetPriceDocNo.AsInteger;
 quUpdateColnPrice.ParamByName('ColnPrice').AsInteger:=  StrToInt(qcColnPrice.GetKeyValue(ItemIndex));
 quUpdateColnPrice.ExecSQL;
 quUpdateColnPrice.Close;

 quColnPrice.Close;
 quColnPrice.ParamByName('DocNo').AsInteger:= fmSetPrice.quSetPriceDocNo.AsInteger;
 quColnprice.Open;

 if spSetPrice.RecordCount > 0 then
  begin
   spSetPrice.Close;
   spSetPrice.Open;
  end;

end;

procedure TfmEditSetPrice.Button1Click(Sender: TObject);
var
 SupplierInfo: TRetSupplier;
begin
 SupplierInfo:=LoadSupplier;
 if SupplierInfo.ContractNo <> -1 then
  begin
   if fmSetPrice.quSetPrice.State in [dsEdit,dsInsert] then
    fmSetPrice.quSetPriceContractNo.AsInteger:= SupplierInfo.ContractNo
   else
    begin
     fmSetPrice.quSetPrice.Edit;
     fmSetPrice.quSetPriceContractNo.AsInteger:= SupplierInfo.ContractNo;
     fmSetPrice.quSetPriceName.AsString:= SupplierInfo.Name;
     fmSetPrice.quSetPriceAppendixNo.AsInteger:= 0;
     fmSetPrice.quSetPriceDateAppendix.AsString:= '';
     fmSetPrice.quSetPriceDateAppendix.Clear;
     fmSetPrice.quSetPrice.Post;
    end ;
   dePostName.Text:=SupplierInfo.Name;

  end;

end;

procedure TfmEditSetPrice.Button2Click(Sender: TObject);
var AppendixInfo: TRetAppendix;
begin
 AppendixInfo:=LoadAppendix(fmSetPrice.quSetPriceContractNo.AsInteger);
 if AppendixInfo.AppendixNo <> -1 then
  begin
   if fmSetPrice.quSetPrice.State in [dsEdit,dsInsert] then
    fmSetPrice.quSetPriceAppendixNo.AsInteger:= AppendixInfo.AppendixNo
   else
    begin
     fmSetPrice.quSetPrice.Edit;
     fmSetPrice.quSetPriceAppendixNo.AsInteger:= AppendixInfo.AppendixNo;
     fmSetPrice.quSetPriceDateAppendix.AsString:= AppendixInfo.AppendixDate;
     fmSetPrice.quSetPrice.Post;
    end ;
   deDateAppendix.Text:=AppendixInfo.AppendixDate;
  end;

end;

procedure TfmEditSetPrice.dePostNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key = VK_DELETE then
  begin
   if not (fmSetPrice.quSetPrice.State in [dsInsert,dsEdit]) then
    fmSetPrice.quSetPrice.Edit;
    fmSetPrice.quSetPriceContractNo.Clear;
    fmSetPrice.quSetPriceAppendixNo.Clear;
    fmSetPrice.quSetPriceName.Clear;
    fmSetPrice.quSetPriceDateAppendix.Clear;
  end;

end;

procedure TfmEditSetPrice.tsTovarShow(Sender: TObject);
begin
//  ShowMessage('1');

end;

procedure TfmEditSetPrice.FormActivate(Sender: TObject);
begin
 PageControl1.ActivePage:=tsMain;
end;

procedure TfmEditSetPrice.spSetPriceAfterOpen(DataSet: TDataSet);
var
 i:integer;
 Col:TColumnEh;
begin
 DBGridEh1.FrozenCols:=0;
 DBGridEh1.Columns.Clear;
 for i := 0 to spSetPrice.FieldCount-1 do
  begin
  Col:=DBGridEh1.Columns.Add;
  Col.Field := spSetPrice.Fields[i];
   if Col.Field.FieldName = 'NameTovar' then
    begin
     //Col.Width         := 370;
     Col.Title.Caption := 'Наименование';
     Col.Title.TitleButton := True;
     Col.ReadOnly := True;
     Col.AutoFitColWidth:= true;
     spSetPrice.Fields[i].Origin := 'NameTovar';
    end
    else
    if Col.Field.FieldName='CompanyName' then
    begin
     //Col.Width:=100;
     Col.AutoFitColWidth:= true;
     Col.Title.Caption:= 'Бренд';
     Col.Title.TitleButton := True;
     Col.ReadOnly := True;
     spSetPrice.Fields[i].Origin := 'CompanyName';
    end
    else
    if Col.Field.FieldName='TovarNo' then
    begin
     Col.Width:=40;
     Col.Title.Caption:= 'Код';
     Col.Title.TitleButton := True;
     Col.ReadOnly := True;
     spSetPrice.Fields[i].Origin := 'TovarNo';
    end
    else
    if Col.Field.FieldName='BarCode' then
    begin
     Col.Width:=110;
     //Col.AutoFitColWidth:= true;
     Col.Title.Caption:= 'Штрих-код';
     Col.Title.TitleButton := True;
     Col.ReadOnly := True;
     spSetPrice.Fields[i].Origin := 'BarCode';
    end
    else
    if Col.Field.FieldName='-1' then
    begin
     Col.Width:=60;
     Col.Title.Caption:= 'Вход';
     Col.Title.TitleButton := false;
     Col.ReadOnly := false;
     Col.DisplayFormat:= '0.0000#' ;
     Col.Color:= clSkyBlue ;
    end
    else
    begin
     Col.Width :=55;
     Col.ReadOnly := false;
     Col.DisplayFormat:= '0.00#' ;
     Col.Title.TitleButton := false;
     Col.Title.Caption:= GetPriceName(spSetPrice.Fields[i].FieldName)
    end
  end;


  try
    if DBGridEh1.Columns.Count > 4 then  DBGridEh1.FrozenCols:=4;
  except
  end;

end;

procedure TfmEditSetPrice.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
var Orderby : string;
begin
 if DBGridEh1.Columns[ACol].FieldName='CompanyName' then
  OrderBy := ' CompanyName,NameTovar ';
 if DBGridEh1.Columns[ACol].FieldName='NameTovar' then
  OrderBy := ' NameTovar ';
 if DBGridEh1.Columns[ACol].FieldName='TovarNo' then
  OrderBy := ' TovarNo ';
 if DBGridEh1.Columns[ACol].FieldName='BarCode' then
  OrderBy := ' BarCode ';

 spSetPrice.Close;
 spSetPrice.ParamByName('@DocNo').AsInteger:=fmSetPrice.quSetPriceDocNo.AsInteger;
 spSetPrice.ParamByName('@OrderBy').AsString:=OrderBy;
 spSetPrice.Open;


end;

procedure TfmEditSetPrice.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
 case Key of
  VK_DELETE:begin
             Key:=0;
             if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then spSetPrice.Delete;
            end;
 end;
end;

procedure TfmEditSetPrice.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
 SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, False);
end;

procedure TfmEditSetPrice.spSetPriceBeforePost(DataSet: TDataSet);
var i:integer;
begin
 quWork.Close;
 quWork.SQL.Clear;
 quWork.Params.Clear;
 quWork.SQL.Add('UPDATE SetPriceD SET Price=:Price WHERE DocNo=:DocNo and ColnPriceNo=:ColnPriceNo and TovarNo=:TovarNo');
 for i := 0 to spSetPrice.FieldCount-1 do
  begin
   if (spSetPrice.Fields[i].DataType = ftBCD) {and (spSetPrice.Fields[i].FieldName <> 'PriceIn') }then
    begin
      quWork.ParamByName('Price').AsCurrency := spSetPrice.Fields[i].AsCurrency;
      quWork.ParamByName('DocNo').AsInteger := fmSetPrice.quSetPriceDocNo.AsInteger;
      quWork.ParamByName('TovarNo').AsInteger := spSetPrice.FieldByName('TovarNo').AsInteger;
      quWork.ParamByName('ColnPriceNo').AsInteger := StrToInt(spSetPrice.Fields[i].FieldName);
      quWork.ExecSQL;
    end;
  end;

end;

function TfmEditSetPrice.GetPriceName(ColnPriceNo:string): string;
begin
 quColnPrice.Locate('ColnPriceNo',StrToInt(ColnPriceNo),[]);
 Result:= quColnPriceColnPricename.AsString;
end;

procedure TfmEditSetPrice.N1Click(Sender: TObject);
var b:boolean;
begin
 if fmSetPrice.quSetPriceAppendixNo.AsInteger <= 0 then
  begin
   ShowMessage('Не указана спецификация');
   exit;
  end;

 try
 quAppendixTovar.Close;
 quAppendixTovar.ParamByName('ContractNo').AsInteger := fmSetPrice.quSetPriceContractNo.AsInteger;
 quAppendixTovar.ParamByName('AppendixNo').AsInteger := fmSetPrice.quSetPriceAppendixNo.AsInteger;
 quAppendixTovar.Open;

 if quAppendixTovar.RecordCount =0 then
  begin
   ShowMessage('Спецификация пуста');
   exit;
  end;

 quColnPrice.Close;
 quColnPrice.Open;
 quColnPrice.First;
 b:= false;
 while not quColnPrice.Eof do
  begin
   if quColnPriceActivePrice.AsInteger = 1 then b:=true;
   quColnPrice.Next;
  end;

 if not b then begin
  ShowMessage('Нет активных колонок цен');
  exit;
 end;

 if (spSetPrice.RecordCount>0) then
  if (Application.MessageBox('Табличная часть будет очищена. Все текущие данные будут утеряны. Заполнить?','Внимание',MB_YESNO or MB_DEFBUTTON2)=IDNo) then exit;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('DELETE FROM SetPriceD WHERE DocNo=:DocNo');
 quWork.ParamByName('DocNo').AsInteger := fmSetPrice.quSetPriceDocNo.AsInteger;
 quWork.ExecSQL;

 quColnPrice.Close;
 quColnPrice.Open;
 quColnPrice.First;
 while not quColnPrice.Eof do
  begin
   if quColnPriceActivePrice.AsInteger = 1 then
    begin
     quAppendixTovar.First;
     while not quAppendixTovar.Eof do
      begin
       quWork.Close;
       quWork.SQL.Clear;
       if quColnPrice.FieldByName('ColnPriceNo').AsInteger = -1 then
        begin
         quWork.SQL.Add('INSERT INTO SetPriceD(DocNo,TovarNo,ColnPriceNo,Price) VALUES(:DocNo,:TovarNo,:ColnPriceNo,:Price)');
         quWork.ParamByName('Price').AsCurrency:= quAppendixTovarPriceIn.AsCurrency;
        end
       else
         quWork.SQL.Add('INSERT INTO SetPriceD(DocNo,TovarNo,ColnPriceNo) VALUES(:DocNo,:TovarNo,:ColnPriceNo)');

       quWork.ParamByName('DocNo').AsInteger := fmSetPrice.quSetPriceDocNo.AsInteger;
       quWork.ParamByName('TovarNo').AsInteger := quAppendixTovarTovarNo.AsInteger;
       quWork.ParamByName('ColnPriceNo').AsInteger := quColnPriceColnPriceNo.AsInteger;
       quWork.ExecSQL;
       quAppendixTovar.Next
      end;
    end;
   quColnPrice.Next;
  end;
 spSetPrice.Close;
 spSetPrice.ParamByName('@DocNo').AsInteger:=fmSetPrice.quSetPriceDocNo.AsInteger;
 spSetPrice.Open;

 finally
 quAppendixTovar.Close;
 end;

end;

procedure TfmEditSetPrice.N2Click(Sender: TObject);
var ListTovar : TList;
    Tovar : TTovar;
    i:integer;
     b:boolean;
begin
 quColnPrice.Close;
 quColnPrice.Open;
 quColnPrice.First;
 b:= false;
 while not quColnPrice.Eof do
  begin
   if quColnPriceActivePrice.AsInteger = 1 then b:=true;
   quColnPrice.Next;
  end;

 if not b then begin
  ShowMessage('Нет активных колонок цен');
  exit;
 end;

 if fmSetPrice.quSetPrice.State in [dsEdit,dsInsert] then
  fmSetPrice.quSetPrice.Post;
 ListTovar := TovarMultiSelect(GetListTovarInSetPrice);
 if ListTovar.Count > 0 then
  begin
   quColnPrice.Close;
   quColnPrice.Open;
   quColnPrice.First;
   while not quColnPrice.Eof do
    begin
     if quColnPriceActivePrice.AsInteger = 1 then
      begin
       for i:=0 to ListTovar.Count-1 do
        begin
         Tovar := ListTovar[i];
         quWork.Close;
         quWork.SQL.Clear;
         quWork.SQL.Add('INSERT INTO SetPriceD(DocNo,TovarNo,ColnPriceNo) VALUES(:DocNo,:TovarNo,:ColnPriceNo)');
         quWork.ParamByName('DocNo').AsInteger := fmSetPrice.quSetPriceDocNo.AsInteger;
         quWork.ParamByName('TovarNo').AsInteger := Tovar.TovarNo;
         quWork.ParamByName('ColnPriceNo').AsInteger := quColnPriceColnPriceNo.AsInteger;
         quWork.ExecSQL;
        end;
      end;
     quColnPrice.Next;
    end;
   spSetPrice.Close;
   spSetPrice.ParamByName('@DocNo').AsInteger:=fmSetPrice.quSetPriceDocNo.AsInteger;
   spSetPrice.Open;

  end;

end;

function TfmEditSetPrice.GetListTovarInSetPrice: string;
var TovarList : string;
begin
  TovarList := '';
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('select TovarNo from SetPriceD where DocNo = '+fmSetPrice.quSetPriceDocNo.AsString);
  quWork.Open;
  quWork.First;
  while not quWork.Eof do
    begin
      TovarList := TovarList + quWork.FieldByName('TovarNo').AsString + ',';
      quWork.Next;
    end;
  quWork.Close;
  if TovarList <> '' then TovarList := Copy(TovarList,1, Length(TovarList)-1);

  Result := TovarList;
end;

procedure TfmEditSetPrice.spSetPriceBeforeDelete(DataSet: TDataSet);
begin
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('DELETE FROM SetPriceD WHERE DocNo=:DocNo and TovarNo=:TovarNo');
 quWork.ParamByName('DocNo').AsInteger := fmSetPrice.quSetPriceDocNo.AsInteger;
 quWork.ParamByName('TovarNo').AsInteger := spSetPrice.FieldByName('TovarNo').AsInteger;
 quWork.ExecSQL;

end;

procedure TfmEditSetPrice.N3Click(Sender: TObject);
begin
 if SpSetPrice.RecordCount = 0 then
  begin
   ShowMessage('Отсутсвуют товары');
   exit;
  end;
 CalcPrice;

end;

procedure TfmEditSetPrice.N4Click(Sender: TObject);
var ColnPrices: string;
begin
 try
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT distinct ColnPrice.ColnPriceNo,ColnPriceName FROM SetPriceD join ColnPrice on SetPriceD.ColnPriceNo=ColnPrice.ColnPriceNo '+
                'WHERE DocNo= :DocNo and ColnPrice.ColnPriceNo >= 0 ');
 quWork.ParamByName('DocNo').AsInteger := fmSetPrice.quSetPriceDocNo.AsInteger;
 quWork.Open;
 ColnPrices:=SelColnPrice(quWork);

 if ColnPrices = '' then exit;
 quWork2.Close;
 quWork2.SQL.Clear;
 quWork2.SQL.Add('SELECT ColnPriceNo FROM ColnPrice WHERE ColnPriceNo in '+ColnPrices);
 quWork2.Open;
 quWork2.First;
 while not quWork2.Eof do
  begin
   spSetPrice.First;
   while not spSetPrice.Eof do
    begin
     quCurrentPrice.Close;
     quCurrentPrice.SQL.Clear;
     quCurrentPrice.SQL.Add('SELECT Price'+quWork2.FieldByName('ColnPriceNo').AsString+ ' as Price FROM Tovar WHERE TovarNo =:TovarNo ');
     quCurrentPrice.ParamByName('TovarNo').AsInteger := spSetPrice.FieldByName('TovarNo').AsInteger;
     quCurrentPrice.Open;

     spSetPrice.Edit;
     spSetPrice.FieldByName(quWork2.FieldByName('ColnPriceNo').AsString).AsCurrency:= quCurrentPrice.FieldByName('Price').AsCurrency;
     spSetPrice.Post;
     spSetPrice.Next;
    end;

   quWork2.Next;
  end;
 finally
 quWork2.Close;
 quCurrentPrice.Close;
 end
end;

procedure TfmEditSetPrice.ToolButton2Click(Sender: TObject);
const
 xlCellTypeLastCell = $0000000B;
var
 ExcelApp, ExcelSheet: OLEVariant;
 MyMass: Variant;
 x, y,i,ColnPriceNo: Integer;
 IsAbsent : boolean;
 TempStr: string;
begin
 Application.MessageBox('Загрузка из Excel-файла. В первой колонке файла должен быть штрих-код, во второй цена','Внимание!',MB_ICONINFORMATION);
 if OpenDialog1.Execute then
  begin
   try
    try
      ExcelApp := CreateOleObject('Excel.Application');
    except
      raise Exception.Create('Ощибка запуска Excel');
    end;
    ExcelApp.Workbooks.Open(OpenDialog1.FileName);
    ExcelSheet := ExcelApp.Workbooks[1].WorkSheets[1];
    ExcelSheet.Cells.SpecialCells(xlCellTypeLastCell).Activate;
    x := ExcelApp.ActiveCell.Row;
    y := 2; //ExcelApp.ActiveCell.Column;
    MyMass := ExcelApp.Range['A1', ExcelApp.Cells.Item[X, Y]].Value;
    ExcelApp.Quit;
   finally
    ExcelApp := Unassigned;
    ExcelSheet := Unassigned;
   end;

  { for i:=1 to x do
    for j:=1 to y do
     ShowMessage(MyMass[i,j]);     }
   try
   ColnPriceNo:=SelectOneColnPrice(' (ColnPriceNo >=0) and (ColnPriceNo in (select ColnPrice from SetPriceColnPrice where DocNo='+fmSetPrice.quSetPriceDocNo.asString+')) ');
   if ColnPriceNo = -100 then
    begin
     ShowMessage('Не выбрана колонка цены');
     exit;
    end;

   spSetPrice.DisableControls;
   for i:=1 to x do
    begin
        spSetPrice.First;
        IsAbsent:= true;
        while not spSetPrice.Eof do
         begin
          TempStr:= AnsiReplaceStr(spSetPrice.FieldByname('BarCode').asString, '.', '');
          if TempStr = MyMass[i,1] then
           begin
            spSetPrice.Edit;
            spSetPrice.FieldByName(IntToStr(ColnPriceNo)).AsString:= AnsiReplaceStr(MyMass[i,2],'.',',');
            spSetPrice.Post;
            IsAbsent:= false;
           end;
          spSetPrice.Next;
         end;
        if IsAbsent then
         begin
          quWork2.Close;
          quWork2.SQL.Clear;
          quWork2.SQL.Add('INSERT INTO SetPriceD(DocNo,TovarNo,ColnPriceNo) '+
                          'SELECT :DocNo,TovarNo,ColnPrice FROM Tovar join SetPriceColnPrice SPCP on (SPCP.DocNo=:DocNo and SPCP.ColnPrice >= 0 ) '+
                          ' WHERE REPLACE(BarCode,''.'','''')= :BarCode');
          quWork2.ParamByName('DocNo').AsInteger:= fmSetPrice.quSetPriceDocNo.AsInteger;
       //   quWork2.ParamByName('ColnPriceNo').AsInteger:= ColnPriceNo;
       //   quWork2.ParamByName('Price').AsCurrency:=StrToFloat(MyMass[i,2]) ;
          quWork2.ParamByName('BarCode').AsString:=MyMass[i,1] ;
          quWork2.ExecSQL;

          quWork2.Close;
          quWork2.SQL.Clear;
          quWork2.SQL.Add('UPDATE SetPriceD SET Price= :Price '+
                          'FROM SetPriceD join Tovar on (SetPriceD.TovarNo=Tovar.TovarNo and SetPriceD.DocNo=:DocNo and SetPriceD.ColnPriceNo= :ColnPriceNo  ) '+
                          ' WHERE REPLACE(Tovar.BarCode,''.'','''')= :BarCode');
          quWork2.ParamByName('DocNo').AsInteger:= fmSetPrice.quSetPriceDocNo.AsInteger;
          quWork2.ParamByName('ColnPriceNo').AsInteger:= ColnPriceNo;
          quWork2.ParamByName('Price').AsCurrency:=StrToFloat(MyMass[i,2]) ;
          quWork2.ParamByName('BarCode').AsString:=MyMass[i,1] ;
          quWork2.ExecSQL;

         end;

    end;
   finally

    spSetPrice.Close;
    spSetPrice.ParamByName('@DocNo').AsInteger:=fmSetPrice.quSetPriceDocNo.AsInteger;
    spSetPrice.Open;
    spSetPrice.EnableControls;
    quWork2.Close;
   end;
  end;

end;

procedure TfmEditSetPrice.acPereocenkaExecute(Sender: TObject);
var DocNo :integer;
begin
 if Application.MessageBox('Выполнить переоценку? Отменить изменения цены будет невозможно','Переоценка', MB_ICONWARNING or MB_YESNO or MB_DEFBUTTON2)=IDYES then
  begin
   try
   spPereocenka.Close;
   spPereocenka.ParamByName('@DocNo').AsInteger:= fmSetPrice.quSetPriceDocNo.AsInteger;
   spPereocenka.ParamByName('@UserNo').AsInteger:= data.UserNo;
   spPereocenka.ExecProc;

   except
     on E: Exception do
      begin
       Application.MessageBox(PChar(E.Message+chr(13)+'Переоценка не выполнена'),'Ошибка!',MB_OK+MB_ICONERROR);
       exit;
      end; 
   end;
   Application.MessageBox('Переоценка выполнена','Сообщение',MB_OK+MB_ICONINFORMATION);

   DocNo:= fmSetPrice.quSetPriceDocNo.AsInteger;
 //  fmEditSetPrice.ModalResult:=mrOK;
   fmSetPrice.quSetPrice.Close;
   fmSetPrice.quSetPrice.Open;
   fmSetPrice.quSetPrice.Locate('DocNo',DocNo,[]);
  end;

end;

procedure TfmEditSetPrice.acPereocenkaUpdate(Sender: TObject);
begin
 ToolButton5.Enabled := fmSetPrice.quSetPriceIsReady.AsBoolean;
end;

procedure TfmEditSetPrice.ToolButton6Click(Sender: TObject);
begin
 SaveDialog1.FileName := 'План переоценки № '+fmSetPrice.quSetPriceDocNo.AsString+' от '+fmSetPrice.quSetPriceDateDoc.asString +'.xls';
 if SaveDialog1.Execute then
  SaveDBGridEhToExportFile(TDBGridEhExportAsXLS,DBGridEh1,SaveDialog1.FileName,True);
end;

end.
