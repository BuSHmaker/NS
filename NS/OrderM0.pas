unit OrderM0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, SelNakl0, ActnList, ComCtrls, ToolWin, ADODB, Menus, 
  frxDBSet, data,frxClass;

type
  TfmOrderM = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quOrderM: TRxQuery;
    dsOrderM: TDataSource;
    quOrderMNaklNo: TIntegerField;
    quOrderMNom: TStringField;
    quOrderMPostNo: TSmallintField;
    quOrderMDateNakl: TDateTimeField;
    quOrderMSummaOut: TBCDField;
    quOrderMSotrudNo: TSmallintField;
    quOrderMUserNo: TSmallintField;
    quOrderMName: TStringField;
    UpdateOrderM: TUpdateSQL;
    quWork: TQuery;
    quOrderMClosed: TBooleanField;
    quOrderMServiceNo: TSmallintField;
    quOrderMAddressNo: TSmallintField;
    quOrderMBuh: TSmallintField;
    quOrderMNameBuh: TStringField;
    quOrderMCategorName: TStringField;
    quOrderMAddress: TStringField;
    quOrderMServiceName: TStringField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    quOrderMDiscountCardNo: TStringField;
    quOrderMDiscountCardNoShort: TStringField;
    quOrderMSpravka: TStringField;
    quOrderMTipTaraW: TSmallintField;
    quOrderMUserName: TStringField;
    quOrderMSummaOutB: TBCDField;
    quOrderMSummaBonus: TBCDField;
    quOrderMSummaSurprice: TBCDField;
    acPrint: TAction;
    PopupMenu1: TPopupMenu;
    acPrint1: TMenuItem;
    ToolButton2: TToolButton;
    quOrderMFromKPK: TBooleanField;
    quOrderMRegionName: TStringField;
    acOurOrder: TAction;
    N1: TMenuItem;
    quOrderMDateOpl1: TDateTimeField;
    quOrderMDateOpl2: TDateTimeField;
    quOrderMSkladNo: TSmallintField;
    quSklads: TQuery;
    quSkladsSkladNo: TSmallintField;
    quSkladsSkladName: TStringField;
    quOrderMSkladName: TStringField;
    acOnMeneger: TAction;
    acAll: TAction;
    N2: TMenuItem;
    N3: TMenuItem;
    StatusBar1: TStatusBar;
    quOrderMSotrudName: TStringField;
    quOrderMSotrudNameLC: TStringField;
    PopupMenu2: TPopupMenu;
    N4: TMenuItem;
    acPrintGrid: TAction;
    acPrintGrid1: TMenuItem;
    frxDBPrint: TfrxDBDataset;
    quPrint: TRxQuery;
    DS: TDataSource;
    quPrintNaklNo: TIntegerField;
    quPrintNom: TStringField;
    quPrintPostNo: TSmallintField;
    quPrintAddressNo: TSmallintField;
    quPrintDateNakl: TDateTimeField;
    quPrintSummaOut: TBCDField;
    quPrintSummaOutB: TBCDField;
    quPrintSotrudNo: TSmallintField;
    quPrintUserNo: TSmallintField;
    quPrintSkladNo: TSmallintField;
    quPrintClosed: TBooleanField;
    quPrintServiceNo: TSmallintField;
    quPrintBuh: TSmallintField;
    quPrintDiscountCardNo: TStringField;
    quPrintName: TStringField;
    quPrintCategorName: TStringField;
    quPrintAddress: TStringField;
    quPrintSpravka: TStringField;
    quPrintTipTaraW: TSmallintField;
    quPrintSummaBonus: TBCDField;
    quPrintSummaSurprice: TBCDField;
    quPrintFromKPK: TBooleanField;
    quPrintRegionName: TStringField;
    quPrintDateOpl1: TDateTimeField;
    quPrintDateOpl2: TDateTimeField;
    quPrintSotrudName: TStringField;
    Label9: TLabel;
    Label10: TLabel;
    acDel: TAction;
    N5: TMenuItem;
    acLoadFromXML: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    frxReport2: TfrxReport;
    frxDBDataset1: TfrxDBDataset;
    QOrdreM_B: TRxQuery;
    QOrdreM_BNaklNo: TIntegerField;
    QOrdreM_BName: TStringField;
    QOrdreM_BCategorName: TStringField;
    QOrdreM_BNom: TStringField;
    QOrdreM_BDateNakl: TDateTimeField;
    quOrderMIsRet: TBooleanField;
    ToolButton5: TToolButton;
    SaveDialog: TSaveDialog;
    spTotalOrder: TADOStoredProc;
    acPrintTovarList: TAction;
    N6: TMenuItem;
    dsPrintTovar: TDataSource;
    frxDBPrintTovar: TfrxDBDataset;
    frxReport1: TfrxReport;
    quPrintTovar: TRxQuery;
    quPrintTovarCompanyName: TStringField;
    quPrintTovarNameTovar: TStringField;
    quPrintTovarKol: TBCDField;
    quPrintTovarKolB: TBCDField;
    quPrintTovarKolTotal: TBCDField;
    frxReport3: TfrxReport;
    quOrderMIsReady: TBooleanField;
    quOrderMTipNo: TSmallintField;
    quOrderMTipName: TStringField;
    quOrderMDateInsertProg: TDateTimeField;
    quOrderMDateInsert: TDateTimeField;
    quOrderMOnSchedule: TStringField;
    quOrderMDaysDelivery: TStringField;
    procedure quOrderMNewRecord(DataSet: TDataSet);
    procedure quOrderMBeforePost(DataSet: TDataSet);
    procedure quOrderMBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure acExitExecute(Sender: TObject);
    procedure quOrderMCalcFields(DataSet: TDataSet);
    procedure acPrintExecute(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure acOurOrderExecute(Sender: TObject);
    procedure acOnMenegerExecute(Sender: TObject);
    procedure acAllExecute(Sender: TObject);
    procedure RxDBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ReCountList;
    procedure acPrintGridExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acDelExecute(Sender: TObject);
    procedure acLoadFromXMLExecute(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure frxReport2GetValue(const VarName: String;
      var Value: Variant);
    procedure ToolButton5Click(Sender: TObject);
    procedure acPrintTovarListExecute(Sender: TObject);
  private
    { Private declarations }
    bmKPK, bmCheck:TBitmap;
    TipZakaz:integer;
  public
    DateBegin,DateEnd : TDateTime;
    SearchString, SQLString:string;
    lAll : Boolean;
    DateOrder:TDate;

    { Public declarations }
  end;

var
  fmOrderM: TfmOrderM;
  procedure OrderM(RetSelNakl:TRetSelNakl);
  procedure NewOrder;
implementation

uses EditOrder0, MakeNaklRFromOrder0, IUtils, zrCheckSklad0,
  SelectSotrud0, LoadDemandFromXML0, GetDate0,PostForRashod0,SelectItem0,LoadFromCSV0;

{$R *.DFM}

procedure OrderM(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 fmOrderM:=TfmOrderM.Create(Application);
 try
 with fmOrderM do
  begin
   lAll := True;
   DateBegin := RetSelNakl.DateBegin;
   DateEnd := RetSelNakl.DateEnd;

   if RetSelNakl.PostNo>0 then
    TmpSql:='(OrderM.PostNo='+IntToStr(RetSelNakl.PostNo)+')';

   if (RetSelNakl.DateBegin>0) then
    begin
     if Length(TmpSql)>0 then
      TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateNakl>=:DateBegin) and (DateNakl<=:DateEnd) ';
    end
       else
           begin
            //Exit;
           end;

    If data.UsersGroups <> '' Then
      begin
       if Length(TmpSql)>0 then
        TmpSql:=TmpSql+' and ';
       TmpSql:=TmpSql+' (Sotrud.GroupNo in '+data.UsersGroups+')';
      end
         else
            begin
             If (IntToStr(Data.GroupNo) <> '') and (Data.GroupNo <> 0) Then
               begin
                if Length(TmpSql)>0 then
                  TmpSql:=TmpSql+' and ';
                TmpSql:=TmpSql+' (Sotrud.GroupNo in ('+IntToStr(Data.GroupNo)+'))';
               end
                   else
                     begin
                        TmpSql:=TmpSql;
                      end;
            end;

   //для торговых представителей
    if (Data.SotrudNoForOrder <> 0) then
     begin
    {  if Length(TmpSql)>0 then
        TmpSql:=TmpSql+' and ';
      TmpSql:=TmpSql+' OrderM.UserNo= '+IntToStr(Data.UserNo);
      N1.Enabled:=false;
      N2.Enabled:=false;
      N3.Enabled:=false;                   }
      acPrint1.Enabled:=false;
      //ToolButton2.Enabled:=false;
      ToolButton3.Enabled:=false;
      //ToolButton4.Enabled:=false;
     end;
   //

  if Length(TmpSql)>0 then
    quOrderM.MacroByName('_where').AsString:=TmpSQL;

   quOrderM.Prepare;
   if (RetSelNakl.DateBegin>0) then
    begin
     quOrderM.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     quOrderM.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;



   quOrderM.Open;
   RxDBGrid1.Col:=4;
   fmOrderM.SQLString :=quOrderM.MacroByName('_where').AsString;
   ReCountList;
   fmOrderM.ShowModal;
  end;
 finally
 fmOrderM.quOrderM.Close;
 fmOrderM.Free;
 end;
end;

procedure NewOrder;
begin
 fmOrderM:=TfmOrderM.Create(Application);
 try
 with fmOrderM do
  begin
   quOrderM.MacroByName('_where').AsString:='0=1';
   quOrderM.Open;
   quOrderM.Append;
   EditOrder;
  end;
 finally
 fmOrderM.quOrderM.Close;
 fmOrderM.Free;
 end;
end;

procedure TfmOrderM.quOrderMNewRecord(DataSet: TDataSet);
begin
 quOrderMDateNakl.AsDateTime:=Date()+1;
 quOrderMBuh.AsInteger:=2;
 quOrderMUserNo.AsInteger:=Data.UserNo;
 quOrderMSummaOut.AsFloat:=0;
 quOrderMClosed.AsBoolean:=False;
 quOrderMServiceNo.AsInteger:=1;
 quOrderMSkladNo.AsInteger:=-1;
 quOrderMTipTaraW.AsInteger:=1;
 quOrderMTipNo.AsInteger:=1;
 quOrderMIsReady.AsBoolean:=false;
 quWork.SQL.Clear;
 quWork.SQL.Add('select max(CONVERT(Int,nom)) Nom '+
                'from OrderM '+
                'where (Year(DateNakl)=Year(GetDate())) and Nom not like ''%[^0-9]%'' ');
 quWork.Open;
 quOrderMNom.AsInteger:=quWork.FieldByName('Nom').AsInteger+1;
 quWork.Close;

end;

procedure TfmOrderM.quOrderMBeforePost(DataSet: TDataSet);
begin
 quOrderMSotrudName.AsString:=quOrderMSotrudNameLC.AsString;
 if quOrderM.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(NaklNo) NaklNo from OrderM');
   quWork.Open;
   quOrderMNaklNo.AsInteger:=quWork.FieldByName('NaklNo').AsInteger+1;
   quWork.Close;
   UpdateOrderM.Apply(ukInsert);
  end
 else
  UpdateOrderM.Apply(ukModify);
end;

procedure TfmOrderM.quOrderMBeforeDelete(DataSet: TDataSet);
begin
 UpdateOrderM.Apply(ukDelete);
end;

procedure TfmOrderM.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 SelectRowInRxDBGridKeyDown(RxDBGrid1, Key, SearchString);
 case Key of
  VK_INSERT:begin
             Key:=0;
             quOrderM.Append;
             EditOrder;
             ReCountList;
            end;
  VK_DELETE:begin
             Key:=0;
             try
             if not data.GetUserEnableLockOrder then quOrderM.Delete;
             ReCountList;
             except
             end;
            end;
  VK_RETURN:begin
             Key:=0;
             EditOrder;
            end;
 end;
end;

procedure TfmOrderM.RxDBGrid1DblClick(Sender: TObject);
begin
 EditOrder;
end;

procedure TfmOrderM.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (not quOrderMClosed.AsBoolean) and (not Highlight) then
  AFont.Color:=clBlue;
end;

procedure TfmOrderM.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 NaklNo:integer;
begin
 NaklNo:=quOrderMNaklNo.AsInteger;
 quOrderM.Close;
 case ACol of
  0:quOrderM.MacroByName('_order').AsString:='NaklNo';
  1:quOrderM.MacroByName('_order').AsString:='Nom,DateNakl,Name';
  2:quOrderM.MacroByName('_order').AsString:='DateNakl,Nom,Name';
  3:quOrderM.MacroByName('_order').AsString:='Buh,NaklNo';
  4:quOrderM.MacroByName('_order').AsString:='Name,DateNakl,Nom';
  5:quOrderM.MacroByName('_order').AsString:='AddressPost.Address,Name';
  6:quOrderM.MacroByName('_order').AsString:='SummaOut,DateNakl,Name';
  7:quOrderM.MacroByName('_order').AsString:='SummaOutB,DateNakl,Name';
  8:quOrderM.MacroByName('_order').AsString:='RegionName,DateNakl,Name';
  9:quOrderM.MacroByName('_order').AsString:='OnSchedule,NaklNo';

  10:quOrderM.MacroByName('_order').AsString:='IsReady,SotrudName,DateNakl,Name';
  11:quOrderM.MacroByName('_order').AsString:='FromKPK,SotrudName,DateNakl,Name';
  12:quOrderM.MacroByName('_order').AsString:='SotrudName,DateNakl,Name';
  13:quOrderM.MacroByName('_order').AsString:='TipName,DateNakl,Name';
  14:quOrderM.MacroByName('_order').AsString:='DateInsertProg';
  15:quOrderM.MacroByName('_order').AsString:='DateInsert,DateInsertProg';
  16:quOrderM.MacroByName('_order').AsString:='CategorName,Name';

  //SotrudName,DateNakl,Name
 end;
 quOrderM.Open;
 quOrderM.Locate('NaklNo',NaklNo,[]);
 ReCountList;
end;

procedure TfmOrderM.acExitExecute(Sender: TObject);
begin
 fmOrderM.Close;
end;

procedure TfmOrderM.quOrderMCalcFields(DataSet: TDataSet);
begin
 quOrderMDiscountCardNoShort.AsString:=Copy(quOrderMDiscountCardNo.AsString,8,5);
end;

procedure TfmOrderM.acPrintExecute(Sender: TObject);
var i : integer;
    Nums:string;
begin
if RxDBGrid1.SelectedRows.Count>0 then
       begin
        Nums:='(';
        for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
        begin
         quOrderM.Bookmark:=RxDBGrid1.SelectedRows[i];
         Nums:=Nums+quOrderMNaklNo.AsString+',';
        end;
        Nums[Length(nums)]:=')';
       end
       else Nums:='';
   PrintPreCheckDos(nums, DateBegin,DateEnd, True);
end;

procedure TfmOrderM.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInRxDBGridKeyPress(RxDBGrid1,Key,SearchString, true);
end;

procedure TfmOrderM.acOurOrderExecute(Sender: TObject);
begin
     quOrderM.Close;
    // SQLString :=quOrderM.MacroByName('_where').AsString;
     if Length(quOrderM.MacroByName('_where').AsString)>0 then
     quOrderM.MacroByName('_where').AsString:=quOrderM.MacroByName('_where').AsString+' and ';
     quOrderM.MacroByName('_where').AsString := quOrderM.MacroByName('_where').AsString+'(OrderM.UserNo = :UserNo)';
     quOrderM.Prepare;
     quOrderM.ParamByName('UserNo').AsInteger := data.UserNo;
     quOrderM.Open;
     acOurOrder.Enabled := False;
     acAll.Enabled := True;
     ReCountList;
end;

procedure TfmOrderM.acOnMenegerExecute(Sender: TObject);
var Sotruds : string;
begin
   Sotruds := SelectSotrud;
   if Sotruds = '' then Exit;
   quOrderM.Close;
  // SQLString :=quOrderM.MacroByName('_where').AsString;
   if Length(quOrderM.MacroByName('_where').AsString)>0 then
   quOrderM.MacroByName('_where').AsString:=quOrderM.MacroByName('_where').AsString+' and ';
   quOrderM.MacroByName('_where').AsString := quOrderM.MacroByName('_where').AsString+'(OrderM.SotrudNo IN '+Sotruds+')';
   quOrderM.Prepare;
   quOrderM.Open;
   acOnMeneger.Enabled := False;
   acAll.Enabled := True;
   ReCountList;
end;

procedure TfmOrderM.acAllExecute(Sender: TObject);
begin
     quOrderM.Close;
     quOrderM.MacroByName('_where').AsString:=SQLString;
     quOrderM.Prepare;
     quOrderM.Open;
     acOurOrder.Enabled := True;
     acOnMeneger.Enabled := True;
     acAll.Enabled := False;
     ReCountList;
end;

procedure TfmOrderM.RxDBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
begin
 case DataCol of
   10: if (not quOrderMIsReady.AsBoolean) and (not quOrderMClosed.AsBoolean) then
    begin
      RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmCheck);
    end;
   11: if quOrderMFromKPK.AsBoolean then
    begin
      RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmKPK);
    end;
   {11: if quOrderMIsRet.AsBoolean  then
    begin
      RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmKPK);
    end; }

 end;
