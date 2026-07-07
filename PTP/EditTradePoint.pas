unit EditTradePoint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  StdCtrls, Buttons, Mask,Db, DBCtrls, RxLookup, ExtCtrls,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxSpinEdit,
  cxTimeEdit, cxDBEdit, ToolEdit, CurrEdit, RXDBCtrl, RxMemDS, Grids,
  DBGridEh, ActnList, Menus,EditTimetableOfDelivery;

type
  TfmEditTradePoint = class(TForm)
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    GroupBox2: TGroupBox;
    DBText1: TDBText;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit2: TDBEdit;
    Label7: TLabel;
    GroupBox3: TGroupBox;
    RxDBLookupCombo3: TRxDBLookupCombo;
    Label8: TLabel;
    Label10: TLabel;
    RxDBLookupCombo5: TRxDBLookupCombo;
    cxDBTimeEdit1: TcxDBTimeEdit;
    Label11: TLabel;
    cxDBTimeEdit2: TcxDBTimeEdit;
    Label12: TLabel;
    GroupBox4: TGroupBox;
    DBEdit4: TDBEdit;
    Label6: TLabel;
    DBCheckBox1: TDBCheckBox;
    Panel1: TPanel;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    cxDBTimeEdit3: TcxDBTimeEdit;
    Label5: TLabel;
    cxDBTimeEdit4: TcxDBTimeEdit;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    GroupBox5: TGroupBox;
    Panel2: TPanel;
    Panel3: TPanel;
    bbAddEmployee: TBitBtn;
    bbDelEmployee: TBitBtn;
    mdEmployee: TRxMemoryData;
    dsEmployee: TDataSource;
    mdEmployeeEmployeeNo: TIntegerField;
    mdEmployeeFIO: TStringField;
    DBGridEh1: TDBGridEh;
    pmEmployee: TPopupMenu;
    ActionList1: TActionList;
    aDelEmployee: TAction;
    aAddEmployee: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    dsTimetableOfDelivery: TDataSource;
    pmTimetableOfDelivery: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    mdTimetableOfDelivery: TRxMemoryData;
    GroupBox6: TGroupBox;
    Panel4: TPanel;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    Panel5: TPanel;
    DBGridEh2: TDBGridEh;
    aDelTimetableOfDelivery: TAction;
    aAddTimetableOfDelivery: TAction;
    aEditTimetableOfDelivery: TAction;
    N3: TMenuItem;
    BitBtn5: TBitBtn;
    RxDBComboEdit1: TRxDBComboEdit;
    GroupBox7: TGroupBox;
    Panel6: TPanel;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    Panel7: TPanel;
    DBGridEh3: TDBGridEh;
    pmPlanCategory: TPopupMenu;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    dsPlanCategory: TDataSource;
    mdPlanCategory: TRxMemoryData;
    aAddPlanCategory: TAction;
    aDelPlanCategory: TAction;
    mdPlanCategoryPlanCategoryNo: TIntegerField;
    mdPlanCategoryPlanCategoryName: TStringField;
    mdPlanCategoryGroupDistributionNo: TIntegerField;
    mdPlanCategoryGroupDistributionName: TStringField;
    mdTimetableOfDeliveryDayofWeekNo: TIntegerField;
    mdTimetableOfDeliveryDayofWeekName: TStringField;
    mdTimetableOfDeliveryGroupDistributionNo: TSmallintField;
    mdTimetableOfDeliveryGroupDistributionName: TStringField;
    mdTimetableOfDeliveryTimeDelivery: TStringField;
    Label9: TLabel;
    RxDBLookupCombo1: TRxDBLookupCombo;
    Label16: TLabel;
    DBEdit7: TDBEdit;
    procedure BitBtn2Click(Sender: TObject);
    procedure aAddEmployeeExecute(Sender: TObject);
    procedure aDelEmployeeExecute(Sender: TObject);
    procedure aDelTimetableOfDeliveryExecute(Sender: TObject);
    procedure aAddTimetableOfDeliveryExecute(Sender: TObject);
    procedure aEditTimetableOfDeliveryExecute(Sender: TObject);
    procedure RxDBComboEdit1ButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure aDelPlanCategoryExecute(Sender: TObject);
    procedure aAddPlanCategoryExecute(Sender: TObject);
    function  GetGroupDistributionList : string;
    procedure FormCreate(Sender: TObject);
  private
    PlanCategoryChanged : Boolean;
    TimetableOfDeliveryChanged : Boolean;
    procedure SetPlanCategoryChanged;
    procedure SetTimetableOfDeliveryChanged;
    function CheckTimetableOfDelivery(RetTimetableOfDelivery:TRetTimetableOfDelivery):Boolean;
    { Private declarations }
  public
    { Public declarations }
    procedure SaveEployee;
    procedure SaveTimetableOfDelivery;
    procedure SavePlanCategory;
  end;

