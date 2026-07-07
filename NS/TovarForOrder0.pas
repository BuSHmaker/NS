unit TovarForOrder0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl,
  ExtCtrls, Buttons, StdCtrls, Mask, ToolEdit, CurrEdit, Menus, ActnList,
  ImgList;

type
  TfmTovarForOrder = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    quTovar: TRxQuery;
    dsTovar: TDataSource;
    quTovarVidName: TStringField;
    quTovarNameTovar: TStringField;
    quTovarKolOst: TBCDField;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quTovarTovarNo: TSmallintField;
    quTovarCompanyNo: TSmallintField;
    quTovarPrice0: TBCDField;
    quTovarPrice1: TBCDField;
    quTovarPrice2: TBCDField;
    quTovarPrice3: TBCDField;
    quTovarPrice4: TBCDField;
    quTovarPrice5: TBCDField;
    quTovarPrice6: TBCDField;
    quTovarPrice7: TBCDField;
    quTovarPrice8: TBCDField;
    CoolBar1: TCoolBar;
    ToolBar2: TToolBar;
    ImageList1: TImageList;
    ActionList1: TActionList;
    acFilterOnlyOstatok: TAction;
    quTovarKolB: TBCDField;
    quTovarKolW: TBCDField;
    quTovarCompanyName: TStringField;
    UpdateSQL1: TUpdateSQL;
    SpeedButton1: TSpeedButton;
    quTaraToTovar: TQuery;
    quTaraToTovarTaraExists: TBooleanField;
    quTovarKolPerPak: TBCDField;
    quTovarTip: TSmallintField;
    quTovarSurPrice0: TBCDField;
    quTovarSurPrice1: TBCDField;
    quTovarSurPrice2: TBCDField;
    quTovarSurPrice3: TBCDField;
    quTovarSurPrice4: TBCDField;
    quTovarSurPrice5: TBCDField;
    quTovarSurPrice6: TBCDField;
    quTovarSurPrice7: TBCDField;
    quTovarSurPrice8: TBCDField;
    quTovarKolHold: TBCDField;
    quTovarKolHoldShop: TBCDField;
    quTovarNotBuy: TBooleanField;
    quTovarAvgPriceIn: TBCDField;
    quTovarPrice9: TBCDField;
    quTovarPrice10: TBCDField;
    quTovarPrice11: TBCDField;
    quTovarPrice12: TBCDField;
    quTovarPrice13: TBCDField;
    quTovarSurPrice9: TBCDField;
    quTovarSurPrice10: TBCDField;
    quTovarSurPrice11: TBCDField;
    quTovarSurPrice12: TBCDField;
    quTovarSurPrice13: TBCDField;
    quTovarPrice14: TBCDField;
    quTovarSurPrice14: TBCDField;
    quTovarPrice15: TBCDField;
    quTovarSurPrice15: TBCDField;
    quTovarPrice16: TBCDField;
    quTovarSurPrice16: TBCDField;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    quTovarOldPoz: TBooleanField;
    Edit1: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure quTovarAfterInsert(DataSet: TDataSet);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure SpeedButton1Click(Sender: TObject);
    procedure bbCancelClick(Sender: TObject);
    procedure RxDBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure RadioButton4Click(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    SearchString:string;
  public
    { Public declarations }
  end;

type
  PRetTovarForOrder=^TRetTovarForOrder;
  TRetTovarForOrder=record
    TovarNo   :SmallInt;
    NameTovar :string;
    KolW      :Double;
    KolB      :Double;
    PriceOut  :Double;
    SurPrice  :Double;
    ColnPrice :SmallInt;
    TaraExist :boolean;
    TovarTip  :SmallInt;
end;

var
  fmTovarForOrder: TfmTovarForOrder;
  function TovarForOrder(PostNo,ServiceNo,SkladNo:Integer):TList;
implementation

uses data, Utils, EditOrder0, IniFiles;

{$R *.DFM}
function TovarForOrder(PostNo,ServiceNo,SkladNo:Integer):TList;
var
 P:PRetTovarForOrder;
 ini:TIniFile;
 CountColumnOrder:integer;
begin
 fmTovarForOrder:=TfmTovarForOrder.Create(Application);

 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 CountColumnOrder:= Ini.ReadInteger('Options','CountColumnOrder',2);
 Ini.Free;
 if Data.SotrudNoForOrder <> 0 then
  if CountColumnOrder <> 2 then
   fmTovarForOrder.RxDBGrid1.Columns[3].Visible := false;

 Result:=TList.Create;
 try
 with fmTovarForOrder do
  begin
   if ServiceNo=1 then
    quTovar.MacroByName('_where').AsString:='Company.ToPrice=1'
   else
    quTovar.MacroByName('_where').AsString:='0=0';

   if SkladNo > 0 then
     begin
      quTovar.MacroByName('_where').AsString:=quTovar.MacroByName('_where').AsString+
        'and Ostatok.SkladNo=:SkladNo';
      quTovar.Prepare;
      quTovar.ParamByName('SkladNo').AsInteger := SkladNo;
     end;

   if Data.SotrudNoForOrder <> 0 then
    begin
     quTovar.MacroByName('_where').AsString:=quTovar.MacroByName('_where').AsString+
     ' and Tovar.TovarNo in (select TovarNo from Tovar, CompanyToGroupSotrud, Sotrud  '+
                          '  where Tovar.CompanyNo = CompanyToGroupSotrud.CompanyNo   '+
                          '    and CompanyToGroupSotrud.GroupSotrudNo = Sotrud.GroupNo'+
                          '    and Sotrud.SotrudNo = '+IntToStr(Data.SotrudNoForOrder)+')';
    end;

   quTovar.Open;
//   quTovar.Filtered:=fmTovarForOrder.SpeedButton1.Down;
   RadioButton1.Checked:= true;
   if fmTovarForOrder.ShowModal=mrOk then
    begin

     quTovar.DisableControls;
     quTovar.Filtered:=False;
     quTovar.First;
     while not quTovar.Eof do
      begin
       if (quTovarKolB.AsCurrency<>0) or
          (quTovarKolW.AsCurrency<>0) then
        begin
         New(P);
         quTaraToTovar.ParamByName('TovarNo').AsInteger:=quTovarTovarNo.AsInteger;
         quTaraToTovar.Open;

         P^.TovarNo:=quTovarTovarNo.AsInteger;
         P^.NameTovar:=quTovarNameTovar.AsString;
         dmDataModule.spGetPriceOutForPost.ParamByName('@CompanyNo').AsInteger:=quTovarCompanyNo.AsInteger;
         dmDataModule.spGetPriceOutForPost.ParamByName('@PostNo').AsInteger:=PostNo;
         dmDataModule.spGetPriceOutForPost.Open;
         P^.ColnPrice:=dmDataModule.spGetPriceOutForPostColnPrice.AsInteger;
         if P^.ColnPrice=-1 then //вх. цена
          begin
           P^.PriceOut:=quTovar.FieldByName('AvgPriceIn').AsCurrency;
           P^.SurPrice:=quTovar.FieldByName('AvgPriceIn').AsCurrency;
          end
         else
          begin
           P^.PriceOut:=quTovar.FieldByName('PRICE'+dmDataModule.spGetPriceOutForPostColnPrice.AsString).AsFloat;
           P^.SurPrice:=quTovar.FieldByName('SURPRICE'+dmDataModule.spGetPriceOutForPostColnPrice.AsString).AsFloat;
          end;
         dmDataModule.spGetPriceOutForPost.Close;
         P^.KolW:=quTovarKolW.AsCurrency;
         P^.KolB:=quTovarKolB.AsCurrency;
         P^.TaraExist:=quTaraToTovarTaraExists.AsBoolean;
         P^.TovarTip:=quTovarTip.AsInteger;
         Result.Add(P);
         quTaraToTovar.Close;
        end;
       quTovar.Next;
      end;
    end;
  end;
 finally
 fmTovarForOrder.Close;
 fmTovarForOrder.Free;
 end;
end;

procedure TfmTovarForOrder.FormCreate(Sender: TObject);
begin
 RxDBGrid1.Col:=1;
 SpeedButton1.Down:=False;
 SpeedButton1Click(Sender);
end;

procedure TfmTovarForOrder.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             SearchString:='';
             quTovar.Next;
            end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmTovarForOrder.FormShow(Sender: TObject);
begin
 RxDBGrid1.SetFocus;
 RxDBGrid1.Columns[2].ReadOnly := fmEditOrder.RxDBGrid1.Columns[3].ReadOnly;
 RxDBGrid1.Columns[3].ReadOnly := fmEditOrder.RxDBGrid1.Columns[5].ReadOnly;
end;

procedure TfmTovarForOrder.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var
 Found:boolean;
begin
 if (not RxDBGrid1.Columns[RxDBGrid1.Col-1].ReadOnly) then
  begin
   if (Key in Data.SearchSetWithoutDigits) then
    begin
     SearchString:=SearchString+Key;
     Key:=chr(0);
     if not RxDBGrid1.DataSource.DataSet.Locate('NameTovar',SearchString,[loCaseInsensitive,loPartialKey]) then
      SearchString:=Copy(SearchString,1,Length(SearchString)-1);
    end
  end
 else
  begin
   if (Key in Data.SearchSet)  then
    begin
     SearchString:=SearchString+Key;
     Key:=chr(0);
     try
     Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
     except
     Found:=False;
     end;
     if (not Found) and
        (RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString) then
      SearchString:=Copy(SearchString,1,Length(SearchString)-1);
    end;
  end;
end;

procedure TfmTovarForOrder.quTovarAfterInsert(DataSet: TDataSet);
begin
 quTovar.Cancel;
end;

procedure TfmTovarForOrder.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
type
 PRecOrder=^TRecOrder;
 TRecOrder=record
  TovarNo    : SmallInt;
  KolW       : Double;
  KolB       : Double;
end;

var
 TovarNo:SmallInt;
 ListOrder:TList;
 i:integer;
 P:PRecOrder;
begin
 TovarNo:=quTovarTovarNo.AsInteger;
 ListOrder:=TList.Create;
 try
 quTovar.DisableControls;
 quTovar.First;
 while not quTovar.Eof do
  begin
   if (quTovarKolB.AsCurrency<>0) or
      (quTovarKolW.AsCurrency<>0) then
    begin
     New(P);
     P^.TovarNo:=quTovarTovarNo.AsInteger;
     P^.KolB:=quTovarKolB.AsCurrency;
     P^.KolW:=quTovarKolW.AsCurrency;
     ListOrder.Add(P);
    end;
   quTovar.Next;
  end;

 quTovar.Close;
 case ACol of
  0:quTovar.MacroByName('_order').AsString:='Tovar.TovarNo';
  1:quTovar.MacroByName('_order').AsString:='Tovar.NameTovar';
  5:quTovar.MacroByName('_order').AsString:='Company.CompanyName,VidTov.VidName,Tovar.NameTovar';
  8:quTovar.MacroByName('_order').AsString:='VidTov.VidName,Company.CompanyName,Tovar.NameTovar';
 end;
 quTovar.Open;
 for i:=0 to ListOrder.Count-1 do
  begin
   if quTovar.Locate('TovarNo',PRecOrder(ListOrder[i])^.TovarNo,[]) then
    begin
     quTovar.Edit;
     quTovarKolB.AsCurrency:=PRecOrder(ListOrder[i])^.KolB;
     quTovarKolW.AsCurrency:=PRecOrder(ListOrder[i])^.KolW;
     quTovar.Post;
    end;
   FreeMem(PRecOrder(ListOrder[i]));
  end;
 finally
 ListOrder.Free;
 quTovar.Locate('TovarNo',TovarNo,[]);
 quTovar.EnableControls;
 end
end;

procedure TfmTovarForOrder.SpeedButton1Click(Sender: TObject);
begin
 if SpeedButton1.Down then
  begin
   quTovar.Filtered:=False;
   quTovar.Filter:='KolOst>0';
   quTovar.Filtered:=True;
  end
 else
  begin
   quTovar.Filtered:=False;
   quTovar.Filter:='(NotBuy = 0) or (KolOst>0)';
   quTovar.Filtered:=True;
  end;
end;

procedure TfmTovarForOrder.bbCancelClick(Sender: TObject);
var
 i:integer;
begin
 i:=Application.MessageBox('Сохранить заказ?','Заказ',MB_YESNOCANCEL);
 case i of
  ID_YES:begin
          fmTovarForOrder.Close;
          fmTovarForOrder.ModalResult:=mrOk;
         end;
  ID_NO:begin
          fmTovarForOrder.Close;
          fmTovarForOrder.ModalResult:=mrCancel;
         end;
 end;
end;

procedure TfmTovarForOrder.RxDBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
 CellBorder(1,RxDBGrid1,Rect);
end;

procedure TfmTovarForOrder.RadioButton1Click(Sender: TObject);
begin
 if RadioButton1.Checked then
  begin
   quTovar.Filtered:=False;
   quTovar.Filter:='(OldPoz = 0) or (KolOst>0)';
   quTovar.Filtered:=True;
  end;
end;

procedure TfmTovarForOrder.RadioButton2Click(Sender: TObject);
begin
 if RadioButton2.Checked then
  begin
   quTovar.Filtered:=False;
   quTovar.Filter:='(NotBuy = 0) or (KolOst>0)';
   quTovar.Filtered:=True;
  end;
end;

procedure TfmTovarForOrder.RadioButton3Click(Sender: TObject);
begin
 if RadioButton3.Checked then
  begin
   quTovar.Filtered:=False;
   quTovar.Filter:='(KolOst>0)';
   quTovar.Filtered:=True;
  end;
end;

procedure TfmTovarForOrder.RadioButton4Click(Sender: TObject);
begin
 if RadioButton4.Checked then
   quTovar.Filtered:=False;
end;

procedure TfmTovarForOrder.Edit1KeyPress(Sender: TObject; var Key: Char);
type
 PRecOrder=^TRecOrder;
 TRecOrder=record
  TovarNo    : SmallInt;
  KolW       : Double;
  KolB       : Double;
end;
var
 TovarNo:SmallInt;
 ListOrder:TList;
 i:integer;
 P:PRecOrder;
 IDList: TStringList;
 ResultSQL: string;
begin
  if Key = #13 then
  begin
    Key := #0;
 TovarNo:=quTovarTovarNo.AsInteger;
 ListOrder:=TList.Create;
 try
 quTovar.DisableControls;
 quTovar.First;
 while not quTovar.Eof do
  begin
   if (quTovarKolB.AsCurrency<>0) or
      (quTovarKolW.AsCurrency<>0) then
    begin
     New(P);
     P^.TovarNo:=quTovarTovarNo.AsInteger;
     P^.KolB:=quTovarKolB.AsCurrency;
     P^.KolW:=quTovarKolW.AsCurrency;
     ListOrder.Add(P);
    end;
   quTovar.Next;
  end;

  IDList := TStringList.Create;
  try
    for i := 0 to ListOrder.Count - 1 do
    begin
      P := PRecOrder(ListOrder[i]);
      IDList.Add(IntToStr(P^.TovarNo));
      ResultSQL := IDList.CommaText;
    end;
  finally
    IDList.Free;
  end;
    quTovar.Close;

     if Trim(Edit1.Text) = '' then
     quTovar.MacroByName('_where').AsString:='Company.ToPrice=1'
    //  quTovar.ParamByName('search_ID').AsString := ResultSQL
  //    quTovar.ParamByName('search_text').AsString := '%'
    else
      begin
      if ListOrder.Count > 0 then
      quTovar.MacroByName('_where').AsString:='(Company.ToPrice=1 and Tovar.NameTovar like '+QuotedStr('%'+Edit1.Text+'%')+') OR Tovar.TovarNo IN ('+ResultSQL+')'
    // quTovar.ParamByName('search_text').AsString := '%'+Edit1.Text+'%';
      else
        quTovar.MacroByName('_where').AsString:='Company.ToPrice=1 and Tovar.NameTovar like '+QuotedStr('%'+Edit1.Text+'%');
      end;
 quTovar.Open;
 for i:=0 to ListOrder.Count-1 do
  begin
   if quTovar.Locate('TovarNo',PRecOrder(ListOrder[i])^.TovarNo,[]) then
    begin
     quTovar.Edit;
     quTovarKolB.AsCurrency:=PRecOrder(ListOrder[i])^.KolB;
     quTovarKolW.AsCurrency:=PRecOrder(ListOrder[i])^.KolW;
     quTovar.Post;
    end;
   FreeMem(PRecOrder(ListOrder[i]));
  end;
 finally
 ListOrder.Free;
 quTovar.Locate('TovarNo',TovarNo,[]);
 quTovar.EnableControls;
 end;
end;
end;

end.
