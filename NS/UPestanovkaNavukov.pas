unit UPestanovkaNavukov;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, DB, DBTables, RxQuery;

type
  TfmPerestanovkanavukov = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    LBoxNavuki: TListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    QNavuki: TRxQuery;
    QNavukiNavukNo: TAutoIncField;
    QNavukiNameNavuk: TStringField;
    QNavukiIspolzyetsja: TBooleanField;
    QDelNavuki: TRxQuery;
    UpNavuki: TUpdateSQL;
    procedure LBoxNavukiDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure LBoxNavukiDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPerestanovkanavukov: TfmPerestanovkanavukov;
  procedure PerestanovkaNavukov();
implementation

uses data, USpecifikacijaNavukov;

{$R *.dfm}
procedure PerestanovkaNavukov();
 begin
  fmPerestanovkanavukov:=TfmPerestanovkanavukov.Create(Application);
  fmPerestanovkanavukov.UpNavuki.DatabaseName:='Base';
  fmPerestanovkanavukov.QNavuki.Active:=false;
  fmPerestanovkanavukov.QNavuki.Active:=true;
  fmPerestanovkanavukov.LBoxNavuki.Items.Clear;
  While Not fmPerestanovkanavukov.QNavuki.Eof  do
      begin
       fmPerestanovkanavukov.LBoxNavuki.Items.AddObject(fmPerestanovkanavukov.QNavuki.FieldValues['Namenavuk'],TObject(fmPerestanovkanavukov.QNavukiIspolzyetsja.AsBoolean));
       fmPerestanovkanavukov.QNavuki.Next;
      end;

  fmPerestanovkanavukov.ShowModal;
 end;

procedure TfmPerestanovkanavukov.LBoxNavukiDragDrop(Sender,
  Source: TObject; X, Y: Integer);
begin
 with (Sender as TListBox) do
 begin 
  Items.Move(ItemIndex,ItemAtPos(Point(x,y),True)); 
 end;
end;

procedure TfmPerestanovkanavukov.LBoxNavukiDragOver(Sender,
  Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
begin
 Accept := (Sender=Source); 
end;

procedure TfmPerestanovkanavukov.BitBtn2Click(Sender: TObject);
begin
 fmPerestanovkanavukov.Close;
end;

procedure TfmPerestanovkanavukov.BitBtn1Click(Sender: TObject);
var
i: Integer;
s: Integer;
begin
  fmSpecifikacijanavukov.QSelectDataSpecif.First;
  For i:=0 to LBoxNavuki.Count-1 do
    begin
     UpNavuki.SetParams(ukModify);
     s:=LBoxNavuki.Items.IndexOf(LBoxNavuki.Items.Strings[i]);
     UpNavuki.Query[ukModify].ParamByName('OrderNo').AsInteger:=s+1;
     UpNavuki.Query[ukModify].ParamByName('Namenavuk').AsString:=LBoxNavuki.Items.Strings[i];//fmSpecifikacijanavukov.QSelectDataSpecif.FieldValues['NavukNo'];
     UpNavuki.Query[ukModify].ExecSQL;
     fmSpecifikacijanavukov.QSelectDataSpecif.Next;
     end;
     fmSpecifikacijanavukov.QSelectDataSpecif.Active:=false;
     fmSpecifikacijanavukov.QSelectDataSpecif.Active:=true;
 fmPerestanovkanavukov.Close;

end;

end.