var
  fmEditTradePoint: TfmEditTradePoint;
   procedure EnterEditTradePoint;

implementation
 uses  data_tp,Employee,PopulatedPoint,PlanCategoryGroupDistribution, iutils;
{$R *.dfm}
procedure EnterEditTradePoint;
begin
 fmEditTradePoint:= TfmEditTradePoint.Create(Application);
 try
 with fmEditTradePoint,DataProject do
  begin
  quTypeTradePoint.Close;
  quTypeTradePoint.Open;
  quPlanCategory.Close;
  quPlanCategory.Open;
  quTradeRegion.Close;
  quTradeRegion.Open;
  quPopulatedPoint.Close;
  quPopulatedPoint.Open;
  quEmployeeTradePoint.Close;
  quEmployeeTradePoint.MacroByName('_TradePointNo').AsInteger := quTradePointTradePointNo.AsInteger;
  quEmployeeTradePoint.Prepare;
  quEmployeeTradePoint.Open;
  mdEmployee.Open;
  mdEmployee.LoadFromDataSet(DataProject.quEmployeeTradePoint,quEmployeeTradePoint.RecordCount,lmAppend);
  mdEmployee.SortOnFields('FIO');
  quTimetableOfDelivery.Close;
  quTimetableOfDelivery.MacroByName('_TradePointNo').AsInteger := quTradePointTradePointNo.AsInteger;
  quTimetableOfDelivery.Prepare;
  quTimetableOfDelivery.Open;
  mdTimetableOfDelivery.Open;
  mdTimetableOfDelivery.LoadFromDataSet(quTimetableOfDelivery,quTimetableOfDelivery.RecordCount,lmAppend);
  mdTimetableOfDelivery.SortOnFields('DayofWeekNo');

  quTradePointPlanCategoryGroupDistribution.Close;
  quTradePointPlanCategoryGroupDistribution.MacroByName('_TradePointNo').AsInteger  :=   quTradePointTradePointNo.AsInteger;
  quTradePointPlanCategoryGroupDistribution.Open;
  mdPlanCategory.Open;
  mdPlanCategory.LoadFromDataSet(quTradePointPlanCategoryGroupDistribution,quTradePointPlanCategoryGroupDistribution.RecordCount,lmAppend);
  mdPlanCategory.SortOnFields('PlanCategoryName');
  WindowState := wsMaximized;
  if ShowModal=mrOk then
    begin
        if DataProject.quTradePoint.State in [dsInsert,dsEdit] then
        begin
         if (DataProject.quTradePointStartTimeOfWork.AsDateTime = DataProject.quTradePointEndTimeOfWork.AsDateTime)
            and (TimeToStr(DataProject.quTradePointStartTimeOfWork.AsDateTime) = '0:00:00')
            then
             begin
              DataProject.quTradePointStartTimeOfWork.AsVariant := Null;
              DataProject.quTradePointEndTimeOfWork.AsVariant   := Null;
             end;
         if (DataProject.quTradePointStartTimeOfBreak.AsDateTime = DataProject.quTradePointEndTimeOfBreak.AsDateTime)
             and (TimeToStr(DataProject.quTradePointStartTimeOfBreak.AsDateTime) = '0:00:00')
             then
             begin
               DataProject.quTradePointStartTimeOfBreak.AsVariant := Null;
               DataProject.quTradePointEndTimeOfBreak.AsVariant   := Null;
             end;
         if DataProject.quTradePointGEOwidth.AsString = '' then DataProject.quTradePointGEOwidth.AsVariant := Null;
         if DataProject.quTradePointGEOlongitude.AsString = '' then DataProject.quTradePointGEOlongitude.AsVariant := Null;
         PostWithMessage(DataProject.quTradePoint);
        end;
         SaveEployee;
         SaveTimetableOfDelivery;
         SavePlanCategory;
    end
   else
    begin
     if DataProject.quTradePoint.State in [dsInsert,dsEdit] then
      DataProject.quTradePoint.Cancel;
    end;
  end;
 finally
  DataProject.quTypeTradePoint.Close;
  DataProject.quPlanCategory.Close;
  DataProject.quTradeRegion.Close;
  DataProject.quPopulatedPoint.Close;
 fmEditTradePoint.Free;
 end;
