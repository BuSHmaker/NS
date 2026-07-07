unit SelectHodka0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, ExtCtrls, Menus, ActnList, StdCtrls, Mask,
  ToolEdit, DB, DBTables, RxQuery, Grids, DBGridEh;

type
  TfmSelectHodka = class(TForm)
    Panel1: TPanel;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    StatusBar1: TStatusBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    deBegin: TDateEdit;
    deEnd: TDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    ActionList1: TActionList;
    acExit: TAction;
    acSelect: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    acRefresh: TAction;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    dsHodka: TDataSource;
    N3: TMenuItem;
    acRefresh1: TMenuItem;
    quHodka: TRxQuery;
    quHodkaHodkaNo: TIntegerField;
    quHodkaNom: TIntegerField;
    quHodkaDateHodka: TDateTimeField;
    quHodkaCarName: TStringField;
    quHodkaExpeditorName: TStringField;
    quHodkaDriverName: TStringField;
    DBGridEh1: TDBGridEh;
    procedure acExitExecute(Sender: TObject);
    procedure acRefreshExecute(Sender: TObject);
    procedure acSelectExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectHodka: TfmSelectHodka;
function SelectHodka: integer;
implementation

uses data;

{$R *.dfm}
function SelectHodka: integer;
begin
 fmSelectHodka:= TfmSelectHodka.Create(Application);
 try
   fmSelectHodka.deBegin.Date := date();
   fmSelectHodka.deEnd.Date := date();
   fmSelectHodka.acRefresh.Execute;
   if fmSelectHodka.ShowModal = mrOK then Result := fmSelectHodka.quHodkaHodkaNo.AsInteger
                                     else Result := -1;
 finally // wrap up
   fmSelectHodka.quHodka.Close;
   fmSelectHodka.Free;
 end;    // try/finally
end;
procedure TfmSelectHodka.acExitExecute(Sender: TObject);
begin
   ModalResult := mrCancel;
end;

procedure TfmSelectHodka.acRefreshExecute(Sender: TObject);
begin
  quHodka.Close;
  quHodka.ParamByName('DateBegin').AsDate := deBegin.Date;
  quHodka.ParamByName('DateEnd').AsDate := deEnd.Date;
  quHodka.Open;
end;

procedure TfmSelectHodka.acSelectExecute(Sender: TObject);
begin
  ModalResult := mrOK;
end;

end.
