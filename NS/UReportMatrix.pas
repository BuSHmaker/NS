unit UReportMatrix;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Buttons, frxCross, frxClass, frxDBSet, DB,
  DBTables, RxQuery, ExtCtrls, CheckLst;

type
  TfmReportMatrix = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    frxDBSetRep1: TfrxDBDataset;
    frxCrossObject1: TfrxCrossObject;
    QRep1: TRxQuery;
    QRep3: TRxQuery;
    frxDBSetRep3: TfrxDBDataset;
    RadioGroup1: TRadioGroup;
    Button1: TButton;
    RadioButton1: TRadioButton;
    RadioGroup2: TRadioGroup;
    RadioButton2: TRadioButton;
    RadioGroup3: TRadioGroup;
    Button2: TButton;
    RadioButton3: TRadioButton;
    CheckBoxGroup: TCheckListBox;
    QGroup: TRxQuery;
    QGroupGroupSotrudNo: TSmallintField;
    QGroupGroupSotrudName: TStringField;
    QRep2: TRxQuery;
    frxDBDSetRep2: TfrxDBDataset;
    QEnabelGroup: TRxQuery;
    QEnabelGroupGroups: TStringField;
    QGroupNo: TRxQuery;
    frxReport2: TfrxReport;
    frxReport3: TfrxReport;
    frxReport1: TfrxReport;
    QRep2Sotrudname: TStringField;
    QRep2NameNavuk: TStringField;
    QRep2Mark: TBCDField;
    QRep3SotrudNo: TIntegerField;
    QRep3SotrudName: TStringField;
    QRep3DateMatrix: TDateTimeField;
    QRep3NameNavuk: TStringField;
    QRep3Mark: TBCDField;
    QRep1Name: TStringField;
    QRep1address: TStringField;
    QRep1NameNavuk: TStringField;
    QRep1Mark: TBCDField;
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure Button2Click(Sender: TObject);
    procedure frxReport3GetValue(const VarName: String;
      var Value: Variant);
    procedure CheckBoxGroupKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure frxReport2GetValue(const VarName: String;
      var Value: Variant);
  private
  SotrudNo, SotrudName:String;
  
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmReportMatrix: TfmReportMatrix;

implementation

uses data, Sotrud;

{$R *.dfm}

procedure TfmReportMatrix.BitBtn2Click(Sender: TObject);
begin
 fmReportMatrix.Close;
end;

procedure TfmReportMatrix.FormCreate(Sender: TObject);
var
GroupNo: String;
i: integer;
begin

 DateTimePicker1.Date:=Date;
 DateTimePicker2.Date:=Date;

  {Zagryzka GroupAgentov}
  GroupNo:='';
  QEnabelGroup.Active:=false;
  QEnabelGroup.ParamByName('UserNo').AsInteger:=data.UserNo;
  QEnabelGroup.Active:=true;

  If  QEnabelGroupGroups.AsString <> '' Then
      begin
       QGroup.Active:=false;
       QGroup.MacroByName('Group').AsString:=QEnabelGroupGroups.AsString;
       QGroup.Active:=true;
      end
         else
             begin
              QGroupNo.Active:=false;
              If data.UsersGroups = '' Then
                  begin
                    If (IntToStr(Data.GroupNo) <> '') and (Data.GroupNo <> 0) Then
                      begin
                        QGroupNo.MacroByName('Where').AsString:='where GroupSotrudNo   in ('+IntToStr(Data.GroupNo)+')' ;
                      end
                         else
                            begin
                                QGroupNo.MacroByName('Where').AsString:='';
                              end;
                      end
                         else
                            begin
                                QGroupNo.MacroByName('Where').AsString:='where GroupSotrudNo   in '+data.UsersGroups;
                             end;
              QGroupNo.Active:=true;
              While Not QGroupNo.Eof do
                   begin
                    GroupNo:=GroupNo+','+IntToStr(QGroupNo.FieldValues['GroupSotrudNo']);
                    QGroupNo.Next;
                   end;
                   Delete(GroupNo,1,1);
                   QGroup.Active:=false;
                   QGroup.MacroByName('Group').AsString:='('+GroupNo+')';
                   QGroup.Active:=true;
             end;

  CheckBoxGroup.Items.Clear;
  While not QGroup.Eof do
       begin
        CheckBoxGroup.Items.AddObject(QGroup.FieldValues['GroupSotrudName'],TObject(QGroupGroupSotrudNo.AsInteger));
        QGroup.Next;
       end;
 for i:=0 to CheckBoxGroup.Items.Count-1 do
    begin
    CheckBoxGroup.Checked[i]:=True;
    end;