end;
procedure TfmEditTradePoint.BitBtn2Click(Sender: TObject);
Var D, W : double;
    StrMessage : string;
begin
  DBEdit5.Text := StringReplace(DBEdit5.Text,',','.',[rfReplaceAll]);
  DBEdit6.Text := StringReplace(DBEdit6.Text,',','.',[rfReplaceAll]);
  StrMessage := '';

  D:= StrToFloatDef(StringReplace(DBEdit5.Text,'.',',',[rfReplaceAll]),-99999999);
  W:= StrToFloatDef(StringReplace(DBEdit6.Text,'.',',',[rfReplaceAll]),-99999999);

  if DBEdit3.Text = ''  then
    begin
      DBEdit3.Color := clRed;
      StrMessage := 'Название торговой точки поле обязательное для ввода !!!'+CHR(10)+CHR(13);
    end
    else DBEdit3.Color := clWindow;
    if ((D < 0) or (D > 90)) and (DBEdit5.Text <> '') then
    begin
      DBEdit5.Color := clRed;
      StrMessage := StrMessage + 'Долгота введена не правильно !!!'+CHR(10)+CHR(13);
    end else DBEdit5.Color := clWindow;
    if ((W < 0) or (W > 90)) and (DBEdit6.Text <> '') then
    begin
      DBEdit6.Color := clRed;
      StrMessage := StrMessage + 'Широта введена не правильно !!!'+CHR(10)+CHR(13);
    end else DBEdit6.Color := clWindow;
    if RxDBLookupCombo3.Text = '' then
    begin
      RxDBLookupCombo3.Color := clRed;
      StrMessage := StrMessage + 'Тип торговой точки обязательное поле !!!'+CHR(10)+CHR(13);
    end else RxDBLookupCombo3.Color := clWindow;
    if RxDBLookupCombo5.Text = '' then
    begin
      RxDBLookupCombo5.Color := clRed;
      StrMessage := StrMessage + 'Торговый регион обязательное поле !!!'+CHR(10)+CHR(13);
    end else RxDBLookupCombo5.Color := clWindow;
    if RxDBComboEdit1.Text = '' then
    begin
      RxDBComboEdit1.Color := clRed;
      StrMessage := StrMessage + 'Населенный пункт обязательное поле !!!'+CHR(10)+CHR(13);
    end else RxDBComboEdit1.Color := clWindow;

    if (DBEdit3.Color = clWindow) and (DBEdit5.Color = clWindow)
    and (DBEdit6.Color = clWindow) and (RxDBLookupCombo3.Color = clWindow)
    and (RxDBComboEdit1.Color = clWindow)
    then ModalResult := mrOk
    else Application.MessageBox(PAnsiChar(StrMessage),'Внимание',MB_OK);
end;

procedure TfmEditTradePoint.SaveEployee;
var
    str, DelStr, InsStr : string;
