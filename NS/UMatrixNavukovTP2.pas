unit UMatrixNavukovTP2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxGridBandedTableView, cxGridDBBandedTableView,
  ComCtrls, Buttons, StdCtrls, RXSpin, CheckLst, Mask, ToolEdit, DBTables,
  RxQuery, cxButtonEdit, frxClass, frxDBSet, ToolWin, Menus, cxDataStorage;

type
  TfmMatrixNavukTP2 = class(TForm)
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBBandedTableView2: TcxGridDBBandedTableView;
    cxGrid1DBBandedTableView2DBBandedGroupAgent: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView2DBBandedAgent: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView2DBBandedNavuk: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView2DBBandedPredPlan: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView2DBBandedPredFact: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView2DBBandedTekPlan: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView2DBBandedTekFact: TcxGridDBBandedColumn;
    clbGroupsAgent: TCheckListBox;
    qrGroupsotrud: TRxQuery;
    qrGroupsotrudGroupSotrudNo: TSmallintField;
    qrGroupsotrudGroupSotrudName: TStringField;
    dsMatrixTP2: TDataSource;
    spMatrixTP2: TStoredProc;
    frxDBDataset1: TfrxDBDataset;
    spPrintMatrixTP2: TStoredProc;
    ToolBar1: TToolBar;
    ComboEdit1: TComboEdit;
    RxSpinEdit1: TRxSpinEdit;
    cbMonth: TComboBox;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    spPrintMatrixTP2GroupAgent: TStringField;
    spPrintMatrixTP2NameAgent: TStringField;
    spPrintMatrixTP2NameNavuk: TStringField;
    spPrintMatrixTP2PredMarkPlan: TBCDField;
    spPrintMatrixTP2PredMarkFact: TBCDField;
    spPrintMatrixTP2CurrMarkPlan: TBCDField;
    spPrintMatrixTP2CurrMarkFact: TBCDField;
    ToolButton3: TToolButton;
    frxReport1: TfrxReport;
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure clbGroupsAgentExit(Sender: TObject);
    procedure cxGrid1DBBandedTableView2DBBandedTekPlanPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure clbGroupsAgentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure cbMonthChange(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
  public
    { Public declarations }
     DatePlanPrint: TDate;
     RecordID,ActiveLevel:Integer;
    Groups, AgentName, Filterstring:string;
    procedure MatrixNavuk2();
  end;

var
  fmMatrixNavukTP2: TfmMatrixNavukTP2;

implementation

uses data, UEditMatrixNavukTP2, Sotrud,GroupSotrud0, USelectGroup, Users;

{$R *.dfm}
procedure TfmMatrixNavukTP2.MatrixNavuk2();
begin
  fmMatrixNavukTP2:=TfmMatrixNavukTP2.Create(Application);
  fmMatrixNavukTP2.ShowModal;
end;
procedure TfmMatrixNavukTP2.ComboEdit1ButtonClick(Sender: TObject);
var
 P:TPoint;
begin
 clbGroupsAgent.Width:=ComboEdit1.Width;
 clbGroupsAgent.Height:=225;
 P.x:=0;
 P.y:=ComboEdit1.Height;
 clbGroupsAgent.Left:=fmMatrixNavukTP2.ScreenToClient(ComboEdit1.ClientToScreen(P)).x;
 clbGroupsAgent.Top:=fmMatrixNavukTP2.ScreenToClient(ComboEdit1.ClientToScreen(P)).y;
 clbGroupsAgent.Ctl3D:=False;
 clbGroupsAgent.Show;
 clbGroupsAgent.SetFocus;

end;

procedure TfmMatrixNavukTP2.FormCreate(Sender: TObject);
var
  i:integer;
 Year, Month, Day: Word;
begin
 qrGroupsotrud.Close;
 If data.UsersGroups = '' Then
 begin
  If (IntToStr(Data.GroupNo) <> '') and (Data.GroupNo <> 0) Then
    begin
     qrGroupsotrud.MacroByName('Where').AsString:='where GroupSotrudNo   in ('+IntToStr(Data.GroupNo)+')' ;
    end
       else
           begin
            qrGroupsotrud.MacroByName('Where').AsString:='';
           end;
 end
    else
        begin
         qrGroupsotrud.MacroByName('Where').AsString:='where GroupSotrudNo   in '+data.UsersGroups;
        end;
 qrGroupsotrud.Open;

 clbGroupsAgent.Items.Clear;

 While not qrGroupsotrud.Eof do
   begin
    clbGroupsAgent.Items.AddObject(qrGroupsotrudGroupSotrudName.AsString,TObject(qrGroupsotrudGroupSotrudNo.AsInteger));
    qrGroupsotrud.Next;
   end;
 DecodeDate(Date,Year, Month, Day);
 cbMonth.ItemIndex:=Month-1;

 For i:=0 to clbGroupsAgent.Items.Count-1 do
   begin
    clbGroupsAgent.Checked[i]:=True;
    ComboEdit1.Text:=ComboEdit1.Text+','+clbGroupsAgent.Items.Strings[i];
    Groups:=Groups+','+IntToStr(Integer(clbGroupsAgent.Items.Objects[i]));
   end;
 Delete(Groups,1,1);
 Groups:='('+Groups+')';

 DecodeDate(Date,Year, Month, Day);
 RxSpinEdit1.Value:=Year;

end;

procedure TfmMatrixNavukTP2.clbGroupsAgentExit(Sender: TObject);
var
 i,z:integer;
begin
 clbGroupsAgent.Visible:=False;
 ComboEdit1.Text:='';
 for i:=0 to clbGroupsAgent.Items.Count-1 do
  begin
   if clbGroupsAgent.Checked[i] then
    begin
     ComboEdit1.Text:=ComboEdit1.Text+clbGroupsAgent.Items[i]+',';
    end
  end;
 Groups:='';
 For  z:=0 to clbGroupsAgent.Items.Count-1 do
   begin
    If  clbGroupsAgent.Checked[z] = True Then
    Groups:=Groups+','+IntToStr(Integer(clbGroupsAgent.Items.Objects[z]));
   end;
   Delete(Groups,1,1);
   Groups:='('+Groups+')';
end;

procedure TfmMatrixNavukTP2.cxGrid1DBBandedTableView2DBBandedTekPlanPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);