end;

end;

procedure TfmOrderM.FormCreate(Sender: TObject);
begin
 bmKPK:=TBitmap.Create;
 bmKPK.LoadFromResourceName(HInstance,'BM_KPK');
 bmCheck:=TBitmap.Create;
 bmCheck.LoadFromResourceName(HInstance,'BM_NOTOK');
end;

procedure TfmOrderM.FormDestroy(Sender: TObject);
begin
 bmKPK.Free;
 bmCheck.Free;
end;

procedure TfmOrderM.ReCountList;
begin
 StatusBar1.Panels[0].Text := 'Всего :' + IntToStr(quOrderM.RecordCount);
end;

procedure TfmOrderM.acPrintGridExecute(Sender: TObject);
var
 i:integer;
 nakls:string;
// NeedClear:Boolean;
 Rec:TBookmarkStr;
begin
 quOrderM.DisableControls;
 try
  Rec:=quOrderM.Bookmark;
  Nakls:='';
//  NeedClear:=False;
  if RxDBGrid1.SelectedRows.Count=0 then
  begin
   quprint.MacroByName('_where').AsString:=quOrderM.MacroByName('_where').AsString;
  end
  else
  for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quOrderM.Bookmark:=RxDBGrid1.SelectedRows[i];
   Nakls:=Nakls+quOrderM.fieldByName('NaklNo').AsString+',';
  end;
  if Length(Nakls)>0 then
  begin
   Nakls[Length(Nakls)]:=')';
   Nakls:='('+Nakls;
   quprint.MacroByName('_where').AsString:=quOrderM.MacroByName('_where').AsString + ' and OrderM.NaklNo in '+ nakls;
  end;
  quprint.MacroByName('_order').AsString:=quOrderM.MacroByName('_order').AsString;
  quPrint.Prepare;
  if (quPrint.Params.FindParam('DateBegin') <> nil ) then
   quprint.ParamByName('DateBegin').AsDate:=quOrderM.ParamByName('DateBegin').AsDate;
  if (quPrint.Params.FindParam('DateEnd') <> nil ) then
   quprint.ParamByName('DateEnd').AsDate:=quOrderM.ParamByName('DateEnd').AsDate;
  quPrint.Open;
  frxReport1.LoadFromFile(PathFR3+'PrintGridOrderM.fr3');
  frxReport1.ShowReport;
  quPrint.Close;
  quOrderM.Bookmark:=Rec;
 finally
  quOrderM.EnableControls;
 end;
