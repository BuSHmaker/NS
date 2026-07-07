unit UActSverki0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolEdit, StdCtrls, Mask, CheckLst, ExtCtrls, ComCtrls, Buttons,
  DB, DBTables;

type
  TfmActSverki0 = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    PointsCheck: TCheckListBox;
    Label2: TLabel;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox4: TGroupBox;
    GroupBox5: TGroupBox;
    DateTimePicker2: TDateTimePicker;
    DateTimePicker1: TDateTimePicker;
    Label3: TLabel;
    Label4: TLabel;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    CEdit1: TComboEdit;
    QPoints: TQuery;
    QPointsPointNo: TSmallintField;
    QPointsPointName: TStringField;
    QPointsDataBaseName: TStringField;
    QPointsKASSADataBaseName: TStringField;
    QPointsServerName: TStringField;
    QPointsEMail: TStringField;
    QPointsAddress: TStringField;
    QPointsForDemand: TBooleanField;
    QPointsOrganizationNo: TSmallintField;
    QPointsPlaceNo: TSmallintField;
    GroupBox6: TGroupBox;
    RadioButton5: TRadioButton;
    RadioButton6: TRadioButton;
    procedure BitBtn1Click(Sender: TObject);
    procedure CEdit1ButtonClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PointsCheckKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PointsCheckClickCheck(Sender: TObject);
  private
    { Private declarations }
  public
     DateBegin, DateEnd: TDate;
     SaldoIn,SaldoOut,summItogo,SummItogo2:Currency;
     OKPO, PointNo, RepTitle,NamePost : String;
     procedure LoadPost();
     procedure LoadFilial();
    { Public declarations }
  end;


var
  fmActSverki0: TfmActSverki0;
  procedure  ActSverkiNew(OKPO:String; NamePost:string);
implementation

uses Data0, SelectPost0, Otchets0;

{$R *.dfm}

procedure ActSverkiNew(OKPO:String; NamePost:string);
begin
 If OKPO='' Then
   begin
    fmActSverki0:=TfmActSverki0.Create(Application);

    fmActSverki0.LoadPost;
    fmActSverki0.LoadFilial;

    fmActSverki0.ShowModal;
   end
      else
          begin
           fmActSverki0:=TfmActSverki0.Create(Application);
           fmActSverki0.OKPO:=OKPO;
           fmActSverki0.CEdit1.Text:= NamePost;
           fmActSverki0.LoadFilial;
           fmActSverki0.ShowModal;
          end;

end;
procedure TfmActSverki0.LoadPost();
var
   RetPost: TRetPost;
begin
 OKPO:='';
 NamePost:='';
 RetPost:=SelectPost;
 CEdit1.Text:=RetPost.NamePost;
 OKPO:=RetPost.OKPO;
 NamePost:=RetPost.NamePost;
end;

procedure TfmActSverki0.LoadFilial();
var
 i: integer;
begin
PointNo:='';
 PointsCheck.Items.Clear;
 QPoints.Active:=false;
 QPoints.Active:=true;
 While not QPoints.Eof do
     begin
      i:=PointsCheck.Items.AddObject(QPointsPointName.AsString,TObject(QPointsPointNo.AsInteger));
      if QPointsDataBaseName.AsString<>'' then
       PointsCheck.State[i]:=cbChecked;
       QPoints.Next;
     end;
 For i:=0 to PointsCheck.Count-1 do
   begin
    If PointsCheck.Checked[i]=true Then
      begin
       PointNo:=PointNo+IntToStr(Integer(PointsCheck.Items.Objects[i]))+',';
      end;

   end;
   if Length(PointNo)>0 then
       begin
       PointNo[Length(PointNo)]:=')';
       PointNo:='('+PointNo;
       end;
end;

procedure TfmActSverki0.BitBtn1Click(Sender: TObject);
begin
 fmActSverki0.Close;
end;

procedure TfmActSverki0.CEdit1ButtonClick(Sender: TObject);
begin
 LoadPost();
 LoadFilial();
end;

procedure TfmActSverki0.BitBtn2Click(Sender: TObject);
 var
     Buhs: String;
     Tip: Integer;

begin


   //Tip otcheta
   Tip:=1;
   If RadioButton3.Checked=true Then
     begin
      Buhs:='';
      Buhs:='(1,2,4)';
     end;
  If RadioButton4.Checked=true Then
     begin
      Buhs:='';
      Buhs:='(1,2,3)';
     end;
    If RadioButton5.Checked=true Then
     begin
      Tip:=0;
     end;
  If RadioButton6.Checked=true Then
     begin
       Tip:=1;
     end;
