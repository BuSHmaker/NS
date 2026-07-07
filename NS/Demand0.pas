unit Demand0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, Grids, DBGridEh, ExtCtrls, ComCtrls, ToolWin,
  Menus, ActnList, frxDBSet, frxClass, ADODB;

type
  TfmDemand = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    Panel1: TPanel;
    DBGridEh1: TDBGridEh;
    quDemandM: TRxQuery;
    quDemandMNaklNo: TIntegerField;
    quDemandMNom: TIntegerField;
    quDemandMPostNo: TSmallintField;
    quDemandMDateNakl: TDateTimeField;
    quDemandMSkladNo: TSmallintField;
    quDemandMSumma: TBCDField;
    quDemandMSummaBreak: TBCDField;
    quDemandMSummaTara: TBCDField;
    quDemandMBuh: TSmallintField;
    quDemandMUserNo: TSmallintField;
    quDemandMServiceNo: TSmallintField;
    quDemandMTipTara: TSmallintField;
    quDemandMDateInsert: TDateTimeField;
    quDemandMDateNeedOplat: TDateTimeField;
    quDemandMContractNo: TSmallintField;
    quDemandMSummaIn: TBCDField;
    quDemandMName: TStringField;
    quDemandMDateTimeBegin: TDateTimeField;
    quDemandMDateTimeEnd: TDateTimeField;
    quDemandMDateTimeFact: TDateTimeField;
    quSklads: TQuery;
    quSkladsSkladNo: TSmallintField;
    quSkladsSkladName: TStringField;
    quPost: TQuery;
    quPostPostNo: TSmallintField;
    quPostName: TStringField;
    quDemandMSkladName: TStringField;
    quDemandMSkladNameLC: TStringField;
    quDemandMPostNameLC: TStringField;
    dsDenandM: TDataSource;
    ActionList1: TActionList;
    acInsert: TAction;
    acDelete: TAction;
    acUpdate: TAction;
    acExit: TAction;
    acPrint: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    UpdateDemandM: TUpdateSQL;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quDemandMBuhName: TStringField;
    quWork: TQuery;
    quDemandProblem: TRxQuery;
    quDemandProblemName: TStringField;
    quDemandProblemNom: TIntegerField;
    quDemandProblemDateNakl: TDateTimeField;
    quDemandProblemKBreak: TBCDField;
    quDemandProblemSBreak: TBCDField;
    quDemandProblemSIn: TBCDField;
    quDemandProblemS: TBCDField;
    quDemandProblemKolAdd: TBCDField;
    quDemandProblemKolSub: TBCDField;
    quDemandProblemK: TBCDField;
    dsDemandProblem: TDataSource;
    frxDBDemandProblem: TfrxDBDataset;
    quDemandProblemKIn: TBCDField;
    quDemandProblemSSub: TBCDField;
    quDemandProblemDateTimeBegin: TDateTimeField;
    quDemandProblemDateTimeFact: TDateTimeField;
    quDemandProblemDateTimeEnd: TDateTimeField;
    quDemandProblemSAdd: TBCDField;
    quDemandMLocked: TBooleanField;
    quDemandMUserNoLocked: TSmallintField;
    quDemandMColorLocked: TIntegerField;
    quDemandMNaklPUserNo: TSmallintField;
    quDemandMNaklPDateInsert: TDateTimeField;
    quDemandMNaklPDateNakl: TDateTimeField;
    quDemandMNaklPNom: TIntegerField;
    quDemandMNaklPSumma: TBCDField;
    quDemandMNaklPNo: TIntegerField;
    quDemandMNaklPUserName: TStringField;
    quUserInsert: TQuery;
    quUserInsertUserNo: TSmallintField;
    quUserInsertUserName: TStringField;
    quUserInsertCodeAccess: TSmallintField;
    quUserInsertPassword: TStringField;
    quUserInsertPassword2: TStringField;
    quUserInsertColorLocked: TIntegerField;
    quUserInsertFIO: TStringField;
    quUserInsertNotWork: TBooleanField;
    quUserInsertDateNotWork: TDateTimeField;
    quUserInsertEnableEditPost: TBooleanField;
    quUserInsertEnableEditCode: TBooleanField;
    quUserInsertEnableOpenDay: TBooleanField;
    quUserInsertEnableCloseDay: TBooleanField;
    quUserInsertEnableNewDay: TBooleanField;
    quUserInsertGroupNo: TSmallintField;
    quUserInsertEnableUnlock: TBooleanField;
    quUserInsertEnableChangePrice: TBooleanField;
    quUserInsertEnableNaklRForDebtor: TBooleanField;
    quUserInsertEnableDiscount: TBooleanField;
    quDemandMUserName: TStringField;
    quDemandTovarProblem: TRxQuery;
    StringField1: TStringField;
    IntegerField1: TIntegerField;
    DateTimeField1: TDateTimeField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    BCDField3: TBCDField;
    BCDField4: TBCDField;
    BCDField5: TBCDField;
    BCDField6: TBCDField;
    BCDField7: TBCDField;
    BCDField8: TBCDField;
    BCDField9: TBCDField;
    DateTimeField2: TDateTimeField;
    DateTimeField3: TDateTimeField;
    DateTimeField4: TDateTimeField;
    BCDField10: TBCDField;
    quDemandTovarProblemNameTovar: TStringField;
    frxDBDemandTovarProblem: TfrxDBDataset;
    quDemandTovarProblemPostNo: TSmallintField;
    quDemandTovarProblemNaklNo: TIntegerField;
    dsDemandTovarProblem: TDataSource;
    acLoadFromXML: TAction;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    frxReport1: TfrxReport;
    ToolButton9: TToolButton;
    OpenDialog: TOpenDialog;
    quLoadDemand: TADOQuery;
    quContract: TQuery;
    quContractContractNo: TSmallintField;
    quContractDateContract: TDateTimeField;
    quInsertDemandD: TQuery;
    quTovar: TQuery;
    quDemandMNaklNo1: TIntegerField;
    quDemandMCountFoto: TBooleanField;
    acShowFoto: TAction;
    N4: TMenuItem;
    procedure acExitExecute(Sender: TObject);
    procedure quDemandMBeforeDelete(DataSet: TDataSet);
    procedure quDemandMBeforePost(DataSet: TDataSet);
    procedure quDemandMNewRecord(DataSet: TDataSet);
    procedure acInsertExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure acUpdateExecute(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure FormCreate(Sender: TObject);
    procedure quDemandMLockedChange(Sender: TField);
    procedure DBGridEh1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
    procedure acLoadFromXMLExecute(Sender: TObject);
    procedure ToolButton9Click(Sender: TObject);
    procedure acShowFotoExecute(Sender: TObject);
  private
    { Private declarations }
   function GetContractNo(PostNo : integer) : integer;

  public
    RepTitle, SearchString:string;
    Tip : Byte;
    { Public declarations }
  end;

var
 fmDemand: TfmDemand;
procedure OtchetDemand;
procedure OtchetDemandTovar;
procedure Demands(rTip:integer);
implementation

uses IUtils, data, EditDemand0, SelNakl0, SelectPosts0, GetDate0,
  PasswArhiv, post, LoadDemandFromXML0, ShowDocFoto0;

{$R *.DFM}
procedure OtchetDemandTovar;
var Posts : string;
    Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1] = 0 then exit;

 Posts:=SelectPosts;
 if Posts='' then exit;

 fmDemand:= TfmDemand.Create(Application);
  try
    with fmDemand do
      begin
        quDemandTovarProblem.Close;
        RepTitle:='Отчет по дисциплине поставок по товарам за';
        if Period[1] = Period[2] then RepTitle:= RepTitle+ DateToStr(Period[1]) + ' г.'
        else RepTitle:= RepTitle+ ' период с ' +DateToStr(Period[1])+' по '+DateToStr(Period[2])+ ' г.';
        quDemandTovarProblem.ParamByName('BeginDate').AsDate  := Period[1];
        quDemandTovarProblem.ParamByName('EndDate').AsDate    := Period[2];
        quDemandTovarProblem.MacroByName('_where').asString  := ' DemandM.PostNo IN '+Posts;
        quDemandTovarProblem.Prepare;
        quDemandTovarProblem.Open;
        ChDir(ExtractFilePath(ParamStr(0)));
        frxReport1.LoadFromFile(PathFR3+'DemandProblem1.fr3');
        frxReport1.ShowReport;
      end;
  finally
  fmDemand.quDemandTovarProblem.Close;
  fmDemand.Free;
  end;
