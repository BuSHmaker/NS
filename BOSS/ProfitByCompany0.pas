unit ProfitByCompany0;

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
  TfmProfitByCompany = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DateTimePicker1: TDateTimePicker;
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
    spProfitByCompany: TStoredProc;
    dsProfitByCompany: TDataSource;
    frxDbProfitByCompany: TfrxDBDataset;
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    spProfitByCompanyCompanyName: TStringField;
    spProfitByCompanyKol: TBCDField;
    spProfitByCompanySumIn: TBCDField;
    spProfitByCompanyProfit: TBCDField;
    spProfitByCompanySumOut: TBCDField;
    spProfitByCompanyNameTovar: TStringField;
    spProfitByCompanyPercentN: TBCDField;
    spProfitByCompanyKolTT: TSmallintField;
    PopupMenu2: TPopupMenu;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    quCompanyIsBrand: TBooleanField;
    frxProfitByCompany: TfrxReport;
    GroupBox3: TGroupBox;
    cxChCBVidNaklR: TcxCheckComboBox;
    procedure FormCreate(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure frxProfitByCompanyGetValue(const VarName: String;
      var Value: Variant);
    procedure clbCompanyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure clbColnPriceKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
  private
    { Private declarations }
    qcVidNaklR : TDBCheckComboBox;
    KolTT: integer;

  public
    { Public declarations }
  end;

var
  fmProfitByCompany: TfmProfitByCompany;
  procedure ProfitByCompany;

implementation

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

procedure ProfitByCompany;
begin
 fmProfitByCompany:=TfmProfitByCompany.Create(Application);
 fmProfitByCompany.ShowModal;
end;

procedure TfmProfitByCompany.FormCreate(Sender: TObject);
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
 fmProfitByCompany.Free;
 end;

end;

function DataForProcedure:integer;
var Points, Buhs, Company, ColnPrice, VidNaklR: string;
    i:integer;
begin
 Result:=0;
 with fmProfitByCompany do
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

    spProfitByCompany.Close;
    spProfitByCompany.ParamByName('@DateBegin').AsDate:=DateTimePicker1.Date;
    spProfitByCompany.ParamByName('@DateEnd').AsDate:=DateTimePicker2.Date;
    spProfitByCompany.ParamByName('@Points').AsString:=Points;
    spProfitByCompany.ParamByName('@Buhs').AsString:=Buhs;
    spProfitByCompany.ParamByName('@ColnPrice').AsString:=ColnPrice;
    spProfitByCompany.ParamByName('@Company').AsMemo:=Company;
    spProfitByCompany.ParamByName('@VidNaklR').AsString:=vidNaklR;
 //   spProfitByCompany.ParamByName('@KolTT').AsInteger:=KolTT;
 //   spProfitByCompany.Open;
  end;
  Result:=1;

end;


procedure TfmProfitByCompany.ToolButton3Click(Sender: TObject);
begin
  fmProfitByCompany.Close;
end;

procedure TfmProfitByCompany.N1Click(Sender: TObject);
begin
 try
 if (DataForProcedure=1) then begin
  Screen.Cursor:=crHourGlass;

  spProfitByCompany.ParamByName('@Tip').AsInteger:=3;
  spProfitByCompany.ExecProc;
  KolTt:=spProfitByCompany.ParamByName('@KolTT').AsInteger;
  spProfitByCompany.Close;

  spProfitByCompany.ParamByName('@Tip').AsInteger:=1;
  spProfitByCompany.Open;
  Screen.Cursor:=crDefault;
  frxProfitByCompany.LoadFromFile(ExtractFilePath(Application.ExeName)+'ProfitByCompany0.fr3');
  frxProfitByCompany.ShowReport;
 end;
 finally
 spProfitByCompany.Close;
 end;

end;

procedure TfmProfitByCompany.frxProfitByCompanyGetValue(
  const VarName: String; var Value: Variant);
begin
 if VarName = 'DateBegin' then  Value:= DateTimePicker1.Date;
 if VarName = 'DateEnd'   then  Value:= DateTimePicker2.Date ;
 if VarName = 'KolTT'     then  Value:= KolTT;
end;

procedure TfmProfitByCompany.clbCompanyKeyDown(Sender: TObject;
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

procedure TfmProfitByCompany.clbColnPriceKeyDown(Sender: TObject;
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

procedure TfmProfitByCompany.N2Click(Sender: TObject);
begin
 try
 if (DataForProcedure=1) then begin
  spProfitByCompany.ParamByName('@Tip').AsInteger:=2;
  Screen.Cursor:=crHourGlass;
  spProfitByCompany.Open;
  Screen.Cursor:=crDefault;
  frxProfitByCompany.LoadFromFile(ExtractFilePath(Application.ExeName)+'ProfitByCompany1.fr3');
  frxProfitByCompany.ShowReport;
 end;
 finally
 spProfitByCompany.Close;
 end;

end;

procedure TfmProfitByCompany.N3Click(Sender: TObject);
var i: integer;
begin
  for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=True;
end;

procedure TfmProfitByCompany.N4Click(Sender: TObject);
var i: integer;
begin
  for i:=0 to clbCompany.Items.Count-1 do clbCompany.Checked[i]:=false;
end;

procedure TfmProfitByCompany.N5Click(Sender: TObject);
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

procedure TfmProfitByCompany.N6Click(Sender: TObject);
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

end.
