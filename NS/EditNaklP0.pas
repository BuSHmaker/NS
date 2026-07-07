unit EditNaklP0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls, Mask, DBCtrls, Db,
  DBTables, RxQuery, ComCtrls, Buttons, RxDBComb;

type
  TfmEditNaklP = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deNom: TDBEdit;
    deDate: TDBEdit;
    deName: TDBEdit;
    deSumma: TDBEdit;
    quPrihod: TRxQuery;
    dsPrihod: TDataSource;
    PageControl1: TPageControl;
    tsTovar: TTabSheet;
    tsTara: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quPrihodNaklNo: TIntegerField;
    quPrihodPrihNo: TSmallintField;
    quPrihodTovarNo: TSmallintField;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    deSummaTara: TDBEdit;
    deSummaDolg: TDBEdit;
    deSummaDolgTara: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    RxDBGrid2: TRxDBGrid;
    quPrihodTara: TRxQuery;
    dsPrihodTara: TDataSource;
    quPrihodTaraNaklNo: TIntegerField;
    quPrihodTaraPrihNo: TSmallintField;
    quPrihodTaraTaraNo: TSmallintField;
    UpdatePrihod: TUpdateSQL;
    UpdatePrihodTara: TUpdateSQL;
    lcBuh: TDBLookupComboBox;
    Label8: TLabel;
    RxDBComboBox1: TRxDBComboBox;
    lcUserName: TDBLookupComboBox;
    lcVidName: TDBLookupComboBox;
    cbLocked: TDBCheckBox;
    quPrihodKol: TBCDField;
    quPrihodKolBreak: TBCDField;
    quPrihodPrice: TBCDField;
    quPrihodTaraKol: TBCDField;
    quPrihodTaraKolDolg: TBCDField;
    quPrihodTaraPrice: TBCDField;
    quPrihodTaraNameTara: TStringField;
    cbOtdelNo: TDBLookupComboBox;
    quPrihodPriceOut: TBCDField;
    quPrihodPriceOut3: TBCDField;
    lcSkladName: TDBLookupComboBox;
    Label10: TLabel;
    quPrihodSurPriceIn: TBCDField;
    quPrihodExpDate: TDateTimeField;
    Panel3: TPanel;
    Label11: TLabel;
    Label12: TLabel;
    quPrihodPrice0: TBCDField;
    quPrihodPartyNo: TStringField;
    lcbExpeditor: TDBLookupComboBox;
    lbExpeditor: TLabel;
    quPrihodTaraNo: TSmallintField;
    quPrihodNameTara: TStringField;
    quWork: TQuery;
    Label9: TLabel;
    deAskSpravka: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    lcAddress: TDBLookupComboBox;
    lbAddress: TLabel;
    quPrihodSeriesNumber: TStringField;
    quPrihodInventoryNumber: TStringField;
    quPrihodTipNDS: TSmallintField;
    quPrihodNameTipNDS: TStringField;
    quPrihodTaraTipNDS: TSmallintField;
    quPrihodTaraNameTipNDS: TStringField;
    quPrihodNameTovar: TStringField;
    deNomInput: TDBEdit;
    deDateInput: TDBEdit;
    Label13: TLabel;
    Label14: TLabel;
    procedure quPrihodBeforePost(DataSet: TDataSet);
    procedure quPrihodTaraBeforePost(DataSet: TDataSet);
    procedure quPrihodTaraBeforeDelete(DataSet: TDataSet);
    procedure quPrihodBeforeDelete(DataSet: TDataSet);
    procedure quPrihodAfterPost(DataSet: TDataSet);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quPrihodNewRecord(DataSet: TDataSet);
    procedure quPrihodTaraAfterPost(DataSet: TDataSet);
    procedure RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quPrihodTaraNewRecord(DataSet: TDataSet);
    procedure RxDBComboBox1Exit(Sender: TObject);
    procedure deNameDblClick(Sender: TObject);
    procedure deNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbOtdelNoEnter(Sender: TObject);
    procedure Panel1Exit(Sender: TObject);
    procedure SetReadOnly(ReadOnly:boolean);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure quPrihodAfterEdit(DataSet: TDataSet);
    procedure quPrihodTaraAfterEdit(DataSet: TDataSet);
  private
    DayClosed, FagBlock:boolean;
    Prihod_OldValue, PrihodTara_OldValue : currency;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditNaklP: TfmEditNaklP;
  procedure EditNaklP;
