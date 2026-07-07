unit EditPril2NalogNakl0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ActnList, DBTables, DB, RxQuery, Grids, DBGrids,
  RXDBCtrl, StdCtrls, Buttons, Mask, DBCtrls, ExtCtrls, frxClass;

type
  TfmEditPril2NalogNakl = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    deDateReestr: TDBEdit;
    deNalogNakl: TDBEdit;
    deNamePost: TDBEdit;
    deSumma: TDBEdit;
    deSummaNDS: TDBEdit;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    quNalogNaklD: TRxQuery;
    dsNalogNaklD: TDataSource;
    UpdateNalogNaklD: TUpdateSQL;
    ActionList1: TActionList;
    acAddDoc: TAction;
    acDelDoc: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    quWork: TQuery;
    lcTipDoc: TDBLookupComboBox;
    Label6: TLabel;
    quSummaReestr: TQuery;
    bbPrint: TBitBtn;
    frxReport1: TfrxReport;
    quSummaReestrSumma: TBCDField;
    quSummaReestrSummaNDS: TFloatField;
    quNalogNaklDReestrNo: TIntegerField;
    quNalogNaklDDocNo: TIntegerField;
    quNalogNaklDNalogNom: TStringField;
    quNalogNaklDDateReestrNalog: TDateTimeField;
    quNalogNaklDNom: TIntegerField;
    quNalogNaklDDateNakl: TDateTimeField;
    quNalogNaklDRetNom: TStringField;
    quNalogNaklDDateRet: TDateTimeField;
    quNalogNaklDDocNo2: TIntegerField;
    quNalogNaklDSumma: TBCDField;
    procedure Panel1Exit(Sender: TObject);
    procedure ChangePostNew;
    procedure deNamePostEnter(Sender: TObject);
    procedure deNamePostDblClick(Sender: TObject);
    procedure quNalogNaklDBeforePost(DataSet: TDataSet);
    procedure quNalogNaklDBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quNalogNaklDAfterPost(DataSet: TDataSet);
    procedure acAddDocExecute(Sender: TObject);
    procedure SetReadOnly(ReadOnly:boolean);
    procedure acDelDocExecute(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure lcTipDocEnter(Sender: TObject);

  private
    DayClosed : Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditPril2NalogNakl: TfmEditPril2NalogNakl;
  procedure EditPril2NalogNakl;

implementation

uses Pril2NalogNakl0, Data, GlobalNomForDoc0, SelPostForReestr0, SelectItem0,
     NaklNDS2011,SelNaklForReestrPril0;
{$R *.dfm}

procedure EditPril2NalogNakl;
begin
 fmEditPril2NalogNakl:=TfmEditPril2NalogNakl.Create(Application);

 try
 fmEditPril2NalogNakl.DayClosed :=GetInfoDay(fmPril2NalogNakl.quNalogNaklMDateReestr.AsDateTime)<>0;
 fmEditPril2NalogNakl.SetReadOnly(fmEditPril2NalogNakl.DayClosed);

 with fmEditPril2NalogNakl do
  begin

   quNalogNaklD.ParamByName('ReestrNo').AsInteger:=fmPril2NalogNakl.quNalogNaklMReestrNo.AsInteger;
   quNalogNaklD.Open;
   if fmEditPril2NalogNakl.ShowModal=mrOk then
    begin
     if fmPril2NalogNakl.quNalogNaklM.State in [dsInsert,dsEdit] then
      fmPril2NalogNakl.quNalogNaklM.Post;
    end
   else
    begin
     if fmPril2NalogNakl.quNalogNaklM.State in [dsInsert,dsEdit] then
      fmPril2NalogNakl.quNalogNaklM.Cancel;
    end;
  end
 finally
 fmEditPril2NalogNakl.quNalogNaklD.Close;
 fmEditPril2NalogNakl.Free;
 end;
end;


procedure TfmEditPril2NalogNakl.Panel1Exit(Sender: TObject);
var  Year,Month,Day:word;
     Res:integer;
begin
 if fmPril2NalogNakl.quNalogNaklMPostNo.AsInteger=0 then
  begin
   deNamePost.SetFocus;
   exit;
  end;

 if fmPril2NalogNakl.quNalogNaklM.State in [dsInsert] then
  begin
   DecodeDate(fmPril2NalogNakl.quNalogNaklMDateReestr.AsDateTime,Year,Month,Day);
   Res:= GetGlobalNomForDoc(1,Year,Month);
   if (Res = -1) then
    begin
     ShowMessage('Невозможно получить номер накладной');
     fmEditPril2NalogNakl.ActiveControl := fmEditPril2NalogNakl.deDateReestr ;
     exit;
    end
   else
    fmPril2NalogNakl.quNalogNaklMNalogNom.AsInteger := Res;
  end;

 if fmPril2NalogNakl.quNalogNaklM.State in [dsInsert,dsEdit] then
  fmPril2NalogNakl.quNalogNaklM.Post;
end;

procedure TfmEditPril2NalogNakl.ChangePostNew;
var
 RetPostForReestr:TRetPostForReestr;
 DateBegin,DateEnd:TDate;
 Year,Month,Day:word;
begin
 DecodeDate(fmPril2NalogNakl.quNalogNaklMDateReestr.AsDateTime,Year,Month,Day);
 DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  DateEnd:=EncodeDate(Year+1,1,1)-1
 else
  DateEnd:=EncodeDate(Year,Month+1,1)-1;
 RetPostForReestr:=SelPostForReestrPril2(DateBegin,DateEnd,fmPril2NalogNakl.quNalogNaklMTipDocNo.AsInteger);
 if RetPostForReestr.PostNo>0 then
  begin
   if not (fmPril2NalogNakl.quNalogNaklM.State in [dsInsert,dsEdit]) then
    fmPril2NalogNakl.quNalogNaklM.Edit;
   fmPril2NalogNakl.quNalogNaklMPostNo.AsInteger:=RetPostForReestr.PostNo;
   fmPril2NalogNakl.quNalogNaklMName.AsString:=RetPostForReestr.NamePost;
  end;
end;

procedure TfmEditPril2NalogNakl.deNamePostEnter(Sender: TObject);
begin
 if fmPril2NalogNakl.quNalogNaklMPostNo.AsInteger=0 then
  ChangePostNew;
end;

procedure TfmEditPril2NalogNakl.deNamePostDblClick(Sender: TObject);
begin
 if (not DayClosed) then
  begin
   try
   quWork.SQL.Clear;
   quWork.SQL.Add('select * from ReestrNalogNaklD where ReestrNo = :ReestrNo');
   quWork.ParamByName('ReestrNo').AsInteger:=fmPril2NalogNakl.quNalogNaklMReestrNo.AsInteger;
   quWork.Open;
   if (quWork.RecordCount = 0) then
    ChangePostNew;
   finally
   quWork.Close;
   end;
  end;
end;

procedure TfmEditPril2NalogNakl.quNalogNaklDBeforePost(DataSet: TDataSet);
begin
 if quNalogNaklD.State=dsInsert then
  begin
   quNalogNaklDReestrNo.AsInteger:=fmPril2NalogNakl.quNalogNaklMReestrNo.AsInteger;
   UpdateNalogNaklD.Apply(ukInsert);
  end
 else
  UpdateNalogNaklD.Apply(ukModify);
end;

procedure TfmEditPril2NalogNakl.quNalogNaklDBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateNalogNaklD.Apply(ukDelete);
end;

procedure TfmEditPril2NalogNakl.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             Key:=0;
             acDelDoc.Execute;
            end;
  VK_INSERT:begin
             Key:=0;
             acAddDoc.Execute;
            end;
 end;
end;

procedure TfmEditPril2NalogNakl.quNalogNaklDAfterPost(DataSet: TDataSet);
var
 Summa,SummaNDS:double;
begin
 if fmPril2NalogNakl.quNalogNaklMReestrNo.AsInteger=0 then exit;
 quSummaReestr.ParamByName('ReestrNo').AsInteger:=fmPril2NalogNakl.quNalogNaklMReestrNo.AsInteger;
 quSummaReestr.Open;
 Summa:=0; SummaNDS:=0;
 while not quSummaReestr.EOF do
  begin
   Summa:=Summa+quSummaReestrSumma.AsFloat;
   SummaNDS:=SummaNDS+quSummaReestrSummaNDS.AsFloat;
   quSummaReestr.Next;
  end;
 fmPril2NalogNakl.quNalogNaklM.Edit;
 fmPril2NalogNakl.quNalogNaklMSumma.AsFloat:=Summa;
 fmPril2NalogNakl.quNalogNaklMSummaNDS.AsFloat:=SummaNDS;
 fmPril2NalogNakl.quNalogNaklM.Post;
 quSummaReestr.Close;
end;

procedure TfmEditPril2NalogNakl.acAddDocExecute(Sender: TObject);
var
 Year,Month,Day,i:word;
 DateBegin,DateEnd:TDate;
 ListNakl, ListNakl2:TStringList;
begin
// if (DayClosed) then exit;
 DecodeDate(fmPril2NalogNakl.quNalogNaklMDateReestr.AsDateTime,Year,Month,Day);
 DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  DateEnd:=EncodeDate(Year+1,1,1)-1
 else
  DateEnd:=EncodeDate(Year,Month+1,1)-1;
 ListNakl :=TStringList.Create;
 ListNakl2:=TStringList.Create;
 try
 SelNaklForReestrPril(DateBegin,
                  DateEnd,
                  fmPril2NalogNakl.quNalogNaklMPostNo.AsInteger,
                  fmPril2NalogNakl.quNalogNaklMTipDocNo.AsInteger,
                  ListNakl, ListNakl2);
 if ListNakl.Count>0 then
  begin
   for i:=0 to ListNakl.Count-1 do
    begin
     quNalogNaklD.Append;
     quNalogNaklDDocNo.AsString:=ListNakl[i];
     quNalogNaklDDocNo2.AsString:=ListNakl2[i];
     quNalogNaklD.Post;
    end;
   quNalogNaklD.Close;
   quNalogNaklD.ParamByName('ReestrNo').AsInteger:=fmPril2NalogNakl.quNalogNaklMReestrNo.AsInteger;
   quNalogNaklD.Open;
  end
 finally
 ListNakl.Free;
 end;
end;

procedure TfmEditPril2NalogNakl.SetReadOnly(ReadOnly:boolean);
begin
 deDateReestr.ReadOnly := ReadOnly;
 RxDBGrid1.ReadOnly := ReadOnly;
 deNamePost.ReadOnly := ReadOnly;
 acAddDoc.Enabled:= not ReadOnly;
 acDelDoc.Enabled:= not ReadOnly;
 lcTipDoc.ReadOnly:= ReadOnly;
end;

procedure TfmEditPril2NalogNakl.acDelDocExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
  quNalogNaklD.Delete;
end;


procedure TfmEditPril2NalogNakl.bbPrintClick(Sender: TObject);
{var
 i:integer;}
begin
{ i:=SelectItem('Печать',['Налоговая','Приложение']);
 case i of
  0:begin}
     PrintNaklRetNds2011Svod(quNalogNaklDReestrNo.AsInteger);

{    end;
  1:begin
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport1.LoadFromFile(PathFR3+'ReestrNakl0.fr3');
     frxReport1.ShowReport;
    end;
 end;}
end;

procedure TfmEditPril2NalogNakl.lcTipDocEnter(Sender: TObject);
begin
 lcTipDoc.ReadOnly := not quNalogNaklD.IsEmpty;
end;

end.
