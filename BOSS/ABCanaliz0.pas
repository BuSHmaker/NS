unit ABCanaliz0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, CheckLst, Mask, DB, DBTables,
  RxQuery, ToolEdit, CurrEdit, frxClass, frxDBSet;

type
  TfmABC = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBox4: TGroupBox;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    GroupBox5: TGroupBox;
    cbBigKassa: TCheckBox;
    cbKassa: TCheckBox;
    cbBank: TCheckBox;
    GroupBox6: TGroupBox;
    CheckListBox1: TCheckListBox;
    clbPoints: TCheckListBox;
    clbCompany: TCheckListBox;
    GroupBox7: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    GroupBox8: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    quPoint: TQuery;
    quPointPointNo: TSmallintField;
    quPointPointName: TStringField;
    quPointDataBaseName: TStringField;
    quCompany: TRxQuery;
    ceC: TRxCalcEdit;
    ceA: TRxCalcEdit;
    ceB: TRxCalcEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    spABC: TStoredProc;
    dsABC: TDataSource;
    frxDbABC: TfrxDBDataset;
    spABCRank: TAutoIncField;
    spABCTovarNo: TSmallintField;
    spABCNameTovar: TStringField;
    spABCCompanyName: TStringField;
    spABCKol: TBCDField;
    spABCSumma: TBCDField;
    spABCPart: TBCDField;
    spABCPartSum: TBCDField;
    spABCClass: TStringField;
    frxABC: TfrxReport;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName1: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure clbCompanyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure frxABCGetValue(const VarName: String; var Value: Variant);
  private
    { Private declarations }
    Tip: integer;
  public
    { Public declarations }
  end;

var
  fmABC: TfmABC;
  procedure ABC_analysis;
  
implementation

{$R *.dfm}

procedure ABC_analysis;
begin
 fmABC:=TfmABC.Create(Application);
 fmABC.ShowModal;
end;

procedure TfmABC.FormCreate(Sender: TObject);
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

 ceA.Text:= '80.00';
 ceB.Text:= '15.00';
 ceC.Text:= '05.00';


 finally
 quCompany.Close;
 quPoint.Close;
 fmABC.Free;
 end;

end;

procedure TfmABC.clbCompanyKeyDown(Sender: TObject; var Key: Word;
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

procedure TfmABC.BitBtn1Click(Sender: TObject);
var Points, Buhs, Company: string;
    i:integer;
    A,B,C: currency;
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
 Company:=' CompanyNo in ('+Company+')';

 A:= ceA.Value;
 B:= ceB.Value;
 C:= ceC.Value;

 if A+B+C <> 100 then begin
  ShowMessage('Сумма значений классов не равна 100%');
  exit;
 end;

 if RadioButton1.Checked then Tip:=1;
 if RadioButton2.Checked then Tip:=2;
 if RadioButton3.Checked then Tip:=3;

 Screen.Cursor:=crHourGlass;
 spABC.Close;
 spABC.ParamByName('@DateBegin').AsDate:=DateTimePicker1.Date;
 spABC.ParamByName('@DateEnd').AsDate:=DateTimePicker2.Date;
 spABC.ParamByName('@Points').AsString:=Points;
 spABC.ParamByName('@Buhs').AsString:=Buhs;
 spABC.ParamByName('@Tip').AsInteger:=Tip;
 spABC.ParamByName('@A').AsCurrency:=A;
 spABC.ParamByName('@B').AsCurrency:=B;
 spABC.ParamByName('@C').AsCurrency:=C;
 spABC.ParamByName('@Filter').AsMemo:=Company;
 spABC.Open;

 frxABC.LoadFromFile(ExtractFilePath(Application.ExeName)+'AbcAnaliz0.fr3');
 Screen.Cursor:=crDefault;
 frxABC.ShowReport;


end;

procedure TfmABC.frxABCGetValue(const VarName: String; var Value: Variant);
begin
 if VarName = 'DateBegin' then  Value:= DateTimePicker1.Date;
 if VarName = 'DateEnd'   then  Value:= DateTimePicker2.Date ;
 if VarName = 'Tip' then
  case Tip of
    1:Value:= 'по количеству продаж';
    2:Value:= 'по сумме продаж';
    3:Value:= 'по сумме валовой прибыли';
  end;
end;

end.