end;

procedure OtchetDemand;
var Posts : string;
    Period:TPeriodDate;
begin
 Period:=ZapDate(2);
 if Period[1] = 0 then exit;

 Posts:=SelectPosts;
 if Posts='' then exit;

 fmDemand:= TfmDemand.Create(Application);
  try
    with fmDemand do
      begin
        quDemandProblem.Close;
        RepTitle:='Отчет по дисциплине поставок за';
        if Period[1] = Period[2] then RepTitle:= RepTitle+ DateToStr(Period[1]) + ' г.'
        else RepTitle:= RepTitle+ ' период с ' +DateToStr(Period[1])+' по '+DateToStr(Period[2])+ ' г.';
        quDemandProblem.ParamByName('BeginDate').AsDate  := Period[1];
        quDemandProblem.ParamByName('EndDate').AsDate  := Period[2];
        quDemandProblem.MacroByName('_where').asString  := ' DemandM.PostNo IN '+Posts;
        quDemandProblem.Prepare;
        quDemandProblem.Open;
        ChDir(ExtractFilePath(ParamStr(0)));
        frxReport1.LoadFromFile(PathFR3+'DemandProblem0.fr3');
        frxReport1.ShowReport;
      end;
  finally
  fmDemand.quDemandProblem.Close;
  fmDemand.Free;
  end;
