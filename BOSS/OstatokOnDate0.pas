unit OstatokOnDate0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCheckComboBox, StdCtrls, CheckLst,
  ComCtrls, ToolWin, DB, DBTables, RxQuery, frxClass, frxDBSet, Menus;

type
  TfmOstatokOndate = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    GroupBox1: TGroupBox;
    GroupBox4: TGroupBox;
    DateTimePicker1: TDateTimePicker;
    GroupBox6: TGroupBox;
    CheckListBox1: TCheckListBox;
    clbPoints: TCheckListBox;
    GroupBox2: TGroupBox;
    clbCompany: TCheckListBox;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName1: TStringField;
    quPoint: TQuery;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointDataBaseName: TStringField;
    spOstatokOnDate: TStoredProc;
    dsOstatokOnDate: TDataSource;
    frxDbOstatokOnDate: TfrxDBDataset;
    spOstatokOnDateTovarNo: TSmallintField;
    spOstatokOnDateNameTovar: TStringField;
    spOstatokOnDateBarCode: TStringField;
    spOstatokOnDateLiters: TBCDField;
    spOstatokOnDateEdIzm: TStringField;
    spOstatokOnDateCompanyName: TStringField;
    spOstatokOnDateKol: TBCDField;
    spOstatokOnDateSumma: TBCDField;
    frxOstatokOndate: TfrxReport;
    quCompanyIsBrand: TBooleanField;
    PopupMenu2: TPopupMenu;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure frxOstatokOndateGetValue(const VarName: String;
      var Value: Variant);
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
  fmOstatokOndate: TfmOstatokOndate;
  procedure OstatokOndate;

implementation

{$R *.dfm}

procedure OstatokOndate;
begin
 fmOstatokOndate:=TfmOstatokOndate.Create(Application);
 fmOstatokOndate.ShowModal;
end;

procedure TfmOstatokOndate.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
 i:integer;
 DataBaseName: string;
begin
 try
 DecodeDate(Date(),Year,Month,Day);
 DateTimePicker1.Date:= Date;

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
 quCompany.First;
 clbCompany.Items.Clear;
 While Not quCompany.Eof do  begin
   clbCompany.Items.AddObject(quCompany.FieldValues['CompanyName1'],TObject(quCompanyCompanyNo.AsInteger));
   quCompany.Next;
 end;
 For i:=0 to clbCompany.Count-1 do clbCompany.Checked[i]:= true;


 finally
 quCompany.Close;
 quPoint.Close;
 fmOstatokOndate.Free;
 end;

end;

function DataForProcedure:integer;
var Points, Company: string;
    i:integer;
begin
 Result:=0;
 with fmOstatokOndate do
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

    spOstatokOnDate.Close;
    spOstatokOnDate.ParamByName('@DateOst').AsDate:=DateTimePicker1.Date;
    spOstatokOnDate.ParamByName('@Points').AsString:=Points;
    spOstatokOnDate.ParamByName('@Company').AsMemo:=Company;
 //   spProfitByCompany.Open;
  end;
  Result:=1;

end;

procedure TfmOstatokOndate.ToolButton3Click(Sender: TObject);
begin
 fmOstatokOndate.Close;
end;

procedure TfmOstatokOndate.frxOstatokOndateGetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName = 'DateOst' then  Value:= DateTimePicker1.Date;

end;

procedure TfmOstatokOndate.clbCompanyKeyDown(Sender: TObject;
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

procedure TfmOstatokOndate.N2Click(Sender: TObject);
var i: integer;
begin
  for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=True;
end;

procedure TfmOstatokOndate.N3Click(Sender: TObject);
var i: integer;
begin
  for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=false;
end;

procedure TfmOstatokOndate.N4Click(Sender: TObject);
var i:integer;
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

procedure TfmOstatokOndate.N5Click(Sender: TObject);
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

procedure TfmOstatokOndate.ToolButton2Click(Sender: TObject);
begin
 try
 if (DataForProcedure=1) then begin
  Screen.Cursor:=crHourGlass;
  spOstatokOnDate.Open;
  Screen.Cursor:=crDefault;
  frxOstatokOndate.LoadFromFile(ExtractFilePath(Application.ExeName)+'OstatokOnDate0.fr3');
  frxOstatokOndate.ShowReport;
 end;
 finally
 spOstatokOndate.Close;
 end;
end;

end.
