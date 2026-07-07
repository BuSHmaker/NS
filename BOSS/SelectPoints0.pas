unit SelectPoints0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Buttons, ExtCtrls, checklst, RxQuery;

type
  TRPoints = class
              PointNo   : integer;
              PointName : string;
              constructor Create(iPointNo:integer; sPointName : string);
            end;

  TfmSelectPoints = class(TForm)
    CheckListBox1: TCheckListBox;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quPoints: TRxQuery;
    quPointsPointNo: TSmallintField;
    quPointsPointName: TStringField;
    quPointsDataBaseName: TStringField;
    quPointsKASSADataBaseName: TStringField;
    quPointsServerName: TStringField;
    quPointsEMail: TStringField;
    quPointsAddress: TStringField;
    quPointsForDemand: TBooleanField;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectPoints: TfmSelectPoints;
  function SelectPoints:string;
  function SelectPointsWithFilter(sFilter:string):string;
  function SelectPointsList(sFilter:string):TList;
implementation

{$R *.DFM}

function SelectPointsWithFilter(sFilter:string):string;
var
 i:integer;
begin
 Result:='';
 fmSelectPoints:=TfmSelectPoints.Create(Application);
 try
 with fmSelectPoints do
  begin
   quPoints.Close;
   quPoints.Open;
   quPoints.Filter := sFilter;
   quPoints.Filtered := True;
   while not quPoints.EOF do
    begin
     i:=CheckListBox1.Items.AddObject(quPointsPointName.AsString,TObject(quPointsPointNo.AsInteger));
    if quPointsDataBaseName.AsString<>'' then
       CheckListBox1.State[i]:=cbChecked;
     quPoints.Next;
    end;
   quPoints.Close;
   if fmSelectPoints.ShowModal=mrOk then
    begin
     for i:=0 to CheckListBox1.Items.Count-1 do
      begin
       if CheckListBox1.Checked[i] then
        Result:=Result+IntToStr(Integer(CheckListBox1.Items.Objects[i]))+',';
      end;
     if Length(Result)>0 then
      begin
       Result[Length(Result)]:=')';
       Result:='('+Result;
      end;
      
    end;
  end;
 finally
 fmSelectPoints.quPoints.Filtered := False;
 fmSelectPoints.quPoints.Filter := '';
 fmSelectPoints.quPoints.Close;
 fmSelectPoints.Free;
 end;

end;

function SelectPoints:string;
var
 i:integer;
begin
 Result:='';
 fmSelectPoints:=TfmSelectPoints.Create(Application);
 try
 with fmSelectPoints do
  begin
   quPoints.Open;
   while not quPoints.EOF do
    begin
     i:=CheckListBox1.Items.AddObject(quPointsPointName.AsString,TObject(quPointsPointNo.AsInteger));
     if quPointsDataBaseName.AsString<>'' then
       CheckListBox1.State[i]:=cbChecked;
     quPoints.Next;
    end;
   quPoints.Close;
   if fmSelectPoints.ShowModal=mrOk then
    begin
     for i:=0 to CheckListBox1.Items.Count-1 do
      begin
       if CheckListBox1.Checked[i] then
        Result:=Result+IntToStr(Integer(CheckListBox1.Items.Objects[i]))+',';
      end;
     if Length(Result)>0 then
      begin
       Result[Length(Result)]:=')';
       Result:='('+Result;
      end;
    end;
  end;
 finally
 fmSelectPoints.quPoints.Close;
 fmSelectPoints.Free;
 end;

end;

function SelectPointsList(sFilter:string):TList;
var
 i:integer;
begin
 Result:=TList.Create;
 fmSelectPoints:=TfmSelectPoints.Create(Application);
 try
 with fmSelectPoints do
  begin
   quPoints.Close;
   quPoints.MacroByName('_where').asString:= sFilter;
   quPoints.Open;
   while not quPoints.EOF do
    begin
     i:=CheckListBox1.Items.AddObject(quPointsPointName.AsString,TObject(quPointsPointNo.AsInteger));
    if quPointsDataBaseName.AsString<>'' then
       CheckListBox1.State[i]:=cbChecked;
     quPoints.Next;
    end;
   quPoints.Close;
   if fmSelectPoints.ShowModal=mrOk then
    begin
     for i:=0 to CheckListBox1.Items.Count-1 do
      begin
       if CheckListBox1.Checked[i] then
        Result.Add(TRPoints.Create(Integer(CheckListBox1.Items.Objects[i]),CheckListBox1.Items[i]));
      end;
    end;
  end;
 finally
 fmSelectPoints.quPoints.Close;
 fmSelectPoints.Free;
 end;

end;

procedure TfmSelectPoints.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 i:integer;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to CheckListBox1.Items.Count-1 do
                CheckListBox1.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to CheckListBox1.Items.Count-1 do
                CheckListBox1.Checked[i]:=True;
              end;
 end;
end;

constructor TRPoints.Create(iPointNo:integer;sPointname:string);
begin
 PointNo   := iPointNo;
 PointName := sPointName;
end;

end.