implementation

uses NaklP0, data, TovarPrih, TaraForPrih0, post;

{$R *.DFM}
procedure EditNaklP;
begin
 fmEditNaklP:=TfmEditNaklP.Create(Application);

 try
 //

 fmNaklP_.quExpeditors.Open;
 fmEditNaklP.DayClosed:=(GetInfoDay(fmNaklP_.quNaklPDateNakl.AsDateTime)<>0);
 fmEditNaklP.SetReadOnly(fmNaklP_.quNaklPLocked.AsBoolean or fmEditNaklP.DayClosed or (not fmNaklP_.EnableEditNaklP));
 fmEditNaklP.RxDBGrid1.Columns[5].Visible:=(Data.CodeAccess<=2);

 fmEditNaklP.lcbExpeditor.Enabled:=fmNaklP_.lTara;
 fmEditNaklP.lcbExpeditor.Visible:=fmNaklP_.lTara;
 if not fmNaklP_.lTara then
  begin
  fmEditNaklP.deAskSpravka.left := 16;
  fmEditNaklP.Label9.Left := 16;
  end;
 fmEditNaklP.lbExpeditor.Visible:=fmNaklP_.lTara;

 fmEditNaklP.quPrihod.ParamByName('NaklNo').AsInteger:=fmNaklP_.quNaklPNaklNo.AsInteger;
 fmEditNaklP.quPrihodTara.ParamByName('NaklNo').AsInteger:=fmNaklP_.quNaklPNaklNo.AsInteger;
 fmEditNaklP.quPrihod.Open;
 fmEditNaklP.quPrihodTara.Open;

 fmNaklP_.quAddressPost.Close;
 fmNaklP_.quAddressPost.ParamByName('PostNo').AsInteger:=fmNaklP_.quNaklPPostNo.AsInteger;
 fmNaklP_.quAddressPost.Open;

 fmEditNaklP.PageControl1.ActivePage:=fmEditNaklP.tsTovar;
 if fmEditNaklP.quPrihod.IsEmpty then
  fmEditNaklP.PageControl1.ActivePage:=fmEditNaklP.tsTara;
 if fmEditNaklP.ShowModal=mrOk then
  begin
   if fmNaklP_.quNaklP.State in [dsEdit] then
    fmNaklP_.quNaklP.Post;
   if fmEditNaklP.quPrihod.State in [dsEdit,dsInsert] then
    fmEditNaklP.quPrihod.Post;
   if fmEditNaklP.quPrihodTara.State in [dsEdit,dsInsert] then
    fmEditNaklP.quPrihodTara.Post;
  end
 else
  begin
   if fmNaklP_.quNaklP.State in [dsEdit] then
    fmNaklP_.quNaklP.Cancel;
   if fmEditNaklP.quPrihod.State in [dsEdit,dsInsert] then
    fmEditNaklP.quPrihod.Cancel;
   if fmEditNaklP.quPrihodTara.State in [dsEdit,dsInsert] then
    fmEditNaklP.quPrihodTara.Cancel;
  end;
 finally
 fmEditNaklP.quPrihodTara.Close;
 fmEditNaklP.quPrihod.Close;
 fmNaklP_.quExpeditors.Close;
 fmNaklP_.quAddressPost.Close;
 fmEditNaklP.Free;
 end;
end;