end;
procedure Demands(rTip:integer);
var RetSelNakl:TRetSelNakl;
begin
  fmDemand:= TfmDemand.Create(Application);
  try
    with fmDemand do
      begin
        quPost.Open;
        quSklads.Open;
        case rTip of
          1:begin
              quDemandM.Open;
              ShowModal;
            end;
          2:begin
              quDemandM.Open;
              quDemandM.Append;
              EditDemand(quDemandMNaklNo.AsInteger,Tip);
            end;
          3:begin
              quDemandM.MacroByName('_Where').AsString := ' DemandM.DateTimeBegin >= :BeginDate and '+
              ' DemandM.DateTimeBegin < :EndDate ';
              quDemandM.Prepare;
              quDemandM.ParamByName('BeginDate').AsDate := GetDateFromSQL;
              quDemandM.ParamByName('EndDate').AsDate := GetDateFromSQL+1;
              quDemandM.open;
              ShowModal;
            end;
          4:begin
              quDemandM.MacroByName('_Where').AsString := ' DemandM.DateTimeBegin >= :BeginDate and '+
              ' DemandM.DateTimeBegin < :EndDate ';
              quDemandM.Prepare;
              quDemandM.ParamByName('BeginDate').AsDate := GetDateFromSQL+1;
              quDemandM.ParamByName('EndDate').AsDate := GetDateFromSQL+2;
              quDemandM.open;
              ShowModal;
            end;
          5:begin
               RetSelNakl:=SelectNakl;
               if RetSelNakl.PostNo<>-1 then
                begin
                 if RetSelNakl.DateBegin <> 0 then
                 quDemandM.MacroByName('_Where').AsString := quDemandM.MacroByName('_Where').AsString +
                 ' and DemandM.DateTimeBegin >= :BeginDate ';
                 if RetSelNakl.DateEnd <> 0 then
                 quDemandM.MacroByName('_Where').AsString := quDemandM.MacroByName('_Where').AsString +
                 ' and DemandM.DateTimeBegin < :EndDate ';
                 if RetSelNakl.PostNo <> 0 then
                 quDemandM.MacroByName('_Where').AsString := quDemandM.MacroByName('_Where').AsString +
                 ' and DemandM.PostNo = :PostNo ';
                 quDemandM.Prepare;
                 if RetSelNakl.DateBegin <> 0 then
                 quDemandM.ParamByName('BeginDate').AsDate := RetSelNakl.DateBegin;
                 if RetSelNakl.DateEnd <> 0 then
                 quDemandM.ParamByName('EndDate').AsDate := RetSelNakl.DateEnd+1;
                 if RetSelNakl.PostNo <> 0 then
                 quDemandM.ParamByName('PostNo').AsInteger := RetSelNakl.PostNo;
                 quDemandM.open;
                 ShowModal;
                end;
             end;
          6:begin
            RetSelNakl:=SelectNakl;
