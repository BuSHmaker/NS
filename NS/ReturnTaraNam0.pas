unit ReturnTaraNam0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Mask, DBCtrls,
  Buttons, RxDBComb, ComCtrls, ToolEdit, ActnList, Menus, IniFiles;

type
  TfmReturnTaraNam = class(TForm)
    Panel2: TPanel;
    quNaklP: TQuery;
    quNaklPNaklNo: TIntegerField;
    quNaklPNom: TIntegerField;
    quNaklPDateNakl: TDateTimeField;
    quNaklPBuh: TSmallintField;
    quNaklPVidNaklNo: TSmallintField;
    quNaklPSumma: TBCDField;
    quNaklPSummaTara: TBCDField;
    quNaklPSummaDolg: TBCDField;
    quNaklPName: TStringField;
    quNaklPVidNaklName: TStringField;
    quNaklPBuhName: TStringField;
    quNaklPSummaAll: TBCDField;
    quNaklPServiceNo: TSmallintField;
    quNaklPPostNo: TSmallintField;
    quNaklPTipTara: TSmallintField;
    quNaklPSummaDolgTara: TBCDField;
    quNaklPUserNo: TSmallintField;
    dsNaklP: TDataSource;
    UpdateNaklP: TUpdateSQL;
    quPrihodTara: TQuery;
    quPrihodTaraNaklNo: TIntegerField;
    quPrihodTaraPrihNo: TSmallintField;
    quPrihodTaraTaraNo: TSmallintField;
    quPrihodTaraKol: TBCDField;
    quPrihodTaraPrice: TBCDField;
    quPrihodTaraNameTara: TStringField;
    dsPrihodTara: TDataSource;
    UpdatePrihodTara: TUpdateSQL;
    PageControl1: TPageControl;
    tsNakl: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    deName: TDBEdit;
    deDate: TDBEdit;
    lcBuh: TDBLookupComboBox;
    deNom: TDBEdit;
    tsSelectPost: TTabSheet;
    tsNaklPToNaklR: TTabSheet;
    cbNamePost: TComboEdit;
    Label4: TLabel;
    bbPrev: TButton;
    bbNext: TButton;
    RxDBGrid2: TRxDBGrid;
    Label5: TLabel;
    lcBuhName: TDBLookupComboBox;
    lcVidNaklName: TDBLookupComboBox;
    lcNameSkladTara: TDBLookupComboBox;
    quNaklPOtdelNoTara: TSmallintField;
    quNaklPNameSkladTara: TStringField;
    lcTipTara: TRxDBComboBox;
    Label6: TLabel;
    ActionList1: TActionList;
    acAddTara: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    quWork: TQuery;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    bbCancel: TButton;
    quNaklR: TQuery;
    quNaklRNaklNo: TIntegerField;
    quNaklRNom: TIntegerField;
    quNaklRDateNakl: TDateTimeField;
    quNaklRNameBuh: TStringField;
    quNaklRSumma: TBCDField;
    quNaklRSummaDolg: TBCDField;
    quNaklRSotrudName: TStringField;
    quNaklRAddress: TStringField;
    quNaklRBuh: TSmallintField;
    dsNaklR: TDataSource;
    bbOk: TButton;
    deSummaAll: TDBEdit;
    Label10: TLabel;
    acDelTara: TAction;
    Panel3: TPanel;
    Label11: TLabel;
    deSummaDolg: TDBEdit;
    Label12: TLabel;
    quNaklRSummaClose: TBCDField;
    UpdateSQL1: TUpdateSQL;
    N2: TMenuItem;
    quNaklPToNaklR: TQuery;
    quNaklPToNaklRNaklP_NaklNo: TIntegerField;
    quNaklPToNaklRNaklR_NaklNo: TIntegerField;
    quNaklPToNaklRDateClose: TDateTimeField;
    quNaklPToNaklRSumma: TBCDField;
    quNaklPToNaklRUserNo: TSmallintField;
    UpdateNaklPToNaklR: TUpdateSQL;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    lcAddress: TDBLookupComboBox;
    Label13: TLabel;
    quNaklPAddressNo: TSmallintField;
    quAddressPost: TQuery;
    quAddressPostAddressNo: TSmallintField;
    quAddressPostAddress: TStringField;
    quNaklPAddress: TStringField;
    deAddress: TDBEdit;
    Label14: TLabel;
    quPrihodTaraTipNDS: TSmallintField;
    quDeleteDocToDoc: TQuery;
    quInsertDocToDoc: TQuery;
    procedure Panel1Exit(Sender: TObject);
    procedure quNaklPNewRecord(DataSet: TDataSet);
    procedure bbNextClick(Sender: TObject);
    procedure cbNamePostButtonClick(Sender: TObject);
    procedure cbNamePostEnter(Sender: TObject);
    procedure acAddTaraExecute(Sender: TObject);
    procedure quPrihodTaraNewRecord(DataSet: TDataSet);
    procedure quNaklPBeforePost(DataSet: TDataSet);
    procedure quNaklPBeforeDelete(DataSet: TDataSet);
    procedure quPrihodTaraBeforePost(DataSet: TDataSet);
    procedure quPrihodTaraBeforeDelete(DataSet: TDataSet);
    procedure bbPrevClick(Sender: TObject);
    procedure bbCancelClick(Sender: TObject);
    procedure quPrihodTaraAfterPost(DataSet: TDataSet);
    procedure quNaklPCalcFields(DataSet: TDataSet);
    procedure acDelTaraExecute(Sender: TObject);
    procedure deSummaDolgMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure RxDBGrid2DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure RxDBGrid2DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure tsNaklPToNaklRShow(Sender: TObject);
    procedure bbOkClick(Sender: TObject);
    procedure tsSelectPostShow(Sender: TObject);
    procedure tsNaklShow(Sender: TObject);
    procedure lcTipTaraExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
    Flag: boolean;
    procedure SetPostNo(PostNo:integer);
  public
    { Public declarations }
  end;

