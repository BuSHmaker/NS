unit EditKred;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, DBTables, Grids, ExtCtrls, Buttons;

type
  TfmEditKred = class(TForm)
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    dsDolgi: TDataSource;
    Panel2: TPanel;
    quDolgi: TQuery;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quDolgiPostNo: TSmallintField;
    quDolgiName: TStringField;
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
  fmEditKred: TfmEditKred;
  function EditKreditors(Buh:boolean):integer;

implementation

uses data;

{$R *.DFM}

function EditKreditors(Buh:boolean):integer;
begin
 fmEditKred:=TfmEditKred.Create(Application);
 try
 if Buh then
  begin
   fmEditKred.quDolgi.ParamByName('BuhB').AsInteger:=2;
   fmEditKred.quDolgi.ParamByName('BuhE').AsInteger:=3;
  end
 else
  begin
   fmEditKred.quDolgi.ParamByName('BuhB').AsInteger:=1;
   fmEditKred.quDolgi.ParamByName('BuhE').AsInteger:=1;
  end;
 fmEditKred.quDolgi.Open;
 if fmEditKred.ShowModal=mrOk then
  Result:=fmEditKred.quDolgiPostNo.AsInteger
 else
  Result:=0;
 finally
 fmEditKred.quDolgi.Close;
 fmEditKred.Free;
 end;
end;

procedure TfmEditKred.FormShow(Sender: TObject);
begin
 fmEditKred.ActiveControl:=DBGrid1;
end;

procedure TfmEditKred.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmEditKred.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in ['A'..'Z','a'..'z','à'..'ÿ','À'..'ß','0'..'9'] then
  begin
   SearchString:=SearchString+Key;
   if not quDolgi.Locate('Name',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     SysUtils.Beep;
     SearchString:=Copy(SearchString,1,length(Trim(SearchString))-1);
    end;
   Key:=Chr(0);
  end
 else
  SearchString:='';
end;

end.