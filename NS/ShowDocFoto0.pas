unit ShowDocFoto0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, ImgList, ComCtrls, ToolWin, DB, DBTables, RxQuery,
  Grids, DBGrids, RXDBCtrl, ExtDlgs, StdCtrls, Mask, DBCtrls, ExtCtrls;

const Separator='%';

type
  TfmShowDocFoto = class(TForm)
    ToolBar1: TToolBar;
    tbLoad: TToolButton;
    ToolButton6: TToolButton;
    ToolButton8: TToolButton;
    tbDel: TToolButton;
    ToolButton2: TToolButton;
    ImageList1: TImageList;
    ActionList: TActionList;
    aView: TAction;
    aExit: TAction;
    aDel: TAction;
    aAdd: TAction;
    RxDBGrid1: TRxDBGrid;
    quDocFoto: TRxQuery;
    dsDocFoto: TDataSource;
    quWork: TQuery;
    OpenPictureDialog1: TOpenPictureDialog;
    quDocFotoTipDocNo: TSmallintField;
    quDocFotoDocNo: TIntegerField;
    quDocFotoFileName: TStringField;
    quDocFotoSpravka: TStringField;
    quDocFotoDateFoto: TDateTimeField;
    quDocFotoGeoL: TFloatField;
    quDocFotoGeoW: TFloatField;
    quDocFotoDistance: TIntegerField;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    eW: TEdit;
    eL: TEdit;
    procedure aExitExecute(Sender: TObject);
    procedure aAddExecute(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure aViewExecute(Sender: TObject);
    procedure ActionListUpdate(Action: TBasicAction; var Handled: Boolean);
  private
    { Private declarations }
    TipDoc, GroupDistr: smallint;
    DocNo : integer;
    lEnableAddDel:boolean;
    GeoW,GeoL: double;
    procedure RefreshRecord(TipDocNo:smallint);
  public
    { Public declarations }
  end;

var
  fmShowDocFoto: TfmShowDocFoto;
  procedure ShowDocFoto(TipDocNo:smallint;NaklNo:Integer;NameTP:string;EnableAddDel:boolean);

implementation
  uses data,GetSpravka3,NaklR0,ShellApi,Demand0,NaklP0;

{$R *.dfm}
procedure ShowDocFoto(TipDocNo:smallint;NaklNo:Integer;NameTP:string;EnableAddDel:boolean);
begin
 fmShowDocFoto:=TfmShowDocFoto.Create(Application);
 fmShowDocFoto.TipDoc:=TipDocNo;
 fmShowDocFoto.DocNo:=NaklNo;
 fmShowDocFoto.lEnableAddDel:= EnableAddDel;
 fmShowDocFoto.aAdd.Enabled:=  EnableAddDel;
 fmShowDocFoto.aDel.Enabled:=  EnableAddDel;

 try
 fmShowDocFoto.quWork.Close;
 fmShowDocFoto.quWork.SQL.Clear;
 fmShowDocFoto.quWork.SQL.Add('SELECT CONVERT(float,GeoWidth) GeoW,CONVERT(float,GeoLongitude) GeoL FROM TradePoint WHERE TradePointNo = :TradePointNo');
 fmShowDocFoto.quWork.ParamByName('TradePointNo').AsInteger:= NaklNo;
 fmShowDocFoto.quWork.Open;
 fmShowDocFoto.GeoW:=fmShowDocFoto.quWork.FieldByName('GeoW').AsFloat;
 fmShowDocFoto.GeoL:=fmShowDocFoto.quWork.FieldByName('GeoL').AsFloat;

 fmShowDocFoto.quWork.Close;
 fmShowDocFoto.quWork.SQL.Clear;
 fmShowDocFoto.quWork.SQL.Add('SELECT ISNULL(ValueInt,1) ValueInt FROM Setup WHERE SetupName=''GroupDistr'' ');
 fmShowDocFoto.quWork.Open;
 fmShowDocFoto.GroupDistr:=fmShowDocFoto.quWork.FieldByName('ValueInt').AsInteger;

 fmShowDocFoto.quDocFoto.ParamByName('TipDocNo').AsInteger:=TipDocNo;
 fmShowDocFoto.quDocFoto.ParamByName('DocNo').AsInteger:=NaklNo;
 fmShowDocFoto.quDocFoto.ParamByName('GeoW').AsFloat:=fmShowDocFoto.GeoW;
 fmShowDocFoto.quDocFoto.ParamByName('GeoL').AsFloat:=fmShowDocFoto.GeoL;

 if fmShowDocFoto.TipDoc = 100 then
  fmShowDocFoto.quDocFoto.MacroByName('Where').AsString:= ' GroupDistr ='+IntToStr(fmShowDocFoto.GroupDistr)
 else
  fmShowDocFoto.quDocFoto.MacroByName('Where').AsString:= ' 0=0';
 fmShowDocFoto.quDocFoto.Open;
 if fmShowDocFoto.TipDoc = 100 then
  begin   // фото торговой точки
   fmShowDocFoto.RxDBGrid1.Columns[1].Visible:= false ;
   fmShowDocFoto.Caption:=NameTP;
   fmShowDocFoto.eW.Text:= FloatToStr(fmShowDocFoto.GeoW);
   fmShowDocFoto.eL.Text:= FloatToStr(fmShowDocFoto.GeoL);
  end
 else
  begin
   fmShowDocFoto.RxDBGrid1.Columns[0].Visible:= false;
   fmShowDocFoto.RxDBGrid1.Columns[2].Visible:= false;
   fmShowDocFoto.RxDBGrid1.Columns[3].Visible:= false;
   fmShowDocFoto.RxDBGrid1.Columns[4].Visible:= false;
   fmShowDocFoto.eW.Visible:=false;
   fmShowDocFoto.eL.Visible:=false;
   fmShowDocFoto.Label1.Visible:=false;
   fmShowDocFoto.Label2.Visible:=false;
   fmShowDocFoto.Caption:='Фото документов';
  end;
 fmShowDocFoto.ShowModal;

 finally
 fmShowDocFoto.RefreshRecord(TipDocNo);
 fmShowDocFoto.quDocFoto.Close;
 fmShowDocFoto.Free;
 end;
end;

procedure TfmShowDocFoto.aExitExecute(Sender: TObject);
begin
 fmShowDocFoto.Close;
end;

procedure TfmShowDocFoto.aAddExecute(Sender: TObject);
var PathFoto,BaseCatalog, DocCatalog,AddFileName,NewFileName,fmtDT,Ext,Spravka,TmpSetupName: string;
begin
 try
 if TipDoc = 100 then     // фото торговых точек
  begin
   BaseCatalog:= '';
   DocCatalog:= '';
   TmpSetupName:= 'PathTPFoto';
  end
 else
  begin
   BaseCatalog:= data.DataBaseName+'\';
   DocCatalog:= IntToStr(TipDoc)+'\';
   TmpSetupName:= 'PathDocFoto';
  end;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT ISNULL(ValueStr,'''') ValueStr FROM Setup WHERE SetupName='''+TmpSetupName+'''');
 quWork.Open;
 PathFoto:=quWork.FieldByName('ValueStr').AsString;

 if PathFoto ='' then begin
  ShowMessage('Не задан путь для хранения фото документов!');
  exit;
 end;
 if (Copy(PathFoto, Length(PathFoto), 1) <> '\' ) and (Copy(PathFoto, Length(PathFoto), 1) <> '/' ) then
  PathFoto:=PathFoto+'\';

 if not DirectoryExists(PathFoto) then begin
  ShowMessage('Папка '+PathFoto+' не существует или к ней отсутствует доступ');
  exit;
 end;

 // создание каталога для текущей БД
 if not DirectoryExists(PathFoto+BaseCatalog) then
  if not CreateDir(PathFoto+BaseCatalog) then
   begin
    ShowMessage('Не удалось создать папку для текущей базы данных ('+PathFoto+BaseCatalog+')');
    exit;
   end;

 // создание каталога для документов данного типа
 if not DirectoryExists(PathFoto+BaseCatalog+DocCatalog) then
  if not CreateDir(PathFoto+BaseCatalog+DocCatalog) then
   begin
    ShowMessage('Не удалось создать папку для данного типа документов базы данных ('+PathFoto+BaseCatalog+DocCatalog+')');
    exit;
   end;

 if OpenPictureDialog1.Execute then begin
  AddFileName:= OpenPictureDialog1.FileName;
  DateTimeToString(fmtDT,'yyyymmddhhnnss',Now) ;
  Ext:=ExtractFileExt(AddFileName);
  if TipDoc <> 100 then
   NewFilename:= data.DataBaseName+Separator+fmtDT+Separator+IntToStr(TipDoc)+Separator+IntToStr(DocNo)+Ext
  else
   NewFilename:= IntToStr(DocNo)+Separator+IntToStr(GroupDistr)+Separator+fmtDT+Ext;
  CopyFile(PAnsiChar(AddFileName),PAnsiChar(PathFoto+BaseCatalog+DocCatalog+NewFileName),false);

  fmGetSpravka3:=TfmGetSpravka3.Create(Application);
  fmGetSpravka3.cbxDogovor.Text:='';
  if fmGetSpravka3.ShowModal=mrOK then
   Spravka:=fmGetSpravka3.cbxDogovor.Text;

  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('INSERT INTO DocFoto (TipDocNo,DocNo,FileName,Spravka,GroupDistr) VALUES (:TipDocNo,:DocNo,:FileName,:Spravka,:GroupDistr)');
  quWork.ParamByName('TipDocNo').AsSmallInt:= TipDoc;
  quWork.ParamByName('DocNo').AsInteger:= DocNo;
  quWork.ParamByName('FileName').AsString:= NewFilename;
  quWork.ParamByName('Spravka').AsString:=Spravka;
  quWork.ParamByName('GroupDistr').AsInteger:=GroupDistr;
  quWork.ExecSQL;

  fmShowDocFoto.quDocFoto.Close;
  fmShowDocFoto.quDocFoto.Open;

 end;

 // ShowMessage(NewFilename);

 finally
 quWork.Close;
 end;
end;

procedure TfmShowDocFoto.aDelExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then begin
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('DELETE DocFoto WHERE TipDocNo=:TipDocNo and DocNo=:DocNo and FileName=:FileName');
  quWork.ParamByName('TipDocNo').AsSmallInt:= quDocFotoTipDocNo.AsInteger;
  quWork.ParamByName('DocNo').AsInteger:= quDocFotoDocNo.AsInteger;
  quWork.ParamByName('FileName').AsString:= quDocFotoFileName.AsString;
  quWork.ExecSQL;

  fmShowDocFoto.quDocFoto.Close;
  fmShowDocFoto.quDocFoto.Open;

 end;
end;

procedure TfmShowDocFoto.aViewExecute(Sender: TObject);
var PathFoto,BaseCatalog, DocCatalog,TmpSetupName: string;
begin
 try
 if TipDoc = 100 then
  begin
   BaseCatalog:= '';
   DocCatalog:= '';
   TmpSetupName:= 'PathTPFoto';
  end
 else
  begin
   BaseCatalog:= data.DataBaseName+'\';
   DocCatalog:= IntToStr(TipDoc)+'\';
   TmpSetupName:= 'PathDocFoto';
  end;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT ISNULL(ValueStr,'''') ValueStr FROM Setup WHERE SetupName='''+TmpSetupName+'''');
 quWork.Open;
 PathFoto:=quWork.FieldByName('ValueStr').AsString;

 if (Copy(PathFoto, Length(PathFoto), 1) <> '\' ) and (Copy(PathFoto, Length(PathFoto), 1) <> '/' ) then
  PathFoto:=PathFoto+'\';


 ShellExecute(Handle,
  'open', PAnsiChar(PathFoto+BaseCatalog+DocCatalog+quDocFotoFileName.AsString), nil, nil, SW_SHOWNORMAL);
  
 finally
 quWork.Close;
 end;
end;

procedure TfmShowDocFoto.ActionListUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  aView.Enabled:= fmShowDocFoto.quDocFoto.RecordCount>0;
  aDel.Enabled:= (fmShowDocFoto.quDocFoto.RecordCount>0 ) and lEnableAddDel;
end;

procedure TfmShowDocFoto.RefreshRecord(TipDocNo:smallint);
begin
 case TipDocNo of
  2: // расходные накладные
   begin
    fmNaklR.quNaklR.Edit;
    if (fmShowDocFoto.quDocFoto.RecordCount > 0) and (fmNaklR.quNaklRCountFoto.AsInteger <> 1) then begin
     fmNaklR.quNaklRCountFoto.AsInteger:=1;
     fmNaklR.quNaklR.Post;
    end;
    if (fmShowDocFoto.quDocFoto.RecordCount = 0) and (fmNaklR.quNaklRCountFoto.AsInteger <> 0) then begin
     fmNaklR.quNaklRCountFoto.AsInteger:=0;
     fmNaklR.quNaklR.Post;
    end;
   end;
  7: // закупки
   begin
    fmDemand.quDemandM.Edit;
    if (fmShowDocFoto.quDocFoto.RecordCount > 0) and (fmDemand.quDemandMCountFoto.AsBoolean <> true) then begin
     fmDemand.quDemandMCountFoto.AsBoolean:=true;
     fmDemand.quDemandM.Post;
    end;
    if (fmShowDocFoto.quDocFoto.RecordCount = 0) and (fmDemand.quDemandMCountFoto.AsBoolean <> false) then begin
     fmDemand.quDemandMCountFoto.AsBoolean:=false;
     fmDemand.quDemandM.Post;
    end;
   end;
  1: // приходные накладные
   begin
    fmNaklP_.quNaklP.Edit;
    if (fmShowDocFoto.quDocFoto.RecordCount > 0) and (fmNaklP_.quNaklPCountFoto.AsInteger <> 1) then begin
     fmNaklP_.quNaklPCountFoto.AsInteger:=1;
     fmNaklP_.quNaklP.Post;
    end;
    if (fmShowDocFoto.quDocFoto.RecordCount = 0) and (fmNaklP_.quNaklPCountFoto.AsInteger <> 0) then begin
     fmNaklP_.quNaklPCountFoto.AsInteger:=0;
     fmNaklP_.quNaklP.Post;
    end;
   end;

 end;
 
end;

end.