var
  fmReturnTaraNam: TfmReturnTaraNam;
  procedure ReturnTaraNam;
  procedure ReturnTaraNamFromNaklR;

implementation

uses post, data, TaraForRetTara0,NaklR0,NaklP0;

{$R *.DFM}
procedure ReturnTaraNam;
begin
 fmReturnTaraNam:=TfmReturnTaraNam.Create(Application);
 try
 with fmReturnTaraNam do
  begin
   tsSelectPost.TabVisible:=False;
   tsNakl.TabVisible:=False;
   tsNaklPToNaklR.TabVisible:=False;
   PageControl1.ActivePage:=tsSelectPost;
   bbPrev.Enabled:=False;
   bbOk.Enabled:=False;
   Flag:=True;
   quNaklP.Open;
   quNaklP.Append;
   quNaklPToNaklR.Open;
  end;
 fmReturnTaraNam.ShowModal;
 finally
 fmReturnTaraNam.quNaklP.Close;
 fmReturnTaraNam.quNaklR.Close;
 fmReturnTaraNam.quNaklPToNaklR.Open;
 fmReturnTaraNam.Free;
 end;
end;

procedure TfmReturnTaraNam.SetPostNo(PostNo:integer);
var
 RetPost:TRetPost;
begin
 if PostNo=0 then
  begin
   RetPost:=EditPost(True,True);
   if RetPost.PostNo>0 then
    begin
     PostNo:=RetPost.PostNo;
    end;
  end;
 quNaklP.Edit;
 quNaklPPostNo.AsInteger:=PostNo;
 dmDataModule.quGetPost.Close;
 dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:=PostNo;
 dmDataModule.quGetPost.Open;
 cbNamePost.Text:=dmDataModule.quGetPost.FieldByName('Name').AsString;
 quNaklPName.AsString:=dmDataModule.quGetPost.FieldByName('Name').AsString;
 quNaklPTipTara.AsInteger:=dmDataModule.quGetPost.FieldByName('DefaultTipTaraNo').AsInteger;
 case quNaklPTipTara.AsInteger of
  3:quNaklPBuh.AsInteger:=3;
  1:quNaklPBuh.AsInteger:=2;
 end;
 dmDataModule.quGetPost.Close;
 quAddressPost.Close;
 quAddressPost.ParamByName('PostNo').AsInteger:=PostNo;
 quAddressPost.Open;
 quNaklPAddressNo.AsInteger:=quAddressPostAddressNo.AsInteger;

 quNaklR.Close;
 quNaklR.ParamByName('PostNo').AsInteger:=PostNo;
 bbNext.Enabled:=quNaklPPostNo.AsInteger<>0;