end;

procedure TfmOrderM.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
Var sum: Currency;
begin
 if ParName='sum' then
 Begin
  quPrint.First;
  sum:=0;
  while not quPrint.Eof do
  begin
   sum:=sum+quPrintSummaOut.AsCurrency;
   quPrint.Next;
  end;
  ParValue:=sum;
 end;

 if ParName='sum2' then
 Begin
  quPrint.First;
  sum:=0;
  while not quPrint.Eof do
  begin
   sum:=sum+quPrintSummaOutB.AsCurrency;
   quPrint.Next;
  end;
  ParValue:=sum;
 end;

end;

procedure TfmOrderM.acDelExecute(Sender: TObject);
var
 i:integer;
begin
 for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quOrderM.Bookmark:=RxDBGrid1.SelectedRows[i];

//=============================Lock to closed day=================================================
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('Select DateDay, Closed From DaysM where DateDay=:DateDay');
  quWork.ParamByName('DateDay').AsDateTime:=quOrderMDateNakl.AsDateTime;
  quWork.Open;
  if quWork.FieldValues['Closed'] = false then
    begin
      quWork.SQL.Clear;
      quWork.SQL.Add('delete from OrderD where NaklNo=:NaklNo');
      quWork.ParamByName('NaklNo').AsInteger:=quOrderMNaklNo.AsInteger;
      quWork.ExecSQL;
      quOrderM.Delete;
    end