procedure TfmEditNaklP.quPrihodBeforePost(DataSet: TDataSet);
begin
 if quPrihod.State in [dsInsert] then
  begin
   dmDataModule.spGetPartyNo.Close;
   dmDataModule.spGetPartyNo.ParamByName('@TipDoc').AsSmallInt:=1;
   dmDataModule.spGetPartyNo.ParamByName('@DocNo').AsInteger:=fmNaklP_.quNaklPNaklNo.AsInteger;
   dmDataModule.spGetPartyNo.ParamByName('@TovarNo').AsSmallInt:=quPrihodTovarNo.AsInteger;
   dmDataModule.spGetPartyNo.Open;
   quPrihodPartyNo.AsString:=dmDataModule.spGetPartyNoPartyNo.AsString;
   dmDataModule.spGetPartyNo.Close;

   quWork.SQL.Clear;
   quWork.SQL.Add('select TaraToTovar.TaraNo from TaraToTovar,Tara where Tara.TipNo=2 and TaraToTovar.TovarNo=:TovarNo and TaraToTovar.TaraNo=Tara.TaraNo');
   quWork.ParamByName('TovarNo').AsInteger:=quPrihodTovarNo.AsInteger;
   quWork.Open;
   quPrihodTaraNo.AsInteger:=quWork.FieldByName('TaraNo').AsInteger;
   quWork.Close;

   UpdatePrihod.Apply(ukInsert)  ;

   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo, 1)')  ;
   quWork.ParamByName('NaklNo').AsInteger:=quPrihodNaklNo.AsInteger;
   quWork.ParamByName('Spravka').AsString:='Добавлена строка №'+ quPrihodPrihNo.AsString+ '  '+quPrihodNameTovar.AsString+
                                           ' (код '+quPrihodTovarNo.AsString+')'+ '   Кол-во '+quPrihodKol.AsString;
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.ExecSQL;
   quWork.Close;
  end
 else
  begin
   UpdatePrihod.Apply(ukModify);

   if (Prihod_OldValue <> quPrihodKol.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka,UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quPrihodNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка №'+ quPrihodPrihNo.AsString+ '  '+quPrihodNameTovar.AsString+
                                             ' (код '+quPrihodTovarNo.AsString+')'+
                                             '   Кол-во c '+ FloatToStr(Prihod_OldValue)+ ' на '+quPrihodKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end
  end;

end;

procedure TfmEditNaklP.quPrihodBeforeDelete(DataSet: TDataSet);
begin
 fmNaklP_.quNaklP.Edit;
 fmNaklP_.quNaklPSummaDolg.AsFloat:=fmNaklP_.quNaklPSummaDolg.AsFloat-(quPrihodKol.AsFloat-quPrihodKolBreak.AsFloat)*quPrihodPrice.AsFloat;
 UpdatePrihod.Apply(ukDelete);

 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quPrihodNaklNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка №'+ quPrihodPrihNo.AsString+ '  '+quPrihodNameTovar.AsString+
                                         ' (код '+quPrihodTovarNo.AsString+')'+'   Кол-во '+quPrihodKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;

end;

procedure TfmEditNaklP.quPrihodTaraBeforePost(DataSet: TDataSet);
begin
 if quPrihodTara.State in [dsInsert] then
  begin
   UpdatePrihodTara.Apply(ukInsert) ;
   
   quWork.SQL.Clear;
   quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,1)')  ;
   quWork.ParamByName('NaklNo').AsInteger:=quPrihodTaraNaklNo.AsInteger;
   quWork.ParamByName('Spravka').AsString:='Добавлена строка тары №'+ quPrihodTaraPrihNo.AsString+ '  '+quPrihodTaraNameTara.AsString+
                                           ' (код '+quPrihodTaraTaraNo.AsString+')'+'   Кол-во '+quPrihodTaraKol.AsString;
   quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
   quWork.ExecSQL;
   quWork.Close;
  end
 else
  begin
   UpdatePrihodTara.Apply(ukModify);
   if (PrihodTara_OldValue <> quPrihodTaraKol.AsCurrency) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('NaklNo').AsInteger:=quPrihodTaraNaklNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменена строка тары №'+ quPrihodTaraPrihNo.AsString+ '  '+quPrihodTaraNameTara.AsString+
                                             ' (код '+quPrihodTaraTaraNo.AsString+')'+
                                             '   Кол-во c '+ FloatToStr(PrihodTara_OldValue)+ ' на '+quPrihodTaraKol.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end
  end;
end;

