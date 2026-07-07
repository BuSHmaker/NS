{$A+,B-,C+,D+,E-,F-,G+,H+,I+,J+,K-,L+,M-,N+,O+,P+,Q-,R-,S-,T-,U-,V+,W-,X+,Y+,Z1}
{$MINSTACKSIZE $00004000}
{$MAXSTACKSIZE $00100000}
{$IMAGEBASE $00400000}
{$APPTYPE GUI}
unit EditOrder0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Buttons,
  Mask, DBCtrls, RxDBComb, IniFiles, ImgList, ComCtrls, ToolWin, ActnList,
  Menus, ADODB, frxClass, frxDBSet, RxQuery, DBSumLst ;

type
  TfmEditOrder = class(TForm)
    Panel1: TPanel;
    RxDBGrid1: TRxDBGrid;
    quOrderD1: TQuery;
    dsOrderD: TDataSource;
    quOrderD1NaklNo: TIntegerField;
    quOrderD1RasNo: TSmallintField;
    quOrderD1TovarNo: TSmallintField;
    quOrderD1Kol: TBCDField;
    quOrderD1NameTovar: TStringField;
    deNom: TDBEdit;
    deDate: TDBEdit;
    deName: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    UpdateOrderD: TUpdateSQL;
    lcNameBuh: TDBLookupComboBox;
    Label4: TLabel;
    quOrderD1ColnPrice: TBCDField;
    quOrderD1ColnPriceName: TStringField;
    quOrderD1KolToNakl: TBCDField;
    quOrderD1PriceOut: TBCDField;
    deSummaOut: TDBEdit;
    Label5: TLabel;
    lcServiceName: TDBLookupComboBox;
    Label6: TLabel;
    CoolBar1: TCoolBar;
    ImageList1: TImageList;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acPrint: TAction;
    ToolButton2: TToolButton;
    acToNakl: TAction;
    ToolButton3: TToolButton;
    acExit: TAction;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    acCloseOpenOrder: TAction;
    quOrderD1KolB: TBCDField;
    quOrderD1KolToNaklB: TBCDField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    DBText1: TDBText;
    deSpravka: TDBEdit;
    Label7: TLabel;
    lcSotrudName: TDBLookupComboBox;
    Label8: TLabel;
    deUserName: TDBEdit;
    Label9: TLabel;
    deSummaOutB: TDBEdit;
    Label10: TLabel;
    quOrderD1TovarTip: TSmallintField;
    Label11: TLabel;
    quOrderD1SurPrice: TBCDField;
    PopupMenu2: TPopupMenu;
    N3: TMenuItem;
    N4: TMenuItem;
    ToolButton6: TToolButton;
    quTaraToTovar: TQuery;
    quTaraToTovarTaraExists: TBooleanField;
    quTovar: TQuery;
    quTovarTovarNo: TSmallintField;
    quTovarNameTovar: TStringField;
    quTovarNameCash: TStringField;
    quTovarEdIzm: TStringField;
    quTovarVidNo: TSmallintField;
    quTovarCompanyNo: TSmallintField;
    quTovarKolPerPak: TBCDField;
    quTovarLiters: TBCDField;
    quTovarMonVidNo: TSmallintField;
    quTovarTaraNo: TSmallintField;
    quTovarTip: TSmallintField;
    quTovarBarCode: TStringField;
    quTovarMonVidNoTobaco: TSmallintField;
    quTovarKolPerPakCigaret: TSmallintField;
    quTovarWeight: TBCDField;
    quTovarNotBuy: TBooleanField;
    quTovarPointNo: TSmallintField;
    quTovarSectionNo: TSmallintField;
    quTovarKolHoldShop: TBCDField;
    quTovarTipNDS: TSmallintField;
    quTovarPrice0: TBCDField;
    quTovarPrice1: TBCDField;
    quTovarPrice2: TBCDField;
    quTovarPrice3: TBCDField;
    quTovarPrice4: TBCDField;
    quTovarPrice5: TBCDField;
    quTovarPrice6: TBCDField;
    quTovarPrice7: TBCDField;
    quTovarPrice8: TBCDField;
    quTovarSurPrice0: TBCDField;
    quTovarSurPrice1: TBCDField;
    quTovarSurPrice2: TBCDField;
    quTovarSurPrice3: TBCDField;
    quTovarSurPrice4: TBCDField;
    quTovarSurPrice5: TBCDField;
    quTovarSurPrice6: TBCDField;
    quTovarSurPrice7: TBCDField;
    quTovarSurPrice8: TBCDField;
    quTovarPercent1: TBCDField;
    quTovarPercent2: TBCDField;
    quTovarPercent4: TBCDField;
    quTovarPercent6: TBCDField;
    quTovarPercent7: TBCDField;
    quTovarPercent8: TBCDField;
    quTovarLastPriceIn: TBCDField;
    quTovarAvgPriceIn: TBCDField;
    quTovarTimeLife: TBCDField;
    quTovarKolHold: TBCDField;
    OpenDialog: TOpenDialog;
    acOpenXML: TAction;
    StatusBar1: TStatusBar;
    acPrintCheckSklad: TAction;
    N5: TMenuItem;
    ToolBar2: TToolBar;
    acPrintOrderFull: TAction;
    frxDBOrderD: TfrxDBDataset;
    quWork: TQuery;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    deDateOpl1: TDBEdit;
    deDateOpl2: TDBEdit;
    Label12: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    Label13: TLabel;
    quOstatok: TRxQuery;
    quOstatokTovarNo: TSmallintField;
    quOstatokKolOstatok: TBCDField;
    quOrderD1Ostatok: TFloatField;
    imKPK: TImage;
    quOrderD1KolHoldShop: TBCDField;
    frxDBOrderM: TfrxDBDataset;
    frxReport1: TfrxReport;
    DBSumList1: TDBSumList;
    quOrderD1SumOst: TFloatField;
    quOrderD1SumOstB: TFloatField;
    edSumOst: TEdit;
    edSumOstB: TEdit;
    Label14: TLabel;
    Button1: TButton;
    spGetDayDelay: TStoredProc;
    spGetDayDelayDayDelayBank: TSmallintField;
    spGetDayDelayDayDelayKASSA: TSmallintField;
    ToolButton7: TToolButton;
    quOrderD: TRxQuery;
    quOrderDNaklNo: TIntegerField;
    quOrderDRasNo: TSmallintField;
    quOrderDTovarNo: TSmallintField;
    quOrderDKol: TBCDField;
    quOrderDColnPrice: TBCDField;
    quOrderDKolToNakl: TBCDField;
    quOrderDPriceOut: TBCDField;
    quOrderDKolB: TBCDField;
    quOrderDKolToNaklB: TBCDField;
    quOrderDTovarTip: TSmallintField;
    quOrderDSurPrice: TBCDField;
    quOrderDNameTovar: TStringField;
    quOrderDKolHoldShop: TBCDField;
    quOrderDColnPriceName: TStringField;
    quOrderDSumOst: TCurrencyField;
    quOrderDSumOstB: TCurrencyField;
    quOrderDOstatok: TFloatField;
    quOrderDKolPerPak: TBCDField;
    acSetZeroOst: TAction;
    acSelZeroOstLessPak: TAction;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    quTovarPercent0: TBCDField;
    quTovarPercent3: TBCDField;
    quTovarPercent5: TBCDField;
    quTovarPrice9: TBCDField;
    quTovarSurPrice9: TBCDField;
    quTovarPercent9: TBCDField;
    quTovarPrice10: TBCDField;
    quTovarSurPrice10: TBCDField;
    quTovarPercent10: TBCDField;
    quTovarPrice11: TBCDField;
    quTovarSurPrice11: TBCDField;
    quTovarPercent11: TBCDField;
    quTovarPrice12: TBCDField;
    quTovarSurPrice12: TBCDField;
    quTovarPercent12: TBCDField;
    quTovarPrice13: TBCDField;
    quTovarSurPrice13: TBCDField;
    quTovarPercent13: TBCDField;
    quTovarPrice14: TBCDField;
    quTovarSurPrice14: TBCDField;
    quTovarPercent14: TBCDField;
    quTovarPrice15: TBCDField;
    quTovarSurPrice15: TBCDField;
    quTovarPercent15: TBCDField;
    quTovarPrice16: TBCDField;
    quTovarSurPrice16: TBCDField;
    quTovarPercent16: TBCDField;
    ADOTZakaz1: TADOQuery;
    ADOTZakaz1FirmNo: TSmallintField;
    ADOTZakaz1AddressNo: TSmallintField;
    ADOTZakaz1Buh: TSmallintField;
    ADOTZakaz1TovarNo: TSmallintField;
    ADOTZakaz1KolB: TBCDField;
    ADOTZakaz1Kol: TBCDField;
    cbLocked: TDBCheckBox;
    procedure Panel1Exit(Sender: TObject);
    procedure deNameEnter(Sender: TObject);
    procedure deNameDblClick(Sender: TObject);
    procedure deNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure AppendToOrderD;
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acToNaklExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure Action1Execute(Sender: TObject);
    procedure acCloseOpenOrderExecute(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acOpenXMLExecute(Sender: TObject);
    procedure acPrintCheckSkladExecute(Sender: TObject);
    procedure acPrintOrderFullExecute(Sender: TObject);
    procedure DBSumList1AfterRecalcAll(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Panel4Click(Sender: TObject);
    procedure Panel3Click(Sender: TObject);
    procedure quOrderDAfterPost(DataSet: TDataSet);
    procedure quOrderDBeforeDelete(DataSet: TDataSet);
    procedure quOrderDBeforePost(DataSet: TDataSet);
    procedure quOrderDCalcFields(DataSet: TDataSet);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure acSetZeroOstExecute(Sender: TObject);
    procedure acSelZeroOstLessPakExecute(Sender: TObject);
    procedure quOrderDBeforeInsert(DataSet: TDataSet);
    procedure cbLockedClick(Sender: TObject);

  private
    { Private declarations }
    SearchString:string;
    EnableEditOrder, CloseDay, IsAgent :boolean;
    procedure RefreshActiveOrder;
    procedure SetZeroOrder(TypeCheck: Byte);
    function CheckOrderToZero(TypeCheck:Byte):Boolean;
  public
    procedure LockOrder;
    { Public declarations }
  end;

var
  fmEditOrder: TfmEditOrder;
  procedure EditOrder;
implementation

uses OrderM0, post, Ostatok, qrSchet1, data, TovarForOrder0, PostForRashod0,
  MakeNaklRFromOrder0, ComPort0, SelectItem0, zrCheckSklad0, IUtils, NaklNDS2011;

{$R *.DFM}
function SetDiscountCardNo(S:string):integer;forward;

procedure EditOrder;
var
 Ini:TIniFile;
// ReceiveThread:TReceiveThread;
begin
 fmEditOrder:=TfmEditOrder.Create(Application);
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 InitComPort(Ini.ReadInteger('BarCode','Port',1),Ini.ReadInteger('BarCode','Baud',9600));
// Ini.Free;

 //------ Заблокировать кнопки "В накладную" и "+/-", если заказ на возврат -------------
 if (fmOrderM.quOrderMIsRet.AsBoolean) then
  begin
   fmEditOrder.ToolButton2.Enabled := false;
   fmEditOrder.ToolButton4.Enabled := false;
  end;

 // -------- возможность пользователя создавать (редактировать) заказы -------------------
 fmEditOrder.EnableEditOrder:= not data.GetUserEnableLockOrder;
 if (fmOrderM.quOrderM.State=dsInsert) and (not fmEditOrder.EnableEditOrder) then begin
   ShowMessage('Пользователю запрещено создавать заказы');
   exit;
 end;

 // ------- Заказы для торговых представителей -------------------------------------------
 fmEditOrder.IsAgent:=false;
 if (Data.SotrudNoForOrder <> 0) then
  begin
{   fmEditOrder.ToolButton2.Enabled := false;
   fmEditOrder.ToolButton4.Enabled := false;
   fmEditOrder.ToolButton1.Enabled := false;
   fmEditOrder.ToolButton6.Enabled := false;
   fmEditOrder.lcServiceName.Enabled:=false;}
   fmEditOrder.IsAgent:=true;
   if Ini.ReadInteger('Options','CountColumnOrder',2) <> 2 then
    begin
     fmEditOrder.RxDBGrid1.Columns[4].Visible := false;
     fmEditOrder.RxDBGrid1.Columns[5].Visible := false;
    end;
  end;
  Ini.Free;

 //----------------------------- закрыт ли день ------------------------------------------
  fmEditOrder.quWork.Close;
  fmEditOrder.quWork.SQL.Clear;
  fmEditOrder.quWork.SQL.Add('Select Closed From DaysM where DateDay=:DateDay');
  fmEditOrder.quWork.ParamByName('DateDay').AsDateTime:=fmOrderM.quOrderMDateNakl.AsDateTime;
  fmEditOrder.quWork.Open;
  if fmEditOrder.quWork.FieldValues['Closed'] = true then
   begin
    fmEditOrder.CloseDay := true;
    if (fmOrderM.quOrderM.State=dsInsert) then begin
     ShowMessage('День закрыт');
     exit;
    end
   end
  else
    fmEditOrder.Closeday:= false;

//==========================================================================================

// ReceiveThread:=TReceiveThread.Create(True);
 try
// ReceiveThread.Priority:=tpIdle;
// ReceiveThread.P:=SetDiscountCardNo;
// ReceiveThread.Resume;
 with fmEditOrder do
  begin
   LockOrder;
   quOrderD.ParamByName('NaklNo').AsInteger:=fmOrderM.quOrderMNaklNo.AsInteger;
   quOrderD.Open;
   if fmOrderM.quOrderMSkladNo.AsInteger > 0 then
      begin
        quOstatok.MacroByName('_where').AsString:=
            'Ostatok.SkladNo=:SkladNo';
        quOstatok.Prepare;
        quOstatok.ParamByName('SkladNo').AsInteger := fmOrderM.quOrderMSkladNo.AsInteger;
      end;
   quOstatok.Open;
   if fmOrderM.quOrderMSummaBonus.AsCurrency>0 then
      begin
       Label11.Caption := format('Сумма бонуса %.2n  Товара на подарок %.2n ',
                                [fmOrderM.quOrderMSummaBonus.AsCurrency,
                                 fmOrderM.quOrderMSummaSurprice.AsCurrency]);
       if fmOrderM.quOrderMSummaBonus.AsCurrency>fmOrderM.quOrderMSummaSurprice.AsCurrency then
        Label11.Font.Color:=clRed
       else
        Label11.Font.Color:=clWindowText;
       Label11.Visible:=True;
      end
     else
      Label11.Visible:=False;;
  if fmOrderM.quOrderMFromKPK.AsBoolean then fmEditOrder.imKPK.Visible := True
                                        else fmEditOrder.imKPK.Visible := False;

   if fmOrderM.quOrderM.State=dsInsert then fmEditOrder.ActiveControl:=deNom;
   RefreshActiveOrder;
   if fmEditOrder.ShowModal=mrOk then
    begin
     if (fmOrderM.quOrderM.State=dsInsert) and
        (quOrderD.IsEmpty) then
      fmOrderM.quOrderM.Cancel;

     if fmOrderM.quOrderM.State in [dsInsert,dsEdit] then
      fmOrderM.quOrderM.Post;
     if quOrderD.State in [dsInsert,dsEdit] then
      quOrderD.Post;
    end
   else
    begin
     if fmOrderM.quOrderM.State in [dsInsert,dsEdit] then
      fmOrderM.quOrderM.Cancel;
     if quOrderD.State in [dsInsert,dsEdit] then
      quOrderD.Cancel;
    end
  end;
 finally
// ReceiveThread.Terminate;
// ReceiveThread.Free;
 CloseComPort;
 fmEditOrder.quOstatok.Close;
 fmEditOrder.quOrderD.Close;
 fmEditOrder.Free;
 end;
end;

function SetDiscountCardNo(S:string):integer;
begin
 Result:=0;
 if Copy(S,1,6)='237241' then //дисконтная карта
  begin
   {fmRashodTov.quWork.SQL.Clear;
   fmRashodTov.quWork.SQL.Add('select Locked from DiscountCards where DiscountCardNo=:DiscountCardNo');
   fmRashodTov.quWork.ParamByName('DiscountCardNo').AsString:=Copy(S,8,5);
   fmRashodTov.quWork.Open;
   if fmRashodTov.quWork.IsEmpty then
    begin
     fmRashodTov.quWork.Close;
     ShowMessage('Нет такой карточки!');
     exit;
    end;
   if fmRashodTov.quWork.Fields[0].AsBoolean then
    begin
     fmRashodTov.quWork.Close;
     ShowMessage('Карточка заблокирована!');
     exit;
    end;
   fmRashodTov.quWork.Close;
   fmRashodTov.quNaklR.Edit;}
   fmOrderM.quOrderM.Edit;
   fmOrderM.quOrderMDiscountCardNo.AsString:=S;
  end;
end;


procedure TfmEditOrder.RefreshActiveOrder;
begin
 if (not CloseDay) and EnableEditOrder and (not IsAgent)  then
   AcToNakl.Enabled:=(not fmOrderM.quOrderMClosed.AsBoolean) and cbLocked.Checked ;
 if fmOrderM.quOrderMClosed.AsBoolean then
  begin
   acCloseOpenOrder.Caption:='Вкл.';
   acCloseOpenOrder.Hint:='Перевести в активный';
   acCloseOpenOrder.ImageIndex:=3;
  end
 else
  begin
   acCloseOpenOrder.Caption:='Выкл.';
   acCloseOpenOrder.Hint:='Перевести в неактивный';
   acCloseOpenOrder.ImageIndex:=4;
  end;
end;

procedure TfmEditOrder.Panel1Exit(Sender: TObject);
begin
 if fmOrderM.quOrderMPostNo.AsInteger=0 then
  begin
   deName.SetFocus;
   exit;
  end;
 if fmOrderM.quOrderM.State in [dsInsert,dsEdit] then
  begin
     fmOrderM.quOrderM.Post;
     quOstatok.Close;
     quOrderD.Close;
     if fmOrderM.quOrderMSkladNo.AsInteger <> -1 then
      begin
        quOstatok.MacroByName('_where').AsString:=
            'Ostatok.SkladNo=:SkladNo';
        quOstatok.Prepare;
        quOstatok.ParamByName('SkladNo').AsInteger := fmOrderM.quOrderMSkladNo.AsInteger;
      end
      else
      begin
        quOstatok.MacroByName('_where').AsString:='0=0';
        quOstatok.Prepare;
      end;
      quOstatok.Open;
      quOrderD.ParamByName('NaklNo').AsInteger:=fmOrderM.quOrderMNaklNo.AsInteger;
      quOrderD.Open;
  end;
end;

procedure TfmEditOrder.deNameEnter(Sender: TObject);
begin
 if fmOrderM.quOrderMPostNo.AsInteger=0 then
  deNameDblClick(Sender);
end;

procedure TfmEditOrder.deNameDblClick(Sender: TObject);
var
 RetPostForRashod:TRetPostForRashod;
begin
// if GetUserEnableLockOrder then Exit;
 RetPostForRashod:=PostForRashod(Data.SotrudNoForOrder);
 try
 if RetPostForRashod.PostNo<>0 then
  begin
   if not (fmOrderM.quOrderM.State in [dsInsert,dsEdit]) then
    fmOrderM.quOrderM.Edit;
   fmOrderM.quOrderMPostNo.AsInteger:=RetPostForRashod.PostNo;
   fmOrderM.quOrderMName.AsString:=RetPostForRashod.NamePost;
   fmOrderM.quOrderMAddressNo.AsInteger:=RetPostForRashod.AddressNo;
   fmOrderM.quOrderMSotrudNo.AsInteger:=RetPostForRashod.SotrudNo;
   fmOrderM.quOrderMAddress.AsString:=RetPostForRashod.Address;
// ---------- изменение колонок цен ---------------------  01.03.2013
   quTovar.Close;
   quOrderD.First;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT ISNULL(CompanyNo,0) CompanyNo FROM Tovar WHERE TovarNo = :TovarNo');
   quOrderD.DisableControls;

   while not quOrderD.Eof do
      begin
       quWork.ParamByName('TovarNo').AsInteger := quOrderDTovarNo.AsInteger;
       quWork.Open;
       quTovar.ParamByName('TovarNo').AsInteger:= quOrderDTovarNo.AsInteger;
       quTovar.Open;

       dmDataModule.spGetPriceOutForPost.ParamByName('@CompanyNo').AsInteger:=quWork.FieldValues['CompanyNo'];
       dmDataModule.spGetPriceOutForPost.ParamByName('@PostNo').AsInteger:=RetPostForRashod.PostNo;
       dmDataModule.spGetPriceOutForPost.Open;

       if not (quOrderD.State in [dsInsert,dsEdit]) then
         quOrderD.Edit;

       quOrderDColnPrice.AsInteger :=dmDataModule.spGetPriceOutForPostColnPrice.AsInteger;
       if (quOrderDColnPrice.AsInteger = -1) then
        quOrderDPriceOut.AsCurrency := quTovar.FieldByName('AvgPriceIn').AsCurrency
       else
        quOrderDPriceOut.AsCurrency :=quTovar.FieldByName('PRICE'+dmDataModule.spGetPriceOutForPostColnPrice.AsString).AsFloat;

       quTovar.Close;
       quWork.Close;
       quOrderD.Next;
       dmDataModule.spGetPriceOutForPost.Close;
      end;
   quOrderD.First;
// ---------------------------------------------------------  END 01.03.2013
  end;

 finally
  quTovar.Close;
  quWork.Close;
  dmDataModule.spGetPriceOutForPost.Close;
  quOrderD.EnableControls;
 end;
end;

procedure TfmEditOrder.deNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  deNameDblClick(Sender);
end;

procedure TfmEditOrder.AppendToOrderD;
var
 ListTovar:TList;
 i,TipTara:integer;
begin
// if ReadOnly then exit;
// if GetUserEnableLockOrder then Exit;
 ListTovar:=TovarForOrder(fmOrderM.quOrderMPostNo.AsInteger,fmOrderM.quOrderMServiceNo.AsInteger,fmOrderM.quOrderMSkladNo.AsInteger);
 quOrderD.DisableControls;
 quOrderD.AfterPost:=nil;
 try
 TipTara:=-1;
 for i:=0 to ListTovar.Count-1 do
  begin

   quOrderD.Append;
   if (PRetTovarForOrder(ListTovar[i])^.TaraExist) and (TipTara=-1) then
    begin
       repeat
       TipTara:=SelectItem('Укажите тип тары!',['Продажа тары (c НДС)','Возвратная']);
       until Tiptara<>-1;

       fmOrderM.quOrderM.Edit;
       case TipTara of
        0:fmOrderM.quOrderMTipTaraW.AsInteger:=3;
        1:fmOrderM.quOrderMTipTaraW.AsInteger:=1;
       end;
      fmOrderM.quOrderM.Post;
    end;

   quOrderDNameTovar.AsString:=PRetTovarForOrder(ListTovar[i])^.NameTovar;
   quOrderDTovarNo.AsInteger:=PRetTovarForOrder(ListTovar[i])^.TovarNo;

   quOrderDKol.AsCurrency:=PRetTovarForOrder(ListTovar[i])^.KolW;
   quOrderDKolToNakl.AsCurrency:=PRetTovarForOrder(ListTovar[i])^.KolW;

   quOrderDKolB.AsCurrency:=PRetTovarForOrder(ListTovar[i])^.KolB;
   quOrderDKolToNaklB.AsCurrency:=PRetTovarForOrder(ListTovar[i])^.KolB;

   quOrderDColnPrice.AsInteger:=PRetTovarForOrder(ListTovar[i])^.ColnPrice;
   quOrderDPriceOut.AsCurrency:=PRetTovarForOrder(ListTovar[i])^.PriceOut;
   quOrderDSurPrice.AsCurrency:=PRetTovarForOrder(ListTovar[i])^.SurPrice;
   quOrderDTovarTip.AsInteger:=PRetTovarForOrder(ListTovar[i])^.TovarTip;
   quOrderD.Post;

   FreeMem(PRetTovarForOrder(ListTovar[i]));
  end;
 finally
 quOrderD.AfterPost:=quOrderDAfterPost;
{ quOrderD.Edit;}
 if quOrderD.State in [dsEdit,dsInsert] then  quOrderD.Post
                                        else  quOrderDAfterPost(quOrderD);
 quOrderD.EnableControls;
 ListTovar.Free;
 end;
end;

procedure TfmEditOrder.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
// if GetUserEnableLockOrder then Exit;
 case Key of
  VK_INSERT:begin
             Key:=0;
             AppendToOrderD;
             if quOrderD.State=dsInsert then
              quOrderD.Cancel;
            end;
 end;
 SelectRowInRxDBGridKeyDown(RxDBGrid1, Key,  SearchString);
end;

procedure TfmEditOrder.RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if {((Key= VK_DOWN) or (Key = VK_INSERT))} (Key = VK_INSERT) and
    (quOrderD.State in [dsInsert]) then
  begin
   AppendToOrderD;
  end;
 if quOrderD.State=dsInsert then
  quOrderD.Cancel;
end;

procedure TfmEditOrder.acToNaklExecute(Sender: TObject);
var Info:TRInfoAddressPost ;
    ExistsBlock:boolean;
begin
// if GetUserEnableLockOrder then Exit;
   if fmOrderM.quOrderM.State in [dsInsert,dsEdit] then
     fmOrderM.quOrderM.Post;
   if quOrderD.State in [dsInsert,dsEdit] then
      quOrderD.Post;

  if ShowInfoDay(fmOrderM.quOrderMDateNakl.AsDateTime) then
   begin
     fmEditOrder.ActiveControl:=deDate;
     exit;
   end;
//  if CheckAllLocksForOrder(fmOrderM.quOrderMNaklNo.AsInteger) then Exit;
  if CheckAllLocksForOrderNew(fmOrderM.quOrderMNaklNo.AsInteger,0,0,50,true,Info,ExistsBlock) then Exit;


  if dmDataModule.ExistOrderInNaklR(fmOrderM.quOrderMNaklNo.AsInteger) then
      if Application.MessageBox('Накладные из этого заказа уже были созданы. Создать еще?','Создание накладной',MB_YESNO or MB_DEFBUTTON2)<>IDYES then Exit;
   fmOrderM.quOrderM.Edit;
   fmOrderM.quOrderMClosed.AsBoolean:=MakeNaklRFromOrder(fmOrderM.quOrderMNaklNo.AsInteger,false);
   fmOrderM.quOrderM.Post;
   RefreshActiveOrder;
end;

procedure TfmEditOrder.acExitExecute(Sender: TObject);
begin
 fmEditOrder.Close;
 fmEditOrder.ModalResult:=mrOk;
end;

procedure TfmEditOrder.Action1Execute(Sender: TObject);
begin
 fmEditOrder.Close;
end;

procedure TfmEditOrder.acCloseOpenOrderExecute(Sender: TObject);
begin
 fmOrderM.quOrderM.Edit;
 fmOrderM.quOrderMClosed.AsBoolean:=not fmOrderM.quOrderMClosed.AsBoolean;
 fmOrderM.quOrderM.Post;
 RefreshActiveOrder;
end;

procedure TfmEditOrder.N1Click(Sender: TObject);
begin
// if GetUserEnableLockOrder then Exit;
 AppendToOrderD;
end;

procedure TfmEditOrder.N2Click(Sender: TObject);
begin
if not (quOrderD.State in [dsEdit,dsInsert]) then
 begin
//  if GetUserEnableLockOrder then Exit;
//  if ReadOnly then exit;
  if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
   quOrderD.Delete;
 end;
end;

procedure TfmEditOrder.PopupMenu1Popup(Sender: TObject);
begin
 N2.Enabled := not quOrderD.IsEmpty ;
end;

procedure TfmEditOrder.acPrintExecute(Sender: TObject);
begin
// PrintSchet1(fmOrderM.quOrderMNaklNo.AsInteger);
 PrintSchetFromOrder(fmOrderM.quOrderMNaklNo.AsInteger);
end;

procedure TfmEditOrder.acOpenXMLExecute(Sender: TObject);
//var
// RetPostForRashod:TRetPostForRashod;
// TipTara:integer;
begin
{ Загрузку заказа из XML перенес в список заказов    07.11.2015
//with dmDataModule do
try
if OpenDialog.Execute then
  begin
  dmDataModule.ADOConnection.Open;
  ADOTZakaz1.Close;
  ADOTZakaz1.LoadFromFile(OpenDialog.FileName);

  RetPostForRashod:=PostForRashodOnPostNo(ADOTZakaz1FirmNo.AsInteger);
  RetPostForRashod.AddressNo := ADOTZakaz1AddressNo.AsInteger;
  if RetPostForRashod.PostNo<>0 then
    begin
         fmOrderM.quOrderM.Insert;
         fmOrderM.quOrderMFromKPK.AsBoolean := True;
         fmOrderM.quOrderMPostNo.AsInteger:=RetPostForRashod.PostNo;
         fmOrderM.quOrderMName.AsString:=RetPostForRashod.NamePost;
         fmOrderM.quOrderMAddressNo.AsInteger:=ADOTZakaz1AddressNo.asInteger;
         fmOrderM.quOrderMSotrudNo.AsInteger:=RetPostForRashod.SotrudNo;
         fmOrderM.quOrderMAddress.AsString:=RetPostForRashod.Address;
         fmOrderM.quOrderMBuh.AsInteger:=ADOTZakaz1Buh.AsInteger;
         if (RetPostForRashod.PostNo = dmDataModule.FirmNo) then
          fmOrderM.quOrderMServiceNo.AsInteger := 5;
         fmOrderM.quOrderM.Post;

        TipTara:=-1;
        ADOTZakaz1.First;
        while not ADOTZakaz1.Eof do
        begin
         quOrderD.Append;
         quTaraToTovar.Close;
         quTaraToTovar.ParamByName('TovarNo').AsInteger:=ADOTZakaz1TovarNo.AsInteger;
         quTaraToTovar.Open;
         if (quTaraToTovarTaraExists.AsBoolean) and (TipTara=-1) then
          begin
             repeat
             TipTara:=SelectItem('Укажите тип тары!',['Продажа тары (c НДС)','Возвратная на месте','Возвратная']);
             until Tiptara<>-1;

             fmOrderM.quOrderM.Edit;
             case TipTara of
              1: fmOrderM.quOrderMTipTaraW.AsInteger:=5;
              0: fmOrderM.quOrderMTipTaraW.AsInteger:=3;
             end;
            fmOrderM.quOrderM.Post;
          end;

         quOrderDTovarNo.AsInteger:=ADOTZakaz1TovarNo.AsInteger;
         quOrderDKol.AsCurrency:=ADOTZakaz1Kol.AsCurrency;
         quOrderDKolB.AsCurrency:=ADOTZakaz1KolB.AsCurrency;
         quOrderDKolToNakl.AsCurrency:=ADOTZakaz1Kol.AsCurrency;;
         quOrderDKolToNaklB.AsCurrency:=ADOTZakaz1KolB.AsCurrency;;

        // Узнать что  это
        // quOrderDKolB.AsCurrency:=PRetTovarForOrder(ListTovar[i])^.KolB;
        // quOrderDKolToNaklB.AsCurrency:=PRetTovarForOrder(ListTovar[i])^.KolB;

         fmEditOrder.quTovar.ParamByName('TovarNo').AsInteger :=ADOTZakaz1TovarNo.AsInteger;
         fmEditOrder.quTovar.Open;
         if (fmEditOrder.quTovar.RecordCount) = 0 then
            quOrderDTovarNo.AsInteger:=-1;

         dmDataModule.spGetPriceOutForPost.ParamByName('@CompanyNo').AsInteger:=fmEditOrder.quTovarCompanyNo.AsInteger;
         dmDataModule.spGetPriceOutForPost.ParamByName('@PostNo').AsInteger:=ADOTZakaz1FirmNo.AsInteger;
         dmDataModule.spGetPriceOutForPost.Open;

         if (dmDataModule.FirmNo = ADOTZakaz1FirmNo.AsInteger) then
          quOrderDColnPrice.AsInteger:=-1
         else
          quOrderDColnPrice.AsInteger:=dmDataModule.spGetPriceOutForPostColnPrice.AsInteger;

         if (quOrderDColnPrice.AsInteger = -1) or (dmDataModule.FirmNo = ADOTZakaz1FirmNo.AsInteger) then
          begin
           quOrderDPriceOut.AsCurrency:=fmEditOrder.quTovar.FieldByName('LastPriceIn').AsFloat;
           quOrderDSurPrice.AsCurrency:=fmEditOrder.quTovar.FieldByName('LastPriceIn').AsFloat;
          end
         else
          begin
           quOrderDPriceOut.AsCurrency:=fmEditOrder.quTovar.FieldByName('PRICE'+dmDataModule.spGetPriceOutForPostColnPrice.AsString).AsFloat;
           quOrderDSurPrice.AsCurrency:=fmEditOrder.quTovar.FieldByName('SURPRICE'+dmDataModule.spGetPriceOutForPostColnPrice.AsString).AsFloat;
          end;
         quOrderDTovarTip.AsInteger:=fmEditOrder.quTovarTip.AsInteger;

         quOrderD.Post;
         ADOTZakaz1.Next;
         dmDataModule.spGetPriceOutForPost.Close;
         fmEditOrder.quTovar.Close;
        end;
    end;

  ADOTZakaz1.CancelUpdates;
  ADOTZakaz1.Close;
  dmDataModule.ADOConnection.Close;
  quOrderD.Close;
  quOrderD.ParamByName('NaklNo').AsInteger := fmOrderM.quOrderMNaklNo.AsInteger;
  quOrderD.Open;
  ChDir(ExtractFilePath(ParamStr(0)));
end;
finally
end;  }
end;

procedure TfmEditOrder.acPrintCheckSkladExecute(Sender: TObject);
begin
  PrintPreCheckDos('('+fmOrderM.quOrderMNaklNo.AsString+')', fmOrderM.quOrderMDateNakl.AsDateTime,
  fmOrderM.quOrderMDateNakl.AsDateTime, True);
end;

procedure TfmEditOrder.acPrintOrderFullExecute(Sender: TObject);
begin
 frxReport1.LoadFromFile(PathFR3+'Order0.fr3');
 frxReport1.ShowReport;
end;

procedure TfmEditOrder.DBSumList1AfterRecalcAll(Sender: TObject);
begin
  edSumOst.Text := FloatToStr(DBSumList1.SumCollection[0].SumValue);
  edSumOstB.Text := FloatToStr(DBSumList1.SumCollection[1].SumValue);
end;

procedure TfmEditOrder.Button1Click(Sender: TObject);
begin
 if fmOrderM.quOrderM.State in [dsInsert,dsEdit] then
    fmOrderM.quOrderM.Post;
 if quOrderD.State in [dsInsert,dsEdit] then
    quOrderD.Post;

 quOrderD.Close;
 quOrderD.ParamByName('NaklNo').AsInteger:=fmOrderM.quOrderMNaklNo.AsInteger;
 quOrderD.Open;
// DBSumList1.RecalcAll;
end;

procedure TfmEditOrder.LockOrder;
var    i:integer;
begin
 if (not EnableEditOrder) or CloseDay then         //------ день закрыт или у пользователя нет прав на редактирование заказа
  begin
   acToNakl.Enabled         :=  false;
   acCloseOpenOrder.Enabled := false;
   acOpenXML.Enabled        := false;

   deNom.ReadOnly      := true;
   deDate.ReadOnly     := true;
   deName.ReadOnly     := true;
   deSummaOut.ReadOnly := true;
   deSpravka.ReadOnly  := true;
   deDateOpl1.ReadOnly := true;
   deDateOpl2.ReadOnly := true;
   RxDBGrid1.ReadOnly  := true;
   lcNameBuh.ReadOnly  := true;
   lcServiceName.ReadOnly := true;
   lcSotrudName.ReadOnly  := true;
   cbLocked.Enabled := false;

   for I := 0 to PopupMenu1.Items.Count-1 do
     PopupMenu1.Items[I].Enabled := false;

   deName.OnDblClick  := nil;
   deName.OnKeyDown   := nil;
   PopupMenu1.OnPopup := nil;

   if IsAgent then ToolButton1.Enabled:= false;
  end
 else
  begin
   if IsAgent then begin  //------------- если пользователь программы - торговый представитель  -----
    acToNakl.Enabled         := false;
    acCloseOpenOrder.Enabled := false;
    acOpenXML.Enabled        := false;
    ToolButton1.Enabled      := false;
    lcServiceName.ReadOnly   := true;
   end;
   if (fmOrderM.quOrderMTipNo.AsInteger =8) then     // --- если заказ интернет магазина
    begin
     if IsAgent then begin
      acToNakl.Enabled         := false;
      acCloseOpenOrder.Enabled := false;
      ToolButton1.Enabled      := false;
      lcServiceName.ReadOnly   := true;
     end ;

     acOpenXML.Enabled        := false;

     deNom.ReadOnly      := true;
     deDate.ReadOnly     := true;
     deName.ReadOnly     := true;
     deSummaOut.ReadOnly := true;
     deSpravka.ReadOnly  := true;
     deDateOpl1.ReadOnly := true;
     deDateOpl2.ReadOnly := true;
     RxDBGrid1.ReadOnly  := true;
     lcNameBuh.ReadOnly  := true;
     lcServiceName.ReadOnly := true;
     lcSotrudName.ReadOnly  := true;
     cbLocked.Enabled := false;

     for I := 0 to PopupMenu1.Items.Count-1 do
      PopupMenu1.Items[I].Enabled := false;

     deName.OnDblClick  := nil;
     deName.OnKeyDown   := nil;
     PopupMenu1.OnPopup := nil;

    end; //---
  end;
end;

procedure TfmEditOrder.Panel4Click(Sender: TObject);
begin
  if Panel4.BevelOuter = bvRaised then
                                   begin
                                     Panel4.BevelOuter := bvLowered;
                                     Panel4.Caption := 'Запрет';
                                     RxDBGrid1.Columns[5].ReadOnly := True;
                                   end
                                  else
                                   begin
                                     Panel4.BevelOuter := bvRaised;
                                     Panel4.Caption := '';
                                     RxDBGrid1.Columns[5].ReadOnly := False;
                                   end;

end;

procedure TfmEditOrder.Panel3Click(Sender: TObject);
begin
  if Panel3.BevelOuter = bvRaised then
                                   begin
                                     Panel3.BevelOuter := bvLowered;
                                     Panel3.Caption := 'Запрет';
                                     RxDBGrid1.Columns[3].ReadOnly := True;
                                   end
                                  else
                                   begin
                                     Panel3.Caption := '';
                                     Panel3.BevelOuter := bvRaised;
                                     RxDBGrid1.Columns[3].ReadOnly := False;
                                   end;

end;

procedure TfmEditOrder.quOrderDAfterPost(DataSet: TDataSet);
begin
 fmOrderM.quWork.SQL.Clear;
 fmOrderM.quWork.SQL.Add('select SummaOut,SummaOutB,SummaBonus,SummaSurPrice '+
                         'from OrderM                       '+
                         'where NaklNo=:NaklNo              ');
 fmOrderM.quWork.ParamByName('NaklNo').AsInteger:=fmOrderM.quOrderMNaklNo.AsInteger;
 fmOrderM.quWork.Open;
 fmOrderM.quOrderM.Edit;
 fmOrderM.quOrderMSummaOut.AsFloat:=fmOrderM.quWork.FieldByName('SummaOut').AsFloat;
 fmOrderM.quOrderMSummaOutB.AsFloat:=fmOrderM.quWork.FieldByName('SummaOutB').AsFloat;
 fmOrderM.quOrderMSummaBonus.AsCurrency:=fmOrderM.quWork.FieldByName('SummaBonus').AsCurrency;
 fmOrderM.quOrderMSummaSurprice.AsCurrency:=fmOrderM.quWork.FieldByName('SummaSurprice').AsCurrency;

 //fmOrderM.quOrderMIsReady.AsBoolean:= true; // !!!

 fmOrderM.quWork.Close;
 spGetDayDelay.ParamByName('@Tip').AsSmallInt:=2;
 spGetDayDelay.ParamByName('@NaklNo').AsInteger:=fmOrderM.quOrderMNaklNo.AsInteger;

 spGetDayDelay.Open;
 if (fmOrderM.quOrderMDateOpl1.AsDateTime>(fmOrderM.quOrderMDateNakl.AsDateTime+spGetDayDelayDayDelayBank.AsInteger)) or
    (fmOrderM.quOrderMDateOpl1.IsNull)  then
  fmOrderM.quOrderMDateOpl1.AsDateTime:=fmOrderM.quOrderMDateNakl.AsDateTime+spGetDayDelayDayDelayBank.AsInteger;

 if (fmOrderM.quOrderMDateOpl2.AsDateTime>(fmOrderM.quOrderMDateNakl.AsDateTime+spGetDayDelayDayDelayKASSA.AsInteger)) or
    (fmOrderM.quOrderMDateOpl2.IsNull) then
  fmOrderM.quOrderMDateOpl2.AsDateTime:=fmOrderM.quOrderMDateNakl.AsDateTime+spGetDayDelayDayDelayKASSA.AsInteger;
 spGetDayDelay.Close;

 fmOrderM.quOrderM.Post;

 if fmOrderM.quOrderMSummaBonus.AsCurrency>0 then
  begin
   Label11.Caption:=format('Сумма бонуса %.2n  Товара на подарок %.2n ',
                           [fmOrderM.quOrderMSummaBonus.AsCurrency,
                            fmOrderM.quOrderMSummaSurprice.AsCurrency]);
   if fmOrderM.quOrderMSummaBonus.AsCurrency>fmOrderM.quOrderMSummaSurprice.AsCurrency then
    Label11.Font.Color:=clRed
   else
    Label11.Font.Color:=clWindowText;
   Label11.Visible:=True;
  end
 else
  Label11.Visible:=False;;
end;

procedure TfmEditOrder.quOrderDBeforeDelete(DataSet: TDataSet);
begin
 UpdateOrderD.Apply(ukDelete);
end;

procedure TfmEditOrder.quOrderDBeforePost(DataSet: TDataSet);
begin
 if quOrderD.State=dsInsert then
  begin
   fmOrderM.quWork.Close;
   fmOrderM.quWork.SQL.Clear;
   fmOrderM.quWork.SQL.Add('select Max(RasNo) RasNo from OrderD where NaklNo=:NaklNo');
   fmOrderM.quWork.ParamByName('NaklNo').AsInteger:=fmOrderM.quOrderMNaklNo.AsInteger;
   quOrderDNaklNo.AsInteger:=fmOrderM.quOrderMNaklNo.AsInteger;
   fmOrderM.quWork.Open;
   quOrderDRasNo.AsInteger:=fmOrderM.quWork.FieldByName('RasNo').AsInteger+1;
   fmOrderM.quWork.Close;
   UpdateOrderD.Apply(ukInsert);
  end
 else
  UpdateOrderD.Apply(ukModify);
end;

procedure TfmEditOrder.quOrderDCalcFields(DataSet: TDataSet);
begin
  if (quOrderDOstatok.AsFloat - quOrderDKolHoldShop.AsFloat) > quOrderDKolToNakl.AsFloat then
     quOrderDSumOst.AsFloat := quOrderDKolToNakl.AsFloat * quOrderDPriceOut.AsFloat
  else
    if quOrderDOstatok.AsFloat > quOrderDKolHoldShop.AsFloat then
      quOrderDSumOst.AsFloat := (quOrderDOstatok.AsFloat-quOrderDKolHoldShop.AsFloat) * quOrderDPriceOut.AsFloat
    else quOrderDSumOst.AsFloat := 0 ;

  if (quOrderDOstatok.AsFloat-quOrderDKolHoldShop.AsFloat) > (quOrderDKolToNakl.AsFloat+quOrderDKolToNaklB.AsFloat) then
     quOrderDSumOstB.AsFloat := quOrderDKolToNaklB.AsFloat * quOrderDPriceOut.AsFloat
  else
    if (quOrderDOstatok.AsFloat-quOrderDKolHoldShop.AsFloat) > quOrderDKolToNakl.AsFloat then
       if (quOrderDOstatok.AsFloat > quOrderDKolHoldShop.AsFloat) then
          quOrderDSumOstB.AsFloat := (quOrderDOstatok.AsFloat - quOrderDKolHoldShop.AsFloat-quOrderDKolToNakl.AsFloat) * quOrderDPriceOut.AsFloat
       else  quOrderDSumOstB.AsFloat := 0
    else quOrderDSumOstB.AsFloat := 0;
end;

procedure TfmEditOrder.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 SetSortingInRxDBGrid(quOrderD, RxDBGrid1,  ACol, 'RasNo', quOrderDRasNo.AsInteger);
end;

procedure TfmEditOrder.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   SearchInRxDBGridKeyPress(RxDBGrid1, Key, SearchString, False);
end;

procedure TfmEditOrder.acSetZeroOstExecute(Sender: TObject);
begin
  SetZeroOrder(1);
end;

procedure TfmEditOrder.SetZeroOrder(TypeCheck: Byte);
var RasNo : integer;
begin
 quOrderD.DisableControls;
 RasNo := quOrderDRasNo.AsInteger;
 quOrderD.First;
 while not quOrderD.Eof do
    begin
       if CheckOrderToZero(TypeCheck) then
          begin
            quOrderD.Edit;
             quOrderDKolToNakl.AsCurrency := 0;
             quOrderDKolToNaklB.AsCurrency := 0;
            quOrderD.Post;
          end;
       quOrderD.Next;
    end;
 quOrderD.Locate('RasNo', RasNo, []);
 quOrderD.EnableControls;
end;

procedure TfmEditOrder.acSelZeroOstLessPakExecute(Sender: TObject);
begin
 SetZeroOrder(2);
end;

function TfmEditOrder.CheckOrderToZero(TypeCheck: Byte): Boolean;
begin
  if (quOrderDKolToNakl.AsCurrency > 0) OR
     (quOrderDKolToNaklB.AsCurrency > 0) then
       begin
         case TypeCheck of
           1: Result := (quOrderDOstatok.AsCurrency = 0);
           2: Result := ((quOrderDOstatok.AsCurrency < quOrderDKolPerPak.AsCurrency) AND
                         ((quOrderDKolToNakl.AsCurrency + quOrderDKolToNaklB.AsCurrency) > quOrderDOstatok.AsCurrency))
            else Result := False
         end;
       end else Result := False
end;

procedure TfmEditOrder.quOrderDBeforeInsert(DataSet: TDataSet);
begin
 { if isLock = true then
    begin
      Abort;
    end  }
end;


procedure TfmEditOrder.cbLockedClick(Sender: TObject);
begin
 RefreshActiveOrder;
end;

end.
