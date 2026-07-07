unit EditDolgPodo;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, DBTables, Grids, ExtCtrls, Buttons;

type
  TfmEditDolgPodo = class(TForm)
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    dsDolgi: TDataSource;
    Panel2: TPanel;
    quDolgi: TQuery;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quDolgiName: TStringField;
    quDolgiPostNo: TSmallintField;
    quDolgiDolg: TBCDField;
    procedure FormShow(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { private declarations }
    SearchString:string;
  public
    { public declarations }
  end;

var
  fmEditDolgPodo: TfmEditDolgPodo;
  function EditDebetPodo:integer;

implementation

uses data;

{$R *.DFM}

function EditDebetPodo:integer;
begin
 fmEditDolgPodo:=TfmEditDolgPodo.Create(Application);
 try
 fmEditDolgPodo.quDolgi.Open;
 if fmEditDolgPodo.ShowModal=mrOk then
  Result:=fmEditDolgPodo.quDolgiPostNo.AsInteger
 else
  Result:=0;
 finally
 fmEditDolgPodo.quDolgi.Close;
 fmEditDolgPodo.Free;
 end;
end;

procedure TfmEditDolgPodo.FormShow(Sender: TObject);
begin
 fmEditDolgPodo.ActiveControl:=DBGrid1;
 fmEditDolgPodo.SearchString:='';
end;

procedure TfmEditDolgPodo.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:fmEditDolgPodo.SearchString:='';
 end;
end;

procedure TfmEditDolgPodo.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in ['A'..'Z','a'..'z','à'..'ÿ','À'..'ß','0'..'9'] then
  begin
   fmEditDolgPodo.SearchString:=SearchString+Key;
   if not quDolgi.Locate('Name',fmEditDolgPodo.SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     SysUtils.Beep;
     fmEditDolgPodo.SearchString:=Copy(fmEditDolgPodo.SearchString,1,length(Trim(fmEditDolgPodo.SearchString))-1);
    end
  end
 else
  fmEditDolgPodo.SearchString:='';
end;

end.