end;

procedure TfmReturnTaraNam.Panel1Exit(Sender: TObject);
var
 i:integer;
begin
 if (quNaklPNom.AsInteger=0)   then
  begin
   dmDataModule.spGetNomNaklP.Close;
   dmDataModule.spGetNomNaklP.Open;
   if not (quNaklP.State in [dsEdit,dsInsert]) then
    quNaklP.Edit;
   quNaklPNom.AsInteger:=dmDataModule.spGetNomNaklPNom.AsInteger+1;
   dmDataModule.spGetNomNaklP.Close;
  end;

 i:=GetInfoDay(quNaklPDateNakl.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
    fmReturnTaraNam.ActiveControl:=deDate;
   exit;
  end;

end;

procedure TfmReturnTaraNam.quNaklPNewRecord(DataSet: TDataSet);
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 quNaklPDateNakl.AsDateTime:=Date();
 quNaklPVidNaklNo.AsInteger:=2;
 quNaklPOtdelNoTara.AsInteger:=Ini.ReadInteger('Options', 'DefaultSkladTara', 2);
 quNaklPBuh.AsInteger:=3;
 quNaklPUserNo.AsInteger:=data.UserNo;
 Ini.Free;
end;

procedure TfmReturnTaraNam.bbPrevClick(Sender: TObject);
begin
 if PageControl1.ActivePage=tsNakl then
  PageControl1.ActivePage:=tsSelectPost
 else
  if PageControl1.ActivePage=tsNaklPToNaklR then
   PageControl1.ActivePage:=tsNakl;

 if PageControl1.ActivePage=tsSelectPost then
  bbPrev.Enabled:=False
 else
  bbPrev.Enabled:=True;
end;

procedure TfmReturnTaraNam.bbNextClick(Sender: TObject);
begin
 if PageControl1.ActivePage=tsSelectPost then
  PageControl1.ActivePage:=tsNakl
 else
  if PageControl1.ActivePage=tsNakl then
   PageControl1.ActivePage:=tsNaklPToNaklR;

 if PageControl1.ActivePage=tsSelectPost then
  bbPrev.Enabled:=False
 else
  bbPrev.Enabled:=True;

end;

procedure TfmReturnTaraNam.cbNamePostButtonClick(Sender: TObject);
begin
 SetPostNo(0);
end;

procedure TfmReturnTaraNam.cbNamePostEnter(Sender: TObject);
begin
 if Flag=True then
  SetPostNo(quNaklPPostNo.AsInteger);
end;

procedure TfmReturnTaraNam.acAddTaraExecute(Sender: TObject);
var
 ListTara:TList;
 i:integer;
begin
 if quNaklP.State in [dsInsert,dsEdit] then
  quNaklP.Post;

 if not quPrihodTara.Active then
  quPrihodTara.Open;

 ListTara:=TList.Create;
 try
 TaraForRetTara(quNaklPPostNo.AsInteger,quNaklPBuh.AsInteger,Flag,ListTara);
 for i:=0 to ListTara.Count-1 do
  begin
   quPrihodTara.Append;
   quPrihodTaraTaraNo.AsInteger:=TReturnTara(ListTara.Items[i]).TaraNo;
   quPrihodTaraTipNDS.AsInteger:=TReturnTara(ListTara.Items[i]).TipNDS;
   quPrihodTaraKol.AsCurrency:=TReturnTara(ListTara.Items[i]).Kol;
   quPrihodTaraNameTara.AsString:=TReturnTara(ListTara.Items[i]).NameTara;
   quPrihodTaraPrice.AsCurrency:=TReturnTara(ListTara.Items[i]).Price;
   quPrihodTara.Post;
  end;
 finally
 for i:=0 to ListTara.Count-1 do
  begin
   if Assigned(ListTara.Items[i]) then
    TReturnTara(ListTara.Items[i]).Free;
  end;
 ListTara.Free;
 end;
end;

procedure TfmReturnTaraNam.quPrihodTaraNewRecord(DataSet: TDataSet);
begin
 quPrihodTaraNaklNo.AsInteger:=quNaklPNaklNo.AsInteger;

end;

procedure TfmReturnTaraNam.quNaklPBeforePost(DataSet: TDataSet);
begin
 if quNaklP.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select MAX(NaklNo) NaklNo from NaklP');
   quWork.Open;
   quNaklPNaklNo.AsInteger:=quWork.FieldByName('NaklNo').AsInteger+1;
   quWork.Close;
   UpdateNaklP.Apply(ukInsert);
  end
 else
  UpdateNaklP.Apply(ukModify);
end;

procedure TfmReturnTaraNam.quNaklPBeforeDelete(DataSet: TDataSet);
begin
 UpdateNaklP.Apply(ukDelete);
end;

procedure TfmReturnTaraNam.quPrihodTaraBeforePost(DataSet: TDataSet);
begin
 if quPrihodTara.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PrihNo) PrihNo from PrihodTara where NaklNo=:NaklNo');
   quWork.ParamByName('NaklNo').AsInteger:=quNaklPNaklNo.AsInteger;
   quWork.Open;
   quPrihodTaraPrihNo.AsInteger:=quWork.FieldByName('PrihNo').AsInteger+1;
   quWork.Close;
   UpdatePrihodTara.Apply(ukInsert);
  end
 else
  UpdatePrihodTara.Apply(ukModify);