//==================================================================================================

  end;
end;

procedure TfmOrderM.acLoadFromXMLExecute(Sender: TObject);
var
 NewNaklNo : integer;
 fmEditOrder: TfmEditOrder;
 RetPostForRashod:TRetPostForRashod;
 TipTara:integer;
 i: integer;
begin
// fmEditOrder:=TfmEditOrder.Create(Application);

i:=SelectItem('Выбор',['Загрузка из файла XML','Загрузка из файла CSV КМК']);
if i=1 then
 begin
    LoadFromCSV;
    quOrderM.Close;
    quOrderM.Open;
    exit;
 end;

try
fmEditOrder:=TfmEditOrder.Create(Application);
with fmEditOrder do begin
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
         fmOrderM.quOrderMDateNakl.AsDateTime:= GetDateFromSQL;
         if (RetPostForRashod.PostNo = dmDataModule.FirmNo) then
          fmOrderM.quOrderMServiceNo.AsInteger := 5;
         fmOrderM.quOrderM.Post;
        NewNaklNo:= fmOrderM.quOrderMNaklNo.AsInteger;

        TipTara:=-1;
        ADOTZakaz1.First;
        quOrderD.Open;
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
  quOrderM.Close;
  quOrderM.Open;
  quOrderM.Locate('NaklNo',NewNaklNo,[]);

  ChDir(ExtractFilePath(ParamStr(0)));
 end;