begin
  str:='';
  mdEmployee.First;
  while not mdEmployee.Eof  do
    begin
      str := str + mdEmployeeEmployeeNo.AsString+',';
      mdEmployee.Next;
    end;
  if str = '' then begin DelStr:= '0=0'; InsStr := '1=0'; end else
  begin
     DelStr := ' EmployeeNo not in ('+copy(str,1,Length(str)-1)+')';
     InsStr := ' e.EmployeeNo in ('+copy(str,1,Length(str)-1)+')';
  end;
  with DataProject do
    begin
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('Delete from  EmployeeTradePoint where TradePointNo = '+
      quTradePointTradePointNo.asString+ ' and '+DelStr);
      quWork.ExecSQL;

      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('Insert into EmployeeTradePoint(TradePointNo,EmployeeNo)'+
      'select '+ quTradePointTradePointNo.asString+
      ',e.EmployeeNo from Employee e left outer join EmployeeTradePoint etp on etp.EmployeeNo = e.EmployeeNo and etp.TradePointNo = '+
      quTradePointTradePointNo.asString+' where etp.TradePointNo is null and '+InsStr);
      quWork.ExecSQL;
    end;
end;


procedure TfmEditTradePoint.aAddEmployeeExecute(Sender: TObject);
var RetEmployee : TRetEmployee;
    str : string;
begin
  str:='';
  mdEmployee.First;
  while not mdEmployee.Eof  do
    begin
      str := str + mdEmployeeEmployeeNo.AsString+',';
      mdEmployee.Next;
    end;
  if str = '' then str:= '0=0' else str := 'e.EmployeeNo not in ('+copy(str,1,Length(str)-1)+')';
  RetEmployee := EnterEmployee(True,str);
  if RetEmployee.EmployeeNo <> 0 then
     begin
       mdEmployee.Append;
       mdEmployeeEmployeeNo.AsInteger := RetEmployee.EmployeeNo;
       mdEmployeeFIO.AsString := RetEmployee.EmployeeName;
       mdEmployee.Post;
     end;
end;

procedure TfmEditTradePoint.aDelEmployeeExecute(Sender: TObject);
begin
  if not mdEmployee.IsEmpty then
      mdEmployee.Delete;
end;

procedure TfmEditTradePoint.aDelTimetableOfDeliveryExecute(
  Sender: TObject);
begin
  if not mdTimetableOfDelivery.IsEmpty then
     begin
       mdTimetableOfDelivery.Delete;
       SetTimetableOfDeliveryChanged;
     end;
end;

procedure TfmEditTradePoint.aAddTimetableOfDeliveryExecute(
  Sender: TObject);
var  RetTimetableOfDelivery: TRetTimetableOfDelivery ;
begin
    RetTimetableOfDelivery.DayOfWeekNo := -1;
    EnterEditTimetableOfDelivery(RetTimetableOfDelivery);
   if RetTimetableOfDelivery.DayOfWeekNo <> -1 then
     if CheckTimetableOfDelivery(RetTimetableOfDelivery) then
     begin
       mdTimetableOfDelivery.Append;
       mdTimetableOfDeliveryDayofWeekNo.AsInteger           := RetTimetableOfDelivery.DayOfWeekNo;
       mdTimetableOfDeliveryDayofWeekName.AsString          := RetTimetableOfDelivery.DayOfWeekName;
       mdTimetableOfDeliveryGroupDistributionName.AsString  := RetTimetableOfDelivery.GroupDistributionName ;
       mdTimetableOfDeliveryGroupDistributionNo.AsInteger   := RetTimetableOfDelivery.GroupDistributionNo;
       mdTimetableOfDeliveryTimeDelivery.AsString           := RetTimetableOfDelivery.Time;
       mdTimetableOfDelivery.Post;
       SetTimetableOfDeliveryChanged;
       mdTimetableOfDelivery.SortOnFields('DayofWeekNo');
     end;
end;

procedure TfmEditTradePoint.aEditTimetableOfDeliveryExecute(
  Sender: TObject);
var  RetTimetableOfDelivery: TRetTimetableOfDelivery ;
     EditFlag : Boolean;