end;

procedure TfmReturnTaraNam.quPrihodTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdatePrihodTara.Apply(ukDelete);
end;


procedure TfmReturnTaraNam.bbCancelClick(Sender: TObject);
begin
 if (quPrihodTara.Active) then
  begin
   if quPrihodTara.State=dsInsert then
    quPrihodTara.Cancel;
   quPrihodTara.First;
   while not quPrihodTara.Eof do
    begin
      quPrihodTara.Delete;
    end;
   if quNaklP.State=dsInsert then
    quNaklP.Cancel;
   if not quNaklP.IsEmpty then
    quNaklP.Delete;
  end;
end;

procedure TfmReturnTaraNam.quPrihodTaraAfterPost(DataSet: TDataSet);
begin
 dmDataModule.spGetSummaNaklP.ParamByName('@NaklNo').AsInteger:=quNaklPNaklNo.AsInteger;
 dmDataModule.spGetSummaNaklP.Open;
 quNaklP.Edit;
 quNaklPSummaTara.AsFloat:=dmDataModule.spGetSummaNaklPSummaTara.AsCurrency;
 quNaklPSummaDolgTara.AsFloat:=dmDataModule.spGetSummaNaklPSummaDolgTara.AsCurrency;
 quNaklPSummaDolg.AsFloat:=dmDataModule.spGetSummaNaklPSummaDolg.AsCurrency;
 quNaklP.Post;
 dmDataModule.spGetSummaNaklP.Close;
end;

procedure TfmReturnTaraNam.quNaklPCalcFields(DataSet: TDataSet);
begin
 quNaklPSummaAll.AsFloat:=quNaklPSumma.AsFloat+quNaklPSummaTara.AsFloat;
end;

procedure TfmReturnTaraNam.acDelTaraExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=ID_YES then
  quPrihodTara.Delete;
end;

procedure TfmReturnTaraNam.deSummaDolgMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 if ssLeft in Shift then
  deSummaDolg.BeginDrag(False);
end;

procedure TfmReturnTaraNam.RxDBGrid2DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
 ACol,ARow:integer; 
begin
 if Source=deSummaDolg then
  begin
   Accept:=True;
   RxDBGrid2.SetFocus;
   RxDBGrid2.MouseToCell(X,Y,ACol,ARow);
   if (ACol>0) and (ACol<=RxDBGrid2.Columns.Count) then
    RxDBGrid2.Col:=ACol;
   //Label11.Caption:=format('ARow=%d  RxDBGrid2.Row=%d ARow-RxDBGrid2.Row=%d',[ARow,RxDBGrid2.Row,ARow-RxDBGrid2.Row]);
   if (ARow>=0) and
      ((ARow-RxDBGrid2.Row)<>0) then
    begin
     RxDBGrid2.DataSource.DataSet.MoveBy(ARow-RxDBGrid2.Row);
    end;
  end
 else
  Accept:=False;