procedure TfmEditNaklP.quPrihodTaraBeforeDelete(DataSet: TDataSet);
begin
 UpdatePrihodTara.Apply(ukDelete);

 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (1, :NaklNo, :Spravka, :UserNo,2)')  ;
 quWork.ParamByName('NaklNo').AsInteger:=quPrihodTaraNaklNo.AsInteger;
 quWork.ParamByName('Spravka').AsString:='Удалена строка тары №'+ quPrihodTaraPrihNo.AsString+ '  '+quPrihodTaraNameTara.AsString+
                                         ' (код '+quPrihodTaraTaraNo.AsString+')'+ '   Кол-во '+quPrihodTaraKol.AsString;
 quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
 quWork.ExecSQL;
 quWork.Close;

end;


procedure TfmEditNaklP.quPrihodAfterPost(DataSet: TDataSet);
begin
 dmDataModule.spGetSummaNaklP.ParamByName('@NaklNo').AsInteger:=fmNaklP_.quNaklPNaklNo.AsInteger;
 dmDataModule.spGetSummaNaklP.Open;
 fmNaklP_.quNaklP.Edit;
 fmNaklP_.quNaklPSumma.AsCurrency:=dmDataModule.spGetSummaNaklPSummaIn.AsCurrency;
 fmNaklP_.quNaklPSummaDolg.AsCurrency:=dmDataModule.spGetSummaNaklPSummaDolg.AsCurrency;
 fmNaklP_.quNaklPSummaBreak.AsFloat:=dmDataModule.spGetSummaNaklPSummaBreak.AsCurrency;
 fmNaklP_.quNaklP.Post;
 dmDataModule.spGetSummaNaklP.Close;
end;

procedure TfmEditNaklP.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 Prih:TPrihRet;
begin
 case Key of
  VK_DELETE:if not (quPrihod.State in [dsEdit,dsInsert]) then
             begin
              Key:=0;
              if (fmNaklP_.quNaklPLocked.AsBoolean or DayClosed or (not fmNaklP_.EnableEditNaklP)) then
               exit;
              if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
               quPrihod.Delete;
             end;
  VK_INSERT:begin
             Key:=0;
              if (fmNaklP_.quNaklPLocked.AsBoolean or DayClosed or (not fmNaklP_.EnableEditNaklP)) then
               exit;
             quPrihod.Append;
             Prih:=EditTovarPrih(fmNaklP_.quNaklPSkladNo.AsInteger,False);
             if (Prih.TovarNo=0) or (Prih.Kol=0) then
              quPrihod.Cancel
             else
              begin
               quPrihodTovarNo.AsInteger:=Prih.TovarNo;
               quPrihodKol.AsFloat:=Prih.Kol;
               quPrihodPrice.AsFloat:=Prih.PriceIn;
               quPrihodNameTovar.AsString:=Prih.NameTovar;
               quPrihodPriceOut.AsFloat:=Prih.Price;
               quPrihodPriceOut3.AsFloat:=Prih.Price3;
               quPrihodSurPriceIn.AsCurrency:=Prih.SurPriceIn;
               quPrihodTipNDS.AsInteger:=Prih.TipNDS;
               quPrihod.Post;
              end
            end;
 end;
end;

procedure TfmEditNaklP.quPrihodNewRecord(DataSet: TDataSet);
begin
 quPrihodNaklNo.AsInteger:=fmNaklP_.quNaklPNaklNo.AsInteger;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select Max(PrihNo) PrihNo '+
                             'from Prihod               '+
                             'where NaklNo=:NaklNo      ');
 dmDataModule.quWork.ParamByName('NaklNo').AsInteger:=fmNaklP_.quNaklPNaklNo.AsInteger;
 dmDataModule.quWork.Open;
 quPrihodPrihNo.AsInteger:=dmDataModule.quWork.FieldByName('PrihNo').AsInteger+1;
 dmDataModule.quWork.Close;
 quPrihodKolBreak.AsCurrency:=0;
end;

procedure TfmEditNaklP.quPrihodTaraAfterPost(DataSet: TDataSet);
begin
 dmDataModule.spGetSummaNaklP.ParamByName('@NaklNo').AsInteger:=fmNaklP_.quNaklPNaklNo.AsInteger;
 dmDataModule.spGetSummaNaklP.Open;
 fmNaklP_.quNaklP.Edit;
 fmNaklP_.quNaklPSummaTara.AsFloat:=dmDataModule.spGetSummaNaklPSummaTara.AsCurrency;
 fmNaklP_.quNaklPSummaDolgTara.AsFloat:=dmDataModule.spGetSummaNaklPSummaDolgTara.AsCurrency;
 fmNaklP_.quNaklPSummaDolg.AsFloat:=dmDataModule.spGetSummaNaklPSummaDolg.AsCurrency;
 fmNaklP_.quNaklP.Post;
 dmDataModule.spGetSummaNaklP.Close;
