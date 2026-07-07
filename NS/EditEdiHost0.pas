unit EditEdiHost0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Mask, DBCtrls, db, DBTables, Grids,
  DBGridEh, Menus, ActnList;

type
  TfmEditEdiHost = class(TForm)
    Panel2: TPanel;
    bbOk: TBitBtn;
    BitBtn2: TBitBtn;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    deHostNo: TDBEdit;
    deHostName: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    deServer: TDBEdit;
    dePort: TDBEdit;
    deUserName: TDBEdit;
    dePassword: TDBEdit;
    deInputDir: TDBEdit;
    deOutputDir: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    GroupBox3: TGroupBox;
    DBGridEh1: TDBGridEh;
    quEdiHostPost: TQuery;
    quEdiHostPostName: TStringField;
    dsEdiHostPost: TDataSource;
    UpdateHostPost: TUpdateSQL;
    quEdiHostPostHostNo: TSmallintField;
    quEdiHostPostPostNo: TSmallintField;
    ActionList1: TActionList;
    acAddPost: TAction;
    acDelPost: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    deCInputDir: TDBEdit;
    deCOutputDir: TDBEdit;
    procedure acAddPostExecute(Sender: TObject);
    procedure quEdiHostPostBeforePost(DataSet: TDataSet);
    procedure acDelPostExecute(Sender: TObject);
    procedure quEdiHostPostBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditEdiHost: TfmEditEdiHost;
  procedure  EditEdiHost;

implementation
uses EdiHost0, Post;
{$R *.dfm}

procedure  EditEdiHost;
begin
 fmEditEdiHost:=TfmEditEdiHost.Create(Application);
 try
 fmEditEdiHost.quEdiHostPost.Close;
 fmEditEdiHost.quEdiHostPost.ParamByName('HostNo').AsInteger:= fmEdiHost.quEdiHostHostNo.AsInteger;
 fmEditEdiHost.quEdiHostPost.Open;
 if fmEditEdiHost.ShowModal=mrOk then
  begin
   if fmEdiHost.quEdiHost.State in [dsEdit,dsInsert] then
    fmEdiHost.quEdiHost.Post;
  end
 else
  begin
   if fmEdiHost.quEdiHost.State in [dsEdit,dsInsert] then
    fmEdiHost.quEdiHost.Cancel;
  end
 finally
 fmEditEdiHost.quEdiHostPost.Open;
 fmEditEdiHost.Free;
 end;

end;

procedure TfmEditEdiHost.acAddPostExecute(Sender: TObject);
var
 RetPost:TRetPost;
begin
 RetPost:=EditPost(True,True);
 if RetPost.PostNo = 0 then exit;

 if quEdiHostPost.Locate('PostNo',RetPost.PostNo,[]) then
    begin
     ShowMessage('Такой партнер уже есть!');
    end
   else
    begin
     if fmEdiHost.quEdiHost.State=dsInsert then fmEdiHost.quEdiHost.Post;
     quEdiHostPost.Append;
     quEdiHostPostHostNo.AsInteger:= fmEdiHost.quEdiHostHostNo.AsInteger;
     quEdiHostPostPostNo.AsInteger:= RetPost.PostNo;
     quEdiHostPostName.AsString   := RetPost.NamePost;
     quEdiHostPost.Post;
  end;

end;

procedure TfmEditEdiHost.quEdiHostPostBeforePost(DataSet: TDataSet);
begin
 if quEdiHostPost.State=dsInsert then
   UpdateHostPost.Apply(ukInsert)
 else
  UpdateHostPost.Apply(ukModify);
end;

procedure TfmEditEdiHost.acDelPostExecute(Sender: TObject);
begin
  if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
   quEdiHostPost.Delete;
end;

procedure TfmEditEdiHost.quEdiHostPostBeforeDelete(DataSet: TDataSet);
begin
 UpdateHostPost.Apply(ukDelete);
end;

end.
