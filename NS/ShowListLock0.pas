unit ShowListLock0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, ComCtrls, ToolWin, DB, Grids, DBGrids, RXDBCtrl,
  RxMemDS, ExtCtrls;

type
  TfmShowListLock = class(TForm)
    Panel2: TPanel;
    mdListLock: TRxMemoryData;
    RxDBGrid1: TRxDBGrid;
    dsListLock: TDataSource;
    mdListLockmdListLockMessage: TStringField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    mdListLockmdListLockLock: TBooleanField;
    procedure acExitExecute(Sender: TObject);
    procedure RxDBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormCreate(Sender: TObject);
  private
    bmLock:TBitmap;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmShowListLock: TfmShowListLock;

procedure ShowListLock(ListMessage : TStringList; Title : string);

implementation

uses data;

{$R *.dfm}

procedure ShowListLock(ListMessage : TStringList; Title : string);
var i : integer;
begin
 if ListMessage.Count > 0 then
  begin
    fmShowListLock:= TfmShowListLock.Create(Application);
    try
      with fmShowListLock do
        begin
          Caption := Title;
          mdListLock.Open;
          for i := 0 to ListMessage.Count-1 do
            begin
              mdListLock.Append;
               mdListLockmdListLockMessage.AsString := copy(ListMessage[i],1, Length(ListMessage[i])-1);
               mdListLockmdListLockLock.AsBoolean := (copy(ListMessage[i],Length(ListMessage[i]),1) = '1');
              mdListLock.Post;
            end;
          ShowModal;
        end;
    finally
      fmShowListLock.mdListLock.Close;
      fmShowListLock.Free;
    end;
  end;  
end;
procedure TfmShowListLock.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmShowListLock.RxDBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
 case DataCol of
   1: if mdListLockmdListLockLock.AsBoolean then
        RxDBGrid1.Canvas.Draw(Rect.Left,Rect.Top,bmLock);
 end;
end;

procedure TfmShowListLock.FormCreate(Sender: TObject);
begin
 bmLock:=TBitmap.Create;
 bmLock.LoadFromResourceName(HInstance,'BM_LOCK');
end;

end.
