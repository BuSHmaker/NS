unit KolAddressPostOnGroupCompany0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, cxGraphics, StdCtrls, CheckLst, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCheckComboBox, DB, DBTables, RxQuery, Mask, ToolEdit,IUtils;

const
 NonTovarColumnCount=3;    // количество колонок кросс-отчета, название которых не совпадает с названиями товаров

type
  TfmKolAddressPostOnGroupCompany = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    GroupBox1: TGroupBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    cxChCBVidNaklR: TcxCheckComboBox;
    GroupBox7: TGroupBox;
    GroupBox2: TGroupBox;
    clbCompanyGroup: TCheckListBox;
    quVidNaklR: TRxQuery;
    CEdit: TComboEdit;
    GroupBox3: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    quCompanyGroup: TRxQuery;
    quCompanyGroupCompanyGroupNo: TSmallintField;
    quCompanyGroupCompanyGroupName1: TStringField;
    quVidNaklRVidNaklNo: TSmallintField;
    quVidNaklRVidNaklName: TStringField;
    spKolParamOnGroupCompany: TStoredProc;
    SaveDialogForExcel: TSaveDialog;
    ProgressBar1: TProgressBar;
    procedure FormCreate(Sender: TObject);
    procedure CEditButtonClick(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure clbCompanyGroupKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
     qcVidNaklR : TDBCheckComboBox;
     SotrudNo: integer;
     SotrudName: String;

  public
    { Public declarations }
  end;

var
  fmKolAddressPostOnGroupCompany: TfmKolAddressPostOnGroupCompany;
  procedure KolParamOnGroupSotrud;

implementation
uses Sotrud, Data;

{$R *.dfm}
procedure KolParamOnGroupSotrud;
begin
 fmKolAddressPostOnGroupCompany:=TfmKolAddressPostOnGroupCompany.Create(Application);
 try
 fmKolAddressPostOnGroupCompany.ShowModal;
 finally
 fmKolAddressPostOnGroupCompany.Free;
 end;
end;

procedure TfmKolAddressPostOnGroupCompany.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
 i:integer;
begin
 try
 DecodeDate(Date(),Year,Month,Day);
 DateTimePicker1.Date:= Date-Day+1;
 DateTimePicker2.Date:= Date;

 quCompanyGroup.Close;
 quCompanyGroup.Open;
 clbCompanyGroup.Items.Clear;
 While Not quCompanyGroup.Eof do  begin
   clbCompanyGroup.Items.AddObject(quCompanyGroup.FieldValues['CompanyGroupName1'],TObject(quCompanyGroupCompanyGroupNo.AsInteger));
   quCompanyGroup.Next;
 end;
 For i:=0 to clbCompanyGroup.Count-1 do clbCompanyGroup.Checked[i]:= false;

 quVidNaklR.Close;
 quVidNaklR.Open;
 qcVidNaklR := TDBCheckComboBox.Create(cxChCBVidNaklR,TDataSet(quVidNaklR),'VidNaklNo','VidNaklName',1, False);
 qcVidNaklR.SetDefaultCheck('(1,6)');

 SotrudNo:=-1;
 finally
 quCompanyGroup.Close;
 quVidNaklR.Close;
 end;

end;

procedure TfmKolAddressPostOnGroupCompany.CEditButtonClick(
  Sender: TObject);
var
 AgentInfo: TRetSotrud;
begin
 AgentInfo:=EditSotrud(true);
 if (Data.SotrudNoForOrder = 0) or (Data.SotrudNoForOrder =  AgentInfo.SotrudNo) then begin      // для агентов выводить ттолько собственные долги
  SotrudNo:=AgentInfo.SotrudNo;
  SotrudName:=AgentInfo.SotrudName;
  CEdit.Text:=SotrudName;
 end;
 
end;

procedure TfmKolAddressPostOnGroupCompany.ToolButton3Click(
  Sender: TObject);
begin
 fmKolAddressPostOnGroupCompany.Close;
end;


function DataForProcedure:integer;
var CompanyGroup,  VidNaklR: string;
    Mode,i:integer;
begin
 Result:=0;
 with fmKolAddressPostOnGroupCompany do
  begin
    CompanyGroup:='';
    For i:=0 to clbCompanyGroup.Count-1 do
    if  clbCompanyGroup.Checked[i]=true then
     CompanyGroup:=CompanyGroup+','+IntToStr(Integer(clbCompanyGroup.Items.Objects[i]));

    if CompanyGroup = '' then begin
     ShowMessage('Нет установленных групп ');
     exit;
    end;
    Delete(CompanyGroup,1,1);
    CompanyGroup:='('+CompanyGroup+')';

   //   ShowMessage(CompanyGroup);

    vidNaklR :='';
    vidNaklR:=qcVidNaklR.GetMarkResult;
    if vidNaklR = '' then begin
     ShowMessage('Нет установленных видов накладных ');
     exit;
    end;
    if SotrudNo = -1 then begin
     ShowMessage('Не выбран сотрудник ');
     exit;
    end;

//    ShowMessage(IntToStr(SotrudNo));
    if RadioButton1.Checked then Mode:=0 else Mode:=1;

    with spKolParamOnGroupCompany do begin
     Close;
     ParamByName('@DateBegin').AsDate:=DateTimePicker1.Date;
     ParamByName('@DateEnd').AsDate:=DateTimePicker2.Date;
     ParamByName('@CompanyGroup').AsMemo:=CompanyGroup;
     ParamByName('@VidNaklR').AsString:=vidNaklR;
     ParamByName('@Mode').AsInteger:=Mode;
     ParamByName('@SotrudNo').AsInteger:=SotrudNo;
    end;

  end;
  Result:=1;

end;

procedure TfmKolAddressPostOnGroupCompany.ToolButton2Click(
  Sender: TObject);
var Excel : TExcel;
    i,j,nRow,nCol:integer;
    TempStr:string;
    FData: Variant;
    Sheet,Range: Variant;

begin
 try
 if (DataForProcedure=1) then begin
  if not CheckExcelInstall then begin
    ShowMessage('EXCEL не установлен');
    exit;
  end;
  Screen.Cursor:=crHourGlass;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Продажи по группам брендов по точкам.xls';
  if SaveDialogForExcel.Execute then
   begin
    spKolParamOnGroupCompany.Open;
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
    begin
     NameSheet(1,'Продажи по точкам');
     nRow:=1; nCol:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;
     Range:=Sheet.Range[Sheet.Cells[1,NonTovarColumnCount+1],Sheet.Cells[1,spKolParamOnGroupCompany.FieldCount+4]];
     Range.Orientation :=90;

     for i:=0 to spKolParamOnGroupCompany.FieldCount -1 do
      begin
       Sheet.Cells[nRow,nCol] :=spKolParamOnGroupCompany.Fields[i].DisplayName;
  //     Sheet.Columns[nCol].AutoFit;
       inc(nCol) ;
      end;

     FData:=VarArrayCreate([1,spKolParamOnGroupCompany.RecordCount,1,spKolParamOnGroupCompany.FieldCount],varVariant);
     i:=1;
     ProgressBar1.Max:= spKolParamOnGroupCompany.RecordCount;
     ProgressBar1.Position:=0  ;
     spKolParamOnGroupCompany.First;
     while not spKolParamOnGroupCompany.EOF do  begin
      for j:=0 to spKolParamOnGroupCompany.FieldCount-1 do begin
        if (spKolParamOnGroupCompany.Fields.Fields[j].ClassType.ClassName = 'TBCDField') or
           (spKolParamOnGroupCompany.Fields.Fields[j].ClassType.ClassName = 'TIntegerField') then
         begin
          TempStr:= ReplaceStr(spKolParamOnGroupCompany.Fields.Fields[j].AsString,',','.');
          if TempStr='0' then TempStr:=''
         end
        else
         TempStr:= spKolParamOnGroupCompany.Fields.Fields[j].AsString;

        FData[i,j+1]:= TempStr;
      end;
      spKolParamOnGroupCompany.Next;
      inc(i);
      ProgressBar1.Position:=ProgressBar1.Position+1;
      Application.ProcessMessages;
     end;
     ProgressBar1.Position:=0;

     //выделяем диапазон для вставки данных
     Range:=Sheet.Range[Sheet.Cells[nRow+1,1],Sheet.Cells[VarArrayHighBound(FData,1)+nRow,VarArrayHighBound(FData,2)]];
     //вставляем данные
     Range.Value:=FData;

     for i:=1 to spKolParamOnGroupCompany.FieldCount do
       Sheet.Columns[i].AutoFit;

     Show;
     Save;
     Excel.Free;
    end;

   end;
  Screen.Cursor:=crDefault;

 end;
 finally
 spKolParamOnGroupCompany.Close;
 ProgressBar1.Position:=0;
 Screen.Cursor:=crDefault;
 end;


end;

procedure TfmKolAddressPostOnGroupCompany.clbCompanyGroupKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
var i: integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbCompanyGroup.Items.Count-1 do
                clbCompanyGroup.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbCompanyGroup.Items.Count-1 do
                clbCompanyGroup.Checked[i]:=True;
              end;
 end;

end;

end.
