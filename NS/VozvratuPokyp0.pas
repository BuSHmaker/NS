unit VozvratuPokyp0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, CheckLst, Buttons, DB, DBTables, RxQuery,
  frxClass, frxDBSet;

type
  TfmVozvratuOtPokypatelei = class(TForm)
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    GroupBox1: TGroupBox;
    GroupBox5: TGroupBox;
    GroupBox6: TGroupBox;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    RadioButton4: TRadioButton;
    RadioButton5: TRadioButton;
    CListBox: TCheckListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    frxDBDVozvratu: TfrxDBDataset;
    Qreport1: TRxQuery;
    frxDBDVozvratu1: TfrxDBDataset;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    quCompany: TRxQuery;
    quCompanyCompanyNo: TSmallintField;
    quCompanyCompanyName1: TStringField;
    Qreport: TRxQuery;
    QreportNameTovar: TStringField;
    QreportCompanyName: TStringField;
    QreportKol: TBCDField;
    QreportSum: TBCDField;
    Qreport1Name: TStringField;
    Qreport1Address: TStringField;
    Qreport1NameTovar: TStringField;
    Qreport1CompanyName: TStringField;
    Qreport1Kol: TBCDField;
    Qreport1Sum: TBCDField;
    frxReport1: TfrxReport;
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CListBoxKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
   procedure Vozvratu();
   procedure LoadProizvoditeli();
    { Public declarations }
  end;

var
  fmVozvratuOtPokypatelei: TfmVozvratuOtPokypatelei;

implementation

uses data;

{$R *.dfm}

procedure TfmVozvratuOtPokypatelei.Vozvratu();
begin
 try
 fmVozvratuOtPokypatelei:=TfmVozvratuOtPokypatelei.Create(Application);
 fmVozvratuOtPokypatelei.ShowModal;
 finally
 fmVozvratuOtPokypatelei.quCompany.Close;
 fmVozvratuOtPokypatelei.Qreport.Close;
 fmVozvratuOtPokypatelei.Qreport1.Close;
 fmVozvratuOtPokypatelei.Free;
 end
end;

procedure TfmVozvratuOtPokypatelei.LoadProizvoditeli();
begin
 quCompany.Close;
 quCompany.Open;

 CListBox.Items.Clear;

 While Not quCompany.Eof do
      begin
       CListBox.Items.AddObject(quCompany.FieldValues['CompanyName1'],TObject(quCompanyCompanyNo.AsInteger));
       quCompany.Next;
      end;
end;

procedure TfmVozvratuOtPokypatelei.BitBtn2Click(Sender: TObject);
begin
 fmVozvratuOtPokypatelei.Close;
end;

procedure TfmVozvratuOtPokypatelei.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);
 DateTimePicker1.Date:= Date-Day+1;
 DateTimePicker2.Date:= Date;

 LoadProizvoditeli();
end;

procedure TfmVozvratuOtPokypatelei.CListBoxKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
  var i: integer;
begin
    case Key of
  VK_SUBTRACT:begin
               for i:=0 to CListBox.Items.Count-1 do
                CListBox.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to CListBox.Items.Count-1 do
                CListBox.Checked[i]:=True;
              end;
 end;
end;

procedure TfmVozvratuOtPokypatelei.BitBtn1Click(Sender: TObject);
var
  i: Integer;
 TipNakl,CompanyNo: String;
begin
 TipNakl:='';
 If CheckBox3.Checked=true Then
    TipNakl:=TipNakl+','+'3';
 If CheckBox1.Checked=true Then
    TipNakl:=TipNakl+','+'2';
 If CheckBox2.Checked=true Then
    TipNakl:=TipNakl+','+'1';
 if TipNakl = '' then
   begin
    ShowMessage('Установите тип возвратов');
    exit;
  end;
 Delete(TipNakl,1,1);

 CompanyNo := '';
 For i:=0 to CListBox.Count-1 do
     begin
      If  CListBox.Checked[i]=true Then
        begin
        CompanyNo:=CompanyNo+','+IntToStr(Integer(CListBox.Items.Objects[i]));
        end;
     end;
 if CompanyNo = '' then
   begin
    ShowMessage('Установите производителей');
    exit;
  end;
 Delete(CompanyNo,1,1);
 {Otchet po proizvoditelju}

 Qreport.Close;
 Qreport.ParamByName('DateBegin').AsString:=FormatDateTime('mm.dd.yyyy', DateTimePicker1.Date);
 Qreport.ParamByName('DateEnd').AsString:=FormatDateTime('mm.dd.yyyy', DateTimePicker2.Date);
 Qreport.MacroByName('TipNakl').Value:=TipNakl;
 Qreport.MacroByName('CompanyNo').Value:=CompanyNo;
 Qreport.Open;

 {Otchet po adresam pokypatelei}
 Qreport1.Close;
 Qreport1.ParamByName('DateBegin').AsString:=FormatDateTime('mm.dd.yyyy', DateTimePicker1.Date);
 Qreport1.ParamByName('DateEnd').AsString:=FormatDateTime('mm.dd.yyyy', DateTimePicker2.Date);
 Qreport1.MacroByName('TipNakl').Value:=TipNakl;
 Qreport1.MacroByName('CompanyNo').Value:=CompanyNo;
 Qreport1.Open;


 If RadioButton5.Checked=true Then
   begin
     frxReport1.LoadFromFile(PathFR3+'VozvratPokyp2.fr3',true);
     frxReport1.ShowReport;
   end;
 If RadioButton4.Checked=true Then
   begin
     frxReport1.LoadFromFile(PathFR3+'VozvratPokyp1.fr3',true);
     frxReport1.ShowReport;
   end;
end;

end.