end;
finally
dmDataModule.ADOConnection.Close;
fmEditOrder.quOrderD.Close;
fmEditOrder.ADOTZakaz1.Close;
fmEditOrder.quTaraToTovar.Close;
fmEditOrder.quTovar.Close;
fmEditOrder.Free;

end;

{  старый вариант загрузки из архива
 PostNo :=LoadOrderFromXML;
 if PostNo = -1 then Exit;
 quOrderM.Close;
 quOrderM.MacroByName('_where').AsString := ' OrderM.PostNo = :PostNo ';
 quOrderM.Prepare;
 quOrderM.ParamByName('PostNo').AsInteger := PostNo;
 quOrderM.open;
 quOrderM.Last;}
end;

procedure TfmOrderM.ToolButton4Click(Sender: TObject);
var
 Period:TPeriodDate;
 Info:TRInfoAddressPost ;
 ExistsBlock:boolean;
begin
 Period:=ZapDate(1);
 if Period[1]=0 then exit;
 DateOrder:=Period[1];
 dmDataModule.mdLockMessages.Close;
 dmDataModule.mdLockMessages.Open;
 RxDBGrid1.DataSource.DataSet.DisableControls;
 //quOrderM.First;
 QOrdreM_B.Close;
 QOrdreM_B.ParamByName('DateNakl').AsDate:=DateOrder;
 QOrdreM_B.Open;
 {
 While not quOrderM.Eof  do
   begin
     If quOrderMDateNakl.AsDateTime =DateOrder Then
       begin
        Data.CheckAllLocksForOrder(quOrderMNaklNo.AsInteger,false);
       end;
      quOrderM.Next;
   end;  }
 While not QOrdreM_B.Eof  do
   begin
     If QOrdreM_BDateNakl.AsDateTime =DateOrder Then
       begin
      //  Data.CheckAllLocksForOrder(QOrdreM_BNaklNo.AsInteger,false);
        Data.CheckAllLocksForOrderNew(QOrdreM_BNaklNo.AsInteger,0,0,50,false,Info,ExistsBlock)
       end;
      QOrdreM_B.Next;
   end;
 RxDBGrid1.DataSource.DataSet.EnableControls;
   
 frxReport2.LoadFromFile(PathFR3+'LockMessages0.FR3');
 frxReport2.ShowReport(True);
 dmDataModule.mdLockMessages.Close;
