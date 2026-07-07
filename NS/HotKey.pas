unit HotKey;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, Menus, IniFiles;

type
  TfmHKey = class(TForm)
    HotKey1: THotKey;
    BitBtn1: TBitBtn;
    ListView1: TListView;
    Label1: TLabel;
    procedure ListView1Click(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
var
 fmHKey:TfmHKey;
 procedure HotKeys(MI:TMenuItem);
 procedure ReadHotKeys(MI:TMenuItem);
implementation

//uses main;

{$R *.DFM}
procedure ReadMenu(MI:TMenuItem);forward;

procedure HotKeys(MI:TMenuItem);
var
 i:integer;
 Ini:TIniFile;
begin
 fmHKey:=TfmHKey.Create(Application);
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 try
 ReadMenu(MI);
 if fmHKey.ShowModal=mrOk then
  begin
   for i:=0 to fmHKey.ListView1.Items.Count-1 do
    begin
     Ini.WriteString('Menu',fmHKey.ListView1.Items[i].SubItems[1],fmHKey.ListView1.Items[i].SubItems[0]);
    end;
  end;
 finally
 Ini.Free;
 fmHKey.Free;
 end;
 ReadHotKeys(MI);
end;

procedure ReadMenu(MI:TMenuItem);
var
 i:integer;
 LI:TListItem;
begin
 for i:=0 to MI.Count-1 do
  begin
   LI:=fmHKey.ListView1.Items.Add;
   LI.Caption:=MI.Items[i].Caption;
   LI.SubItems.Add(ShortCutToText(MI.Items[i].ShortCut));
   LI.SubItems.Add(MI.Items[i].Name);
   ReadMenu(MI[i]);
  end;
end;

procedure ReadHotKeys(MI:TMenuItem);
var
 i:integer;
 Ini:TIniFile;
begin
 for i:=0 to MI.Count-1 do
  begin
   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   MI.Items[i].ShortCut:=TextToShortCut(Ini.ReadString('Menu',MI.Items[i].Name,''));
   Ini.Free;
   ReadHotKeys(MI[i]);
  end;
end;

procedure TfmHKey.ListView1Click(Sender: TObject);
begin
 with ListView1 do
  if (Assigned(Selected) and (Selected.Caption<>'-')) then
   HotKey1.HotKey:=TextToShortCut(ListView1.Selected.SubItems[0]);
 HotKey1.SetFocus;
end;

procedure TfmHKey.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key <> VK_CONTROL then
  begin
   with ListView1 do
    begin
     Selected.SubItems[0]:=ShortCutToText(HotKey1.HotKey);
     UpdateItems(Selected.Index,Selected.Index);
    end;
 end;
end;

end.