end;

procedure TfmReturnTaraNam.RxDBGrid2DragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin
 quNaklP.Edit;
 quNaklR.Edit;

 if quNaklPSummaDolg.AsCurrency>=quNaklRSummaDolg.AsCurrency then
  begin
   quNaklPToNaklR.Append;
   quNaklPToNaklRDateClose.AsDateTime:=Date();
   quNaklPToNaklRNaklP_NaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
   quNaklPToNaklRNaklR_NaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quNaklPToNaklRUserNo.AsInteger := data.UserNo;
   quNaklPToNaklRSumma.AsCurrency:=quNaklRSummaDolg.AsCurrency;
   quNaklRSummaClose.AsCurrency:=quNaklRSummaDolg.AsCurrency;
   quNaklPSummaDolg.AsCurrency:=quNaklPSummaDolg.AsCurrency-quNaklRSummaDolg.AsCurrency;
   quNaklRSummaDolg.AsCurrency:=0;
   if quNaklPToNaklRSumma.AsCurrency>0 then
    quNaklPToNaklR.Post
   else
    quNaklPToNaklR.Cancel;
  end
 else
  begin
   quNaklPToNaklR.Append;
   quNaklPToNaklRDateClose.AsDateTime:=Date();
   quNaklPToNaklRNaklP_NaklNo.AsInteger:=quNaklPNaklNo.AsInteger;
   quNaklPToNaklRNaklR_NaklNo.AsInteger:=quNaklRNaklNo.AsInteger;
   quNaklPToNaklRSumma.AsCurrency:=quNaklPSummaDolg.AsCurrency;
   quNaklPToNaklRUserNo.AsInteger := data.UserNo;
   quNaklRSummaClose.AsCurrency:=quNaklPSummaDolg.AsCurrency;
   quNaklRSummaDolg.AsCurrency:=quNaklRSummaDolg.AsCurrency-quNaklPSummaDolg.AsCurrency;
   quNaklPSummaDolg.AsCurrency:=0;
   if quNaklPToNaklRSumma.AsCurrency>0 then
    quNaklPToNaklR.Post
   else
    quNaklPToNaklR.Cancel;
  end;
 quNaklR.Post;
 quNaklP.Post;
end;

procedure TfmReturnTaraNam.SpeedButton2Click(Sender: TObject);
begin
 quNaklR.CancelUpdates;
 quNaklPToNaklR.CancelUpdates;
 quPrihodTara.Edit;
 quPrihodTara.Post;
end;

procedure TfmReturnTaraNam.SpeedButton1Click(Sender: TObject);
begin
 quNaklR.First;
 while (not quNaklR.Eof) and (quNaklPSummaDolg.AsCurrency>0) do
  begin
   fmReturnTaraNam.RxDBGrid2DragDrop(nil,nil,0,0);
   quNaklR.Next;
  end
end;

procedure TfmReturnTaraNam.tsNaklPToNaklRShow(Sender: TObject);
begin
 bbOk.Enabled:=(quPrihodTara.Active) and (not quPrihodTara.IsEmpty);
 bbNext.Enabled:=False;
 quNaklR.Close;
 quNaklR.ParamByName('Buh').AsInteger:=quNaklPBuh.AsInteger;
 quNaklR.Open;
end;

procedure TfmReturnTaraNam.bbOkClick(Sender: TObject);
begin
 if quNaklP.State in [dsInsert,dsEdit] then
  quNaklP.Post;

 if quPrihodTara.State in [dsInsert,dsEdit] then
  quPrihodTara.Post;

 if not quNaklPToNaklR.IsEmpty then
  dmDataModule.dbDatabase.ApplyUpdates([quNaklPToNaklR]);

 //fmReturnTaraNam.Close;
end;

procedure TfmReturnTaraNam.tsSelectPostShow(Sender: TObject);
begin
 fmReturnTaraNam.ActiveControl:=cbNamePost;
 bbOk.Enabled:=False;
end;

