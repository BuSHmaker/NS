unit OstatkiFull0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, Grids, DBGridEh, DB, DBTables, StdCtrls, ComCtrls,
  ToolWin, ADODB, Mask, ToolEdit, cxGraphics, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCheckComboBox, RxQuery,IUtils,
  cxDBCheckComboBox, CheckLst, Buttons, ExtCtrls, DBCtrlsEh, SelectCompany0,
  RxMemDS   ;

type
  TfmOstatkiFull = class(TForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    Label1: TLabel;
    DateTimePicker1: TDateTimePicker;
    Label2: TLabel;
    DateTimePicker2: TDateTimePicker;
    Label3: TLabel;
    cbPoints: TComboBox;
    quPoint: TQuery;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointDataBaseName: TStringField;
    DBGridEh1: TDBGridEh;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    aExit: TAction;
    aRefresh: TAction;
    spOstatkiFull: TADOStoredProc;
    dsOstatkiFull: TDataSource;
    spOstatkiFullTovarNo: TSmallintField;
    spOstatkiFullNameTovar: TStringField;
    spOstatkiFullCompanyName: TStringField;
    spOstatkiFullOstMain: TBCDField;
    spOstatkiFullOstSOH: TBCDField;
    spOstatkiFullRashod: TBCDField;
    spOstatkiFullDemandSOH: TBCDField;
    spOstatkiFullZakaz: TBCDField;
    aExcel: TAction;
    spOstatkiFullRashodPost: TBCDField;
    spOstatkiFullKolPerPak: TBCDField;
    spOstatkiFullKolPakOnTray: TSmallintField;
    spOstatkiFullZakazPak: TBCDField;
    spOstatkiFullZakazPallet: TBCDField;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName: TStringField;
    quCompanyAddKey1: TBooleanField;
    quCompanyAddKey2: TBooleanField;
    Panel1: TPanel;
    cePost: TComboEdit;
    Label4: TLabel;
    ceCompany: TComboEdit;
    Label5: TLabel;
    Panel2: TPanel;
    cxChCBColumn: TcxCheckComboBox;
    Label6: TLabel;
    spOstatkiFullOstFull: TBCDField;
    spOstatkiFullStockInDays: TBCDField;
    quWork: TRxQuery;
    quWorkZakaz: TBCDField;
    quWorkPointNo: TIntegerField;
    MemData: TRxMemoryData;
    MemDataTovarNo: TBCDField;
    MemDataZakaz: TBCDField;
    MemDataPointNo: TIntegerField;
    quWorkTovarNo: TIntegerField;
    procedure aExitExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbPointsChange(Sender: TObject);
    procedure aRefreshExecute(Sender: TObject);
    procedure spOstatkiFullBeforePost(DataSet: TDataSet);
    procedure aExcelExecute(Sender: TObject);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure cePostButtonClick(Sender: TObject);
    procedure ceCompanyButtonClick(Sender: TObject);
    procedure cxChCBColumnPropertiesChange(Sender: TObject);
    procedure spOstatkiFullCalcFields(DataSet: TDataSet);
    procedure DateTimePicker1Change(Sender: TObject);
    procedure aExcelUpdate(Sender: TObject);
  private
    { Private declarations }
    ListPost, ListCompany: TList;
    PostName, PostOKPO, Company : string;
    SearchString: String;
    DateDiff: extended;
    procedure OnChangeField;
  public
    { Public declarations }
  end;

var
  fmOstatkiFull: TfmOstatkiFull;
  procedure OstatkiFull;

implementation

{$R *.dfm}

uses data0, SelectPostForSchedule0, cxCheckBox;

procedure OstatkiFull;
begin
 try
 fmOstatkiFull:=TfmOstatkiFull.Create(Application);
 fmOstatkiFull.ShowModal;
 finally
 fmOstatkiFull.spOstatkiFull.Close;
 fmOstatkiFull.quPoint.Close;
 fmOstatkiFull.quCompany.Close;
 fmOstatkiFull.MemData.Close;
 end

end;

procedure TfmOstatkiFull.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmOstatkiFull.FormCreate(Sender: TObject);
var
 Year,Month,Day,i:word;
begin
 try
 MemData.Open;
 ListCompany := TList.Create;
 spOstatkiFull.Parameters.FindParam('@OrderBy').Value:='CompanyName, NameTovar';

 PostOKPO:= '';
 Company:= '';
 DecodeDate(Date(),Year,Month,Day);
 DateTimePicker1.Date:= Date-14;
 DateTimePicker2.Date:= Date+1;
 DateDiff:= DateTimePicker2.Date - DateTimePicker1.Date;
 if DateDiff = 0 then
  DateDiff:=1;


 quPoint.Close;
 quPoint.Open;
 cbPoints.Items.Clear;
 While Not quPoint.Eof do  begin
   cbPoints.Items.AddObject(quPoint.FieldValues['PointName'],TObject(quPointPointNo.AsInteger));
   quPoint.Next;
 end;
 cbPoints.ItemIndex := 0;

 quCompany.Close;
 quCompany.Open;
 quCompany.First;
 while not quCompany.Eof do
  begin
   if quCompanyAddKey1.AsBoolean then
    begin
     ListCompany.Add(TRCompany.Create(quCompanyCompanyNo.asInteger, quCompanyCompanyName.AsString )) ;
     ceCompany.Text := ceCompany.Text + quCompanyCompanyName.AsString + ',';
     Company:= Company + ','+ quCompanyCompanyNo.AsString;
    end;
   quCompany.Next;
  end;

 if  Company <> '' then
 begin
  Delete(Company,1,1);
  Company:='('+Company+')';
 end; 

 cxChCBColumn.Properties.DropDownRows:= DBGridEh1.Columns.Count;
 for i:=0 to DBGridEh1.Columns.Count-1 do
  begin
   cxChCBColumn.Properties.Items.AddCheckItem(DBGridEh1.Columns[i].Title.Caption);
   cxChCBColumn.States[i]:=cbsChecked;
  end

 finally
// quPoint.Close;
 end;

end;

procedure TfmOstatkiFull.cbPointsChange(Sender: TObject);
begin
// ShowMessage('PointNo='+IntToStr(Integer(cbPoints.Items.Objects[cbPoints.ItemIndex] )));
 aRefresh.Execute;
end;

procedure TfmOstatkiFull.aRefreshExecute(Sender: TObject);
var i:integer;
begin
 try
  if not spOstatkiFull.IsEmpty    then
   begin
    spOstatkiFull.First;
    Memdata.First;

    // ---- удаляем из временной таблицы все записи, связанные с текущим PointNo
    for i:=0 to Memdata.RecordCount-1 do
     begin
      if MemDataPointNo.AsInteger = spOstatkiFull.Parameters.FindParam('@PointNo').Value then
       begin
        MemData.Delete;
       end;
      MemData.Next;
     end;

 //   ShowMessage('После удаления ='+IntToStr(Memdata.RecordCount));

    // --- вносим во временную таблицу все записи , у которых заказ не равен 0 по текущему pointNo
    spOstatkiFull.DisableControls;
    while not spOstatkiFull.Eof do
     begin
      if spOstatkiFullZakaz.AsCurrency <> 0 then
       begin
    //    Memdata.Open;
        MemData.Append;
        MemDataTovarNo.AsInteger:= spOstatkiFullTovarNo.AsInteger;
        MemDataZakaz.AsCurrency:= spOstatkiFullZakaz.AsCurrency;
        MemDataPointNo.AsInteger:= spOstatkiFull.Parameters.FindParam('@PointNo').Value;
        Memdata.Post;
       end;
      spOstatkiFull.Next;
     end;
    spOstatkiFull.EnableControls;
 //   ShowMessage('После добавления ='+IntToStr(Memdata.RecordCount));
   end;

  spOstatkiFull.Close;
  spOstatkiFull.Parameters.FindParam('@DateBegin').Value:=DateTimePicker1.Date;
  spOstatkiFull.Parameters.FindParam('@DateEnd').Value:=DateTimePicker2.Date;
  spOstatkiFull.Parameters.FindParam('@PointNo').Value:=Integer(cbPoints.Items.Objects[cbPoints.ItemIndex] );
  spOstatkiFull.Parameters.FindParam('@PostOKPO').Value:=PostOKPO;
  spOstatkiFull.Parameters.FindParam('@Company').Value:=Company;
  spOstatkiFull.Open;

  // записываем из временной таблицы в колонку Zakaz данные по текущему PointNo
 // MemData.Open;
  Memdata.First;
  DBGridEh1.Col := DBGridEh1.DataSource.DataSet.FieldByName('Zakaz').Index;
  while  not MemData.Eof do
   begin
    if MemDataPointNo.AsInteger = Integer(cbPoints.Items.Objects[cbPoints.ItemIndex] ) then
     begin
      if spOstatkiFull.Locate('TovarNo',MemDataTovarNo.AsInteger,[]) then
       begin
        spOstatkiFull.edit;
        spOstatkiFullZakaz.AsCurrency:= MemDataZakaz.AsCurrency;
        spOstatkiFull.Post;
       end

     end;
    MemData.Next;
   end;
  spOstatkiFull.First;
  //spOstatkiFull.Edit;
 finally

 end;
end;

procedure TfmOstatkiFull.cePostButtonClick(Sender: TObject);
var i : integer;
    RPost:TRPost;
begin
 ListPost:=SelectPostForReport;
 PostName := '';
 PostOKPO :='';
 for i := 0 to ListPost.Count-1 do
   begin
    RPost := ListPost[i];
    PostName := PostName+','+RPost.Name;
    PostOKPO := PostOKPO+','+''''+RPost.OKPO+'''';
   end;
 if  PostOKPO <> '' then
  begin
   Delete(PostName,1,1);
   Delete(PostOKPO,1,1);
   PostOKPO:='('+PostOKPO+')';
  end;
 cePost.Text:= PostName;
end;

procedure TfmOstatkiFull.OnChangeField;
begin
  if DBGridEh1.SelectedField.FieldName = 'Zakaz' then
    begin
     if spOstatkiFull.FieldByName('KolPerPak').AsCurrency <> 0  then
       begin
        spOstatkiFull.FieldByName('ZakazPak').AsCurrency := spOstatkiFull.FieldByName('Zakaz').AsCurrency / spOstatkiFull.FieldByName('KolPerPak').AsCurrency;
        if spOstatkiFull.FieldByName('KolPakOnTray').AsCurrency <> 0  then
          spOstatkiFull.FieldByName('ZakazPallet').AsCurrency := spOstatkiFull.FieldByName('Zakaz').AsCurrency / spOstatkiFull.FieldByName('KolPerPak').AsCurrency/ spOstatkiFull.FieldByName('KolPakOnTray').AsCurrency
        else
          spOstatkiFull.FieldByName('ZakazPallet').AsCurrency :=0;
       end
     else
       begin
        spOstatkiFull.FieldByName('ZakazPallet').AsCurrency :=0;
        spOstatkiFull.FieldByName('ZakazPak').AsCurrency :=0;
       end;
    end;

  if DBGridEh1.SelectedField.FieldName = 'ZakazPak' then
    begin
     spOstatkiFull.FieldByName('Zakaz').AsCurrency := spOstatkiFull.FieldByName('ZakazPak').AsCurrency * spOstatkiFull.FieldByName('KolPerPak').AsCurrency;
     if spOstatkiFull.FieldByName('KolPakOnTray').AsCurrency <> 0  then
       spOstatkiFull.FieldByName('ZakazPallet').AsCurrency := spOstatkiFull.FieldByName('ZakazPak').AsCurrency / spOstatkiFull.FieldByName('KolPakOnTray').AsCurrency
     else
       spOstatkiFull.FieldByName('ZakazPallet').AsCurrency :=0;
    end;

  if DBGridEh1.SelectedField.FieldName = 'ZakazPallet' then
    begin
        spOstatkiFull.FieldByName('Zakaz').AsCurrency    := spOstatkiFull.FieldByName('ZakazPallet').AsCurrency * spOstatkiFull.FieldByName('KolPakOnTray').AsCurrency * spOstatkiFull.FieldByName('KolPerPak').AsCurrency;
        spOstatkiFull.FieldByName('ZakazPak').AsCurrency := spOstatkiFull.FieldByName('ZakazPallet').AsCurrency * spOstatkiFull.FieldByName('KolPakOnTray').AsCurrency;
    end;

end;


procedure TfmOstatkiFull.spOstatkiFullBeforePost(DataSet: TDataSet);
begin
  OnChangeField;
end;

procedure TfmOstatkiFull.aExcelExecute(Sender: TObject);
begin
 if not CheckExcelInstall then begin
  ShowMessage('EXCEL не установлен');
  exit;
 end;
 spOstatkiFull.DisableControls;
 try
 CreateAndShowExcel('Заказы','1',spOstatkiFull);
 finally
 spOstatkiFull.EnableControls;
 end;

end;

procedure TfmOstatkiFull.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
   IF AnsiPos('Name', DBGridEh1.SelectedField.FieldName) <> 0  then
    SearchInDBGridEhKeyPress(DBGridEh1,Key, SearchString, True);
end;

procedure TfmOstatkiFull.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_SPACE:  SearchString:='';
  VK_DOWN,VK_UP : SearchString := '';
 end;

end;

procedure TfmOstatkiFull.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
// ShowMessage(Column.FieldName);
 if Column.FieldName = 'CompanyName' then
  spOstatkiFull.Parameters.FindParam('@OrderBy').Value:='CompanyName, NameTovar';
 if Column.FieldName = 'NameTovar' then
  spOstatkiFull.Parameters.FindParam('@OrderBy').Value:='NameTovar,CompanyName';

 aRefresh.Execute;

end;

procedure TfmOstatkiFull.ceCompanyButtonClick(Sender: TObject);
var i:integer;
    RCompany: TRCompany;
begin
 Company:='';
 ListCompany.Clear;
 ListCompany := SelectCompanyList;
 if ListCompany.Count = 0 then
   ceCompany.Text:= 'Все бренды'
 else
  begin
   ceCompany.Text:='';
   for i:=0 to ListCompany.Count -1 do
    begin
     RCompany:=ListCompany[i];
     ceCompany.Text:=ceCompany.Text+ RCompany.CompanyName+',';
     Company:= Company + ','+ IntToStr(RCompany.CompanyNo);

    end;
  end;

 if  Company <> '' then
 begin
  Delete(Company,1,1);
  Company:='('+Company+')';
 end; 

end;

procedure TfmOstatkiFull.cxChCBColumnPropertiesChange(Sender: TObject);
begin
 if  cxChCBColumn.ItemIndex > -1 then
    DBGridEh1.Columns[cxChCBColumn.ItemIndex].Visible := not DBGridEh1.Columns[cxChCBColumn.ItemIndex].Visible;
end;

procedure TfmOstatkiFull.spOstatkiFullCalcFields(DataSet: TDataSet);
begin
 spOstatkiFullOstFull.AsCurrency:= spOstatkiFullOstMain.AsCurrency + spOstatkiFullOstSOH.AsCurrency + spOstatkiFullDemandSOH.AsCurrency + spOstatkiFullZakaz.AsCurrency;
 if spOstatkiFullRashod.AsCurrency <> 0   then
   spOstatkiFullStockInDays.AsCurrency :=  spOstatkiFullOstFull.AsCurrency / (spOstatkiFullRashod.AsCurrency/DateDiff );
end;

procedure TfmOstatkiFull.DateTimePicker1Change(Sender: TObject);
begin
 DateDiff:= DateTimePicker2.Date - DateTimePicker1.Date;
 if DateDiff = 0 then
  DateDiff:=1;
// ShowMessage(FloatToStr(DateDiff));
end;

procedure TfmOstatkiFull.aExcelUpdate(Sender: TObject);
begin
 aExcel.Enabled:= not spOstatkiFull.IsEmpty;
end;

end.
