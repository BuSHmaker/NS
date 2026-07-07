unit EditLimitDolgTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Mask, DBCtrls, Buttons, Grids, DBGrids, RXDBCtrl,
  RxQuery, ExtCtrls;

type
  TfmEditLimitDolgTara = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    quLimitDolgTara: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    deNamePost: TDBEdit;
    Label1: TLabel;
    dsLimitDolgTara: TDataSource;
    UpdateLimitDolgTara: TUpdateSQL;
    quLimitDolgTaraPostNo: TSmallintField;
    quLimitDolgTaraTaraNo: TSmallintField;
    quLimitDolgTaraKol: TBCDField;
    quLimitDolgTaraNameTara: TStringField;
    deAddress: TDBEdit;
    Label2: TLabel;
    quLimitDolgTaraAddressNo: TSmallintField;
    procedure deNamePostEnter(Sender: TObject);
    procedure RxDBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quLimitDolgTaraNewRecord(DataSet: TDataSet);
    procedure quLimitDolgTaraBeforePost(DataSet: TDataSet);
    procedure quLimitDolgTaraBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditLimitDolgTara: TfmEditLimitDolgTara;
  procedure EditLimitDolgTara;
implementation

uses LimitDolgTara0, post, Tara0, PostForRashod0;

{$R *.DFM}
procedure EditLimitDolgTara;
begin
 fmEditLimitDolgTara:=TfmEditLimitDolgTara.Create(Application);
 try
 with fmEditLimitDolgTara do
  begin
   if fmLimitDolgTara.quLimitDolgTara.State=dsInsert then
    fmEditLimitDolgTara.ActiveControl:=fmEditLimitDolgTara.deNamePost;
   quLimitDolgTara.ParamByName('PostNo').AsInteger:=fmLimitDolgTara.quLimitDolgTaraPostNo.AsInteger;
   quLimitDolgTara.ParamByName('AddressNo').AsInteger:=fmLimitDolgTara.quLimitDolgTaraAddressNo.AsInteger;
   quLimitDolgTara.Open;
   if (fmEditLimitDolgTara.ShowModal=mrOk) and
      (not fmEditLimitDolgTara.quLimitDolgTara.IsEmpty) then
    begin
     if fmEditLimitDolgTara.quLimitDolgTara.State in [dsInsert,dsEdit] then
      fmEditLimitDolgTara.quLimitDolgTara.Post;
     if fmLimitDolgTara.quLimitDolgTara.State in [dsInsert,dsEdit] then
      fmLimitDolgTara.quLimitDolgTara.Post;
    end
   else
    begin
     if fmEditLimitDolgTara.quLimitDolgTara.State in [dsInsert,dsEdit] then
      fmEditLimitDolgTara.quLimitDolgTara.Cancel;
     if fmLimitDolgTara.quLimitDolgTara.State in [dsInsert,dsEdit] then
      fmLimitDolgTara.quLimitDolgTara.Cancel;
    end;
  end;
 finally
 fmEditLimitDolgTara.quLimitDolgTara.Close;
 fmEditLimitDolgTara.Free;
 end;
end;

procedure TfmEditLimitDolgTara.deNamePostEnter(Sender: TObject);
var    RetPostForRashod : TRetPostForRashod;
begin
 if fmLimitDolgTara.quLimitDolgTaraPostNo.AsInteger=0 then
  begin
   RetPostForRashod:=PostForRashod(0);
   if RetPostForRashod.PostNo<>0 then
    begin
     fmLimitDolgTara.quLimitDolgTaraPostNo.AsInteger:=RetPostForRashod.PostNo;
     fmLimitDolgTara.quLimitDolgTaraName.AsString:=RetPostForRashod.NamePost;
     fmLimitDolgTara.quLimitDolgTaraAddress.AsString:=RetPostForRashod.Address;
     fmLimitDolgTara.quLimitDolgTaraAddressNo.AsInteger:=RetPostForRashod.AddressNo;
    end;
  end;
end;

procedure TfmEditLimitDolgTara.RxDBGrid1KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
 RetTara:TRetTara;
begin
 if ((Key=VK_DOWN) and (quLimitDolgTara.State=dsInsert)) or
    (Key=VK_INSERT) then
  begin
   RetTara:=Tara(True);
   if RetTara.TaraNo<>0 then
    begin
     quLimitDolgTara.Append;
     quLimitDolgTaraTaraNo.AsInteger:=RetTara.TaraNo;
     quLimitDolgTaraNameTara.AsString:=RetTara.NameTara;
     quLimitDolgTaraKol.AsCurrency:=0;
     quLimitDolgTara.Post;
     RxDBGrid1.Col:=2;
    end;
  end;
end;

procedure TfmEditLimitDolgTara.quLimitDolgTaraNewRecord(DataSet: TDataSet);
begin
 quLimitDolgTaraPostNo.AsInteger:=fmLimitDolgTara.quLimitDolgTaraPostNo.AsInteger;
 quLimitDolgTaraAddressNo.AsInteger:=fmLimitDolgTara.quLimitDolgTaraAddressNo.AsInteger;
end;

procedure TfmEditLimitDolgTara.quLimitDolgTaraBeforePost(
  DataSet: TDataSet);
begin
 if quLimitDolgTara.State=dsInsert then
  UpdateLimitDolgTara.Apply(ukInsert)
 else
  UpdateLimitDolgTara.Apply(ukModify);
end;

procedure TfmEditLimitDolgTara.quLimitDolgTaraBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateLimitDolgTara.Apply(ukDelete);
end;

procedure TfmEditLimitDolgTara.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             if quLimitDolgTara.State in [dsInsert,dsEdit] then exit;
             Key:=0;
             if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
              quLimitDolgTara.Delete;
            end;
 end;
end;

end.
