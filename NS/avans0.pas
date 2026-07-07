unit avans0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, ComCtrls, ToolWin, DBTables, DB, RxQuery, Grids,
  DBGridEh, data, Menus;

type
  TAvans = record
            PostNo    : Integer;
            AvansNo   : integer;
            PostName  : string;
            DateBegin : TDateTime;
            DateEnd   : TDateTime;
            Buh       : Byte;
            BuhName   : string;
            LastSumma : Double;
           end;
  TLastAvans = record
                 Date  : TDateTime;
                 Summa : Double;
               end;
  TfmAvans = class(TForm)
    ActionList1: TActionList;
    StatusBar1: TStatusBar;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    acExit: TAction;
    acAdd: TAction;
    acSelect: TAction;
    DBGridEh1: TDBGridEh;
    quAvansM: TRxQuery;
    dsAvansM: TDataSource;
    quAvansMAvansNo: TIntegerField;
    quAvansMPostNo: TSmallintField;
    quAvansMDateAvans: TDateTimeField;
    quAvansMBuh: TSmallintField;
    quAvansMSaldo: TBCDField;
    quAvansMSpravka: TStringField;
    quAvansMUserNo: TSmallintField;
    quAvansMNamePost: TStringField;
    UpdateSQLAvansM: TUpdateSQL;
    quAvansMTipName: TStringField;
    quAvansMTipNaklLC: TStringField;
    quAvansD: TRxQuery;
    quAvansR: TRxQuery;
    UpdateSQLAvansD: TUpdateSQL;
    UpdateSQLAvansR: TUpdateSQL;
    quAvansDAvansNo: TIntegerField;
    quAvansDDetailNo: TSmallintField;
    quAvansDTipPlat: TSmallintField;
    quAvansDArticleID: TIntegerField;
    quAvansDSumma: TBCDField;
    quAvansDSpravka: TStringField;
    quAvansRAvansNo: TIntegerField;
    quAvansRPlatNo: TIntegerField;
    quAvansRTipPlat: TSmallintField;
    dsAvansD: TDataSource;
    quAvansDSummaPrih: TBCDField;
    quAvansDSummaRash: TBCDField;
    quAvansDSummaOst: TFloatField;
    quArticle: TQuery;
    quAvansDArticleIDLC: TStringField;
    quPlat: TRxQuery;
    quPlatPlatNo: TIntegerField;
    quPlatSummaPrih: TBCDField;
    quPlatSummaRash: TBCDField;
    quPlatDatePlat: TDateTimeField;
    quPlatNom: TIntegerField;
    quPlatSpravka: TStringField;
    quPlatSummaOst: TFloatField;
    dsPlat: TDataSource;
    quInsertAvansR: TRxQuery;
    quExistsPlat: TRxQuery;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    quExistsPlatPlatNo: TIntegerField;
    quDeleteAvansR: TQuery;
    quDeleteAvansD: TQuery;
    acDelete: TAction;
    ToolButton5: TToolButton;
    quPlatTipPlat: TSmallintField;
    quAvansDDESCR: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    acPrint: TAction;
    N6: TMenuItem;
    ToolButton6: TToolButton;
    quGetMaxAvansNo: TQuery;
    quGetMaxAvansNoAvansNo: TIntegerField;
    quAvansMOKPO: TStringField;
    procedure acExitExecute(Sender: TObject);
    procedure quAvansMBeforePost(DataSet: TDataSet);
    procedure quAvansMBeforeDelete(DataSet: TDataSet);
    procedure quAvansDBeforePost(DataSet: TDataSet);
    procedure quAvansDBeforeDelete(DataSet: TDataSet);
    procedure quAvansRBeforePost(DataSet: TDataSet);
    procedure quAvansRBeforeDelete(DataSet: TDataSet);
    procedure acAddExecute(Sender: TObject);
    procedure quAvansDCalcFields(DataSet: TDataSet);
    procedure quAvansDNewRecord(DataSet: TDataSet);
    procedure quPlatCalcFields(DataSet: TDataSet);
    procedure acSelectExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acPrintExecute(Sender: TObject);
  private
    { Private declarations }
  public
    Avans : TAvans;
    SearchString :string;
    procedure ReadAvans(AvansIn:TAvans);
    procedure AddAvans;
    function  ExistsPlat(DateEnd:TDate):Boolean;
    procedure  InsertPlatInAvans;
    function  GetLastAvans(DateEnd:TDate):TLastAvans;
    { Public declarations }
  end;

var
  fmAvans: TfmAvans;

procedure Avans(AvansIn:TAvans);

implementation