end;

procedure TfmOrderM.frxReport2GetValue(const VarName: String;
  var Value: Variant);
begin
if VarName = 'RepTitle' then Value := 'Блокировки и предупреждения по заказам за '+ DateToStr(DateOrder);
end;

procedure TfmOrderM.ToolButton5Click(Sender: TObject);
var
 Rec:TBookmarkStr;
 i:integer;
 nakls:string;
begin
 quOrderM.DisableControls;
 try
  if RxDBGrid1.SelectedRows.Count=0 then
  begin
   ShowMessage('Нет выделенных заказов');
   exit;
  end;

  Rec:=quOrderM.Bookmark;
  Nakls:='';

  for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quOrderM.Bookmark:=RxDBGrid1.SelectedRows[i];
   Nakls:=Nakls+quOrderM.fieldByName('NaklNo').AsString+',';
  end;

  if Length(Nakls)>0 then
  begin
   Nakls[Length(Nakls)]:=')';
   Nakls:='('+Nakls;
  end;

 TipZakaz:=SelectItem('Заказ',['С учетом остатков на складе','Без учета остатков на складе']);
 case TipZakaz of
  0: spTotalOrder.Parameters.FindParam('@TipZakaz').Value :=0 ;
  1: spTotalOrder.Parameters.FindParam('@TipZakaz').Value :=1 ;
 end;

  SaveDialog.FileName := 'Общий заказ от '+ReplaceStr(ReplaceStr(DateTimeToStr(Now()),':','_'),':','_') +'.xml';
  dmDataModule.ADOConnection.Open;
  spTotalOrder.Parameters.FindParam('@Orders').Value := Nakls;
  spTotalOrder.Open;
  if SaveDialog.Execute then
   begin
    if FileExists(SaveDialog.FileName) then DeleteFile(SaveDialog.FileName);
    spTotalOrder.SaveToFile(SaveDialog.FileName,pfXML);
    ShowMessage('Заказ сохранен');
   end;

  quOrderM.Bookmark:=Rec;
 finally
  spTotalOrder.Close;
  dmDataModule.ADOConnection.Close;
  quOrderM.EnableControls;
 end;

