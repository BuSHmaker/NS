unit SaleTovarTradePoint0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ToolEdit, CurrEdit, CheckLst, ComCtrls, Buttons,
  cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCheckComboBox, RxQuery, DB, DBTables,IUtils, frxClass,
  frxDBSet,Data, ToolWin, Menus, ADODB, ExtCtrls;

const
 CB_MinusOneMask=1000;
// NonTovarColumnCount=13;    // количество колонок кросс-отчета, название которых не совпадает с названиями товаров

type
  TSotrud=class(TObject)
   PointNo: integer;
   SotrudNo: integer;
   Constructor Create(lPointNo,lSotrudNo:integer);
  end;

  TfmSaleTovarTradePoint = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    clbCompany: TCheckListBox;
    quPoint: TQuery;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointDataBaseName: TStringField;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName1: TStringField;
    quColnPrice: TQuery;
    quVidNaklR: TRxQuery;
    quColnPriceColnPriceNo: TIntegerField;
    quColnPriceColnPriceName: TStringField;
    quColnPriceOrder_: TIntegerField;
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    quSotrud: TRxQuery;
    SaveDialogForExcel: TSaveDialog;
    Panel1: TPanel;
    StatusBar2: TStatusBar;
    ProgressBar1: TProgressBar;
    spSaleTovarTradePoint: TADOStoredProc;
    quSotrudEmployeeNo: TIntegerField;
    quSotrudLastName: TStringField;
    Panel2: TPanel;
    GroupBox5: TGroupBox;
    cbBigKassa: TCheckBox;
    cbKassa: TCheckBox;
    cbBank: TCheckBox;
    GroupBox6: TGroupBox;
    CheckListBox1: TCheckListBox;
    clbPoints: TCheckListBox;
    GroupBox7: TGroupBox;
    clbColnPrice: TCheckListBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker2: TDateTimePicker;
    DateTimePicker1: TDateTimePicker;
    GroupBox12: TGroupBox;
    cxChCBVidNaklR: TcxCheckComboBox;
    Panel3: TPanel;
    GroupBox9: TGroupBox;
    clbSotrud: TCheckListBox;
    Panel4: TPanel;
    GroupBox3: TGroupBox;
    rbKol: TRadioButton;
    rbSumma: TRadioButton;
    GroupBox10: TGroupBox;
    rbAllTP: TRadioButton;
    rbSaleTP: TRadioButton;
    GroupBox11: TGroupBox;
    cbWorkTP: TCheckBox;
    cbNotWorkTP: TCheckBox;
    GroupBox8: TGroupBox;
    rbAllSotrud: TRadioButton;
    rbSelectSotrud: TRadioButton;
    GroupBox13: TGroupBox;
    rbAllTovar: TRadioButton;
    rbSaleTovar: TRadioButton;
    procedure FormCreate(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure frxSaleTovarTradePointGetValue(const VarName: String;
      var Value: Variant);
    procedure clbCompanyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure clbColnPriceKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbAllSotrudClick(Sender: TObject);
    procedure rbSelectSotrudClick(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure clbSotrudKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    qcVidNaklR : TDBCheckComboBox;
    NonTovarColumnCount: byte;
  public
    { Public declarations }
  end;

var
  fmSaleTovarTradePoint: TfmSaleTovarTradePoint;
  procedure SaleTovarTradePoint;

implementation

{$R *.dfm}

constructor TSotrud.Create(lPointNo,lSotrudNo:Integer);
begin
 PointNo:=lPointNo;
 SotrudNo:=lSotrudNo;
end;

function Int2CBInt(I: integer): integer;
begin
  case i of
    -1: result:=  CB_MinusOneMask;
  else
    result:=i;
  end;
end;

function CBInt2Int(i: integer): integer;
begin
  case i of
    CB_MinusOneMask: result:= -1;
  else
    result:=i;
  end;
end;

procedure SaleTovarTradePoint;
begin
 fmSaleTovarTradePoint:=TfmSaleTovarTradePoint.Create(Application);
 fmSaleTovarTradePoint.ShowModal;
end;

procedure TfmSaleTovarTradePoint.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
 i:integer;
 DataBaseName: string;
 GroupSotrud : string;
begin
 try
 DecodeDate(Date(),Year,Month,Day);
 DateTimePicker1.Date:= Date-Day+1;
 DateTimePicker2.Date:= Date;

 cbKassa.Checked:=true;
 cbBank.Checked:=true;
 cbBigKassa.Checked:=true;
 cbWorkTP.Checked:=true;
 cbNotWorkTP.Checked:=true;

 rbKol.Checked:=true;
 if data.UsersGroups <> '' then
  begin
   rbAllSotrud.Enabled:=false;
   rbSelectSotrud.Checked:=true;
  end
 else
  rbAllSotrud.Checked:=true;

 rbAllTp.Checked:=true;
 rbAllTovar.Checked:=true;

{ quPoint.Close;
 quPoint.Open;
 clbPoints.Items.Clear;
 While Not quPoint.Eof do  begin
   clbPoints.Items.AddObject(quPoint.FieldValues['PointName'],TObject(quPointPointNo.AsInteger));
   quPoint.Next;
 end;
 For i:=0 to clbPoints.Count-1 do clbPoints.Checked[i]:= true;
}

 if data.UsersGroups <> '' then
  begin
   quSotrud.MacroByName('_union').AsString := ' order by LastName';
   GroupSotrud:= GetGroupSotrudDefault;
   if GroupSotrud <> '' then
    begin
      quSotrud.MacroByName('_where').AsString  := ' S.GroupNo IN '+GroupSotrud;
      quCompany.MacroByName('_where').AsString := ' CompanyNo in (SELECT CompanyNo FROM CompanyToGroupSotrud WHERE GroupSotrudNo in '+GroupSotrud+')';
    end;
  end
 else
  begin
   quSotrud.MacroByName('_union').AsString := 'union all select 0, '' !!! Без привязки сотрудника'' order by LastName';
   quSotrud.MacroByName('_where').AsString :='0=0';
   quCompany.MacroByName('_where').AsString :='0=0';
  end; 

 quSotrud.Close;
 quSotrud.Open;
 clbSotrud.Items.Clear;
 While Not quSotrud.Eof do  begin
   clbSotrud.Items.AddObject(quSotrud.FieldValues['LastName'],TObject(quSotrudEmployeeNo.AsInteger));
   quSotrud.Next;
 end;
// For i:=0 to clbSotrud.Count-1 do clbSotrud.Checked[i]:= true;
 if rbAllSotrud.Checked then clbSotrud.Enabled := false;


// quPoint.Locate('PointNo',1,[]);
// DataBaseName:= quPoint.FieldByName('DataBaseName').AsString ;

 quCompany.Close;
// quCompany.MacroByName('_From').AsString:= DataBaseName+'.dbo.Company'  ;
 quCompany.Open;
 clbCompany.Items.Clear;
 While Not quCompany.Eof do  begin
   clbCompany.Items.AddObject(quCompany.FieldValues['CompanyName1'],TObject(quCompanyCompanyNo.AsInteger));
   quCompany.Next;
 end;
// For i:=0 to clbCompany.Count-1 do clbCompany.Checked[i]:= true;

 quVidNaklR.Close;
// quVidNaklR.MacroByName('_From').AsString:= DataBaseName+'.dbo.VidNaklR'  ;
 quVidNaklR.Open;
 qcVidNaklR := TDBCheckComboBox.Create(cxChCBVidNaklR,TDataSet(quVidNaklR),'VidNaklNo','VidNaklName',1, False);
 qcVidNaklR.SetDefaultCheck('(1,6)');

 quColnPrice.Close;
 quColnPrice.Open;
 While Not quColnPrice.Eof do  begin
   clbColnPrice.Items.AddObject(quColnPrice.FieldValues['ColnPriceName'],TObject(Int2CBInt(quColnPriceColnPriceNo.AsInteger)));
   quColnPrice.Next;
 end;
 For i:=0 to clbColnPrice.Count-1 do clbColnPrice.Checked[i]:= true;



 finally
 quCompany.Close;
// quPoint.Close;
 quVidNaklR.Close;
 fmSaleTovarTradePoint.Free;
 end;

end;

function DataForProcedure:integer;
var  Buhs, Company, ColnPrice, VidNaklR, Sotrud, WorkTP: string;
    i, TipData:integer;
    AllPoint,AllTovar: boolean;
begin
 Result:=0;
 with fmSaleTovarTradePoint do
  begin
    Buhs:='';
    if cbKassa.Checked=true then Buhs:=Buhs+',1';
    if cbBank.Checked =true then Buhs:=Buhs+',2';
    if cbBigKassa.Checked=true then Buhs:=Buhs+',3';
    if buhs = '' then begin
     ShowMessage('Нет установленных типов накладных ');
     exit;
    end;
    Delete(Buhs,1,1);
    Buhs:='('+Buhs+')';

    WorkTP:='';
    if cbWorkTP.Checked then WorkTP:=WorkTP+',0';
    if cbNotWorkTP.Checked then WorkTP:=WorkTP+',1';
    if WorkTP = '' then begin
     ShowMessage('Необходимо установить опцию для рабочих и(или) нерабочих точек ');
     exit;
    end;
    Delete(WorkTP,1,1);
    WorkTP:='('+WorkTP+')';
//    ShowMessage(WorkTP);

  {  Points:='';
    For i:=0 to clbPoints.Count-1 do
    if  clbPoints.Checked[i]=true then
     Points:=Points+','+IntToStr(Integer(clbPoints.Items.Objects[i]));

    if Points = '' then begin
    ShowMessage('Нет установленных филиалов ');
    exit;
    end;
    Delete(Points,1,1);
    Points:='('+Points+')';     }

    Company:='';
    For i:=0 to clbCompany.Count-1 do
    if  clbCompany.Checked[i]=true then
     Company:=Company+','+IntToStr(Integer(clbCompany.Items.Objects[i]));

    if Company = '' then begin
    ShowMessage('Нет установленных брендов ');
    exit;
    end;
    Delete(Company,1,1);
    Company:='('+Company+')';


    ColnPrice:='';
    For i:=0 to clbColnPrice.Count-1 do
    if  clbColnPrice.Checked[i]=true then
     ColnPrice:=ColnPrice+','+IntToStr(CBInt2Int(Integer(clbColnPrice.Items.Objects[i])));

    if ColnPrice = '' then begin
    ShowMessage('Нет установленных колонок цен ');
    exit;
    end;
    Delete(ColnPrice,1,1);
    ColnPrice:='('+ColnPrice+')';
   //   ShowMessage(ColnPrice);

    vidNaklR :='';
    vidNaklR:=qcVidNaklR.GetMarkResult;
    if vidNaklR = '' then begin
    ShowMessage('Нет установленных видов накладных ');
    exit;
    end;

    Sotrud:='';
    if rbSelectSotrud.Checked then begin
      Sotrud:='';
      For i:=0 to clbSotrud.Count-1 do
      if  clbSotrud.Checked[i]  then
       Sotrud:=Sotrud+','+ IntToStr(Integer(clbSotrud.Items.Objects[i]));
      if Sotrud = '' then begin
       ShowMessage('Нет установленных ТП ');
       exit;
      end;
      Delete(Sotrud,1,1);
      Sotrud:='('+Sotrud+')';
    end;

    if rbKol.Checked then TipData:=0 else TipData:=1;
    if rbAllTP.Checked then AllPoint := true else AllPoint:=false;
    if rbAllTovar.Checked then AllTovar := true else AllTovar:=false;

    spSaleTovarTradePoint.Close;


    spSaleTovarTradePoint.Parameters.FindParam('@DateBegin').Value:= DateTimePicker1.DateTime ;
    spSaleTovarTradePoint.Parameters.FindParam('@DateEnd').Value:=DateTimePicker2.Date;
//    spSaleTovarTradePoint.Parameters.FindParam('@Points').Value:=Points;
    spSaleTovarTradePoint.Parameters.FindParam('@Buh').Value:=Buhs;
    spSaleTovarTradePoint.Parameters.FindParam('@ColnPrice').Value:=ColnPrice;
    spSaleTovarTradePoint.Parameters.FindParam('@Company').Value:=Company;
    spSaleTovarTradePoint.Parameters.FindParam('@VidNaklR').Value:=vidNaklR;
    spSaleTovarTradePoint.Parameters.FindParam('@Sotrud').Value:=Sotrud;
    spSaleTovarTradePoint.Parameters.FindParam('@TipData').Value:=TipData;
    spSaleTovarTradePoint.Parameters.FindParam('@AllPoint').Value:=AllPoint;
    spSaleTovarTradePoint.Parameters.FindParam('@WorkTP').Value:=WorkTp;
    spSaleTovarTradePoint.Parameters.FindParam('@AllTovar').Value:=AllTovar;


 //   spSaleTovarTradePoint.Open;
  end;
  Result:=1;

end;


procedure TfmSaleTovarTradePoint.ToolButton3Click(Sender: TObject);
begin
  fmSaleTovarTradePoint.Close;
end;


procedure TfmSaleTovarTradePoint.frxSaleTovarTradePointGetValue(
  const VarName: String; var Value: Variant);
begin
 if VarName = 'DateBegin' then  Value:= DateTimePicker1.Date;
 if VarName = 'DateEnd'   then  Value:= DateTimePicker2.Date ;

end;

procedure TfmSaleTovarTradePoint.clbCompanyKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var i: integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbCompany.Items.Count-1 do
                clbCompany.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbCompany.Items.Count-1 do
                clbCompany.Checked[i]:=True;
              end;
 end;
end;

procedure TfmSaleTovarTradePoint.clbColnPriceKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var i: integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbColnPrice.Items.Count-1 do
                clbColnPrice.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbColnPrice.Items.Count-1 do
                clbColnPrice.Checked[i]:=True;
              end;
 end;
end;


procedure TfmSaleTovarTradePoint.rbAllSotrudClick(Sender: TObject);
begin
 if rbAllSotrud.Checked = true then clbSotrud.Enabled:= false;
end;

procedure TfmSaleTovarTradePoint.rbSelectSotrudClick(Sender: TObject);
begin
 if rbSelectSotrud.Checked = true then clbSotrud.Enabled:= true;
end;


procedure TfmSaleTovarTradePoint.ToolButton2Click(Sender: TObject);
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
  SaveDialogForExcel.FileName := 'Продажи по товарам по точкам';
  if SaveDialogForExcel.Execute then
   begin
    Statusbar2.Panels[0].Text:='Расчет данных...';
    Application.ProcessMessages;
    spSaleTovarTradePoint.Open;
    Statusbar2.Panels[0].Text:='Формирование шапки...';
    Application.ProcessMessages;
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
    begin
     NameSheet(1,'Продажи по точкам');
     nRow:=1; nCol:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;
     Range:=Sheet.Range[Sheet.Cells[1,NonTovarColumnCount+1],Sheet.Cells[1,spSaleTovarTradePoint.FieldCount+4]];
     Range.Orientation :=90;

     for i:=0 to spSaleTovarTradePoint.FieldCount -1 do
      begin
       Sheet.Cells[nRow,nCol] :=spSaleTovarTradePoint.Fields[i].DisplayName;
       if spSaleTovarTradePoint.Fields[i].FieldName = ' ' then
          NonTovarColumnCount:= i+2;
  //     Sheet.Columns[nCol].AutoFit;
       inc(nCol) ;
      end;

     Statusbar2.Panels[0].Text:='Подготовка ячеек Excel...';
     Application.ProcessMessages;
     FData:=VarArrayCreate([1,spSaleTovarTradePoint.RecordCount,1,spSaleTovarTradePoint.FieldCount],varVariant);
     i:=1;
     ProgressBar1.Max:= spSaleTovarTradePoint.RecordCount;
     ProgressBar1.Position:=0  ;
     spSaleTovarTradePoint.First;
     while not spSaleTovarTradePoint.EOF do  begin
      for j:=0 to spSaleTovarTradePoint.FieldCount-1 do begin
        if (spSaleTovarTradePoint.Fields.Fields[j].ClassType.ClassName = 'TBCDField') then
         TempStr:= ReplaceStr(spSaleTovarTradePoint.Fields.Fields[j].AsString,',','.')
        else
         TempStr:= spSaleTovarTradePoint.Fields.Fields[j].AsString;
         FData[i,j+1]:= TempStr;
      end;
      spSaleTovarTradePoint.Next;
      inc(i);
      ProgressBar1.Position:=ProgressBar1.Position+1;
      Application.ProcessMessages;
     end;
     ProgressBar1.Position:=0;

     Statusbar2.Panels[0].Text:='Вставка в ячеки Excel...';
     Application.ProcessMessages;
     //выделяем диапазон для вставки данных
     Range:=Sheet.Range[Sheet.Cells[nRow+1,1],Sheet.Cells[VarArrayHighBound(FData,1)+nRow,VarArrayHighBound(FData,2)]];
     //вставляем данные
     Range.Value:=FData;

     Statusbar2.Panels[0].Text:='Вывод листа Excel...';
     Application.ProcessMessages;

     for i:=1 to spSaleTovarTradePoint.FieldCount do
       Sheet.Columns[i].AutoFit;

     // сумма по точкам + количество позиций в точке
     Sheet.Cells[1,spSaleTovarTradePoint.FieldCount+2] := 'ИТОГО по точке (сумма)'  ;
     Range:= Sheet.Range[Sheet.Cells[2,spSaleTovarTradePoint.FieldCount+2],Sheet.Cells[spSaleTovarTradePoint.RecordCount+1,spSaleTovarTradePoint.FieldCount+2]];
     Range.Formula:= '=SUM(RC[-'+IntToStr(spSaleTovarTradePoint.FieldCount+1-NonTovarColumnCount)+']:RC[-2])'  ;
     Range.Font.Bold:=true;

     Sheet.Cells[1,spSaleTovarTradePoint.FieldCount+3] := 'ИТОГО по точке (кол-во позиций)'  ;
     Range:= Sheet.Range[Sheet.Cells[2,spSaleTovarTradePoint.FieldCount+3],Sheet.Cells[spSaleTovarTradePoint.RecordCount+1,spSaleTovarTradePoint.FieldCount+3]];
     Range.Formula:= '=SUBTOTAL(103,RC[-'+IntToStr(spSaleTovarTradePoint.FieldCount+2-NonTovarColumnCount)+']:RC[-3])'  ;
     Range.Font.Bold:=true;

     Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,spSaleTovarTradePoint.FieldCount+3].Value2 :=  '=ROUND(AVERAGE(R[-2]C:R[-'+IntToStr(spSaleTovarTradePoint.RecordCount+1)+']C),2)'  ;
     Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,spSaleTovarTradePoint.FieldCount+3].Font.Bold := true;