//            RetPost:=EditPost(True,True);
             if RetSelNakl.PostNo<>-1 then
                begin
                 Tip:=2;

                 if RetSelNakl.DateBegin <> 0 then
                 quDemandM.MacroByName('_Where').AsString := quDemandM.MacroByName('_Where').AsString +
                 ' and DemandM.DateTimeBegin >= :BeginDate ';
                 if RetSelNakl.DateEnd <> 0 then
                 quDemandM.MacroByName('_Where').AsString := quDemandM.MacroByName('_Where').AsString +
                 ' and DemandM.DateTimeBegin < :EndDate ';
                 if RetSelNakl.PostNo <> 0 then
                 quDemandM.MacroByName('_Where').AsString := quDemandM.MacroByName('_Where').AsString +
                 ' and DemandM.PostNo = :PostNo ';
                 quDemandM.Prepare;
                 if RetSelNakl.DateBegin <> 0 then
                 quDemandM.ParamByName('BeginDate').AsDate := RetSelNakl.DateBegin;
                 if RetSelNakl.DateEnd <> 0 then
                 quDemandM.ParamByName('EndDate').AsDate := RetSelNakl.DateEnd+1;
                 if RetSelNakl.PostNo <> 0 then
                 quDemandM.ParamByName('PostNo').AsInteger := RetSelNakl.PostNo;
                 quDemandM.open;

               {  quDemandM.MacroByName('_Where').AsString := quDemandM.MacroByName('_Where').AsString +
                 ' and DemandM.PostNo =:PostNo ';
                 quDemandM.Prepare;
                 quDemandM.ParamByName('PostNo').AsInteger := RetPost.PostNo;}
                 acInsert.Enabled := False;
                 acDelete.Enabled := False;
{                 quDemandM.Prepare;
                 quDemandM.open;   }
                 ShowModal;
                end;
            end;
        end;
      end;
  finally
  fmDemand.quPost.close;
  fmDemand.quSklads.close;
  fmDemand.quDemandM.Close;
  fmDemand.Free;
  end;
end;
procedure TfmDemand.acExitExecute(Sender: TObject);
begin
Close;
end;

procedure TfmDemand.quDemandMBeforeDelete(DataSet: TDataSet);
begin
 UpdateDemandM.Apply(ukDelete);
end;

procedure TfmDemand.quDemandMBeforePost(DataSet: TDataSet);
begin
 if quDemandM.State = dsInsert then
  begin
   quDemandMNaklNo.asInteger := AutoIncrement(dmDataModule.quWork, 'NaklNo', 'DemandM');
   quDemandMDateInsert.AsDateTime := data.GetDateTimeFromSQL;
   UpdateDemandM.Apply(ukInsert);
  end
 else
  UpdateDemandM.Apply(ukModify);
end;

procedure TfmDemand.quDemandMNewRecord(DataSet: TDataSet);
begin
  quDemandMNom.asInteger := AutoIncrement(dmDataModule.quWork, 'Nom', 'DemandM');
  quDemandMSumma.AsFloat := 0;
  quDemandMSummaIn.AsFloat := 0;
  quDemandMSkladNo.AsInteger := 1;
  quDemandMUserNo.AsInteger := data.UserNo;
end;

procedure TfmDemand.acInsertExecute(Sender: TObject);
begin
  quDemandM.Append;
    EditDemand(quDemandMNaklNo.AsInteger,Tip);
end;

procedure TfmDemand.acDeleteExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены, что хотите удалить заказ?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
   if quDemandMSumma.AsFloat = 0 then quDemandM.Delete
      else
        if (Application.MessageBox('Эаказ не пустой подтвеждаете необходимость удаления?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
             quDemandM.Delete;
end;

procedure TfmDemand.acUpdateExecute(Sender: TObject);
begin
 // quDemandM.Edit;
    EditDemand(quDemandMNaklNo.AsInteger,Tip);
end;

procedure TfmDemand.DBGridEh1DblClick(Sender: TObject);
begin
  acUpdate.Execute;
end;

procedure TfmDemand.DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
  Column: TColumnEh);
begin
  SetSortingInDBGridEh(quDemandM,DBGridEh1, ACol, 'NaklNo', quDemandMNaklNo.AsInteger );
end;

procedure TfmDemand.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, true );
end;

procedure TfmDemand.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmDemand.acPrintExecute(Sender: TObject);
begin
  PrintDemand(quDemandMNaklNo.AsInteger);
end;

procedure TfmDemand.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
  if ParName= 'RepTitle' then ParValue:=RepTitle;
end;

procedure TfmDemand.FormCreate(Sender: TObject);
begin
  Tip := 1;
end;

procedure TfmDemand.quDemandMLockedChange(Sender: TField);
begin
 if (data.CodeAccess<>1) and
    (not quDemandMLocked.AsBoolean) then
  begin
   quDemandM.RevertRecord;
   exit;
  end;
 quWork.SQL.Clear;
 quWork.SQL.Add('select Password2,ColorLocked from Users where UserNo=:UserNo');
 quWork.ParamByName('UserNo').AsInteger:=data.UserNo;
 quWork.Open;
 if not (
    (quWork.FieldByName('Password2').AsString<>'' ) and
    (GetPasswordArhiv=quWork.FieldByName('Password2').AsString)
    ) then
  begin
   quDemandM.RevertRecord;
   quWork.Close;
   exit;
  end;
 quDemandMUserNoLocked.AsInteger:=data.UserNo;
 quDemandMColorLocked.AsInteger:=quWork.FieldByName('ColorLocked').AsInteger;
 quWork.Close;