begin
 ActiveLevel:=TcxGridDBBandedTableView(cxGrid1.FocusedView).DataController.FocusedRecordIndex;
 //RecordID:=TcxGridDBBandedTableView(cxGrid1.FocusedView).DataController.GetRecordId(ActiveLevel);

 AgentName:=cxGrid1DBBandedTableView2DBBandedTekPlan.GridView.Columns[1].EditValue;
 fmEditmatrixNavuTP2.EditMatrixNavukTP2();
end;

procedure TfmMatrixNavukTP2.clbGroupsAgentKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
  var
   i: integer;
begin
Case  Key of
 VK_ADD:begin
          For i:=0 to clbGroupsAgent.Items.Count-1 do
            begin
               clbGroupsAgent.Checked[i]:=True;
            end;
        end;
 VK_SUBTRACT:begin
          For i:=0 to clbGroupsAgent.Items.Count-1 do
            begin
               clbGroupsAgent.Checked[i]:=False;
            end;
        end;
 end;
end;

procedure TfmMatrixNavukTP2.ToolButton1Click(Sender: TObject);
var
 Sotruds:TRetSotrud;
 GroupAgents: string;
 i: integer;
begin
 For i:=0 to clbGroupsAgent.Items.Count-1 do
    begin
     GroupAgents:=GroupAgents+','+IntToStr(Integer(clbGroupsAgent.Items.Objects[i]));
    end;
 Delete(GroupAgents,1,1);
 GroupAgents:='('+GroupAgents+')';

 Sotruds:=EditSotrud(true);
 spPrintMatrixTP2.Close;
 spPrintMatrixTP2.ParamByName('@DatePlan').AsDate:=DatePlanPrint;
 spPrintMatrixTP2.ParamByName('@Groups').AsString:=GroupAgents;
 spPrintMatrixTP2.Open;

 For i:=0 to fmSotrud.ListAgent.Count-1 do
   begin
    Filterstring:= Filterstring+' OR ( NameAgent = '+'''' + PListAgent(fmSotrud.ListAgent.Items[i]).Sotrudname+''''+') ';
   end;
 Delete(Filterstring,1,3);

 fmSotrud.ListAgent.Free;
 spPrintMatrixTP2.Filtered:=False;
 If  Filterstring <> '' Then
   begin
    spPrintMatrixTP2.Filter:=Filterstring;
    spPrintMatrixTP2.Filtered:=True;
    Filterstring:='';
   end;



 frxReport1.LoadFromFile(PathFR3+'MatrixTP2_Agents.fr3',true);
 frxReport1.ShowReport(true);

end;

procedure TfmMatrixNavukTP2.ToolButton2Click(Sender: TObject);
var
Year,Month: string;
begin

 Year:=FloatToStr(RxSpinEdit1.Value);
 Month:=IntToStr(cbMonth.ItemIndex+1);

 DatePlanPrint:=StrToDate('01.'+Month+'.'+Year);

 spMatrixTP2.Close;
 spMatrixTP2.ParamByName('@DatePlan').AsDate:=StrToDate('01.'+Month+'.'+Year);
 spMatrixTP2.ParamByName('@Groups').AsString:=Groups;
 spMatrixTP2.Open;

  // fmMatrixNavukTP2.cxGrid1Level1.Items.Count;
   //fmMatrixNavukTP2.cxGrid1Level1.Items[0].Active:=true ;

end;

procedure TfmMatrixNavukTP2.cbMonthChange(Sender: TObject);
var
CurrMonth: integer;
Month, Year, day: Word;
begin
  DecodeDate(Date,Year,Month,day);
  CurrMonth:=Month;
  If Data.CodeAccess <> 1 Then
    begin
     If (CurrMonth-(cbMonth.ItemIndex+1)) >1 Then
        begin
         cxGrid1DBBandedTableView2DBBandedTekPlan.Options.Editing:=false;
        end
           else
               begin
                cxGrid1DBBandedTableView2DBBandedTekPlan.Options.Editing:=true;
               end;
    end;
end;

procedure TfmMatrixNavukTP2.ToolButton3Click(Sender: TObject);
begin
 fmMatrixNavukTP2.Close;
end;

procedure TfmMatrixNavukTP2.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 If VarName = 'Month' Then
    Value:=cbMonth.Text+' '+FloatToStr(RxSpinEdit1.Value)+' ã.';
end;

end.
