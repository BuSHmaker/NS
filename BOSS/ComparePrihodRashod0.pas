unit ComparePrihodRashod0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ToolEdit, CurrEdit, CheckLst, ComCtrls, Buttons,
  cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCheckComboBox, RxQuery, DB, DBTables,IUtils, frxClass,
  frxDBSet,Data0, ToolWin, Menus;

const
 CB_MinusOneMask=1000;

type
  TfmComparePrihodRashod = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    GroupBox6: TGroupBox;
    CheckListBox1: TCheckListBox;
    clbPoints: TCheckListBox;
    GroupBox2: TGroupBox;
    clbCompany: TCheckListBox;
    quPoint: TQuery;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointDataBaseName: TStringField;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName1: TStringField;
    spComparePrihodRashod: TStoredProc;
    dsComparePrihodRashod: TDataSource;
    frxDbComparePrihodRashod: TfrxDBDataset;
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    PopupMenu2: TPopupMenu;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    quCompanyIsBrand: TBooleanField;
    CEdit: TComboEdit;
    spComparePrihodRashodTovarNo: TSmallintField;
    spComparePrihodRashodNameTovar: TStringField;
    spComparePrihodRashodPrih: TBCDField;
    spComparePrihodRashodRas: TBCDField;
    spComparePrihodRashodDiff: TBCDField;
    Label3: TLabel;
    frxComparePrihodRashod: TfrxReport;
    procedure FormCreate(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure frxComparePrihodRashodGetValue(const VarName: String;
      var Value: Variant);
    procedure clbCompanyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure CEditButtonClick(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
  private
    { Private declarations }
     OKPO:string;

  public
     procedure ChangePost;
    { Public declarations }
  end;

var
  fmComparePrihodRashod: TfmComparePrihodRashod;
  procedure ComparePrihodRashod;

implementation
uses SelectPost1;

{$R *.dfm}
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

procedure ComparePrihodRashod;
begin
 fmComparePrihodRashod:=TfmComparePrihodRashod.Create(Application);
 fmComparePrihodRashod.ShowModal;
end;

procedure TfmComparePrihodRashod.FormCreate(Sender: TObject);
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

 N5.Click;
 //For i:=0 to clbCompany.Count-1 do clbCompany.Checked[i]:= true;

 finally
 quCompany.Close;
 quPoint.Close;
 fmComparePrihodRashod.Free;
 end;

end;

function DataForProcedure:integer;
var Points, Company: string;
    i:integer;
begin
 Result:=0;
 with fmComparePrihodRashod do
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


    spComparePrihodRashod.Close;
    spComparePrihodRashod.ParamByName('@DateBegin').AsDate:=DateTimePicker1.Date;
    spComparePrihodRashod.ParamByName('@DateEnd').AsDate:=DateTimePicker2.Date;
    spComparePrihodRashod.ParamByName('@Points').AsString:=Points;
    spComparePrihodRashod.ParamByName('@Company').AsMemo:=Company;
    spComparePrihodRashod.ParamByName('@OKPO').AsString := OKPO;
 //   spProfitByCompany.Open;
  end;
  Result:=1;

end;


procedure TfmComparePrihodRashod.ToolButton3Click(Sender: TObject);
begin
  fmComparePrihodRashod.Close;
end;

procedure TfmComparePrihodRashod.frxComparePrihodRashodGetValue(
  const VarName: String; var Value: Variant);
begin
 if VarName = 'DateBegin' then  Value:= DateTimePicker1.Date;
 if VarName = 'DateEnd'   then  Value:= DateTimePicker2.Date ;
end;

procedure TfmComparePrihodRashod.clbCompanyKeyDown(Sender: TObject;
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

procedure TfmComparePrihodRashod.N3Click(Sender: TObject);
var i: integer;
begin
  for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=True;
end;

procedure TfmComparePrihodRashod.N4Click(Sender: TObject);
var i: integer;
begin
  for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=false;
end;

procedure TfmComparePrihodRashod.N5Click(Sender: TObject);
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

procedure TfmComparePrihodRashod.N6Click(Sender: TObject);
var i: integer;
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

procedure TfmComparePrihodRashod.ChangePost;
var RecPost : TRecPost;
begin
 RecPost := SelectPostWithOKPO('(1)');
 if RecPost.OKPO = '-1' then Exit;
 CEdit.Text := RecPost.Name;
 OKPO := RecPost.OKPO;
end;

procedure TfmComparePrihodRashod.CEditButtonClick(Sender: TObject);
begin
 ChangePost;
end;


procedure TfmComparePrihodRashod.ToolButton2Click(Sender: TObject);
begin
 try
 if (DataForProcedure=1) then begin
  Screen.Cursor:=crHourGlass;
  spComparePrihodRashod.Open;
  Screen.Cursor:=crDefault;
  frxComparePrihodRashod.LoadFromFile(ExtractFilePath(Application.ExeName)+'ComparePrihodRashod0.fr3');
  frxComparePrihodRashod.ShowReport;
 end;
 finally
 spComparePrihodRashod.Close;
 end;

end;

end.
