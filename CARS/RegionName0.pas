unit RegionName0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, DB, DBTables, ActnList, Grids, DBGridEh,
  StdCtrls, CheckLst, Mask, ToolEdit, IUtils;

type
  TfmSelectRegionName = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    cbePoint: TComboEdit;
    clbPoint: TCheckListBox;
    DBGridEh1: TDBGridEh;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acChoice: TAction;
    ToolButton4: TToolButton;
    spRegionNameForLogistic: TStoredProc;
    dsRegionNameForLogistic: TDataSource;
    spRegionNameForLogisticPointNo: TSmallintField;
    spRegionNameForLogisticPointName: TStringField;
    spRegionNameForLogisticRegionName: TStringField;
    spRegionNameForLogisticMark: TBooleanField;
    ToolButton5: TToolButton;
    acRefresh: TAction;
    ToolButton6: TToolButton;
    UpdateSQL1: TUpdateSQL;
    acAllSelected: TAction;
    ToolButton7: TToolButton;
    procedure acExitExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure acChoiceExecute(Sender: TObject);
    procedure acAllSelectedExecute(Sender: TObject);
  private
    { Private declarations }
  public
    DateBegin, DateEnd :TDate;
    clTocbePoint  : TCheckListToComboEdit;
    { Public declarations }
  end;

var
  fmSelectRegionName: TfmSelectRegionName;

function SelectRegionName(dDateBegin, dDateEnd :TDate): string;
implementation

uses Data0;
{$R *.dfm}

function SelectRegionName(dDateBegin, dDateEnd :TDate): string;
begin
 fmSelectRegionName := TfmSelectRegionName.Create(Application);

 try
 with  fmSelectRegionName do
  begin
   DateBegin := dDateBegin;
   DateEnd   := dDateEnd;
   clTocbePoint  := TCheckListToComboEdit.Create(cbePoint,clbPoint, fmSelectRegionName,
                   225,dmDataModule.quPoints,'PointNo','PointName');
   acRefresh.Execute;
   if ShowModal = mrOK then
    begin
      spRegionNameForLogistic.First;
      Result := '(';
      while not spRegionNameForLogistic.Eof do
        begin
          if spRegionNameForLogisticMark.AsBoolean then
            begin
              if Result <> '(' then Result := Result + ',';
              Result := Result + chr(39)+ spRegionNameForLogisticRegionName.AsString + chr(39);
            end;
          spRegionNameForLogistic.Next;
        end;
      if Result <> '(' then Result := Result + ')'
                        else Result := '-1';
    end else Result := '-1';
  end;
 finally
   fmSelectRegionName.spRegionNameForLogistic.Close;
   fmSelectRegionName.Free;
 end;
end;


procedure TfmSelectRegionName.acExitExecute(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TfmSelectRegionName.acRefreshExecute(Sender: TObject);
begin
 spRegionNameForLogistic.Close;
 spRegionNameForLogistic.ParamByName('@DateBegin').AsDate := DateBegin;
 spRegionNameForLogistic.ParamByName('@DateEnd').AsDate := DateEnd;
 spRegionNameForLogistic.ParamByName('@Points').AsString := clTocbePoint.Value;
 spRegionNameForLogistic.Open;
end;

procedure TfmSelectRegionName.acChoiceExecute(Sender: TObject);
begin
    ModalResult := mrOk;
end;

procedure TfmSelectRegionName.acAllSelectedExecute(Sender: TObject);
begin
  spRegionNameForLogistic.First;
  while not spRegionNameForLogistic.Eof do
    begin
     spRegionNameForLogistic.Edit;
      spRegionNameForLogisticMark.AsBoolean := True;
     spRegionNameForLogistic.Post;
     spRegionNameForLogistic.Next;
    end;
end;

end.