//========================Vid Otcheta===============================================================
 Screen.Cursor:=crHourGlass;
 fmOtchets:=TfmOtchets.Create(Application);
 with fmOtchets do
  begin


   quPost.ParamByName('OKPO').AsString:=OKPO;
   quPost.Open;
   quSelfPost.ParamByName('OKPO').AsString:=dmDataModule.FirmOKPO;
   quSelfPost.Open;

   spGetSaldoPost.ParamByName('@DateSaldo').AsDate:=DateTimePicker1.Date;
   spGetSaldoPost.ParamByName('@OKPO').AsString:=OKPO;
   spGetSaldoPost.ParamByName('@Points').AsString:=PointNo;
   spGetSaldoPost.ParamByName('@Buhs').AsString:=Buhs;
   spGetSaldoPost.ParamByName('@Tip').AsInteger:=Tip;
   spGetSaldoPost.Open;
   SaldoIn:=spGetSaldoPostSumma.AsCurrency;
   spGetSaldoPost.Close;

   spGetSaldoPost.ParamByName('@DateSaldo').AsDate:=DateTimePicker2.Date+1;
   spGetSaldoPost.ParamByName('@OKPO').AsString:=OKPO;
   spGetSaldoPost.ParamByName('@Points').AsString:=PointNo;
   spGetSaldoPost.ParamByName('@Buhs').AsString:=Buhs;
   spGetSaldoPost.ParamByName('@Tip').AsInteger:=Tip;
   spGetSaldoPost.Open;
   SaldoOut:=spGetSaldoPostSumma.AsCurrency;
   spGetSaldoPost.Close;

   RepTitle:='Îעקוע ןמ '+NamePost+' חא '+DateToStr(DateTimePicker1.Date)+' - '+DateToStr(DateTimePicker2.Date);
   spActSverki.ParamByName('@DateBegin').AsDate:=DateTimePicker1.Date;
   spActSverki.ParamByName('@DateEnd').AsDate:=DateTimePicker2.Date;
   spActSverki.ParamByName('@OKPO').AsString:=OKPO;
   spActSverki.ParamByName('@Points').AsString:=PointNo;
   spActSverki.ParamByName('@Buhs').AsString:=Buhs;
   spActSverki.ParamByName('@Tip').AsInteger:=Tip;
   spActSverki.Open;


  end;
  If RadioButton2.Checked=true Then
     begin
      fmOtchets.frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'ActSverki0.fr3');
      Screen.Cursor:=crDefault;
      fmOtchets.frxReport1.ShowReport;
     end;
  If RadioButton1.Checked=true Then
     begin
      fmOtchets.frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName)+'ActSverki1.fr3');
      Screen.Cursor:=crDefault;
      fmOtchets.frxReport1.ShowReport;
     end;
//==================================================================================================
end;

procedure TfmActSverki0.FormCreate(Sender: TObject);
var
 Year,Month,Day:word;
begin
 DecodeDate(Date,Year,Month,Day);
 DateTimePicker1.Date:=EncodeDate(Year,Month,1);
 if Month=12 then
  DateTimePicker2.Date:=EncodeDate(Year,12,31)
 else
  DateTimePicker2.Date:=EncodeDate(Year,Month+1,1)-1;
end;

procedure TfmActSverki0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  var
  i:integer;
begin
  case Key of
  VK_SUBTRACT:begin
               for i:=0 to PointsCheck.Items.Count-1 do
                PointsCheck.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to PointsCheck.Items.Count-1 do
                PointsCheck.Checked[i]:=True;
              end;
 end;
end;

procedure TfmActSverki0.PointsCheckKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    var
  i:integer;
begin
   case Key of
  VK_SUBTRACT:begin
               for i:=0 to PointsCheck.Items.Count-1 do
                PointsCheck.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to PointsCheck.Items.Count-1 do
                PointsCheck.Checked[i]:=True;
              end;
 end;
end;

procedure TfmActSverki0.PointsCheckClickCheck(Sender: TObject);
var i : integer;
begin
  PointNo:='';
  For i:=0 to PointsCheck.Count-1 do
   begin
    If PointsCheck.Checked[i]=true Then
      begin
       PointNo:=PointNo+IntToStr(Integer(PointsCheck.Items.Objects[i]))+',';
      end;

   end;
   if Length(PointNo)>0 then
       begin
       PointNo[Length(PointNo)]:=')';
       PointNo:='('+PointNo;
       end;
end;

end.
