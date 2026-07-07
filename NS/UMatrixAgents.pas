unit UMatrixAgents;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, Grids, DBGridEh, DB, DBTables, RxQuery,
  RxMemDS, StdCtrls, CheckLst, Mask, ToolEdit, frxClass, frxDBSet;

type
  TfmMatrixAgents = class(TForm)
    ToolBar1: TToolBar;
    DBGridEh1: TDBGridEh;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    ToolButton1: TToolButton;
    QSNavuki: TRxQuery;
    mdDataA: TRxMemoryData;
    mdDataAFIO: TStringField;
    QSDataAgent: TRxQuery;
    DataSource1: TDataSource;
    mdDataAField1: TFloatField;
    mdDataAField2: TFloatField;
    mdDataAField3: TFloatField;
    mdDataAFloatField4: TFloatField;
    mdDataAField5: TFloatField;
    mdDataAField6: TFloatField;
    mdDataAField7: TFloatField;
    mdDataAField8: TFloatField;
    mdDataAField9: TFloatField;
    mdDataAField10: TFloatField;
    mdDataAField11: TFloatField;
    mdDataAField12: TFloatField;
    mdDataAField13: TFloatField;
    mdDataAField14: TFloatField;
    mdDataAField15: TFloatField;
    mdDataAField16: TFloatField;
    mdDataAField17: TFloatField;
    mdDataAField18: TFloatField;
    mdDataAField19: TFloatField;
    mdDataAField20: TFloatField;
    mdDataAField21: TFloatField;
    mdDataAField22: TFloatField;
    mdDataAField23: TFloatField;
    mdDataAField24: TFloatField;
    mdDataAField25: TFloatField;
    mdDataAField26: TFloatField;
    mdDataAField27: TFloatField;
    mdDataAField28: TFloatField;
    mdDataAField29: TFloatField;
    mdDataAField30: TFloatField;
    CLBox: TCheckListBox;
    cbGroupSotrud: TComboEdit;
    QSGroupSotrud: TRxQuery;
    QSGroupSotrudGroupSotrudNo: TSmallintField;
    QSGroupSotrudGroupSotrudName: TStringField;
    ToolButton2: TToolButton;
    QReport: TRxQuery;
    frxDBDatasetFIO: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure ToolButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbGroupSotrudButtonClick(Sender: TObject);
    procedure CLBoxExit(Sender: TObject);
    procedure CLBoxKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ToolButton2Click(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
      GroupsSotrud: String;
    { Private declarations }
  public
  NameAgent: String;
    { Public declarations }
  end;

var
  fmMatrixAgents: TfmMatrixAgents;

implementation

uses data, UMatrixOnDate;

{$R *.dfm}

procedure TfmMatrixAgents.ToolButton1Click(Sender: TObject);
var
 FIO: String;
begin
  mdDataA.DisableControls;
  DBGridEh1.Columns.Clear;
  QSNavuki.Active:=false;
  QSNavuki.Active:=true;

  DBGridEh1.Columns.Add.FieldName:='FIO';
  DBGridEh1.FieldColumns['FIO'].Title.Caption:='‘»Œ';
  DBGridEh1.FieldColumns['FIO'].Title.Orientation:=tohHorizontal;
  DBGridEh1.FieldColumns['FIO'].Title.Alignment:=taCenter	;
  DBGridEh1.FieldColumns['FIO'].Width:=150;

   While Not QSNavuki.Eof do
      begin
        DBGridEh1.Columns.Add.FieldName:=IntToStr(QSNavuki.FieldValues['NavukNo']);
        DBGridEh1.FieldColumns[IntToStr(QSNavuki.FieldValues['NavukNo'])].Title.Caption:='';
        DBGridEh1.FieldColumns[IntToStr(QSNavuki.FieldValues['NavukNo'])].Title.Caption:=QSNavuki.FieldValues['NameNavuk'];
        DBGridEh1.FieldColumns[IntToStr(QSNavuki.FieldValues['NavukNo'])].Title.Orientation:=tohVertical;
        DBGridEh1.FieldColumns[IntToStr(QSNavuki.FieldValues['NavukNo'])].DisplayFormat:='#,##0.00';
        DBGridEh1.TitleHeight:=300;
        DBGridEh1.FieldColumns[IntToStr(QSNavuki.FieldValues['NavukNo'])].Width:=25;
        QSNavuki.Next;

      end;
  QSDataAgent.Active:=false;
  QSDataAgent.MacroByName('Group').AsString:=GroupsSotrud;
  QSDataAgent.ParamByName('DateBegin').Value:=FormatDateTime('MM.dd.yyyy',DateTimePicker1.Date);
  QSDataAgent.ParamByName('DateEnd').Value:=FormatDateTime('MM.dd.yyyy',DateTimePicker2.Date);
  QSDataAgent.Active:=true;

   mdDataA.Close;
   mdDataA.Open;


   FIO:='';
   While Not QSDataAgent.Eof do
   begin
      QSNavuki.First;
      If QSDataAgent.FieldValues['SotrudName'] <> FIO Then
         begin
          mdDataA.Append;
          mdDataA.Fields.FieldByName('FIO').AsString:=QSDataAgent.FieldValues['SotrudName'];
          mdDataA.Post;
         end;
      While Not QSNavuki.Eof do
          begin
            mdDataA.Edit;
            mdDataA.Fields.FieldByName(IntToStr(QSNavuki.FieldValues['NavukNo'])).AsFloat:=0;
            mdDataA.Post;

            QSNavuki.Next;
          end;


     FIO:=QSDataAgent.FieldValues['SotrudName'] ;
     QSDataAgent.Next;

     end;
  QSDataAgent.First;
  While Not QSDataAgent.Eof do
     begin
        mdDataA.First;
        While Not mdDataA.Eof do
            begin
              If mdDataA.FieldValues['FIO'] = QSDataAgent.FieldValues['SotrudName']  Then
                 begin
                  mdDataA.Edit;
                  mdDataA.Fields.FieldByName(IntToStr(QSDataAgent.FieldValues['NavukNo'])).AsFloat:=QSDataAgent.FieldValues['Mark'];
                  mdDataA.Post;
                 end;
              mdDataA.Next;
            end;
      QSDataAgent.Next;
     end;
  mdDataA.EnableControls;    
end;

procedure TfmMatrixAgents.FormCreate(Sender: TObject);
begin
  DateTimePicker1.Date:=Date;
  DateTimePicker2.Date:=Date;

 {Zagryzka GroupAgentov}
  QSGroupSotrud.Active:=false;
  QSGroupSotrud.Active:=true;

  CLBox.Items.Clear;
  While not QSGroupSotrud.Eof do
       begin
        CLBox.Items.AddObject(QSGroupSotrud.FieldValues['GroupSotrudName'],TObject(QSGroupSotrudGroupSotrudNo.AsInteger));
        QSGroupSotrud.Next;
       end;
end;

procedure TfmMatrixAgents.cbGroupSotrudButtonClick(Sender: TObject);
var
P: TPoint;
begin
  CLBox.Width:=cbGroupSotrud.Width;
 CLBox.Height:=225;
 P.x:=0;
 P.y:=cbGroupSotrud.Height;
 CLBox.Left:=fmMatrixAgents.ScreenToClient(cbGroupSotrud.ClientToScreen(P)).x;
 CLBox.Top:=fmMatrixAgents.ScreenToClient(cbGroupSotrud.ClientToScreen(P)).y;
 CLBox.Ctl3D:=False;
 CLBox.Show;
 CLBox.SetFocus;
end;

procedure TfmMatrixAgents.CLBoxExit(Sender: TObject);
var
 i:integer;
 NameGroup: String;
begin
 CLBox.Visible:=False;
 GroupsSotrud:='';
 cbGroupSotrud.Text:='';
 for i:=0 to CLBox.Items.Count-1 do
  begin
   if CLBox.Checked[i] then
    begin
     GroupsSotrud:=GroupsSotrud+','+IntToStr(Integer(CLBox.Items.Objects[i]));
     NameGroup:=NameGroup+','+CLBox.Items.Strings[i];
    end;
  end;
   Delete(GroupsSotrud,1,1);
   cbGroupSotrud.Text:=NameGroup;
end;

procedure TfmMatrixAgents.CLBoxKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to CLBox.Items.Count-1 do
                CLBox.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to CLBox.Items.Count-1 do
                CLBox.Checked[i]:=True;
              end;
              end;

end;

procedure TfmMatrixAgents.DBGridEh1DblClick(Sender: TObject);
begin
 {Matrix on date}
  NameAgent:=DBGridEh1.Fields[0].AsString;
 fmMatrixOnDate:=TfmMatrixOnDate.Create(Application);
 fmMatrixOnDate.ShowModal;
end;

procedure TfmMatrixAgents.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key of
   VK_return:DBGridEh1.OnDblClick(nil);
   end;
end;

procedure TfmMatrixAgents.ToolButton2Click(Sender: TObject);
begin
  QReport.Active:=false;
  QReport.MacroByName('Group').AsString:=GroupsSotrud;
  QReport.ParamByName('DateBegin').Value:=FormatDateTime('MM.dd.yyyy',DateTimePicker1.Date);
  QReport.ParamByName('DateEnd').Value:=FormatDateTime('MM.dd.yyyy',DateTimePicker2.Date);
  QReport.Active:=true;

    frxReport1.LoadFromFile(PathFR3+'Matrix_FIO.fr3',true);
    frxReport1.ShowReport;

  
end;


procedure TfmMatrixAgents.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='DataM' then
  begin
   Value:=FormatDateTime('dd.MM.yyyy',DateTimePicker1.Date)+' ÔÓ '+FormatDateTime('dd.MM.yyyy',DateTimePicker2.Date);
  end;
end;

end.