begin
   RetTimetableOfDelivery.DayOfWeekNo           := mdTimetableOfDeliveryDayofWeekNo.AsInteger;
   RetTimetableOfDelivery.DayOfWeekName         := mdTimetableOfDeliveryDayofWeekName.AsString;
   RetTimetableOfDelivery.GroupDistributionNo   := mdTimetableOfDeliveryGroupDistributionNo.AsInteger;
   RetTimetableOfDelivery.GroupDistributionName := mdTimetableOfDeliveryGroupDistributionName.AsString;
   RetTimetableOfDelivery.Time                  := mdTimetableOfDeliveryTimeDelivery.AsString;
   EnterEditTimetableOfDelivery(RetTimetableOfDelivery);
   if RetTimetableOfDelivery.DayOfWeekNo <> -1 then
    begin
    if (RetTimetableOfDelivery.DayOfWeekNo = mdTimetableOfDeliveryDayofWeekNo.AsInteger) and
       (RetTimetableOfDelivery.GroupDistributionNo = mdTimetableOfDeliveryGroupDistributionNo.AsInteger)
        then EditFlag := True
        else EditFlag := CheckTimetableOfDelivery(RetTimetableOfDelivery);
    if EditFlag then
     begin
       mdTimetableOfDelivery.Edit;
       mdTimetableOfDeliveryDayofWeekNo.AsInteger           := RetTimetableOfDelivery.DayOfWeekNo;
       mdTimetableOfDeliveryDayofWeekName.AsString          := RetTimetableOfDelivery.DayOfWeekName;
       mdTimetableOfDeliveryGroupDistributionName.AsString  := RetTimetableOfDelivery.GroupDistributionName ;
       mdTimetableOfDeliveryGroupDistributionNo.AsInteger   := RetTimetableOfDelivery.GroupDistributionNo;
       mdTimetableOfDeliveryTimeDelivery.AsString           := RetTimetableOfDelivery.Time ;
       mdTimetableOfDelivery.Post;
       SetTimetableOfDeliveryChanged;
       mdTimetableOfDelivery.SortOnFields('DayofWeekNo');
     end;
    end;
end;

procedure TfmEditTradePoint.SaveTimetableOfDelivery;
begin
 if TimetableOfDeliveryChanged then
  with DataProject do
    begin
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('Delete from TimetableOfDelivery where TradePointNo = '+ quTradePointTradePointNo.asString);
      quWork.ExecSQL;
      mdTimetableOfDelivery.First;
      while not mdTimetableOfDelivery.Eof  do
        begin
          quWork.SQL.Clear;
          quWork.SQL.Add('Insert into TimetableOfDelivery(TradePointNo,GroupDistributionNo,DayofWeekNo,TimeDelivery)'+
                         'select '+ quTradePointTradePointNo.asString+ ',' +
                                    mdTimetableOfDeliveryGroupDistributionNo.AsString+','+
                                    mdTimetableOfDeliveryDayofWeekNo.AsString+','+
                                    '''1899-12-30 '+mdTimetableOfDeliveryTimeDelivery.AsString+':00.000''');
          quWork.ExecSQL;
          mdTimetableOfDelivery.Next;
      end;
      quWork.Close;
    end;
end;

procedure TfmEditTradePoint.RxDBComboEdit1ButtonClick(Sender: TObject);
var RetPopulatedPoint : TRetPopulatedPoint;
begin
  DataProject.quPopulatedPoint.Locate('PopulatedPointNo',DataProject.quTradePointPopulatedPointNo.AsInteger, [] );
  RetPopulatedPoint :=  EnterPopulatedPoint(True);
  if RetPopulatedPoint.PopulatedPointNo <> 0 then
   begin
     if not (DataProject.quTradePoint.State in [dsInsert,dsEdit]) then DataProject.quTradePoint.Edit;
     DataProject.quTradePointPopulatedPointNo.AsInteger := RetPopulatedPoint.PopulatedPointNo ;
     DataProject.quTradePointPopulatedPointNameLC.AsString := RetPopulatedPoint.PopulatedPointName;
   end;
end;

procedure TfmEditTradePoint.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if (DataProject.quTradePoint.State in [dsInsert,dsEdit]) and (ModalResult in [mrCancel] ) then
  begin
    if (Application.MessageBox('Сохранить изменения?','Выход с сохранением',MB_YESNO or MB_DEFBUTTON2)=ID_YES)
      then ModalResult := mrOk
      else ModalResult := mrCancel;
  end;
end;

