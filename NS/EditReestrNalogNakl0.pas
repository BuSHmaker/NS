unit EditReestrNalogNakl0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, Db, DBTables,
  RxQuery, Mask, DBCtrls, frxClass, frxDBSet, IniFiles, RxDBComb,
  ActnList, Menus;

type
  TfmEditReestrNalogNakl = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    deDateReestr: TDBEdit;
    deNalogNakl: TDBEdit;
    deNamePost: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    quReestrNalogNaklD: TRxQuery;
    dsReestrNalogNaklD: TDataSource;
    UpdateReestrNalogNaklD: TUpdateSQL;
    quReestrNalogNaklDReestrNo: TIntegerField;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    lcTipDoc: TDBLookupComboBox;
    Label4: TLabel;
    bbPrint: TBitBtn;
    frxDBReestrNalogNaklD: TfrxDBDataset;
    quReestrNalogNaklDNom: TStringField;
    quWork: TQuery;
    quSummaReestr: TQuery;
    deSumma: TDBEdit;
    deSummaNDS: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    quReestrNalogNaklDDocNo: TIntegerField;
    quReestrNalogNaklDDateNakl: TDateTimeField;
    quSummaReestrSumma: TBCDField;
    quSummaReestrSummaNDS: TBCDField;
    quReestrNalogNaklDSumma: TBCDField;
    quReestrNalogNaklDSummaNDS: TBCDField;
    cbTipReestr: TRxDBComboBox;
    Label7: TLabel;
    ActionList1: TActionList;
    acAddDoc: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acDelDoc: TAction;
    N2: TMenuItem;
    frxDBReestrNaklM: TfrxDBDataset;
    frxReport1: TfrxReport;
    procedure Panel1Exit(Sender: TObject);
    procedure ChangePost;
    procedure deNamePostEnter(Sender: TObject);
    procedure deNamePostDblClick(Sender: TObject);
    procedure quReestrNalogNaklDBeforePost(DataSet: TDataSet);
    procedure quReestrNalogNaklDBeforeDelete(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Panel1Enter(Sender: TObject);
    procedure bbPrintClick(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quReestrNalogNaklDAfterPost(DataSet: TDataSet);
    procedure deDateReestrExit(Sender: TObject);
    procedure acAddDocExecute(Sender: TObject);
    procedure acDelDocExecute(Sender: TObject);
    procedure lcTipDocExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditReestrNalogNakl: TfmEditReestrNalogNakl;
  procedure EditReestrNalogNakl;
implementation

uses ReestrNalogNakl0, post, SelNaklForReestr0, qrNaklNdsSv0, SelectItem0,
  Data, SelPostForReestr0, qrRetNaklNds_Svod0, NaklNDS2011;

{$R *.DFM}

procedure EditReestrNalogNakl;
begin
 fmEditReestrNalogNakl:=TfmEditReestrNalogNakl.Create(Application);
 try
 with fmEditReestrNalogNakl do
  begin

   quReestrNalogNaklD.ParamByName('ReestrNo').AsInteger:=fmReestrNalogNakl.quReestrNaklMReestrNo.AsInteger;
   quReestrNalogNaklD.Open;
   if fmEditReestrNalogNakl.ShowModal=mrOk then
    begin
     if fmReestrNalogNakl.quReestrNaklM.State in [dsInsert,dsEdit] then
      fmReestrNalogNakl.quReestrNaklM.Post;
    end
   else
    begin
     if fmReestrNalogNakl.quReestrNaklM.State in [dsInsert,dsEdit] then
      fmReestrNalogNakl.quReestrNaklM.Cancel;
    end;
  end
 finally
 fmEditReestrNalogNakl.quReestrNalogNaklD.Close;
 fmEditReestrNalogNakl.Free;
 end;
end;

procedure TfmEditReestrNalogNakl.Panel1Exit(Sender: TObject);
begin
 if fmReestrNalogNakl.quReestrNaklMPostNo.AsInteger=0 then
  begin
   deNamePost.SetFocus;
   exit;
  end;
 if fmReestrNalogNakl.quReestrNaklM.State in [dsInsert,dsEdit] then
  fmReestrNalogNakl.quReestrNaklM.Post;
end;

procedure TfmEditReestrNalogNakl.ChangePost;
var
 RetPostForReestr:TRetPostForReestr;
 DateBegin,DateEnd:TDate;
 Year,Month,Day:word;
begin
 DecodeDate(fmReestrNalogNakl.quReestrNaklMDateReestr.AsDateTime,Year,Month,Day);
 DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  DateEnd:=EncodeDate(Year+1,1,1)-1
 else
  DateEnd:=EncodeDate(Year,Month+1,1)-1;
 RetPostForReestr:=SelPostForReestr(DateBegin,DateEnd,fmReestrNalogNakl.quReestrNaklMTipDocNo.AsInteger);
 if RetPostForReestr.PostNo>0 then
  begin
   if not (fmReestrNalogNakl.quReestrNaklM.State in [dsInsert,dsEdit]) then
    fmReestrNalogNakl.quReestrNaklM.Edit;
   fmReestrNalogNakl.quReestrNaklMPostNo.AsInteger:=RetPostForReestr.PostNo;
   fmReestrNalogNakl.quReestrNaklMName.AsString:=RetPostForReestr.NamePost;
  end;
end;


procedure TfmEditReestrNalogNakl.deNamePostEnter(Sender: TObject);
begin
 if fmReestrNalogNakl.quReestrNaklMPostNo.AsInteger=0 then
  ChangePost;
end;

procedure TfmEditReestrNalogNakl.deNamePostDblClick(Sender: TObject);
begin
 ChangePost;
end;

procedure TfmEditReestrNalogNakl.quReestrNalogNaklDBeforePost(
  DataSet: TDataSet);
begin
 if quReestrNalogNaklD.State=dsInsert then
  begin
   quReestrNalogNaklDReestrNo.AsInteger:=fmReestrNalogNakl.quReestrNaklMReestrNo.AsInteger;
   UpdateReestrNalogNaklD.Apply(ukInsert);
  end
 else
  UpdateReestrNalogNaklD.Apply(ukModify);
end;

procedure TfmEditReestrNalogNakl.quReestrNalogNaklDBeforeDelete(
  DataSet: TDataSet);
begin
 UpdateReestrNalogNaklD.Apply(ukDelete);
end;

procedure TfmEditReestrNalogNakl.RxDBGrid1KeyDown(Sender: TObject;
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

procedure TfmEditReestrNalogNakl.Panel1Enter(Sender: TObject);
begin
 lcTipDoc.ReadOnly:=not quReestrNalogNaklD.IsEmpty;
end;


procedure TfmEditReestrNalogNakl.bbPrintClick(Sender: TObject);
var
 i:integer;
begin
 i:=SelectItem('Печать',['Налоговая','Приложение']);
 case i of
  0:begin
     if fmReestrNalogNakl.quReestrNaklMTipReestr.AsInteger=1 then
//      PrintNaklNdsSvod(quReestrNalogNaklDReestrNo.AsInteger);
      PrintNaklNds2011Svod(quReestrNalogNaklDReestrNo.AsInteger);
     if fmReestrNalogNakl.quReestrNaklMTipReestr.AsInteger=2 then
      PrintNaklRetNds2011Svod(quReestrNalogNaklDReestrNo.AsInteger);
//       PrintRetNaklNDSSvod(quReestrNalogNaklDReestrNo.AsInteger);
    end;
  1:begin
     ChDir(ExtractFilePath(ParamStr(0)));
     frxReport1.LoadFromFile(PathFR3+'ReestrNakl0.fr3');
     frxReport1.ShowReport;
    end;
 end;
end;

procedure TfmEditReestrNalogNakl.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='FirmName' then
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=dmDataModule.FirmNo;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='NamePost' then
  begin
   dmDataModule.quGetPost.Close;
   dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=fmReestrNalogNakl.quReestrNaklMPostNo.AsInteger;
   dmDataModule.quGetPost.Open;
   ParValue:=dmDataModule.quGetPost.FieldByName('NameLong').AsString;
   dmDataModule.quGetPost.Close;
  end;

 if ParName='SotrudName' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select FIO from Users where UserNo=:UserNo');
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.Open;
   ParValue:=quWork.FieldByName('FIO').AsString;
   quWork.Close;
  end;
 if ParName='SUMMA' then
   ParValue:= fmReestrNalogNakl.quReestrNaklMSumma.AsFloat;
 if ParName='SUMMANDS' then
   ParValue:= fmReestrNalogNakl.quReestrNaklMSummaNDS.AsFloat;

end;

procedure TfmEditReestrNalogNakl.quReestrNalogNaklDAfterPost(
  DataSet: TDataSet);
var
 Summa,SummaNDS:double;
begin
 if fmReestrNalogNakl.quReestrNaklMReestrNo.AsInteger=0 then exit;
 quSummaReestr.ParamByName('ReestrNo').AsInteger:=fmReestrNalogNakl.quReestrNaklMReestrNo.AsInteger;
 quSummaReestr.Open;
 Summa:=0; SummaNDS:=0;
 while not quSummaReestr.EOF do
  begin
   Summa:=Summa+quSummaReestrSumma.AsFloat;
   SummaNDS:=SummaNDS+quSummaReestrSummaNDS.AsFloat;
   quSummaReestr.Next;
  end;
 fmReestrNalogNakl.quReestrNaklM.Edit;
 fmReestrNalogNakl.quReestrNaklMSumma.AsFloat:=Summa;
 fmReestrNalogNakl.quReestrNaklMSummaNDS.AsFloat:=SummaNDS;
 fmReestrNalogNakl.quReestrNaklM.Post;
 quSummaReestr.Close;
end;

procedure TfmEditReestrNalogNakl.deDateReestrExit(Sender: TObject);
var
 Year,Month,Day:word;
begin
 if (fmReestrNalogNakl.quReestrNaklMNalogNom.AsString='') and
    (fmReestrNalogNakl.quReestrNaklM.State=dsInsert) then
  begin
   DecodeDate(fmReestrNalogNakl.quReestrNaklMDateReestr.AsDateTime,Year,Month,Day);
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(cast(NalogNom as integer)) Nom '+
                  'from ReestrNalogNaklM '+
                  'where Year(DateReestr)=:CurYear and '+
                  '      Month(DateReestr)=:CurMonth and '+
                  '      NalogNom not like ''%[^0-9]%'' ');
   quWork.ParamByName('CurYear').AsInteger:=Year;
   quWork.ParamByName('CurMonth').AsInteger:=Month;
   try
   quWork.Open;
   fmReestrNalogNakl.quReestrNaklMNalogNom.AsInteger:=quWork.FieldByName('Nom').AsInteger+1;
   except
   end;
   quWork.Close;

  end;
end;

procedure TfmEditReestrNalogNakl.acAddDocExecute(Sender: TObject);
var
 Year,Month,Day,i:word;
 DateBegin,DateEnd:TDate;
 ListNakl:TStringList;
begin
 case fmReestrNalogNakl.quReestrNaklMTipDocNo.AsInteger of
  1,2,3,5,11:begin //расх накл,Прих орд, банк,Возвраты от покупателей
     DecodeDate(fmReestrNalogNakl.quReestrNaklMDateReestr.AsDateTime,Year,Month,Day);
     DateBegin:=EncodeDate(Year,Month,1);
     if Month=12 then
      DateEnd:=EncodeDate(Year+1,1,1)-1
     else
      DateEnd:=EncodeDate(Year,Month+1,1)-1;
     ListNakl:=TStringList.Create;
     try
     SelNaklForReestr(DateBegin,
                      DateEnd,
                      fmReestrNalogNakl.quReestrNaklMPostNo.AsInteger,
                      fmReestrNalogNakl.quReestrNaklMTipDocNo.AsInteger,
                      fmReestrNalogNakl.quReestrNaklMTipReestr.AsInteger,
                      ListNakl);
     if ListNakl.Count>0 then
      begin
       for i:=0 to ListNakl.Count-1 do
        begin
         quReestrNalogNaklD.Append;
         quReestrNalogNaklDDocNo.AsString:=ListNakl[i];
         quReestrNalogNaklD.Post;
        end;
       quReestrNalogNaklD.Close;
       quReestrNalogNaklD.ParamByName('ReestrNo').AsInteger:=fmReestrNalogNakl.quReestrNaklMReestrNo.AsInteger;
       quReestrNalogNaklD.Open;
      end
     finally
     ListNakl.Free;
     end;
    end;
 end;
end;

procedure TfmEditReestrNalogNakl.acDelDocExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
  quReestrNalogNaklD.Delete;
end;

procedure TfmEditReestrNalogNakl.lcTipDocExit(Sender: TObject);
begin
 deSumma.ReadOnly:=fmReestrNalogNakl.quReestrNaklMTipDocNo.AsInteger<>-1;
 deSummaNDS.ReadOnly:=fmReestrNalogNakl.quReestrNaklMTipDocNo.AsInteger<>-1;
 deSumma.TabStop:=fmReestrNalogNakl.quReestrNaklMTipDocNo.AsInteger=-1;
 deSummaNDS.TabStop:=fmReestrNalogNakl.quReestrNaklMTipDocNo.AsInteger=-1;
end;

end.
