unit SaleTovarAddressPost0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ToolEdit, CurrEdit, CheckLst, ComCtrls, Buttons,
  cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCheckComboBox, RxQuery, DB, DBTables,IUtils, frxClass,
  frxDBSet,Data0, ToolWin, Menus, ADODB, ExtCtrls;

const
 CB_MinusOneMask=1000;
// NonTovarColumnCount =6;

type
  TSotrud=class(TObject)
   PointNo: integer;
   SotrudNo: integer;
   Constructor Create(lPointNo,lSotrudNo:integer);
  end;

  TfmSaleTovarAddressPost = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker2: TDateTimePicker;
    GroupBox5: TGroupBox;
    cbBigKassa: TCheckBox;
    cbKassa: TCheckBox;
    cbBank: TCheckBox;
    GroupBox6: TGroupBox;
    CheckListBox1: TCheckListBox;
    clbPoints: TCheckListBox;
    GroupBox2: TGroupBox;
    clbCompany: TCheckListBox;
    GroupBox7: TGroupBox;
    clbColnPrice: TCheckListBox;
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
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    quSotrudPointNo: TSmallintField;
    quSotrudPointName: TStringField;
    SaveDialogForExcel: TSaveDialog;
    spSaleTovarAddressPost: TADOStoredProc;
    DateTimePicker1: TDateTimePicker;
    Panel1: TPanel;
    StatusBar2: TStatusBar;
    ProgressBar1: TProgressBar;
    PopupMenu1: TPopupMenu;
    N11: TMenuItem;
    N21: TMenuItem;
    Panel2: TPanel;
    GroupBox3: TGroupBox;
    rbKol: TRadioButton;
    rbSumma: TRadioButton;
    rbDal: TRadioButton;
    GroupBox10: TGroupBox;
    cbByDate: TCheckBox;
    GroupBox8: TGroupBox;
    rbAllSotrud: TRadioButton;
    rbSelectSotrud: TRadioButton;
    GroupBox9: TGroupBox;
    clbSotrud: TCheckListBox;
    GroupBox11: TGroupBox;
    cxChCBVidNaklR: TcxCheckComboBox;
    N12: TMenuItem;
    N22: TMenuItem;
    spSaleCompanyAddressPost: TADOStoredProc;
    N13: TMenuItem;
    N31: TMenuItem;
    spSaleDateTovarAddressPost_1: TADOStoredProc;
    N1: TMenuItem;
    spSaleDateTovarAddressPost_Fresh: TADOStoredProc;
    procedure FormCreate(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure frxSaleTovarAddressPostGetValue(const VarName: String;
      var Value: Variant);
    procedure clbCompanyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure clbColnPriceKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbAllSotrudClick(Sender: TObject);
    procedure rbSelectSotrudClick(Sender: TObject);
    procedure clbPointsClickCheck(Sender: TObject);
    procedure quSotrudAfterOpen(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure clbSotrudKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure N11Click(Sender: TObject);
    procedure N21Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N22Click(Sender: TObject);
    procedure N31Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
  private
    { Private declarations }
    qcVidNaklR : TDBCheckComboBox;

  public
    { Public declarations }
    NonTovarColumnCount:byte;
  end;

var
  fmSaleTovarAddressPost: TfmSaleTovarAddressPost;
  procedure SaleTovarAddressPost;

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

procedure SaleTovarAddressPost;
begin
 fmSaleTovarAddressPost:=TfmSaleTovarAddressPost.Create(Application);
 fmSaleTovarAddressPost.ShowModal;
end;

procedure TfmSaleTovarAddressPost.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
 i:integer;
 DataBaseName: string;
begin
 try
 DecodeDate(Date(),Year,Month,Day);
 DateTimePicker1.Date:= Date-Day+1;
 DateTimePicker2.Date:= Date;

 cbKassa.Checked:=true;
 cbBank.Checked:=true;
 cbBigKassa.Checked:=true;

 rbKol.Checked:=true;
 rbAllSotrud.Checked:=true;

 quPoint.Close;
 quPoint.Open;
 clbPoints.Items.Clear;
 While Not quPoint.Eof do  begin
   clbPoints.Items.AddObject(quPoint.FieldValues['PointName'],TObject(quPointPointNo.AsInteger));
   quPoint.Next;
 end;
 For i:=0 to clbPoints.Count-1 do clbPoints.Checked[i]:= true;

 quSotrud.Close;
 quSotrud.Open;
 if rbAllSotrud.Checked then clbSotrud.Enabled := false;


 quPoint.Locate('PointNo',1,[]);
 DataBaseName:= quPoint.FieldByName('DataBaseName').AsString ;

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
 quVidNaklR.MacroByName('_From').AsString:= DataBaseName+'.dbo.VidNaklR'  ;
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
 quPoint.Close;
 quVidNaklR.Close;
 fmSaleTovarAddressPost.Free;
 end;

end;

function DataForProcedure:integer;
var Points, Buhs, Company, ColnPrice, VidNaklR, Sotrud: string;
    i, TipData:integer;
begin
 Result:=0;
 with fmSaleTovarAddressPost do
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

    Points:='';
    For i:=0 to clbPoints.Count-1 do
    if  clbPoints.Checked[i]=true then
     Points:=Points+','+IntToStr(Integer(clbPoints.Items.Objects[i]));

    if Points = '' then begin
    ShowMessage('Нет установленных филиалов ');
    exit;
    end;
    Delete(Points,1,1);
    Points:='('+Points+')';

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
      if  clbSotrud.Checked[i] and (not clbSotrud.Header[i]) then
       Sotrud:=Sotrud+','+ IntToStr(Integer(TSotrud( clbSotrud.Items.Objects[i]).PointNo))+':'+IntToStr(Integer(TSotrud( clbSotrud.Items.Objects[i]).SotrudNo));
      if Sotrud = '' then begin
       ShowMessage('Нет установленных ТП ');
       exit;
      end;
      Delete(Sotrud,1,1);
      Sotrud:=Sotrud+',';
    end;
 //   ShowMessage(Sotrud);

    if rbKol.Checked then TipData:=0
                     else if rbSumma.Checked then TipData:=1 else TipData:=2;

    spSaleTovarAddressPost.Close;
    spSaleCompanyAddressPost.Close;
    spSaleDateTovarAddressPost_1.Close;

  {  spSaleTovarAddressPost.ParamByName('@DateBegin').AsDateTime:= DateTimePicker1.DateTime ; // '03.08.2015'; //
    spSaleTovarAddressPost.ParamByName('@DateEnd').AsDateTime:=DateTimePicker2.Date;
    spSaleTovarAddressPost.ParamByName('@Points').AsString:=Points;
    spSaleTovarAddressPost.ParamByName('@Buh').AsString:=Buhs;
    spSaleTovarAddressPost.ParamByName('@ColnPrice').AsString:=ColnPrice;
    spSaleTovarAddressPost.ParamByName('@Company').AsMemo:=Company;
    spSaleTovarAddressPost.ParamByName('@VidNaklR').AsString:=vidNaklR;
    spSaleTovarAddressPost.ParamByName('@Sotrud').AsMemo:=Sotrud;
    spSaleTovarAddressPost.ParamByName('@TipData').AsInteger:=TipData;
   }

    spSaleTovarAddressPost.Parameters.FindParam('@DateBegin').Value:= DateTimePicker1.DateTime ;
    spSaleTovarAddressPost.Parameters.FindParam('@DateEnd').Value:=DateTimePicker2.Date;
    spSaleTovarAddressPost.Parameters.FindParam('@Points').Value:=Points;
    spSaleTovarAddressPost.Parameters.FindParam('@Buh').Value:=Buhs;
    spSaleTovarAddressPost.Parameters.FindParam('@ColnPrice').Value:=ColnPrice;
    spSaleTovarAddressPost.Parameters.FindParam('@Company').Value:=Company;
    spSaleTovarAddressPost.Parameters.FindParam('@VidNaklR').Value:=vidNaklR;
    spSaleTovarAddressPost.Parameters.FindParam('@Sotrud').Value:=Sotrud;
    spSaleTovarAddressPost.Parameters.FindParam('@TipData').Value:=TipData;
    spSaleTovarAddressPost.Parameters.FindParam('@ByDate').Value:=cbByDate.Checked;

    spSaleCompanyAddressPost.Parameters.FindParam('@DateBegin').Value:= DateTimePicker1.DateTime ;
    spSaleCompanyAddressPost.Parameters.FindParam('@DateEnd').Value:=DateTimePicker2.Date;
    spSaleCompanyAddressPost.Parameters.FindParam('@Points').Value:=Points;
    spSaleCompanyAddressPost.Parameters.FindParam('@Buh').Value:=Buhs;
    spSaleCompanyAddressPost.Parameters.FindParam('@ColnPrice').Value:=ColnPrice;
    spSaleCompanyAddressPost.Parameters.FindParam('@Company').Value:=Company;
    spSaleCompanyAddressPost.Parameters.FindParam('@VidNaklR').Value:=vidNaklR;
    spSaleCompanyAddressPost.Parameters.FindParam('@Sotrud').Value:=Sotrud;
    spSaleCompanyAddressPost.Parameters.FindParam('@TipData').Value:=TipData;
    spSaleCompanyAddressPost.Parameters.FindParam('@ByDate').Value:=cbByDate.Checked;

    spSaleDateTovarAddressPost_1.Parameters.FindParam('@DateBegin').Value:= DateTimePicker1.DateTime ;
    spSaleDateTovarAddressPost_1.Parameters.FindParam('@DateEnd').Value:=DateTimePicker2.Date;
    spSaleDateTovarAddressPost_1.Parameters.FindParam('@Points').Value:=Points;
    spSaleDateTovarAddressPost_1.Parameters.FindParam('@Buh').Value:=Buhs;
    spSaleDateTovarAddressPost_1.Parameters.FindParam('@ColnPrice').Value:=ColnPrice;
    spSaleDateTovarAddressPost_1.Parameters.FindParam('@Company').Value:=Company;
    spSaleDateTovarAddressPost_1.Parameters.FindParam('@VidNaklR').Value:=vidNaklR;
    spSaleDateTovarAddressPost_1.Parameters.FindParam('@Sotrud').Value:=Sotrud;
    spSaleDateTovarAddressPost_1.Parameters.FindParam('@TipData').Value:=TipData;
    spSaleDateTovarAddressPost_1.Parameters.FindParam('@ByDate').Value:=cbByDate.Checked;

    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@DateBegin').Value:= DateTimePicker1.DateTime ;
    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@DateEnd').Value:=DateTimePicker2.Date;
    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@Points').Value:=Points;
    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@Buh').Value:=Buhs;
    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@ColnPrice').Value:=ColnPrice;
    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@Company').Value:=Company;
    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@VidNaklR').Value:=vidNaklR;
    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@Sotrud').Value:=Sotrud;
    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@TipData').Value:=TipData;
    spSaleDateTovarAddressPost_Fresh.Parameters.FindParam('@ByDate').Value:=cbByDate.Checked;

 //   spSaleTovarAddressPost.Open;
  end;
  Result:=1;

end;


procedure TfmSaleTovarAddressPost.ToolButton3Click(Sender: TObject);
begin
  fmSaleTovarAddressPost.Close;
end;


procedure TfmSaleTovarAddressPost.frxSaleTovarAddressPostGetValue(
  const VarName: String; var Value: Variant);
begin
 if VarName = 'DateBegin' then  Value:= DateTimePicker1.Date;
 if VarName = 'DateEnd'   then  Value:= DateTimePicker2.Date ;

end;

procedure TfmSaleTovarAddressPost.clbCompanyKeyDown(Sender: TObject;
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

procedure TfmSaleTovarAddressPost.clbColnPriceKeyDown(Sender: TObject;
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


procedure TfmSaleTovarAddressPost.rbAllSotrudClick(Sender: TObject);
begin
 if rbAllSotrud.Checked = true then clbSotrud.Enabled:= false;
end;

procedure TfmSaleTovarAddressPost.rbSelectSotrudClick(Sender: TObject);
begin
 if rbSelectSotrud.Checked = true then clbSotrud.Enabled:= true;
end;

procedure TfmSaleTovarAddressPost.clbPointsClickCheck(Sender: TObject);
var Points: string; i:smallint;
begin
    Points:='';
    For i:=0 to clbPoints.Count-1 do
    if  clbPoints.Checked[i]=true then
     Points:=Points+','+IntToStr(Integer(clbPoints.Items.Objects[i]));


    if Points = '' then
     quSotrud.MacroByName('where').AsString:= ' Sotrud.PointNo in (0)'
    else begin
     Delete(Points,1,1);
     quSotrud.MacroByName('where').AsString:=' Sotrud.PointNo in '+'('+Points+')';
    end;
    quSotrud.Close;
    quSotrud.Open;

end;

procedure TfmSaleTovarAddressPost.quSotrudAfterOpen(DataSet: TDataSet);
var i:integer;
    Pointname: string;
begin
 PointName:='';

 for i:=0 to clbSotrud.Items.Count-1 do
  if (not clbSotrud.Header[i]) then
   clbSotrud.Items.Objects[i].Free;

 clbSotrud.Items.Clear;
 quSotrud.First;
 While Not quSotrud.Eof do  begin
   if quSotrudPointName.AsString <> PointName then begin
     i:=clbSotrud.Items.Add(quSotrudPointName.AsString);
     clbSotrud.Header[i]:=true;
     PointName:=quSotrudPointName.AsString;
     clbSotrud.Items.AddObject(quSotrud.FieldValues['SotrudName'],TSotrud.Create(quSotrudPointNo.AsInteger, quSotrudSotrudNo.AsInteger));
   end
   else
     clbSotrud.Items.AddObject(quSotrud.FieldValues['SotrudName'],TSotrud.Create(quSotrudPointNo.AsInteger, quSotrudSotrudNo.AsInteger));
   quSotrud.Next;
 end;

end;

procedure TfmSaleTovarAddressPost.FormClose(Sender: TObject;
  var Action: TCloseAction);
var i:integer;
begin
 for i:=0 to clbSotrud.Items.Count-1 do
  if (not clbSotrud.Header[i]) then
   clbSotrud.Items.Objects[i].Free;
end;


procedure TfmSaleTovarAddressPost.clbSotrudKeyDown(Sender: TObject;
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

procedure TfmSaleTovarAddressPost.N11Click(Sender: TObject);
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

  NonTovarColumnCount:=6;
  if cbByDate.Checked then inc(NonTovarColumnCount);

  SaveDialogForExcel.FileName := 'Продажи по товарам по точкам';
  if SaveDialogForExcel.Execute then
   begin
    Statusbar2.Panels[0].Text:='Расчет данных...';
    Application.ProcessMessages;
    spSaleTovarAddressPost.Open;
    Statusbar2.Panels[0].Text:='Формирование шапки...';
    Application.ProcessMessages;
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
    begin
     NameSheet(1,'Продажи по точкам');
     nRow:=1; nCol:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;
     Range:=Sheet.Range[Sheet.Cells[1,NonTovarColumnCount+1],Sheet.Cells[1,spSaleTovarAddressPost.FieldCount+4]];
     Range.Orientation :=90;

     for i:=0 to spSaleTovarAddressPost.FieldCount -1 do
      begin
       Sheet.Cells[nRow,nCol] :=spSaleTovarAddressPost.Fields[i].DisplayName;
  //     Sheet.Columns[nCol].AutoFit;
       inc(nCol) ;
      end;

     Statusbar2.Panels[0].Text:='Подготовка ячеек Excel...';
     Application.ProcessMessages;
     FData:=VarArrayCreate([1,spSaleTovarAddressPost.RecordCount,1,spSaleTovarAddressPost.FieldCount],varVariant);
     i:=1;
     ProgressBar1.Max:= spSaleTovarAddressPost.RecordCount;
     ProgressBar1.Position:=0  ;
     spSaleTovarAddressPost.First;
     while not spSaleTovarAddressPost.EOF do  begin
      for j:=0 to spSaleTovarAddressPost.FieldCount-1 do begin
        if (spSaleTovarAddressPost.Fields.Fields[j].ClassType.ClassName = 'TBCDField') then
         TempStr:= ReplaceStr(spSaleTovarAddressPost.Fields.Fields[j].AsString,',','.')
        else
         TempStr:= spSaleTovarAddressPost.Fields.Fields[j].AsString;
         FData[i,j+1]:= TempStr;
      end;
      spSaleTovarAddressPost.Next;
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

     // сумма по точкам + количество позиций в точке
     Sheet.Cells[1,spSaleTovarAddressPost.FieldCount+2] := 'ИТОГО по точке (сумма)'  ;
     Range:= Sheet.Range[Sheet.Cells[2,spSaleTovarAddressPost.FieldCount+2],Sheet.Cells[spSaleTovarAddressPost.RecordCount+3,spSaleTovarAddressPost.FieldCount+2]];
     Range.Formula:= '=SUM(RC[-'+IntToStr(spSaleTovarAddressPost.FieldCount+1-NonTovarColumnCount)+']:RC[-2])'  ;
     Range.Font.Bold:=true;

     Sheet.Cells[1,spSaleTovarAddressPost.FieldCount+3] := 'ИТОГО по точке (кол-во позиций)'  ;
     Range:= Sheet.Range[Sheet.Cells[2,spSaleTovarAddressPost.FieldCount+3],Sheet.Cells[spSaleTovarAddressPost.RecordCount+1,spSaleTovarAddressPost.FieldCount+3]];
     Range.Formula:= '=SUBTOTAL(103,RC[-'+IntToStr(spSaleTovarAddressPost.FieldCount+2-NonTovarColumnCount)+']:RC[-3])'  ;
     Range.Font.Bold:=true;

     // сумма по товарам + количество точек на товар
     Sheet.Cells[spSaleTovarAddressPost.RecordCount+3,NonTovarColumnCount-1] := 'ИТОГО по товару (сумма)'  ;
     Sheet.Cells[spSaleTovarAddressPost.RecordCount+3,NonTovarColumnCount-1].Font.Bold := true;
     Sheet.Cells[spSaleTovarAddressPost.RecordCount+3,NonTovarColumnCount-1].HorizontalAlignment :=4;
     Range:= Sheet.Range[Sheet.Cells[spSaleTovarAddressPost.RecordCount+3,NonTovarColumnCount],Sheet.Cells[spSaleTovarAddressPost.RecordCount+3,spSaleTovarAddressPost.FieldCount]];
     Range.Formula:= '=SUM(R[-'+IntToStr(spSaleTovarAddressPost.RecordCount+1)+']C:R[-1]C)';
     Range.Font.Bold:=true;

     Sheet.Cells[spSaleTovarAddressPost.RecordCount+4,NonTovarColumnCount-1] := 'ИТОГО по товару (кол-во точек)'  ;
     Sheet.Cells[spSaleTovarAddressPost.RecordCount+4,NonTovarColumnCount-1].Font.Bold := true;
     Sheet.Cells[spSaleTovarAddressPost.RecordCount+4,NonTovarColumnCount-1].HorizontalAlignment :=4;
     Range:= Sheet.Range[Sheet.Cells[spSaleTovarAddressPost.RecordCount+4,NonTovarColumnCount],Sheet.Cells[spSaleTovarAddressPost.RecordCount+4,spSaleTovarAddressPost.FieldCount]];
     Range.Formula:= '=SUBTOTAL(103,R[-'+IntToStr(spSaleTovarAddressPost.RecordCount+2)+']C:R[-2]C)';
     Range.Font.Bold:=true;

     for i:=1 to spSaleTovarAddressPost.FieldCount do
       Sheet.Columns[i].AutoFit;

     Show;
     Save;
     Excel.Free;
    end;

   end;
  Screen.Cursor:=crDefault;

 end;
 finally
// Excel.XLApp.Quit;
 spSaleTovarAddressPost.Close;
 ProgressBar1.Position:=0;
 Statusbar2.Panels[0].Text:='';
 end;

end;

procedure TfmSaleTovarAddressPost.N21Click(Sender: TObject);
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
  SaveDialogForExcel.FileName := 'Продажи по товарам по точкам 2';
  if SaveDialogForExcel.Execute then
   begin
    Statusbar2.Panels[0].Text:='Расчет данных...';
    Application.ProcessMessages;
    spSaleTovarAddressPost.Parameters.FindParam('@TipData').Value:=3;
    spSaleTovarAddressPost.Open;
    Statusbar2.Panels[0].Text:='Формирование шапки...';
    Application.ProcessMessages;
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
    begin
     NameSheet(1,'Продажи по точкам');
     nRow:=1; nCol:=1;
     Sheet:=XLApp.WorkBooks[1].WorkSheets[1];
     Sheet.Rows[nRow].Font.Bold := True;

     for i:=0 to spSaleTovarAddressPost.FieldCount -1 do
      begin
       Sheet.Cells[nRow,nCol] :=spSaleTovarAddressPost.Fields[i].DisplayName;
  //     Sheet.Columns[nCol].AutoFit;
       inc(nCol) ;
      end;

     Statusbar2.Panels[0].Text:='Подготовка ячеек Excel...';
     Application.ProcessMessages;
     FData:=VarArrayCreate([1,spSaleTovarAddressPost.RecordCount,1,spSaleTovarAddressPost.FieldCount],varVariant);
     i:=1;
     ProgressBar1.Max:= spSaleTovarAddressPost.RecordCount;
     ProgressBar1.Position:=0  ;
     spSaleTovarAddressPost.First;
     while not spSaleTovarAddressPost.EOF do  begin
      for j:=0 to spSaleTovarAddressPost.FieldCount-1 do begin
        if (spSaleTovarAddressPost.Fields.Fields[j].ClassType.ClassName = 'TBCDField') then
         TempStr:= ReplaceStr(spSaleTovarAddressPost.Fields.Fields[j].AsString,',','.')
        else
         TempStr:= spSaleTovarAddressPost.Fields.Fields[j].AsString;
         FData[i,j+1]:= TempStr;
      end;
      spSaleTovarAddressPost.Next;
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

     for i:=1 to spSaleTovarAddressPost.FieldCount do
       Sheet.Columns[i].AutoFit;

     Show;
     Save;
     Excel.Free;
    end;

   end;
  Screen.Cursor:=crDefault;

 end;
 finally
// Excel.XLApp.Quit;
 spSaleTovarAddressPost.Close;
 ProgressBar1.Position:=0;
 Statusbar2.Panels[0].Text:='';
 end;

end;

procedure TfmSaleTovarAddressPost.N12Click(Sender: TObject);
begin
 try
 if (DataForProcedure=1) then begin
  if not CheckExcelInstall then begin
    ShowMessage('EXCEL не установлен');
    exit;
  end;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Продажи по брендам по точкам';
  if SaveDialogForExcel.Execute then
   begin
    Screen.Cursor:=crHourGlass;
  //  spSaleCompanyAddressPost.Parameters.FindParam('@TipData').Value:=3;
    spSaleCompanyAddressPost.Open;

    CreateAndShowExcel(SaveDialogForExcel.FileName, '1',spSaleCompanyAddressPost);
   end;
 end;
 finally
 Screen.Cursor:=crDefault;
 spSaleCompanyAddressPost.Close;
 ProgressBar1.Position:=0;
 Statusbar2.Panels[0].Text:='';
 end;
end;

procedure TfmSaleTovarAddressPost.N22Click(Sender: TObject);
begin
 try
 if (DataForProcedure=1) then begin
  if not CheckExcelInstall then begin
    ShowMessage('EXCEL не установлен');
    exit;
  end;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Продажи по брендам по точкам 2';
  if SaveDialogForExcel.Execute then
   begin
    Screen.Cursor:=crHourGlass;
    spSaleCompanyAddressPost.Parameters.FindParam('@TipData').Value:=3;
    spSaleCompanyAddressPost.Open;

    CreateAndShowExcel(SaveDialogForExcel.FileName, '1',spSaleCompanyAddressPost);
   end;
 end;
 finally
 Screen.Cursor:=crDefault;
 spSaleCompanyAddressPost.Close;
 ProgressBar1.Position:=0;
 Statusbar2.Panels[0].Text:='';
 end;

end;

procedure TfmSaleTovarAddressPost.N31Click(Sender: TObject);
begin
 try
 if (DataForProcedure=1) then begin
  if not CheckExcelInstall then begin
    ShowMessage('EXCEL не установлен');
    exit;
  end;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Продажи по товарам по точкам в разрезе дат';
  if SaveDialogForExcel.Execute then
   begin
    Screen.Cursor:=crHourGlass;
  //  spSaleCompanyAddressPost.Parameters.FindParam('@TipData').Value:=3;
    spSaleDateTovarAddressPost_1.Open;

    CreateAndShowExcel(SaveDialogForExcel.FileName, '1',spSaleDateTovarAddressPost_1);
   end;
 end;
 finally
 Screen.Cursor:=crDefault;
 spSaleCompanyAddressPost.Close;
 ProgressBar1.Position:=0;
 Statusbar2.Panels[0].Text:='';
 end;

end;

procedure TfmSaleTovarAddressPost.N1Click(Sender: TObject);
begin
 try
 if (DataForProcedure=1) then begin
  if not CheckExcelInstall then begin
    ShowMessage('EXCEL не установлен');
    exit;
  end;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Продажи Фреш в кг';
  if SaveDialogForExcel.Execute then
   begin
    Screen.Cursor:=crHourGlass;
  //  spSaleCompanyAddressPost.Parameters.FindParam('@TipData').Value:=3;
    spSaleDateTovarAddressPost_Fresh.Open;

    CreateAndShowExcel(SaveDialogForExcel.FileName, '1',spSaleDateTovarAddressPost_Fresh);
   end;
 end;
 finally
 Screen.Cursor:=crDefault;
 spSaleDateTovarAddressPost_Fresh.Close;
 ProgressBar1.Position:=0;
 Statusbar2.Panels[0].Text:='';
 end;

end;

end.