uses EditAvans0, SelectPosts0, Post0, SelTip, SelTip1, DolgPostKassa0,
  IUtils, GetDate0;



{$R *.dfm}

procedure Avans(AvansIn:TAvans);
var TmpSql : string;
begin
  fmAvans:= TfmAvans.Create(Application);
  try
   TmpSql := '0=0';
   if AvansIn.PostNo>0 then
   TmpSql:= TmpSql + ' and (AvansM.PostNo='+IntToStr(AvansIn.PostNo)+')';

   if AvansIn.Buh>0 then
   TmpSql:=  TmpSql + ' and (AvansM.Buh='+IntToStr(AvansIn.Buh)+')';

   if (AvansIn.DateBegin>0) then
   begin
    if Length(TmpSql)>0 then
     TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateAvans>=:DateBegin) and (DateAvans<=:DateEnd) ';
   end;

   if (AvansIn.DateBegin=0) and (AvansIn.PostName <> '') then fmAvans.Caption := AvansIn.PostName + ' ('+AvansIn.BuhName+')'
                            else fmAvans.Caption := 'Авансовые платежи';
   fmAvans.quAvansM.MacroByName('_where').AsString := TmpSQL;
   fmAvans.quAvansM.Prepare;
   if (AvansIn.DateBegin>0) then
    begin
     fmAvans.quAvansM.ParamByName('DateBegin').AsDate:=AvansIn.DateBegin;
     fmAvans.quAvansM.ParamByName('DateEnd').AsDate:=AvansIn.DateEnd;
    end;
    dmDataModule.quTipNakl.Open;
    fmAvans.quAvansM.Open;
    fmAvans.ReadAvans(AvansIn);
    fmAvans.ShowModal;
  finally
   dmDataModule.quTipNakl.Close;
   fmAvans.quAvansM.Close;
   fmAvans.Free;
  end;
end;