//     Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,spSaleTovarTradePoint.FieldCount+3].NumberFormat := '0,00';     могут быть проблемы с разделителем

     Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,spSaleTovarTradePoint.FieldCount+2].Value2 :=  '=ROUND(AVERAGE(R[-2]C:R[-'+IntToStr(spSaleTovarTradePoint.RecordCount+1)+']C),2)'  ;
     Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,spSaleTovarTradePoint.FieldCount+2].Font.Bold := true;

     // сумма по товарам + количество точек на товар
     Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,NonTovarColumnCount-1] := 'ИТОГО по товару (сумма)'  ;
     Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,NonTovarColumnCount-1].Font.Bold := true;
     Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,NonTovarColumnCount-1].HorizontalAlignment :=4;
     Range:= Sheet.Range[Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,NonTovarColumnCount],Sheet.Cells[spSaleTovarTradePoint.RecordCount+3,spSaleTovarTradePoint.FieldCount]];
     Range.Formula:= '=SUM(R[-'+IntToStr(spSaleTovarTradePoint.RecordCount+1)+']C:R[-1]C)';
     Range.Font.Bold:=true;

     Sheet.Cells[spSaleTovarTradePoint.RecordCount+4,NonTovarColumnCount-1] := 'ИТОГО по товару (кол-во точек)'  ;
     Sheet.Cells[spSaleTovarTradePoint.RecordCount+4,NonTovarColumnCount-1].Font.Bold := true;
     Sheet.Cells[spSaleTovarTradePoint.RecordCount+4,NonTovarColumnCount-1].HorizontalAlignment :=4;
     Range:= Sheet.Range[Sheet.Cells[spSaleTovarTradePoint.RecordCount+4,NonTovarColumnCount],Sheet.Cells[spSaleTovarTradePoint.RecordCount+4,spSaleTovarTradePoint.FieldCount]];
     Range.Formula:= '=SUBTOTAL(103,R[-'+IntToStr(spSaleTovarTradePoint.RecordCount+2)+']C:R[-2]C)';
     Range.Font.Bold:=true;

     Show;
     Save;
     Excel.Free;
    end;

   end;
  Screen.Cursor:=crDefault;

 end;
 finally
// Excel.XLApp.Quit;
 Screen.Cursor:= crDefault;
 spSaleTovarTradePoint.Close;
 ProgressBar1.Position:=0;
 Statusbar2.Panels[0].Text:='';
 end;


end;

procedure TfmSaleTovarTradePoint.clbSotrudKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbSotrud.Items.Count-1 do
                clbSotrud.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbSotrud.Items.Count-1 do
                clbSotrud.Checked[i]:=True;
              end;
 end;

end;

end.
