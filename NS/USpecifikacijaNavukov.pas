unit USpecifikacijaNavukov;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, StdCtrls, Grids, DBGridEh, Buttons, DBCtrls,
  Mask, DB, DBTables, RxQuery;

type
  TfmSpecifikacijanavukov = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    GroupBox1: TGroupBox;
    BitBtn1: TBitBtn;
    DBGridEh1: TDBGridEh;
    DBeditSpecif: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    Label1: TLabel;
    QSelectDataSpecif: TRxQuery;
    dsSpecifNavukov: TDataSource;
    ToolButton5: TToolButton;
    procedure ToolButton4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSpecifikacijanavukov: TfmSpecifikacijanavukov;

implementation

uses data, UPestanovkaNavukov;

{$R *.dfm}

procedure TfmSpecifikacijanavukov.ToolButton4Click(Sender: TObject);
begin
 fmSpecifikacijanavukov.Close;
end;

procedure TfmSpecifikacijanavukov.FormCreate(Sender: TObject);
begin
 QSelectDataSpecif.Active:=false;
 QSelectDataSpecif.Active:=true;
end;

procedure TfmSpecifikacijanavukov.ToolButton1Click(Sender: TObject);
begin
  DBGridEh1.Enabled:=false;
  QSelectDataSpecif.Append;
  DBCheckBox1.Enabled:=true;
  DBeditSpecif.Enabled:=true;
  BitBtn1.Enabled:=true;
  DBGridEh1.Enabled:=true;

end;

procedure TfmSpecifikacijanavukov.BitBtn1Click(Sender: TObject);
begin
  QSelectDataSpecif.DisableControls;
  QSelectDataSpecif.Post;
  QSelectDataSpecif.Active:=false;
  QSelectDataSpecif.Active:=true;
  DBCheckBox1.Enabled:=false;
  DBeditSpecif.Enabled:=false;
  QSelectDataSpecif.EnableControls;
   BitBtn1.Enabled:=false;
end;

procedure TfmSpecifikacijanavukov.ToolButton2Click(Sender: TObject);
begin
  QSelectDataSpecif.Edit;
  DBCheckBox1.Enabled:=true;
  DBeditSpecif.Enabled:=true;
  BitBtn1.Enabled:=true;
end;

procedure TfmSpecifikacijanavukov.ToolButton5Click(Sender: TObject);
begin
 PerestanovkaNavukov();
end;

end.
