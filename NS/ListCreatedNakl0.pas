unit ListCreatedNakl0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ActnList, ComCtrls, ExtCtrls, ToolWin, Grids, DBGridEh,
  DB;

type
  TfmListCreatedNakl = class(TForm)
    CoolBar1: TCoolBar;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acExit: TAction;
    acSelect: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    DBGridEh1: TDBGridEh;
    dsDolgTaraToMoney: TDataSource;
    procedure acExitExecute(Sender: TObject);
    procedure acSelectExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmListCreatedNakl: TfmListCreatedNakl;

procedure ListCreatedNakl;

implementation

uses data, EditDolgTara0, NaklR0, NaklP0, SelNakl0;

{$R *.dfm}


procedure ListCreatedNakl;
begin
fmListCreatedNakl:= TfmListCreatedNakl.Create(Application);
try
  fmListCreatedNakl.ShowModal;
finally
  fmListCreatedNakl.Free;
end;
end;

procedure TfmListCreatedNakl.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmListCreatedNakl.acSelectExecute(Sender: TObject);
var RetSelNakl : TRetSelNakl;
begin
  with fmEditDolgTara do
  begin
   case spDolgTaraToMoneyTipNo.AsInteger of    //
     1: begin
//     EditNaklPEx(spDolgTaraToMoneyNaklNo.AsInteger);
         RetSelNakl.PostNo := PostNoL;
         RetSelNakl.DateBegin := spDolgTaraToMoneyDateNakl.asDateTime;
         RetSelNakl.DateEnd := spDolgTaraToMoneyDateNakl.AsDateTime;
         RetSelNakl.Tara := True;
         NaklP(RetSelNakl);
        end;
     2: EditNaklREx(spDolgTaraToMoneyNaklNo.AsInteger);
   end;    // case
  end;    // with
end;

end.
