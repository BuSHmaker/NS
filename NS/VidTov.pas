unit VidTov;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, Grids, ExtCtrls, Buttons,Dialogs,
  RXDBCtrl, DBTables;

type
  TfmVidTov = class(TForm)
    DBGrid1: TRxDBGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbUp: TBitBtn;
    bbDown: TBitBtn;
    spVidTovColnUp: TStoredProc;
    spVidTovColnDown: TStoredProc;
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure bbUpClick(Sender: TObject);
    procedure bbDownClick(Sender: TObject);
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
  fmVidTov: TfmVidTov;
  procedure SelectVidTov;
implementation

uses data, EditVidTov0;

{$R *.DFM}
procedure SelectVidTov;
begin
 fmVidTov:=TfmVidTov.Create(Application);
 try
 dmDataModule.quVidTov.Open;
 fmVidTov.DBGrid1.SelectedIndex:=1;
 if fmVidTov.ShowModal=mrOk then
  begin
   if dmDataModule.quVidTov.State in [dsInsert,dsEdit] then
    dmDataModule.quVidTov.Post;
  end
 else
  begin
   if dmDataModule.quVidTov.State in [dsInsert,dsEdit] then
    dmDataModule.quVidTov.Cancel;
  end;
 finally
 dmDataModule.quVidTov.Close;
 fmVidTov.Free;
 end;
end;

procedure TfmVidTov.DBGrid1DblClick(Sender: TObject);
begin
 EditVidTov;
end;

procedure TfmVidTov.DBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 VidNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 VidNo:=dmDataModule.quVidTovVidNo.AsInteger;
 dmDataModule.quVidTov.Close;
 case ACol of
  0:dmDataModule.quVidTov.MacroByName('_order').AsString:='VidNo';
  1:dmDataModule.quVidTov.MacroByName('_order').AsString:='VidName';
//  2:dmDataModule.quVidTov.MacroByName('_order').AsString:='codeUKT';
  2:dmDataModule.quVidTov.MacroByName('_order').AsString:='PrintToPrice,VidName';
  3:dmDataModule.quVidTov.MacroByName('_order').AsString:='Spirt,VidName';
  4:dmDataModule.quVidTov.MacroByName('_order').AsString:='PrintAkziz,VidName';
  5:dmDataModule.quVidTov.MacroByName('_order').AsString:='IsImport,VidName';
  6:dmDataModule.quVidTov.MacroByName('_order').AsString:='Podval,VidName';
  7:dmDataModule.quVidTov.MacroByName('_order').AsString:='OrderColn,VidName';
 end;
 dmDataModule.quVidTov.Open;
 dmDataModule.quVidTov.Locate('VidNo',VidNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmVidTov.bbUpClick(Sender: TObject);
var
 VidNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 VidNo:=dmDataModule.quVidTovVidNo.AsInteger;
 spVidTovColnUp.ParamByName('@VidNo').AsSmallInt:=dmDataModule.quVidTovVidNo.AsInteger;
 spVidTovColnUp.ExecProc;
 dmDataModule.quVidTov.Close;
 dmDataModule.quVidTov.MacroByName('_order').AsString:='OrderColn,VidName';
 dmDataModule.quVidTov.Open;
 dmDataModule.quVidTov.Locate('VidNo',VidNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmVidTov.bbDownClick(Sender: TObject);
var
 VidNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 VidNo:=dmDataModule.quVidTovVidNo.AsInteger;
 spVidTovColnDown.ParamByName('@VidNo').AsSmallInt:=dmDataModule.quVidTovVidNo.AsInteger;
 spVidTovColnDown.ExecProc;
 dmDataModule.quVidTov.Close;
 dmDataModule.quVidTov.MacroByName('_order').AsString:='OrderColn,VidName';
 dmDataModule.quVidTov.Open;
 dmDataModule.quVidTov.Locate('VidNo',VidNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmVidTov.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_UP,VK_DOWN:SearchString:='';
  VK_INSERT:begin
             Key:=0;
             SearchString:='';
             dmDataModule.quVidTov.Append;
             EditVidTov;
            end;
  VK_RETURN:begin
             SearchString:='';
             Key:=0;
             EditVidTov;
            end;
 end;           
end;

procedure TfmVidTov.DBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if Key in data.SearchSet then
  begin
   Found:=False;
   SearchString:=SearchString+Key;
   try
   Found:=DbGrid1.DataSource.DataSet.Locate(DBGrid1.Columns[DBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   SearchString:='';
   end;
   if DBGrid1.Columns[DBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
   Key:=Chr(0);
  end;

end;

end.