end;

procedure TfmReportMatrix.BitBtn1Click(Sender: TObject);
var
  i: integer;
  GroupsSotrud,Drop: String;
begin
 {}


 If (RadioButton1.Checked = true) and (SotrudNo <> '') then
    begin
      Inc(dmDataModule.CountR1);
      If dmDataModule.CountR1 > 1 Then
        begin
         Drop:='Drop Table #Tmp';
         end
            else
               begin
                 Drop:='';
                end;    
     QRep1.Active:=false;
     QRep1.MacroByName('Drop').AsString:=Drop;
     QRep1.ParamByName('DateBegin').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date);
     QRep1.ParamByName('DateEnd').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker2.Date);
     QRep1.ParamByName('Sotrud').AsInteger:=StrToInt(SotrudNo);
     QRep1.Active:=true;

    frxReport1.LoadFromFile(PathFR3+'Matrix_Adress_Post.fr3',true);
    frxReport1.ShowReport;
    end;
  If RadioButton2.Checked = true then
    begin
      Drop:='';
      Inc(dmDataModule.CountR2);
      If dmDataModule.CountR2 > 1 Then
        begin
         Drop:='Drop Table #Tmp2';
         end
            else
               begin
                 Drop:='';
                end;

     GroupsSotrud:='';
     for i:=0 to CheckBoxGroup.Items.Count-1 do
         begin
            if CheckBoxGroup.Checked[i] then
               begin
                GroupsSotrud:=GroupsSotrud+','+IntToStr(Integer(CheckBoxGroup.Items.Objects[i]));
               end;
         end;
     Delete(GroupsSotrud,1,1);

     QRep2.Active:=false;
     QRep2.MacroByName('Group').AsString:=GroupsSotrud;
     QRep2.MacroByName('Drop').AsString:=Drop;
     QRep2.ParamByName('DateBegin').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date);
     QRep2.ParamByName('DateEnd').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker2.Date);
     QRep2.Active:=true;

    frxReport2.LoadFromFile(PathFR3+'Matrix_FIO.fr3',true);
    frxReport2.ShowReport;
    end;

 If (RadioButton3.Checked = true) and (SotrudName <> '') then
    begin
     Drop:='';
      Inc(dmDataModule.CountR3);
      If dmDataModule.CountR3 > 1 Then
        begin
         Drop:='Drop Table #Tmp3';
         end
            else
               begin
                 Drop:='';
                end;
     QRep3.Active:=false;
     QRep3.MacroByName('Drop').AsString:=Drop;
     QRep3.ParamByName('NameAgent').AsString:=SotrudName;
     QRep3.ParamByName('DateBegin').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date);
     QRep3.ParamByName('DateEnd').Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker2.Date);
     QRep3.Active:=true;

    frxReport3.LoadFromFile(PathFR3+'Matrix_Agent_Date.fr3',true);
    frxReport3.ShowReport;
    end;
end;

procedure TfmReportMatrix.Button1Click(Sender: TObject);
 var
  Sotrudinfo: TRetSotrud;
begin
  Sotrudinfo:=EditSotrud(true);
  SotrudNo:=IntToStr(Sotrudinfo.SotrudNo);
  SotrudName:=Sotrudinfo.SotrudName;
end;

procedure TfmReportMatrix.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName='FIO' then
  begin
   Value:=SotrudName;
  end;
if VarName='DataM' then
  begin
   Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date)+' по '+FormatDateTime('dd.MM.yyyy',DateTimePicker2.Date);
  end;
end;

procedure TfmReportMatrix.Button2Click(Sender: TObject);
 var
  Sotrudinfo: TRetSotrud;
begin
  Sotrudinfo:=EditSotrud(true);
  SotrudNo:=IntToStr(Sotrudinfo.SotrudNo);
  SotrudName:=Sotrudinfo.SotrudName;
end;

procedure TfmReportMatrix.frxReport3GetValue(const VarName: String;
  var Value: Variant);
begin
    if VarName='FIO' then
  begin
   Value:=SotrudName;
  end;
end;

procedure TfmReportMatrix.CheckBoxGroupKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to CheckBoxGroup.Items.Count-1 do
                CheckBoxGroup.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to CheckBoxGroup.Items.Count-1 do
                CheckBoxGroup.Checked[i]:=True;
              end;
              end;

end;

procedure TfmReportMatrix.frxReport2GetValue(const VarName: String;
  var Value: Variant);
begin
  if VarName='DataM' then
  begin
   Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date)+' по '+FormatDateTime('dd.MM.yyyy',DateTimePicker2.Date);
  end;
end;

end.