procedure TfmReturnTaraNam.tsNaklShow(Sender: TObject);
begin
 bbNext.Enabled:=True;
 fmReturnTaraNam.ActiveControl:=deNom;
end;

procedure TfmReturnTaraNam.lcTipTaraExit(Sender: TObject);
begin
 if quNaklPTipTara.AsInteger = 2 then
  begin
   Application.MessageBox('Этот тип тары нельзя использовать','Внимание',MB_OK+MB_ICONWARNING);
   lcTipTara.SetFocus;
   exit;
  end;

end;

procedure ReturnTaraNamFromNaklR;
var
 RetSelNakl:TRetSelNakl;
begin
 fmReturnTaraNam:=TfmReturnTaraNam.Create(Application);
 try
 with fmReturnTaraNam do
  begin
   tsSelectPost.TabVisible:=False;
   tsNakl.TabVisible:=False;
   tsNaklPToNaklR.TabVisible:=False;
   PageControl1.ActivePage:=tsSelectPost;
   bbPrev.Enabled:=False;
   bbOk.Enabled:=False;
   Flag:=False;
   quNaklP.Open;
   quNaklP.Append;
   quNaklPToNaklR.Open;

   quNaklPPostNo.AsInteger   := fmNaklR.quNaklRPostNo.AsInteger;
   quNaklPAddressNo.AsInteger:= fmNaklR.quNaklRAddressNo.AsInteger;
   quNaklPName.AsString      := fmNaklR.quNaklRNamePost.AsString;
   quNaklPAddress.AsString   := fmNaklR.quNaklRAddress.AsString;
   quNaklPDateNakl.AsDateTime:= fmNaklR.quNaklRDateNakl.AsDateTime;
   quNaklPBuh.AsInteger      := fmNaklR.quNaklRBuh.AsInteger;

   case quNaklPBuh.AsInteger of
    1:quNaklPTipTara.AsInteger:=1;
    2:quNaklPTipTara.AsInteger:=1;
    3:quNaklPTipTara.AsInteger:=3;
   end;

   quAddressPost.Close;
   quAddressPost.ParamByName('PostNo').AsInteger:=fmNaklR.quNaklRPostNo.AsInteger;
   quAddressPost.Open;
   quNaklPAddressNo.AsInteger:=quAddressPostAddressNo.AsInteger;
   cbNamePost.Text:= quNaklPName.AsString;

   quNaklR.Close;
   quNaklR.ParamByName('PostNo').AsInteger:=fmNaklR.quNaklRPostNo.AsInteger;
   bbNext.Enabled:=True;
   bbPrev.Enabled:=True;

   PageControl1.ActivePage:= tsNakl;

   if ShowModal= mrOK then
    begin
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('select HodkaNo from HodkaD where NaklNo = :NaklNo');
     quWork.ParamByName('NaklNo').AsInteger:= fmNaklR.quNaklRNaklNo.AsInteger;
     quWork.Open;
     if quWork.RecordCount > 0 then
      begin
       quDeleteDocToDoc.Close;
       quDeleteDocToDoc.ParamByName('NaklNo').AsInteger := quNaklPNaklNo.AsInteger;
       quDeleteDocToDoc.ExecSQL;
       quDeleteDocToDoc.Close;
       quInsertDocToDoc.Close;
       quInsertDocToDoc.ParamByName('HodkaNo').AsInteger := quWork.FieldByName('HodkaNo').AsInteger;
       quInsertDocToDoc.ParamByName('NaklNo').AsInteger := quNaklPNaklNo.AsInteger;
       quInsertDocToDoc.ExecSQL;
       quInsertDocToDoc.Close;
      end;
     Naklp0.NaklP2(quNaklPNaklNo.AsInteger,True);
     quWork.Close;
    end;
  end;

 finally
 fmReturnTaraNam.quNaklP.Close;
 fmReturnTaraNam.quNaklR.Close;
 fmReturnTaraNam.quNaklPToNaklR.Open;
 fmReturnTaraNam.Free;
 end;
end;

procedure TfmReturnTaraNam.FormActivate(Sender: TObject);
begin
 if Flag= False then begin
   RxDBGrid1.SetFocus;
   acAddTara.Execute;
 end;

end;

end.