end;

procedure TfmEditNaklP.RxDBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 PrihTara:TPrihTara;
begin
 case Key of
  VK_DELETE:if not (quPrihodTara.State in [dsEdit,dsInsert]) then
             begin
              if (fmNaklP_.quNaklPLocked.AsBoolean or DayClosed or (not fmNaklP_.EnableEditNaklP)) then
                exit;
              if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
               quPrihodTara.Delete;
              Key:=0;
             end;
  VK_INSERT:begin
             Key:=0;
             if (fmNaklP_.quNaklPLocked.AsBoolean or DayClosed or (not fmNaklP_.EnableEditNaklP)) then
              exit;
             if fmNaklP_.quNaklP.State in [dsInsert,dsEdit] then
              fmNaklP_.quNaklP.Post;
             PrihTara:=PrihodTara(fmNaklP_.quNaklPTipTara.AsInteger);
             if (PrihTara.TaraNo>0) then
              begin
               quPrihodTara.Insert;
               quPrihodTaraTaraNo.AsInteger:=PrihTara.TaraNo;
               quPrihodTaraTipNDS.AsInteger:=PrihTara.TipNDS;
               quPrihodTaraKol.AsFloat:=PrihTara.Kol;
               quPrihodTaraKolDolg.AsFloat:=PrihTara.Kol;
               quPrihodTaraPrice.AsFloat:=PrihTara.PriceIn;
               quPrihodTaraNameTara.AsString:=PrihTara.NameTara;
               quPrihodTara.Post;
              end;
             if quPrihodTara.State=dsInsert then quPrihodTara.Cancel;
            end;
 end;
end;

procedure TfmEditNaklP.quPrihodTaraNewRecord(DataSet: TDataSet);
begin
 quPrihodTaraNaklNo.AsInteger:=fmNaklP_.quNaklPNaklNo.AsInteger;
 dmDataModule.quWork.SQL.Clear;
 dmDataModule.quWork.SQL.Add('select Max(PrihNo) PrihNo from PrihodTara where NaklNo=:NaklNo');
 dmDataModule.quWork.ParamByName('NaklNo').AsInteger:=fmNaklP_.quNaklPNaklNo.AsInteger;
 dmDataModule.quWork.Open;
 quPrihodTaraPrihNo.AsInteger:=dmDataModule.quWork.FieldByName('PrihNo').AsInteger+1;
 dmDataModule.quWork.Close;
end;

procedure TfmEditNaklP.RxDBComboBox1Exit(Sender: TObject);
begin
 if fmNaklP_.quNaklPTipTara.AsInteger = 2 then
  begin
   Application.MessageBox('Этот тип тары нельзя использовать','Внимание',MB_OK+MB_ICONWARNING);
   RxDBComboBox1.SetFocus;
   exit;
  end;

 if fmNaklP_.quNaklP.State in [dsEdit] then
  fmNaklP_.quNaklP.Post;
end;

procedure TfmEditNaklP.deNameDblClick(Sender: TObject);
var
 RetPost:TRetPost;
begin
 if (fmNaklP_.quNaklPLocked.AsBoolean)  then exit;
 If FagBlock = true Then Exit;
 RetPost:=EditPost(True,True);
 if RetPost.PostNo>0 then
  begin
   fmNaklP_.quNaklP.Edit;
   fmNaklP_.quNaklPPostNo.AsInteger:=RetPost.PostNo;
   fmNaklP_.quNaklPName.AsString:=RetPost.NamePost;
   fmNaklP_.quAddressPost.Close;
   fmNaklP_.quAddressPost.ParamByName('PostNo').AsInteger:=RetPost.PostNo;
   fmNaklP_.quAddressPost.Open;
   fmNaklP_.quNaklPAddressNo.AsInteger:=fmNaklP_.quAddressPostAddressNo.AsInteger;
   fmNaklP_.quNaklPAddressLC.RefreshLookupList;
   fmNaklP_.quNaklP.Post;
  end;
