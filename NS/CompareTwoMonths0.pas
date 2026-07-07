unit CompareTwoMonths0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGridEh, ToolWin, ComCtrls, ActnList, 
  frxDBSet, frxClass, Menus,ItogDiscountCardExGroup;
const
 Shop1 = 'NS';
 Shop2 = 'Московский';
 sSUM  = 'Сумма';
 sKOL  = 'Кол-во';
 sITOG = 'Итого';

type
  TfmCompareTwoMonths = class(TForm)
    ActionList1: TActionList;
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    spCompareTwoMonths: TStoredProc;
    dsCompareTwoMonths: TDataSource;
    spCompareTwoMonthsNameTovar: TStringField;
    spCompareTwoMonthsTovarNo: TSmallintField;
    spCompareTwoMonthsC1: TBCDField;
    spCompareTwoMonthsS1: TBCDField;
    spCompareTwoMonthsC2: TBCDField;
    spCompareTwoMonthsS2: TBCDField;
    spCompareTwoMonthsCN1: TBCDField;
    spCompareTwoMonthsSN1: TBCDField;
    spCompareTwoMonthsCN2: TBCDField;
    spCompareTwoMonthsSN2: TBCDField;
    spCompareTwoMonthsCM1: TBCDField;
    spCompareTwoMonthsSM1: TBCDField;
    spCompareTwoMonthsCM2: TBCDField;
    spCompareTwoMonthsSM2: TBCDField;
    acExit: TAction;
    acPrint: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    frxDBCompareTwoMonths: TfrxDBDataset;
    acExcel: TAction;
    Excel1: TMenuItem;
    ToolButton3: TToolButton;
    SaveDialogForExcel: TSaveDialog;
    frxReport1: TfrxReport;
    procedure acExitExecute(Sender: TObject);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure SetHeader;
    procedure acPrintExecute(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acExcelExecute(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    Month1,Month2,SearchString:string;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmCompareTwoMonths: TfmCompareTwoMonths;
procedure CompareTwoMonths(RParamForDiscountCard:TRParamForDiscountCard);
procedure CompareTwoMonth1;
implementation

uses IUtils, data, GetDate0, GetMonth0, Utils, DiscountCards0 ;

{$R *.DFM}
procedure CompareTwoMonths(RParamForDiscountCard:TRParamForDiscountCard);
var Date1,Date2,Date3 : TDateTime;
    Year,Month,Day:word;
    Period : TPeriodDate;
begin
  Period :=GetMonth;
  if Period[1]=0 then exit;
  Date2 := Period[1];
  DecodeDate(Date2, Year, Month, Day);
  fmCompareTwoMonths:= TfmCompareTwoMonths.Create(Application);
  fmCompareTwoMonths.Month2 := MonthToString(Month,False)+' '+IntToStr(Year)+' г.';
  if Month = 1 then
                begin
                  Year := Year-1;
                  Month := 12;
                end else Month := Month-1;
  Date1 := EncodeDate(Year , Month, 1);
  fmCompareTwoMonths.Month1 := MonthToString(Month,False)+' '+IntToStr(Year)+' г.';
  DecodeDate(Date2,Year,Month,Day);
  if Month = 12 then
                begin
                  Year := Year+1;
                  Month := 1;
                end else Month := Month + 1;
  Date3 := EncodeDate(Year ,Month,1);

  try
   with fmCompareTwoMonths do
     begin
      SetHeader;
      spCompareTwoMonths.ParamByName('@Date1').asDate := Date1;
      spCompareTwoMonths.ParamByName('@Date2').asDate := Date2;
      spCompareTwoMonths.ParamByName('@Date3').asDate := Date3;
      spCompareTwoMonths.ParamByName('@DiscountCardNo').asString := RParamForDiscountCard.BarCodeNo;
      spCompareTwoMonths.Open;
      Caption := 'Объем закупки '+RParamForDiscountCard.Name + ' № '+ RParamForDiscountCard.CardNo;
      ShowModal;
     end;
  finally
    fmCompareTwoMonths.spCompareTwoMonths.Close;
    fmCompareTwoMonths.Free;
  end;
end;
procedure CompareTwoMonth1;
var RParamForDiscountCard:TRParamForDiscountCard;
begin
 RParamForDiscountCard:= GetDiscountCards;
 if RParamForDiscountCard.CardNo = '' then Exit;
 CompareTwoMonths(RParamForDiscountCard);
end;

procedure TfmCompareTwoMonths.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmCompareTwoMonths.DBGridEh1KeyPress(Sender: TObject; var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1,Key, SearchString, False );
end;

procedure TfmCompareTwoMonths.SetHeader;
begin
 DBGridEh1.Columns[1].Title.Caption  := Month1 +'|'+Shop1+'|'+sKOL;
 DBGridEh1.Columns[2].Title.Caption  := Month1 +'|'+Shop1+'|'+sSUM;
 DBGridEh1.Columns[3].Title.Caption  := Month1 +'|'+Shop2+'|'+sKOL;
 DBGridEh1.Columns[4].Title.Caption  := Month1 +'|'+Shop2+'|'+sSUM;
 DBGridEh1.Columns[5].Title.Caption  := Month1 +'|'+sITOG+'|'+sKOL;
 DBGridEh1.Columns[6].Title.Caption  := Month1 +'|'+sITOG+'|'+sSUM;
 DBGridEh1.Columns[7].Title.Caption  := Month2 +'|'+Shop1+'|'+sKOL;
 DBGridEh1.Columns[8].Title.Caption  := Month2 +'|'+Shop1+'|'+sSUM;
 DBGridEh1.Columns[9].Title.Caption  := Month2 +'|'+Shop2+'|'+sKOL;
 DBGridEh1.Columns[10].Title.Caption := Month2 +'|'+Shop2+'|'+sSUM;
 DBGridEh1.Columns[11].Title.Caption := Month2 +'|'+sITOG+'|'+sKOL;
 DBGridEh1.Columns[12].Title.Caption := Month2 +'|'+sITOG+'|'+sSUM;
end;
procedure TfmCompareTwoMonths.acPrintExecute(Sender: TObject);
begin
 spCompareTwoMonths.First;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'CompareTwoMonths0.fr3');
 frxReport1.ShowReport;
end;

procedure TfmCompareTwoMonths.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then ParValue:= Caption;
 if ParName='MONTH1' then ParValue:= Month1;
 if ParName='MONTH2' then ParValue:= Month2;
end;

procedure TfmCompareTwoMonths.acExcelExecute(Sender: TObject);
var  Excel : TExcel;
     i, nSheet,nRow,nRowFirst, nWCol:integer;
     CurrentFolder: string;
begin
GetDir(0,CurrentFolder);
SaveDialogForExcel.FileName := Caption + ' за ' + Month1 + ' - ' + Month2 + '.xls';
if SaveDialogForExcel.Execute then
begin
  Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
  with Excel do
  begin
   nSheet :=1;
   nWCol := 7;
   NameSheet(nSheet,'Анализ');
   nRow := 4;
   Header(nSheet,13, Caption + ' за ' + Month1 + ' - ' + Month2 );
   HeaderCol(nSheet, 1, 1,25, 'Наименование');
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range['A'+IntToStr(nRow)+':' + 'A'+IntToStr(nRow+2)].Merge;
   HeaderCol(nSheet, 2, 4,nWCol, Month1 );
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range['B'+IntToStr(nRow)+':' + chr(ord('B')+5)+IntToStr(nRow)].Merge;
   HeaderCol(nSheet, 8, 4,nWCol, Month2 );
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('B')+6)+IntToStr(nRow)+':' + chr(ord('B')+11)+IntToStr(nRow)].Merge;
   nRow := nRow+1;
   HeaderColRow(nSheet, 2, 4, nWCol,Shop1,nRow);
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('B')+0)+IntToStr(nRow)+':' + chr(ord('B')+1)+IntToStr(nRow)].Merge;
   HeaderColRow(nSheet, 4, 4, nWCol,Shop2,nRow);
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('B')+2)+IntToStr(nRow)+':' + chr(ord('B')+3)+IntToStr(nRow)].Merge;
   HeaderColRow(nSheet, 6, 4, nWCol,sITOG,nRow);
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('B')+4)+IntToStr(nRow)+':' + chr(ord('B')+5)+IntToStr(nRow)].Merge;
   HeaderColRow(nSheet, 8, 4, nWCol,Shop1,nRow);
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('B')+6)+IntToStr(nRow)+':' + chr(ord('B')+7)+IntToStr(nRow)].Merge;
   HeaderColRow(nSheet, 10, 4, nWCol,Shop2,nRow);
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('B')+8)+IntToStr(nRow)+':' + chr(ord('B')+9)+IntToStr(nRow)].Merge;
   HeaderColRow(nSheet, 12, 4, nWCol,sITOG,nRow);
   XLApp.WorkBooks[1].WorkSheets[nSheet].Range[chr(ord('B')+10)+IntToStr(nRow)+':' + chr(ord('B')+11)+IntToStr(nRow)].Merge;
   nRow := nRow+1;
   HeaderColRow(nSheet, 2, 4, nWCol,sKOL,nRow);
   HeaderColRow(nSheet, 3, 4, nWCol,sSUM,nRow);
   HeaderColRow(nSheet, 4, 4, nWCol,sKOL,nRow);
   HeaderColRow(nSheet, 5, 4, nWCol,sSUM,nRow);
   HeaderColRow(nSheet, 6, 4, nWCol,sKOL,nRow);
   HeaderColRow(nSheet, 7, 4, nWCol,sSUM,nRow);
   HeaderColRow(nSheet, 8, 4, nWCol,sKOL,nRow);
   HeaderColRow(nSheet, 9, 4, nWCol,sSUM,nRow);
   HeaderColRow(nSheet, 10, 4, nWCol,sKOL,nRow);
   HeaderColRow(nSheet, 11, 4, nWCol,sSUM,nRow);
   HeaderColRow(nSheet, 12, 4, nWCol,sKOL,nRow);
   HeaderColRow(nSheet, 13, 4, nWCol,sSUM,nRow);

   with spCompareTwoMonths do
     begin
       DisableConstraints;
       First;
       nRowFirst := 7;
       nRow := nRowFirst;
      while not EOF do
       begin
         InsertCell(nSheet, 1, nRow, spCompareTwoMonthsNameTovar.AsString);
         InsertCell(nSheet, 2, nRow,spCompareTwoMonthsCN1.AsString);
         InsertCell(nSheet, 3, nRow,ReplaceStr(spCompareTwoMonthsSN1.AsString,',','.'));
         InsertCell(nSheet, 4, nRow,spCompareTwoMonthsCM1.AsString);
         InsertCell(nSheet, 5, nRow,ReplaceStr(spCompareTwoMonthsSM1.AsString,',','.'));
         InsertCell(nSheet, 6, nRow,spCompareTwoMonthsC1.AsString);
         InsertCell(nSheet, 7, nRow,ReplaceStr(spCompareTwoMonthsS1.AsString,',','.'));
         InsertCell(nSheet, 8, nRow,spCompareTwoMonthsCN2.AsString);
         InsertCell(nSheet, 9, nRow,ReplaceStr(spCompareTwoMonthsSN2.AsString,',','.'));
         InsertCell(nSheet, 10, nRow,spCompareTwoMonthsCM2.AsString);
         InsertCell(nSheet, 11, nRow,ReplaceStr(spCompareTwoMonthsSM2.AsString,',','.'));
         InsertCell(nSheet, 12, nRow,spCompareTwoMonthsC2.AsString);
         InsertCell(nSheet, 13, nRow,ReplaceStr(spCompareTwoMonthsS2.AsString,',','.'));
         nRow := nRow+1;
         Next;
       end;
      BoldRow(nSheet, nRow);
      InsertCell(nSheet, 1, nRow,'ИТОГО:');
      for i := 2 to 13 do
       InsertCell(nSheet, i, nRow,'=СУММ('+chr(ord('B')+i-2)+IntToStr(nRowFirst)+':'+chr(ord('B')+i-2)+IntToStr(nRow-1)+')');
      First;
      EnableControls;
     end;
   Show;
   Save;
   Excel.Free;
 end;
end;
CurrentFolder := ExtractFilePath(ParamStr(0));
ChDir(CurrentFolder);
end;

procedure TfmCompareTwoMonths.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
 end;
end;

end.