end;

procedure TfmDemand.DBGridEh1GetCellParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  State: TGridDrawState);
begin
 if quDemandMLocked.AsBoolean then
  begin
   AFont.Color:=quDemandMColorLocked.AsInteger;
  end;
end;

procedure TfmDemand.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
 if tip = 1 then
 acDelete.Enabled:=(not fmDemand.quDemandMLocked.AsBoolean);
end;

procedure TfmDemand.acLoadFromXMLExecute(Sender: TObject);
var PostNo : integer;
begin
 PostNo :=LoadDemandFromXML;
 if PostNo = -1 then Exit;
 quDemandM.Close;
 quDemandM.MacroByName('_Where').AsString := ' DemandM.PostNo = :PostNo ';
 quDemandM.Prepare;
 quDemandM.ParamByName('PostNo').AsInteger := PostNo;
 quDemandM.open;
 quDemandM.Last;
end;

procedure TfmDemand.ToolButton9Click(Sender: TObject);
var NewNaklNo, PostNo,ContractNo : integer;
begin
try
if OpenDialog.Execute then
 begin
  dmDataModule.ADOConnection.Open;
  quLoadDemand.Close;
  quLoadDemand.LoadFromFile(OpenDialog.FileName);
  NewNaklNo := AutoIncrement(dmDataModule.quWork, 'NaklNo', 'DemandM');
  PostNo    :=  GetPostNo(quLoadDemand.FieldByName('OKPO').AsString);
  ContractNo := GetContractNo(PostNo);
  if PostNo = -1 then begin
   ShowMessage('Партнер с кодом ОКПО "'+quLoadDemand.FieldByName('OKPO').AsString+'" отсутствует в базе');
   exit;
  end;

  quDemandM.Append;
  quDemandMNaklNo.AsInteger := NewNaklNo;
//  quDemandMAddressNo.AsInteger    := 1;
  quDemandMPostNo.AsInteger := PostNo;
  quDemandMDateNakl.AsDateTime :=  GetDateFromSQL;
  quDemandMContractNo.AsInteger := ContractNo;
  if PostNo = dmDataModule.FirmNo then
   quDemandMServiceNo.AsInteger := 5
  else
   quDemandMServiceNo.AsInteger := 1;
  quDemandMDateTimeBegin.AsDateTime := GetDateFromSQL;
  quDemandM.Post;

  quLoadDemand.First;
  while not quLoadDemand.Eof do
   begin
    quTovar.Close;
    quTovar.ParamByName('TovarNo').AsInteger :=quLoadDemand.FieldByName('TovarNo').AsInteger;
    quTovar.Open;
    if (quTovar.RecordCount) <> 0 then
     begin
      quInsertDemandD.ParamByName('NaklNo').AsInteger  := NewNaklNo;
      quInsertDemandD.ParamByName('PrihNo').AsInteger  := quLoadDemand.FieldByName('RasNo').AsInteger;
      quInsertDemandD.ParamByName('TovarNo').AsInteger := quLoadDemand.FieldByName('TovarNo').AsInteger;
      quInsertDemandD.ParamByName('Kol').AsCurrency    := quLoadDemand.FieldByName('Kol').AsCurrency;
      quInsertDemandD.ParamByName('Price').AsCurrency  := quLoadDemand.FieldByName('PriceOut').AsCurrency;
      quInsertDemandD.ExecSQL;
     end
    else
     Application.MessageBox(Pchar('Товара с кодом '+(quLoadDemand.FieldByName('TovarNo').AsString)+' нет в базе'),'Ошибка!',MB_OK+MB_ICONERROR );

    quLoadDemand.Next;
   end;

  quDemandM.Close;
  quDemandM.Open;
  quDemandM.Locate('NaklNo',NewNaklNo,[]);

 end;

finally
quTovar.Close;
quContract.Close;
quLoadDemand.Close;
dmDataModule.ADOConnection.Close;
end;
end;

function TfmDemand.GetContractNo(PostNo: integer): integer;
begin
  quContract.Close;
  quContract.ParamByName('PostNo').AsInteger := PostNo;
  quContract.Open;
  if quContract.RecordCount > 0 then Result := quContractContractNo.AsInteger
                                else Result := -1;
  quContract.Close;
end;

procedure TfmDemand.acShowFotoExecute(Sender: TObject);
begin
 ShowDocFoto(7,quDemandMNaklNo.AsInteger,'', true);
end;

end.