procedure TfmEditTradePoint.aDelPlanCategoryExecute(Sender: TObject);
begin
  if not mdPlanCategory.IsEmpty then
     begin
      mdPlanCategory.Delete;
      SetPlanCategoryChanged;
     end;
end;

procedure TfmEditTradePoint.aAddPlanCategoryExecute(Sender: TObject);
var i : integer;
    List : TList;
begin
List := EnterPlanCategoryGroupDistribution(GetGroupDistributionList);
for i := 0 to List.Count-1 do
  begin
       mdPlanCategory.Append;
       mdPlanCategoryPlanCategoryNo.AsInteger := TRetPlanCategoryGroupDistribution(List[i]).PlanCategoryNo;
       mdPlanCategoryPlanCategoryName.AsString := TRetPlanCategoryGroupDistribution(List[i]).PlanCategoryName;
       mdPlanCategoryGroupDistributionNo.AsInteger := TRetPlanCategoryGroupDistribution(List[i]).GroupDistributionNo;
       mdPlanCategoryGroupDistributionName.AsString := TRetPlanCategoryGroupDistribution(List[i]).GroupDistributionName ;
       mdPlanCategory.Post;
       SetPlanCategoryChanged;
  end;
end;

function TfmEditTradePoint.GetGroupDistributionList: string;
var SelectedIndex : integer;
begin
   SelectedIndex := DBGridEh3.SelectedIndex;
   Result := '';
   mdPlanCategory.First;
   while not mdPlanCategory.Eof do
    begin
      Result := Result + mdPlanCategoryGroupDistributionNo.AsString + ',';
      mdPlanCategory.Next;
    end;
   if Result <> '' then Result := Copy(Result,1,Length(Result)-1);
   DBGridEh3.SelectedIndex := SelectedIndex;
end;

procedure TfmEditTradePoint.SavePlanCategory;
begin
 if PlanCategoryChanged then
  with DataProject do
    begin
      quWork.Close;
      quWork.SQL.Clear;
      quWork.SQL.Add('Delete from TradePointPlanCategory where TradePointNo = '+ quTradePointTradePointNo.asString);
      quWork.ExecSQL;
      mdPlanCategory.First;
      while not mdPlanCategory.Eof  do
        begin
          quWork.SQL.Clear;
          quWork.SQL.Add('Insert into TradePointPlanCategory(TradePointNo,PlanCategoryNo,GroupDistributionNo)'+
                         'select '+ quTradePointTradePointNo.asString+ ',' +
                                    mdPlanCategoryPlanCategoryNo.AsString+','+
                                    mdPlanCategoryGroupDistributionNo.AsString);
          quWork.ExecSQL;
          mdPlanCategory.Next;
      end;
      quWork.Close;
    end;
end;

procedure TfmEditTradePoint.FormCreate(Sender: TObject);
begin
  PlanCategoryChanged := False;
  TimetableOfDeliveryChanged := False;
end;

procedure TfmEditTradePoint.SetPlanCategoryChanged;
begin
  PlanCategoryChanged := True;
end;

procedure TfmEditTradePoint.SetTimetableOfDeliveryChanged;
begin
  TimetableOfDeliveryChanged := True;
end;

function TfmEditTradePoint.CheckTimetableOfDelivery(
  RetTimetableOfDelivery: TRetTimetableOfDelivery): Boolean;
var   Bookmark : string;
begin
 Bookmark := mdTimetableOfDelivery.Bookmark;
 Result := True;
 mdTimetableOfDelivery.First;
 while not mdTimetableOfDelivery.Eof  do
   begin
     if (RetTimetableOfDelivery.DayOfWeekNo = mdTimetableOfDeliveryDayofWeekNo.AsInteger) and
        (RetTimetableOfDelivery.GroupDistributionNo = mdTimetableOfDeliveryGroupDistributionNo.AsInteger)
          then  Result := False;
        mdTimetableOfDelivery.Next;
   end;
  mdTimetableOfDelivery.Bookmark := Bookmark;
  if not Result then Application.MessageBox('Нельзя планировать в день две поставки товара!','Внимание',MB_OK);
end;

end.
