unit EditDebet;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, DBTables, Grids, ExtCtrls, Buttons,
  RxQuery;

type
  TfmEditDebet = class(TForm)
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    dsDolgi: TDataSource;
    Panel2: TPanel;
    quDolgi: TRxQuery;
    quDolgiPostNo: TSmallintField;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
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
  fmEditDebet: TfmEditDebet;
  function EditDebetors(Buh:SmallInt;ServiceNo:integer):integer;

implementation

uses data;

{$R *.DFM}

function EditDebetors(Buh:SmallInt;ServiceNo:integer):integer;
begin
 fmEditDebet:=TfmEditDebet.Create(Application);
 try
 case Buh of
  1:fmEditDebet.quDolgi.MacroByName('Buh').AsString:='NaklR.Buh=1';
  2:fmEditDebet.quDolgi.MacroByName('Buh').AsString:='NaklR.Buh in (2,4)';
 end;

 //fmEditDebet.quDolgi.ParamByName('Buh').AsInteger:=Buh;
 if ServiceNo>0 then
  begin
   fmEditDebet.quDolgi.MacroByName('_Service').AsString:='(ServiceNo=:ServiceNo)';
   fmEditDebet.quDolgi.Prepare;
   fmEditDebet.quDolgi.ParamByName('ServiceNo').AsInteger:=ServiceNo;
  end;
 fmEditDebet.quDolgi.Open;
 if fmEditDebet.ShowModal=mrOk then
  Result:=fmEditDebet.quDolgiPostNo.AsInteger
 else
  Result:=0;
 finally
 fmEditDebet.quDolgi.Close;
 fmEditDebet.Free;
 end;
end;

procedure TfmEditDebet.FormShow(Sender: TObject);
begin
 fmEditDebet.ActiveControl:=DBGrid1;
 fmEditDebet.SearchString:='';
end;

procedure TfmEditDebet.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:fmEditDebet.SearchString:='';
 end;
end;

procedure TfmEditDebet.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in ['A'..'Z','a'..'z','à'..'ÿ','À'..'ß','0'..'9'] then
  begin
   fmEditDebet.SearchString:=SearchString+Key;
   if not quDolgi.Locate('Name',fmEditDebet.SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     SysUtils.Beep;
     fmEditDebet.SearchString:=Copy(fmEditDebet.SearchString,1,length(Trim(fmEditDebet.SearchString))-1);
    end
  end
 else
  fmEditDebet.SearchString:='';
end;

end.