end;

procedure TfmOrderM.acPrintTovarListExecute(Sender: TObject);
var
 i:integer;
 nakls:string;
 Rec:TBookmarkStr;
begin
 quOrderM.DisableControls;
 try
  Rec:=quOrderM.Bookmark;
  Nakls:='';
  if RxDBGrid1.SelectedRows.Count=0 then
  begin
   quPrintTovar.MacroByName('_where').AsString:=quOrderM.MacroByName('_where').AsString;
  end
  else
  for i:=0 to RxDBGrid1.SelectedRows.Count-1 do
  begin
   quOrderM.Bookmark:=RxDBGrid1.SelectedRows[i];
   Nakls:=Nakls+quOrderM.fieldByName('NaklNo').AsString+',';
  end;
  if Length(Nakls)>0 then
  begin
   Nakls[Length(Nakls)]:=')';
   Nakls:='('+Nakls;
   quPrintTovar.MacroByName('_where').AsString:=quOrderM.MacroByName('_where').AsString + ' and OrderM.NaklNo in '+ nakls;
  end;
  quPrintTovar.Prepare;
  if (quPrintTovar.Params.FindParam('DateBegin') <> nil ) then
   quPrintTovar.ParamByName('DateBegin').AsDate:=quOrderM.ParamByName('DateBegin').AsDate;
  if (quPrintTovar.Params.FindParam('DateEnd') <> nil ) then
   quPrintTovar.ParamByName('DateEnd').AsDate:=quOrderM.ParamByName('DateEnd').AsDate;

  // ShowMessage(quPrintTovar.MacroByName('_where').AsString);
  quPrintTovar.Open;
  frxReport3.LoadFromFile(PathFR3+'PrintListTovarOrderM.fr3');
  frxReport3.ShowReport;
  quOrderM.Bookmark:=Rec;
 finally
  quPrintTovar.Close;
  quOrderM.EnableControls;
 end;
end;

end.
