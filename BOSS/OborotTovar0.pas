unit OborotTovar0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, DB, DBTables, ComCtrls, StdCtrls, CheckLst, ToolWin,
  RxQuery;

type
  TfmOborotTovar = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    GroupBox2: TGroupBox;
    clbCompany: TCheckListBox;
    GroupBox1: TGroupBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    quPoint: TQuery;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointDataBaseName: TStringField;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName1: TStringField;
    quCompanyIsBrand: TBooleanField;
    PopupMenu2: TPopupMenu;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    spOborotTovar: TStoredProc;
    dsOborotTovar: TDataSource;
    SaveDialogForExcel: TSaveDialog;
    spOborotTovarTovarNo: TSmallintField;
    spOborotTovarNameTovar: TStringField;
    spOborotTovarCompanyName: TStringField;
    spOborotTovarKolBegin: TBCDField;
    spOborotTovarSumBegin: TBCDField;
    spOborotTovarKolEnd: TBCDField;
    spOborotTovarSumEnd: TBCDField;
    spOborotTovarKolPrih: TBCDField;
    spOborotTovarSumPrih: TBCDField;
    spOborotTovarKolPrihV: TBCDField;
    spOborotTovarSumPrihV: TBCDField;
    spOborotTovarKolRas: TBCDField;
    spOborotTovarSumRas: TBCDField;
    spOborotTovarKolRasV: TBCDField;
    spOborotTovarSumRasV: TBCDField;
    spOborotTovarKolRasR: TBCDField;
    spOborotTovarSumRasR: TBCDField;
    spOborotTovarKolRasRet: TBCDField;
    spOborotTovarSumRasRet: TBCDField;
    spOborotTovarKolActS: TBCDField;
    spOborotTovarSumActS: TBCDField;
    spOborotTovarKolActP: TBCDField;
    spOborotTovarSumActP: TBCDField;
    spOborotTovarDayAbsent: TBCDField;
    GroupBox6: TGroupBox;
    CheckListBox1: TCheckListBox;
    clbPoints: TCheckListBox;
    procedure FormCreate(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure clbCompanyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOborotTovar: TfmOborotTovar;
  procedure OborotTovarFull;


implementation
uses IUtils ;

{$R *.dfm}

procedure OborotTovarFull;
begin
 fmOborotTovar:=TfmOborotTovar.Create(Application);
 fmOborotTovar.ShowModal;
end;



procedure TfmOborotTovar.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
 i:integer;
 DataBaseName: string;
begin
 try
 DecodeDate(Date(),Year,Month,Day);
 DateTimePicker1.Date:= Date-Day+1;
 DateTimePicker2.Date:= Date;

 quPoint.Close;
 quPoint.Open;
 clbPoints.Items.Clear;
 While Not quPoint.Eof do  begin
   clbPoints.Items.AddObject(quPoint.FieldValues['PointName'],TObject(quPointPointNo.AsInteger));
   quPoint.Next;
 end;
 For i:=0 to clbPoints.Count-1 do clbPoints.Checked[i]:= true;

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
 For i:=0 to clbCompany.Count-1 do clbCompany.Checked[i]:= true;

 finally
 quCompany.Close;
 quPoint.Close;
 end;

end;

function DataForProcedure:integer;
var Points, Company: string;
    i:integer;
begin
 Result:=0;
 with fmOborotTovar do
  begin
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


    spOborotTovar.Close;
    spOborotTovar.ParamByName('@DateBegin').AsDate:=DateTimePicker1.Date;
    spOborotTovar.ParamByName('@DateEnd').AsDate:=DateTimePicker2.Date;
    spOborotTovar.ParamByName('@Points').AsString:=Points;
    spOborotTovar.ParamByName('@Company').AsMemo:=Company;
 //   spProfitByCompany.Open;
  end;
  Result:=1;

end;


procedure TfmOborotTovar.ToolButton3Click(Sender: TObject);
begin
  fmOborotTovar.Close;
//  fmOborotTovar.Free;
end;

procedure TfmOborotTovar.clbCompanyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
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

procedure TfmOborotTovar.N2Click(Sender: TObject);
var i: integer;
begin
  for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=True;
end;

procedure TfmOborotTovar.N3Click(Sender: TObject);
var i: integer;
begin
  for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=false;
end;

procedure TfmOborotTovar.N4Click(Sender: TObject);
var i: integer;
begin
 for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=false;
 i:=0;
 quCompany.Close;
 quCompany.Open;
 quCompany.First;
 while not quCompany.Eof do
  begin
  if (quCompanyIsBrand.AsBoolean = True) then  clbCompany.Checked[i]:=true;
  inc(i);
  quCompany.Next;
  end;
 quCompany.Close;

end;

procedure TfmOborotTovar.N5Click(Sender: TObject);
var i:integer;
begin
 for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=false;
 i:=0;
 quCompany.Close;
 quCompany.Open;
 quCompany.First;
 while not quCompany.Eof do
  begin
  if (quCompanyIsBrand.AsBoolean = False) then  clbCompany.Checked[i]:=true;
  inc(i);
  quCompany.Next;
  end;
 quCompany.Close;
end;

procedure TfmOborotTovar.ToolButton2Click(Sender: TObject);
var Excel : TExcel;
    i,nRow,nCol:integer;
    TempStr:string;
begin
 try
 if (DataForProcedure=1) then begin
  Screen.Cursor:=crHourGlass;
  // запись в Excel-файл
  SaveDialogForExcel.FileName := 'Оборот товара.xls';
  if SaveDialogForExcel.Execute then
   begin
//    spOborotTovar.
    spOborotTovar.Open;
    Excel := TExcel.Create(0,SaveDialogForExcel.FileName);
    with Excel do
    begin
     NameSheet(1,'Оборот товара');
     nRow:=1; nCol:=1;
     BoldRow(1, nRow);
     InsertCell(1, nCol, nRow, 'Оборот товара за период с '+ FormatDateTime('dd.mm.yyyy', DateTimePicker1.Date)+' по '+FormatDateTime('dd.mm.yyyy', DateTimePicker2.Date));

     nRow:=nRow+2;
     HeaderColRow2(1, nCol,nRow, 10,2,true,'Код товара');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 50,2,true,'Наименование');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 20,2,true,'ТМ');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Остаток на начало периода');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Остаток на конец периода');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Поступления внешние');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Поступления внутренние');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Продажи');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Расход внутренний');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Возвраты поставщику');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Возвраты от покупателей');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Акты списания');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 10,2,false,'Акты излишков');
     inc(nRow);
     HeaderColRow2(1, nCol,nRow, 10,1,false,'Кол-во');
     inc(nCol);
     HeaderColRow2(1, nCol,nRow, 15,1,false,'Сумма');
     dec(nRow); inc(nCol);
     HeaderColRow2(1, nCol,nRow, 14,2,true,'Дней отсутствия');

     inc(nRow);inc(nRow);
     spOborotTovar.First;
     while not spOborotTovar.EOF do  begin
      for i:=0 to spOborotTovar.FieldCount-1 do begin
       if (spOborotTovar.Fields.Fields[i].ClassType.ClassName = 'TBCDField') then
        TempStr:= ReplaceStr(spOborotTovar.Fields.Fields[i].AsString,',','.')
       else
        TempStr:= spOborotTovar.Fields.Fields[i].AsString;
       InsertCell(1, i+1, nRow,TempStr );
      end;
      nRow := nRow+1;
      spOborotTovar.Next;
     end;
     Show;
     Save;
     Excel.Free;
    end;

   end;
  Screen.Cursor:=crDefault;

 end;
 finally
 spOborotTovar.Close;
 end;

end;

end.