procedure TfmAvans.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmAvans.quAvansMBeforePost(DataSet: TDataSet);
begin
 if quAvansM.State = dsInsert then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select isnull(max(AvansNo),0) AvansNo from AvansM');
   dmDataModule.quWork.Open;
   quAvansMAvansNo.AsInteger:=dmDataModule.quWork.FieldByName('AvansNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdateSQLAvansM.Apply(ukInsert);
  end
 else
  UpdateSQLAvansM.Apply(ukModify);
end;

procedure TfmAvans.quAvansMBeforeDelete(DataSet: TDataSet);
begin
 UpdateSQLAvansM.Apply(ukDelete);
end;

procedure TfmAvans.quAvansDBeforePost(DataSet: TDataSet);
begin
 if quAvansD.State = dsInsert then
  begin
   dmDataModule.quWork.SQL.Clear;
   dmDataModule.quWork.SQL.Add('select isnull(max(DetailNo),0) DetailNo from AvansD where AvansNo = :AvansNo ');
   dmDataModule.quWork.ParamByName('AvansNo').AsInteger  := quAvansMAvansNo.AsInteger;
   dmDataModule.quWork.Open;
   quAvansDAvansNo.AsInteger:=quAvansMAvansNo.AsInteger;
   quAvansDDetailNo.AsInteger:=dmDataModule.quWork.FieldByName('DetailNo').AsInteger+1;
   dmDataModule.quWork.Close;
   UpdateSQLAvansD.Apply(ukInsert);
  end
 else
   UpdateSQLAvansD.Apply(ukModify);
end;

procedure TfmAvans.quAvansDBeforeDelete(DataSet: TDataSet);
begin
  UpdateSQLAvansD.Apply(ukDelete);
end;

procedure TfmAvans.quAvansRBeforePost(DataSet: TDataSet);
begin
 if quAvansR.State = dsInsert then UpdateSQLAvansR.Apply(ukInsert)
                              else UpdateSQLAvansR.Apply(ukModify);
end;

procedure TfmAvans.quAvansRBeforeDelete(DataSet: TDataSet);
begin
  UpdateSQLAvansR.Apply(ukDelete);
end;

procedure TfmAvans.ReadAvans(AvansIn:TAvans);
var  LastAvans  : TLastAvans;
begin
 Avans.AvansNo   := fmAvans.quAvansMAvansNo.AsInteger;
 Avans.PostNo    := AvansIn.PostNo;
 Avans.PostName  := AvansIn.PostName;
 Avans.Buh       := AvansIn.Buh;
 LastAvans       := GetLastAvans(fmAvans.quAvansMDateAvans.AsDateTime);
 Avans.DateBegin := LastAvans.Date;
 Avans.DateEnd   := AvansIn.DateEnd;
 Avans.BuhName   := AvansIn.BuhName; //GetBuhName(fmDolgPostKassa.spDolgPostKassaBuh.AsInteger);
 Avans.LastSumma := LastAvans.Summa;
end;

procedure TfmAvans.acAddExecute(Sender: TObject);
begin
 AddAvans;
end;
function TfmAvans.GetLastAvans(DateEnd:TDate):TLastAvans;
var DateLastAvans : TDate;
begin
  with dmDataModule do
   begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select isnull(min(DatePlat),''01.01.2001'') DatePlat from PlatPKassa where PostNo = :PostNo and Buh = :Buh ');
     quWork.ParamByName('PostNo').AsInteger  := fmAvans.quAvansMPostNo.AsInteger;
     quWork.ParamByName('Buh').AsInteger  := fmAvans.quAvansMBuh.AsInteger;
     quWork.Open;
     DateLastAvans := quWork.FieldByName('DatePlat').AsDateTime;
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select isnull(min(DatePlat),''01.01.2001'') DatePlat from PlatRKassa where PostNo = :PostNo and Buh = :Buh ');
     quWork.ParamByName('PostNo').AsInteger  := fmAvans.quAvansMPostNo.AsInteger;
     quWork.ParamByName('Buh').AsInteger  := fmAvans.quAvansMBuh.AsInteger;
     quWork.Open;
     if StrToDate('01.01.2001') < quWork.FieldByName('DatePlat').AsDateTime then
     if DateLastAvans > quWork.FieldByName('DatePlat').AsDateTime then DateLastAvans := quWork.FieldByName('DatePlat').AsDateTime;
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select isnull(DateAvans,''01.01.2001'') DateAvans, isnull(Saldo,0) Saldo from AvansM where PostNo = :PostNo  and Buh = :Buh  and AvansNo <> :AvansNo  AND DateAvans < :DateAvans ORDER BY DateAvans DESC');
     quWork.ParamByName('PostNo').AsInteger  := fmAvans.quAvansMPostNo.AsInteger;
     quWork.ParamByName('Buh').AsInteger  := fmAvans.quAvansMBuh.AsInteger;
     quWork.ParamByName('DateAvans').AsDate := DateEnd;
     if DateEnd <> fmAvans.quAvansMDateAvans.AsDateTime then
       begin
           fmAvans.quGetMaxAvansNo.Close;
           fmAvans.quGetMaxAvansNo.Open;
           quWork.ParamByName('AvansNo').AsInteger :=fmAvans.quGetMaxAvansNoAvansNo.AsInteger+1;
           fmAvans.quGetMaxAvansNo.Close;
       end
         else quWork.ParamByName('AvansNo').AsInteger  := fmAvans.quAvansMAvansNo.AsInteger;
     quWork.Open;
     if StrToDate('01.01.2001') < (quWork.FieldByName('DateAvans').AsDateTime+1) then
     if DateLastAvans < quWork.FieldByName('DateAvans').AsDateTime then DateLastAvans := quWork.FieldByName('DateAvans').AsDateTime+1;
     Result.Date := DateLastAvans;
     Result.Summa := quWork.FieldByName('Saldo').AsFloat;
     quWork.Close;
   end;
end;

procedure TfmAvans.quAvansDCalcFields(DataSet: TDataSet);
begin
   quAvansDSummaOst.AsFloat := quAvansDSummaRash.AsFloat - quAvansDSummaPrih.AsFloat;
end;

procedure TfmAvans.quAvansDNewRecord(DataSet: TDataSet);
begin
  quAvansDTipPlat.AsInteger := 2;
end;

procedure TfmAvans.AddAvans;
var Period : TPeriodDate;
    RetPost:TRetPost;
    Buh : integer;
begin
if Avans.PostNo = 0 then
 begin
   RetPost := Post(True);
   if RetPost.PostNo = 0 then Exit
                         else
                          begin
                           Avans.PostNo := RetPost.PostNo;
                           Avans.PostName := RetPost.NamePost;
                          end;
 end;
if Avans.Buh = 0 then
 begin
   Buh := SelectTipBuh(3);
   if Buh = -1 then Exit
               else
                 begin
                    Avans.Buh := Buh;
                    Avans.BuhName := GetBuhName(Buh);
                 end;
 end;

Period:=ZapDate(1);
if Period[1]<>0 then
 if ExistsPlat(Period[1]) then
  begin
   if GetInfoDay(Period[1])=0 then
    begin
     quAvansM.Append;
      quAvansMPostNo.AsInteger := Avans.PostNo;
      quAvansMBuh.AsInteger := Avans.Buh;
      quAvansMUserNo.AsInteger := data.UserNo;
      quAvansMDateAvans.AsDateTime := Period[1];
      quAvansMTipName.AsString := Avans.BuhName;
      quAvansMSaldo.AsFloat := 0;
      quAvansMNamePost.AsString := Avans.PostName;
     quAvansM.Post;
     Avans.AvansNo := quAvansMAvansNo.AsInteger;
     Avans.DateBegin := GetLastAvans(fmAvans.quAvansMDateAvans.AsDateTime).Date;
     InsertPlatInAvans;
     if EditAvans <> mrOk then
       begin
         quDeleteAvansR.ParamByName('AvansNo').AsInteger := quAvansMAvansNo.AsInteger;
         quDeleteAvansR.ExecSQL;
         quDeleteAvansD.ParamByName('AvansNo').AsInteger := quAvansMAvansNo.AsInteger;
         quDeleteAvansD.ExecSQL;
         fmAvans.quAvansM.Delete;
       end;
     SetSortingInDBGridEh(fmAvans.quAvansM, DBGridEh1, -1, 'AvansNo', fmAvans.quAvansMAvansNo.AsInteger);
    end else Application.MessageBox('День закрыт. Добавить авансовый отчет нельзя!','Удаление',MB_OK);
  end;
end;

procedure TfmAvans.quPlatCalcFields(DataSet: TDataSet);
begin
   quPlatSummaOst.AsFloat := quPlatSummaRash.AsFloat - quPlatSummaPrih.AsFloat;
end;

function TfmAvans.ExistsPlat(DateEnd:TDate): Boolean;
begin
  quExistsPlat.Close;
  quExistsPlat.ParamByName('PostNo').AsInteger :=Avans.PostNo;
  quExistsPlat.ParamByName('Buh').AsInteger := Avans.Buh;
  quExistsPlat.ParamByName('DateBegin').AsDate := GetLastAvans(DateEnd).Date;
  quExistsPlat.ParamByName('DateEnd').AsDate := DateEnd;
  quExistsPlat.ParamByName('ArticleIDPrih').AsInteger := DefArticleIDPrih;
  quExistsPlat.ParamByName('ArticleIDRash').AsInteger := DefArticleIDRash;
  quExistsPlat.Open;
  Result := (quExistsPlat.RecordCount > 0);
  quExistsPlat.Close;
end;


procedure  TfmAvans.InsertPlatInAvans;
begin
  quInsertAvansR.ParamByName('AvansNo').AsInteger        :=quAvansMAvansNo.AsInteger;
  quInsertAvansR.ParamByName('PostNo').AsInteger         :=quAvansMPostNo.AsInteger;
  quInsertAvansR.ParamByName('Buh').AsInteger            := quAvansMBuh.AsInteger;
  quInsertAvansR.ParamByName('DateBegin').AsDate         := Avans.DateBegin;
  quInsertAvansR.ParamByName('DateEnd').AsDate           := quAvansMDateAvans.AsDateTime;
  quInsertAvansR.ParamByName('ArticleIDPrih').AsInteger  := DefArticleIDPrih;
  quInsertAvansR.ParamByName('ArticleIDRash').AsInteger  := DefArticleIDRash;
  quInsertAvansR.ExecSQL;
end;


procedure TfmAvans.acSelectExecute(Sender: TObject);
begin
 EditAvans;
 SetSortingInDBGridEh(fmAvans.quAvansM, DBGridEh1, -1, 'AvansNo', fmAvans.quAvansMAvansNo.AsInteger);
end;

procedure TfmAvans.acDeleteExecute(Sender: TObject);
begin
if GetInfoDay(fmAvans.quAvansMDateAvans.AsDateTime)=0 then
 begin
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=IDYES then
   begin
    quDeleteAvansR.ParamByName('AvansNo').AsInteger := quAvansMAvansNo.AsInteger;
    quDeleteAvansR.ExecSQL;
    quDeleteAvansD.ParamByName('AvansNo').AsInteger := quAvansMAvansNo.AsInteger;
    quDeleteAvansD.ExecSQL;
    fmAvans.quAvansM.Delete;
   end;
 end else Application.MessageBox('День закрыт. Удалить нельзя!','Удаление',MB_OK);
end;

procedure TfmAvans.DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
  Column: TColumnEh);
begin
  SetSortingInDBGridEh(fmAvans.quAvansM, DBGridEh1, ACol, 'AvansNo', fmAvans.quAvansMAvansNo.AsInteger);
end;

procedure TfmAvans.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmAvans.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmAvans.acPrintExecute(Sender: TObject);
begin
  PrintAvans;
end;

end.