end;

procedure TfmEditNaklP.deNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key=VK_RETURN then
  begin
   Key:=0;
   deNameDblClick(nil);
  end;
end;

procedure TfmEditNaklP.cbOtdelNoEnter(Sender: TObject);
begin
 cbOtdelNo.ReadOnly:=not quPrihodTara.IsEmpty;
end;

procedure TfmEditNaklP.SetReadOnly(ReadOnly:boolean);
begin
 fmEditNaklP.deSummaDolgTara.ReadOnly:=ReadOnly;
 fmEditNaklP.deDate.ReadOnly:=ReadOnly;
 fmEditNaklP.RxDBGrid1.ReadOnly:=ReadOnly;
 fmEditNaklP.RxDBGrid1.Columns[12].ReadOnly:=ReadOnly; // колонка Тип НДС
 fmEditNaklP.RxDBGrid2.Columns[5].ReadOnly:=ReadOnly; // колонка Тип НДС
 fmEditNaklP.RxDBGrid2.ReadOnly:=ReadOnly;
 fmEditNaklP.RxDBComboBox1.ReadOnly:=ReadOnly;
 fmEditNaklP.deNom.ReadOnly:=ReadOnly;
 fmEditNaklP.lcBuh.ReadOnly:=ReadOnly;
 fmEditNaklP.lcVidName.ReadOnly:=ReadOnly;
 fmEditNaklP.deName.ReadOnly:=ReadOnly;
 fmEditNaklP.deNomInput.ReadOnly:=ReadOnly;
 fmEditNaklP.deDateInput.ReadOnly:=ReadOnly;
 FagBlock:=ReadOnly;
 if (Data.CodeAccess<>1) or (not fmNaklP_.EnableEditNaklP) then
  begin
   fmEditNaklP.RxDBGrid1.Columns[12].ReadOnly:=True;// Тип НДС
   fmEditNaklP.RxDBGrid2.Columns[5].ReadOnly:=True;// Тип НДС
  end;
 if (not fmNaklP_.EnableEditNaklP) then
  begin
   fmEditNaklP.cbLocked.ReadOnly:=True;
   fmEditNaklP.deAskSpravka.ReadOnly:=True;
   fmEditNaklP.DBCheckBox1.ReadOnly:=True;
   fmEditNaklP.lcAddress.ReadOnly:=True;
   fmEditNaklP.RxDBComboBox1.ReadOnly:=True;
  end;
end;

procedure TfmEditNaklP.Panel1Exit(Sender: TObject);
begin
 try
 if fmNaklP_.quNaklP.State in [dsEdit,dsInsert] then
  fmNaklP_.quNaklP.Post;
 except
 on E : Exception do
  begin
   ShowMessage(E.Message);
   deNom.SetFocus;
  end;
 end;

 SetReadOnly(fmNaklP_.quNaklPLocked.AsBoolean or DayClosed or (not fmNaklP_.EnableEditNaklP));

end;

procedure TfmEditNaklP.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 PrihNo:SmallInt;
begin
 Screen.Cursor:=crDefault;
 PrihNo:=quPrihodPrihNo.AsInteger;
 quPrihod.Close;
 case ACol of
  0:quPrihod.MacroByName('_order').AsString:='PrihNo';
  1:quPrihod.MacroByName('_order').AsString:='NameTovar';
  2:quPrihod.MacroByName('_order').AsString:='Kol,NameTovar';
 end;
 quPrihod.Open;
 quPrihod.Locate('PrihNo',PrihNo,[]);
 Screen.Cursor:=crHourGlass;
end;



procedure TfmEditNaklP.quPrihodAfterEdit(DataSet: TDataSet);
begin
 Prihod_OldValue :=  quPrihodKol.AsCurrency;
end;

procedure TfmEditNaklP.quPrihodTaraAfterEdit(DataSet: TDataSet);
begin
 PrihodTara_OldValue :=  quPrihodTaraKol.AsCurrency;
end;

end.
