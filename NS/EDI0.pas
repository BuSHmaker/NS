unit EDI0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, IdBaseComponent, IdComponent, IdTCPConnection,
  IdTCPClient, IdFTP, ComCtrls,IdFTPCommon,IdFTPList, DB, DBTables, RxQuery,
  xmldom, XMLIntf, msxmldom, XMLDoc, ADODB, Grids, DBGrids, DBClient,
  Provider, Midas, RxMemDS, ExtCtrls, ActnList, ToolWin, ImgList;

type
  EBadGLN   = class(Exception);
  ENotOrder = class(Exception);

  TFTPHost=record
     UserName  : string;
     Password  : string;
     Host      : string;
     Port      : integer;
  end;

  TfmExiteOrders = class(TForm)
    IdFTP1: TIdFTP;
    StatusBar1: TStatusBar;
    XMLDocument1: TXMLDocument;
    dsOrderM: TDataSource;
    mdOrderM: TRxMemoryData;
    Panel1: TPanel;
    Panel2: TPanel;
    DirListBox: TListBox;
    mdOrderD: TRxMemoryData;
    dsOrderD: TDataSource;
    Panel3: TPanel;
    Panel4: TPanel;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    mdOrderDFileName: TStringField;
    mdOrderDNom: TSmallintField;
    mdOrderDProduct: TStringField;
    mdOrderDKol: TStringField;
    mdOrderMFileName: TStringField;
    mdOrderMOrderNo: TStringField;
    mdOrderMDateOrder: TDateField;
    mdOrderMDateDeliv: TDateField;
    mdOrderMGlnSupplier: TStringField;
    mdOrderMGlnBuyer: TStringField;
    mdOrderMGlnPlace: TStringField;
    ADOConnection: TADOConnection;
    quWork: TADOQuery;
    mdOrderMPostNo: TSmallintField;
    mdOrderMPostName: TStringField;
    mdOrderDTovarNo: TSmallintField;
    mdOrderDNameTovar: TStringField;
    mdOrderDDescription: TStringField;
    mdOrderDArticul: TStringField;
    mdOrderMAddressNo: TSmallintField;
    mdOrderMAddress: TStringField;
    ActionList: TActionList;
    aLoadFile: TAction;
    ImageList1: TImageList;
    ToolBar1: TToolBar;
    tbLoad: TToolButton;
    ToolButton6: TToolButton;
    ToolButton8: TToolButton;
    tbDel: TToolButton;
    ToolButton2: TToolButton;
    aExit: TAction;
    spOrderM: TADOStoredProc;
    spGetPriceOutForPost: TADOStoredProc;
    spGetDayDelay: TADOStoredProc;
    aDel: TAction;
    spExiteDataOut: TADOStoredProc;
    spExiteDataOutRN: TAutoIncField;
    spExiteDataOutBarCode: TStringField;
    spExiteDataOutKol: TBCDField;
    spExiteDataOutKolZ: TBCDField;
    spExiteDataOutPriceWithOutNDS: TFloatField;
    spExiteDataOutTipNDSValue: TBCDField;
    spExiteDataOutArticle: TStringField;
    spExiteDataOutType: TSmallintField;
    spExiteDataOutPriceOut: TBCDField;
    quHostList: TADOQuery;
    quHostListHostNo: TSmallintField;
    quHostListHostName: TStringField;
    quHostListServer: TStringField;
    quHostListUserName: TStringField;
    quHostListPassword: TStringField;
    quHostListPort: TIntegerField;
    quHostListInputDir: TStringField;
    quHostListOutputDir: TStringField;
    quHostListInUse: TBooleanField;
    quHostListDefaultH: TBooleanField;
    quHostToSend: TADOQuery;
    quHostToSendHostname: TStringField;
    quHostToSendServer: TStringField;
    quHostToSendUserName: TStringField;
    quHostToSendPassword: TStringField;
    quHostToSendPort: TIntegerField;
    quHostToSendOutPutDir: TStringField;
    SaveDialog: TSaveDialog;
    spExiteDataOutNameTovar: TStringField;
    procedure IdFTP1WorkBegin(Sender: TObject; AWorkMode: TWorkMode;
      const AWorkCountMax: Integer);
    procedure IdFTP1WorkEnd(Sender: TObject; AWorkMode: TWorkMode);
    procedure mdOrderDFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure mdOrderMAfterScroll(DataSet: TDataSet);
    procedure aLoadFileExecute(Sender: TObject);
    procedure aExitExecute(Sender: TObject);
    procedure ToolButton6Click(Sender: TObject);
    procedure aDelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);

  private
    { Private declarations }
    TransferrignData: Boolean;
    CurRecord: string;
    SendMessageList: TStringList;
    procedure ChangeDir(DirName,HostName: String);
    procedure Download(Path:String; HostName:string; HostNo:string);
    procedure CreateFolders(PathOrdersSource,PathOrdersDest,PathDesadv:string);
//    procedure MoveAllFiles(PathSource,PathDest:string);
    procedure LoadFromXML(Path: string);
    procedure InsTovars(ZakazNo:integer);
    procedure CountingDelays(ZakazNo:integer);
    procedure MoveCurFile(FileName:string);
    procedure CreateDesadvFile(NaklNo:integer;SelfGLN:string; Mode: integer);
    procedure CreateOrdrspFile(NaklNo:integer;SelfGLN:string; Mode: integer);
    procedure CreateInvoiceFile(NaklNo:integer;SelfGLN:string);
    procedure CreateComdoc6File(NaklNo:integer;SelfGLN:string; Mode: integer);
    procedure SendFile(FileNameSource, FileNameDest, TipDocName: string;NaklNo:integer);

  public
    { Public declarations }
  end;

var
  fmExiteOrders: TfmExiteOrders;
  procedure ExiteOrders;
//  procedure ExiteDesadv(NaklNo:integer;SelfGLN: string);
//  procedure ExiteOrdrsp(NaklNo:Integer; SelfGln: string);
  procedure ExiteDocExport(ListNakl:TStringList; TipDoc: smallint);


//  procedure CreateDesadvFile(NaklNo:integer;SelfGLN:string);
  function Coder(Value:string):string;
  function IsNull(Arg1:variant; Arg2:variant):variant;

implementation

{$R *.dfm}
Uses
  IniFiles, DateUtils, StrUtils, Math, data,ExportMmo0;
const
 cPathOrdersSource='EDIOrders';
 cPathOrdersDest = 'EDIOrders\Archive';
 cPathDesadv='EDIDesadv';
var
 PathEdi:string;

procedure ExiteOrders;
begin
 fmExiteOrders:=TfmExiteOrders.Create(Application);
 try
//  fmExiteOrders.mdOrderD.Filter:='Nom = 2';
  fmExiteOrders.mdOrderD.Filtered:=true;

 fmExiteOrders.ShowModal;

 finally
 fmExiteOrders.mdOrderM.Close;
 fmExiteOrders.mdOrderD.Close;
 fmExiteOrders.xmlDocument1.Free;
 fmExiteOrders.Free;
 end;
end;

{procedure ExiteDesadv(NaklNo:integer; SelfGLN:string);
var
 Path: string;
 NaklNo1: integer;
begin
 if Trim(SelfGLN) = '' then
  begin
   Application.MessageBox('Не задан собственный код GLN!','Информация',MB_OK);
   exit;
  end;

 fmExiteOrders:=TfmExiteOrders.Create(Application);
 try
 fmExiteOrders.CreateFolders(cPathOrdersSource,cPathOrdersDest,cPathDesadv);

 NaklNo1:= NaklNo;
 Path:= ExtractFilePath(ParamStr(0))+cPathOrdersDest;
 fmExiteOrders.CreateDesadvFile(NaklNo1, SelfGLN);

 finally
 fmExiteOrders.xmlDocument1.Free;
 fmExiteOrders.Free;
 end;

end; }

{procedure ExiteOrdrsp(NaklNo:integer; SelfGLN:string);
var
 Path: string;
 NaklNo1: integer;
begin
 if Trim(SelfGLN) = '' then
  begin
   Application.MessageBox('Не задан собственный код GLN!','Информация',MB_OK);
   exit;
  end;

 fmExiteOrders:=TfmExiteOrders.Create(Application);
 try
 fmExiteOrders.CreateFolders(cPathOrdersSource,cPathOrdersDest,cPathDesadv);

 NaklNo1:= NaklNo;
 Path:= ExtractFilePath(ParamStr(0))+cPathOrdersDest;
 fmExiteOrders.CreateOrdrspFile(NaklNo1, SelfGLN);

 finally
 fmExiteOrders.xmlDocument1.Free;
 fmExiteOrders.Free;
 end;

end;  }


procedure TfmExiteOrders.IdFTP1WorkBegin(Sender: TObject; AWorkMode: TWorkMode;
  const AWorkCountMax: Integer);
begin
  TransferrignData := true;
end;

procedure TfmExiteOrders.IdFTP1WorkEnd(Sender: TObject; AWorkMode: TWorkMode);
begin
  TransferrignData := false;
end;

procedure TfmExiteOrders.ChangeDir(DirName,HostName: String);
Var
  LS: TStringList;
  formDateTime: string;
begin
  LS := TStringList.Create;
  try
    IdFTP1.ChangeDir(DirName);
    IdFTP1.TransferType := ftBinary;//ftASCII;

//    DirListBox.Items.Clear;
    IdFTP1.List(LS);
//    DirListBox.Items.Assign(LS);
//    if DirListBox.Items.Count > 0 then
//      if AnsiPos('total', DirListBox.Items[0]) > 0 then DirListBox.Items.Delete(0);
    DateTimeToString(formDateTime,'dd.mm.yyyy hh:mm:ss.zzz',Now) ;
    DirListBox.Items.Add('');
    DirListBox.Items.Add('Чтение файлов с FTP-сервера: ['+HostName+'] '+ formDateTime);
    DirListBox.Items.Add('************ в папке  на сервере '+IntToStr(IdFTP1.DirectoryListing.Count)+' файлов');
  finally
    LS.Free;
  end;
end;


procedure TfmExiteOrders.Download(Path:string; HostName:string; HostNo:string);
Var
  Name, NewName: String;
  i: integer;
begin
  if not IdFTP1.Connected then exit;

  for i:=0 to IdFTP1.DirectoryListing.Count -1 do
   begin
    Name := IdFTP1.DirectoryListing.Items[i].FileName;
    NewName := ChangeFileExt(Name, '')+'_'+HostNo + ExtractFileExt(Name)   ;
    if IdFTP1.DirectoryListing.Items[i].ItemType = ditDirectory then continue;
    try
     IdFTP1.TransferType := ftBinary;
     IdFTP1.Get(Name, Path+'\'+NewName, false, true);
     IdFTP1.Delete(Name);
     DirListBox.Items.Add('Файл '+NewName+' перемещен с FTP-сервера ['+HostName+'] в локальный каталог');

    except
     on E : Exception do begin
      DirListBox.Items.Add('Ошибка загрузки файлов c FTP ['+HostName+']: '+E.Message);
      ShowMessage('Ошибка загрузки файлов c FTP ['+HostName+']: '+E.Message);
     end;
    end;
   end;

end;

procedure   TfmExiteOrders.CreateFolders(PathOrdersSource,PathOrdersDest, PathDesadv:string);
begin
// if not DirectoryExists(ExtractFilePath(ParamStr(0))+'EDI') then
//   CreateDirectory(PChar(ExtractFilePath(ParamStr(0))+'EDI'),nil);

// showMessage(PathEdi+PathOrdersSource);
 if not DirectoryExists(PathEdi+PathOrdersSource) then
   CreateDirectory(PChar(PathEdi+PathOrdersSource),nil);

 if not DirectoryExists(PathEdi+PathOrdersDest) then
   CreateDirectory(PChar(PathEdi+PathOrdersDest),nil);

 if not DirectoryExists(PathEdi+PathDesadv) then
   CreateDirectory(PChar(PathEdi+PathDesadv),nil);

 end;

{procedure TfmExiteOrders.MoveAllFiles(PathSource, PathDest: string);
var
  iIndex: Integer;
  SearchRec: TSearchRec;
  sFileName, dFileName,PathSource1: string;
begin
  PathSource1 := ExtractFilePath(ParamStr(0))+PathSource + '\*.*';
  iIndex := FindFirst(PathSource1, faAnyFile, SearchRec);

  while iIndex = 0 do
  begin
    if SearchRec.Attr <> faDirectory then
     begin
      sFileName := ExtractFileDir(PathSource1)+'\'+SearchRec.name;
      dFileName := ExtractFilePath(ParamStr(0))+PathDest +'\'+SearchRec.name;
      MoveFile(PAnsiChar(sFileName),PAnsiChar(dFileName));
     end;
    iIndex := FindNext(SearchRec);
  end;

  FindClose(SearchRec);
end;   }

procedure TfmExiteOrders.CreateDesadvFile(NaklNo:integer; SelfGLN: string; Mode: integer);
var
// ServerIni: TIniFile;
 XML: IXMLDocument;
 RootNode, HeadNode,CurNode,PacNode,PosNode: IXMLNode;
 formatDate, formatDateOrder,DateTimeFile, FileName, FileName2: string;
 count: smallint;
 OldDateSeparator, OldDecimalSeparator: char;
 OldShortDateFormat: string;
 GLNPost, GLNAddress: string;

// EdiOrderNumber, GLNPost, GLNAddress: string;
begin
 OldDateSeparator:= SysUtils.DateSeparator;
 OldDecimalSeparator:=SysUtils.DecimalSeparator;
 OldShortDateFormat:=SysUtils.ShortDateFormat;

 try
 DateSeparator:='-';
 DecimalSeparator:='.';
 ShortDateFormat := 'yyyy-mm-dd';

 XML := NewXMLDocument;
 XML.Encoding := 'utf-8';
 XML.Options:= [doNodeAutoIndent];
 RootNode := XML.AddChild('DESADV');

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT NaklR.Nom,NaklR.DateNakl, OrderM.EdiOrderNumber, OrderM.EdiOrderDate, RTRIM(LTRIM(ISNULL(Post.GLNPost,''''))) GLNPost, RTRIM(LTRIM(ISNULL(AddressPost.GLNAddress,''''))) GLNAddress '+
                'FROM NaklR left outer join OrderM on NaklR.OrderNo = OrderM.NaklNo, Post, AddressPost  '+
                'WHERE NaklR.PostNo = Post.PostNo '+
                ' and  NaklR.AddressNo = AddressPost.AddressNo'+
                ' and  Post.PostNo = AddressPost.PostNo'+
                ' and  NaklR.NaklNo = :NaklNo');
 quWork.Parameters.FindParam('NaklNo').Value:= NaklNo;
 quWork.Open;
 if quWork.RecordCount > 0 then  begin
{  if quWork.FieldValues['EdiOrderNumber'] = null then   begin
   Application.MessageBox('Отсутствует номер заказа покупателя!','Информация',MB_OK);
   exit;
  end; }
  if quWork.FieldValues['GLNAddress'] = '' then begin
//   Application.MessageBox('Отсутствует GLN номер точки доставки!','Информация',MB_OK);
   SendMessageList.Add('Уведомление по накладной '+IntToStr(NaklNo)+' не сформировано. Отсутствует GLN номер точки доставки!');
   exit;
   end
  else
   GLNAddress:=quWork.FieldValues['GLNAddress'];

  GLNPost:=quWork.FieldValues['GLNPost'];
  if (GLNPost = '') then GLNPost:= quWork.FieldValues['GLNAddress'];

  CurNode:=RootNode.AddChild('NUMBER');
  CurNode.Text:= quWork.FieldValues['Nom'];
  CurNode:=RootNode.AddChild('DATE');
  DateTimeToString(formatDate,'yyyy-mm-dd', quWork.FieldValues['DateNakl']);
  CurNode.Text:=formatDate;
  CurNode:=RootNode.AddChild('DELIVERYDATE');
  CurNode.Text:=formatDate;
  CurNode:=RootNode.AddChild('ORDERNUMBER');
  if quWork.FieldValues['EdiOrderNumber'] = null then
   CurNode.Text:= 'NotOrder'
  else
   CurNode.Text:= quWork.FieldValues['EdiOrderNumber'];
  CurNode:=RootNode.AddChild('ORDERDATE');
  if quWork.FieldValues['EdiOrderNumber'] = null then begin
   CurNode.Text:=formatDate;
  end
  else begin
   DateTimeToString(formatDateOrder,'yyyy-mm-dd', quWork.FieldValues['EdiOrderDate']);
   CurNode.Text:= formatDateOrder;
  end;
  CurNode:=RootNode.AddChild('DELIVERYNOTENUMBER');
  CurNode.Text:= quWork.FieldValues['Nom'];
  CurNode:=RootNode.AddChild('DELIVERYNOTEDATE');
  CurNode.Text:= formatDate;

  HeadNode:=RootNode.AddChild('HEAD');
  CurNode:=HeadNode.AddChild('SUPPLIER');
  CurNode.Text:= SelfGLN;
  CurNode:=HeadNode.AddChild('BUYER');
  CurNode.Text:= GLNPost ;
  CurNode:=HeadNode.AddChild('DELIVERYPLACE');
  CurNode.Text:= quWork.FieldValues['GLNAddress'];
  CurNode:=HeadNode.AddChild('SENDER');
  CurNode.Text:= SelfGLN;
  CurNode:=HeadNode.AddChild('RECIPIENT');
  CurNode.Text:= GLNPost;

  PacNode:= HeadNode.AddChild('PACKINGSEQUENCE');
  CurNode:= PacNode.AddChild('HIERARCHICALID');
  CurNode.Text:='1';


{  quWork.SQL.Add('SELECT MAX(RasNo) RN,LTRIM(RTRIM(Tovar.BarCode)) BarCode,CONVERT(Decimal(18,3),SUM(Kol)) Kol, '+
                '       cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as float) PriceWithOutNDS, TipNDS.TipNDSValue '+
                'FROM  Rashod,Tovar, TipNDS '+
                'WHERE NaklNo= :NaklNo  and  Tovar.TovarNo = Rashod.TovarNo and Rashod.TipNDS = TipNDS.TipNDS '+
                'GROUP BY Tovar.BarCode, Rashod.PriceOut,TipNDS.TipNDSValue  ORDER BY RN');
  quWork.Parameters.FindParam('NaklNo').Value:= NaklNo;}

  spExiteDataOut.Close;
  spExiteDataOut.Parameters.FindParam('@NaklNo').Value:=  NaklNo;
  spExiteDataOut.Parameters.FindParam('@Tip').Value:=  1;

  spExiteDataOut.Open;
  if spExiteDataOut.RecordCount > 0 then begin
   spExiteDataOut.First;
   count:=0;
   while not spExiteDataOut.Eof do begin
    inc(count);
    PosNode:= PacNode.AddChild('POSITION');
    CurNode:= PosNode.AddChild('POSITIONNUMBER');
    CurNode.Text:= IntToStr(count);
    CurNode:= PosNode.AddChild('PRODUCT');
    CurNode.Text:= spExiteDataOut.FieldValues['BarCode'];
    CurNode:= PosNode.AddChild('DESCRIPTION');
    CurNode.Text:= spExiteDataOut.FieldValues['NameTovar'];
    CurNode:= PosNode.AddChild('PRODUCTIDBUYER');
    CurNode.Text:= spExiteDataOut.FieldValues['Article'];
    CurNode:= PosNode.AddChild('DELIVEREDQUANTITY');
    CurNode.Text:= FormatFloat('0.###',spExiteDataOut.FieldValues['Kol']);
    CurNode:= PosNode.AddChild('ORDEREDQUANTITY');
    CurNode.Text:= FormatFloat('0.###',spExiteDataOut.FieldValues['KolZ']);
    CurNode:= PosNode.AddChild('PRICE');
    CurNode.Text:= FormatFloat('0.##########',spExiteDataOut.FieldValues['PriceWithOutNDS']);
    CurNode:= PosNode.AddChild('TAXRATE');
    CurNode.Text:= FormatFloat('0.##',spExiteDataOut.FieldValues['TipNDSValue']);
    spExiteDataOut.Next;
   end;
  end;

 end;
 DateTimeToString(DateTimeFile,'yyyymmddhhmmss', Now);
 FileName:= PathEdi+cPathDesadv +'\desadv_'+DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
 FileName2:='desadv_'+DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
 XML.SaveToFile(FileName);
 //////////////////////////////////////////////////////////////////////
 if Mode = 0 then
  SendFile(FileName,FileName2,'Уведомление об отгрузке',NaklNo);

 if Mode = 1 then
  begin
    SaveDialog.FileName:= DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
    if SaveDialog.Execute then
     begin
      XML.SaveToFile(SaveDialog.FileName);
      SendMessageList.Add('Файл '+SaveDialog.FileName+' успешно записан на диск');
     end;
  end;
 ////////////////////////////////////////////////////////////////////////

 finally
 DateSeparator:=OldDateSeparator;
 DecimalSeparator:=OldDecimalSeparator;
 ShortDateFormat:=OldShortDateFormat;
 spExiteDataOut.Close;
 end;
end;


procedure TfmExiteOrders.LoadFromXML(Path: string) ;
var
  mainNode: IXMLNode;
  nodes, nodesHead, nodesPosition, nodesDes: IXMLNodeList;
  i: integer;
  iIndex: Integer;
  SearchRec: TSearchRec;
  PathSource,SelfGLN: string;
  PostNo:integer;
  ErrorLoadFile:boolean;
  OldDateSeparator{, OldDecimalSeparator}: char;
  OldShortDateFormat: string;
//  TmpStr1,TmpStr2: string;

begin

 OldDateSeparator:= SysUtils.DateSeparator;
// OldDecimalSeparator:=SysUtils.DecimalSeparator;
 OldShortDateFormat:=SysUtils.ShortDateFormat;

 try
 dmDataModule.quGetPost.Close;
 dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:= dmDataModule.FirmNo;
 dmDataModule.quGetPost.Open;
 SelfGLN:=dmDataModule.quGetPost.FieldByName('GLNPost').AsString;
 dmDataModule.quGetPost.Close;

 mdOrderM.Close;
 mdOrderD.Close;
 mdOrderM.Open;
 mdOrderD.Open;

 ADOConnection.Open;
 quWork.Close;
 quWork.SQL.Clear;

 DateSeparator:='-';
// DecimalSeparator:='.';
 ShortDateFormat := 'yyyy-mm-dd';

 PathSource := Path + '\*.*';
 iIndex := FindFirst(PathSource, faAnyFile, SearchRec);
 DirListBox.Items.Add('');

 while iIndex = 0 do
 begin
   if SearchRec.Attr <> faDirectory then
    begin  // if SearchRec.Attr <> faDirectory
//     ShowMessage(ExtractFilePath(ParamStr(0))+Path+'\'+SearchRec.name);
     try
     ErrorLoadFile:=false;
     XMLDocument1.LoadFromFile(Path+'\'+SearchRec.name);
     except
      on E : Exception do begin
       ShowMessage('Ошибка загрузки файла XML : '+SearchRec.name+chr(13) +E.Message+ chr(13)+' Файл не будет загружен');
       MoveCurFile(SearchRec.name);
       ErrorLoadFile:=true;
      end;
     end;

     try
     if ErrorLoadFile = false then begin // if ErrorLoadFile
         XMLDocument1.Active:=true;
         mainNode := xmlDocument1.DocumentElement;
         nodes := mainNode.ChildNodes;
         nodesHead:=nodes.Get(nodes.IndexOf('HEAD')).ChildNodes;
         if  nodesHead.Get(nodesHead.IndexOf('SUPPLIER')).NodeValue <> SelfGLn then
          Raise EBadGLN.Create('Файл игнорирован: '+SearchRec.Name+'. '+'Не соответствует код GLN поставщика.');
         if ((nodes.IndexOf('DOCUMENTNAME') < 0) or (nodes.Get(nodes.IndexOf('DOCUMENTNAME')).NodeValue <> 220)) then
          Raise ENotOrder.Create('Файл игнорирован: '+SearchRec.Name+'. '+'Формат файла не соответствует заказу покупателя.');

       // begin  // блок 123
         mdOrderM.Append;
         mdOrderMFileName.asString:=ExtractFileName(SearchRec.name);                                  // имя файла
         mdOrderMOrderNo.AsString:= nodes.Get(nodes.IndexOf('NUMBER')).NodeValue;                     // номер заказа
         mdOrderMDateOrder.AsDateTime:= StrToDate(nodes.Get(nodes.IndexOf('DATE')).NodeValue);        // дата заказа
         mdOrderMDateDeliv.AsDateTime:= StrToDate(nodes.Get(nodes.IndexOf('DELIVERYDATE')).NodeValue);// дата поставки

        // nodesHead:=nodes.Get(nodes.IndexOf('HEAD')).ChildNodes;

         mdOrderMGlnSupplier.AsString:= IsNull(nodesHead.Get(nodesHead.IndexOf('SUPPLIER')).NodeValue,''); // GLN поставщика
         mdOrderMGlnBuyer.AsString   := IsNull(nodesHead.Get(nodesHead.IndexOf('BUYER')).NodeValue,'');    // GLN покупателя
         mdOrderMGlnPlace.AsString   := IsNull(nodesHead.Get(nodesHead.IndexOf('DELIVERYPLACE')).NodeValue,''); // GLN места доставки

         quWork.Close;
         quWork.Parameters.Clear;
         quWork.SQL.Clear;
         quWork.SQL.Add('SELECT Post.PostNo, Name, AddressNo, AddressPost.Address, ISNULL(GLNAddress,'''') GLNAddress '
                      + 'FROM Post left outer join AddressPost on Post.PostNo = AddressPost.PostNo '
                      + 'WHERE  LTRIM(RTRIM(GLNPost)) = :GLNPost');

         quWork.Parameters.FindParam('GLNPost').Value:= nodesHead.Get(nodesHead.IndexOf('BUYER')).NodeValue;
         quWork.Open;
         PostNo:=0;
         if quWork.RecordCount > 0 then
          begin
           PostNo:=  quWork.FieldValues['PostNo'];
           mdOrderMPostNo.AsInteger:=quWork.FieldValues['PostNo'];
           mdOrderMPostName.AsString:=quWork.FieldValues['Name'];
           quWork.First;
           while not quWork.Eof do
            begin
             if quWork.FieldValues['GLNAddress'] = nodesHead.Get(nodesHead.IndexOf('DELIVERYPLACE')).NodeValue then
              begin
               mdOrderMAddressNo.AsInteger:= quWork.FieldValues['AddressNo'];
               mdOrderMAddress.AsString:= quWork.FieldValues['Address'];
              end;
             quWork.Next;
            end;
          end
         else  // GLN-номер выдается только на адреса клиента, у самого клиента GLN-номера нет
          begin
            quWork.Close;
            quWork.Parameters.Clear;
            quWork.SQL.Clear;
            quWork.SQL.Add('SELECT Post.PostNo, Name, AddressNo, AddressPost.Address, ISNULL(GLNAddress,'''') GLNAddress '
                         + 'FROM Post left outer join AddressPost on Post.PostNo = AddressPost.PostNo '
                         + 'WHERE  LTRIM(RTRIM(GLNAddress)) = :GLNPost');
            quWork.Parameters.FindParam('GLNPost').Value:= nodesHead.Get(nodesHead.IndexOf('BUYER')).NodeValue;
            quWork.Open;
            PostNo:=0;
            if quWork.RecordCount > 0 then   begin
             quWork.First;
             PostNo:=  quWork.FieldValues['PostNo'];
             mdOrderMPostNo.AsInteger:=quWork.FieldValues['PostNo'];
             mdOrderMPostName.AsString:=quWork.FieldValues['Name'];
             mdOrderMAddressNo.AsInteger:= quWork.FieldValues['AddressNo'];
             mdOrderMAddress.AsString:= quWork.FieldValues['Address'];
            end;
          end;
         // Товары
         For i := 0 To nodesHead.Count -1 Do
          begin
           try
   //        DirListBox.Items.Add(nodesHead.Get(i).NodeName);
             if (nodesHead.Get(i).NodeName = 'POSITION') then
              begin
               nodesPosition:=nodesHead.Get(i).ChildNodes;
               mdOrderD.Append;

               mdOrderDFileName.AsString:= ExtractFileName(SearchRec.name);

               if nodesPosition.IndexOf('POSITIONNUMBER') >= 0   then
                mdOrderDNom.AsString:=IsNull(nodesPosition.Get(nodesPosition.IndexOf('POSITIONNUMBER')).NodeValue,'');

               if nodesPosition.IndexOf('PRODUCT') >= 0 then
                mdOrderDProduct.AsString:=IsNull(nodesPosition.Get(nodesPosition.IndexOf('PRODUCT')).NodeValue,'');

               if nodesPosition.IndexOf('ORDEREDQUANTITY') >= 0 then
                mdOrderDKol.AsString:=IsNull(nodesPosition.Get(nodesPosition.IndexOf('ORDEREDQUANTITY')).NodeValue,'');

               if nodesPosition.IndexOf('PRODUCTIDBUYER') >= 0 then
                 mdOrderDArticul.AsString:=IsNull(nodesPosition.Get(nodesPosition.IndexOf('PRODUCTIDBUYER')).NodeValue,'');

               quWork.Close;
               quWork.Parameters.Clear;
               quWork.SQL.Clear;
               quWork.SQL.Add('SELECT distinct Tovar.TovarNo, NameTovar '+
                              'FROM Tovar left outer join BarCodeAdd on Tovar.TovarNo = BarCodeAdd.TovarNo '+
                              'WHERE Tovar.BarCode=:BarCode1 or BarCodeAdd.BarCode=:BarCode2 ');
               quWork.Parameters.FindParam('BarCode1').Value:= mdOrderDProduct.AsString;//nodesPosition.Get(nodesPosition.IndexOf('PRODUCT')).NodeValue;
               quWork.Parameters.FindParam('BarCode2').Value:= mdOrderDProduct.AsString;//nodesPosition.Get(nodesPosition.IndexOf('PRODUCT')).NodeValue;
               quWork.Open;
               if quWork.RecordCount > 0 then    // позиция по штрих-коду найдена
                begin
                 mdOrderDTovarNo.AsInteger:=quWork.FieldValues['TovarNo'];
                 mdOrderDNameTovar.AsString:=quWork.FieldValues['NameTovar'];
                 // запись артикула покупателя (если есть) в таблицу TovarArticle (артикулов покупателей)
                 if (mdOrderDArticul.AsString <> '') and (PostNo > 0 ) then
                  begin
                   quWork.Close;
                   quWork.Parameters.Clear;
                   quWork.SQL.Clear;
                   quWork.SQL.Add('SELECT Article FROM TovarArticle WHERE PostNo= :PostNo and TovarNo= :TovarNo');
                   quWork.Parameters.FindParam('PostNo').Value:= PostNo;
                   quWork.Parameters.FindParam('TovarNo').Value:= mdOrderDTovarNo.AsInteger;
                   quWork.Open;
                   if (quWork.RecordCount >0)  then // артикул уже существует
                     begin
                     if (quWork.FieldValues['Article'] <> mdOrderDArticul.AsString) then //и не равен новому из файла
                      begin
                       quWork.Close;
                       quWork.Parameters.Clear;
                       quWork.SQL.Clear;
                       quWork.SQL.Add('UPDATE TovarArticle SET Article= :Article WHERE PostNo= :PostNo and TovarNo= :TovarNo');
                       quWork.Parameters.FindParam('PostNo').Value:= PostNo;
                       quWork.Parameters.FindParam('TovarNo').Value:= mdOrderDTovarNo.AsInteger;
                       quWork.Parameters.FindParam('Article').Value:= mdOrderDArticul.AsString;
                       quWork.ExecSQL;
                      end;
                     end
                   else // добавить новый артикул
                    begin
                     quWork.Close;
                     quWork.Parameters.Clear;
                     quWork.SQL.Clear;
                     quWork.SQL.Add('INSERT INTO TovarArticle (TovarNo,PostNo,Article) VALUES(:TovarNo,:PostNo,:Article)');
                     quWork.Parameters.FindParam('PostNo').Value:= PostNo;
                     quWork.Parameters.FindParam('TovarNo').Value:= mdOrderDTovarNo.AsInteger;
                     quWork.Parameters.FindParam('Article').Value:= mdOrderDArticul.AsString;
                     quWork.ExecSQL;
                    end;
                  end;
                end
               else                              // попытка поиска позиции по артикулу покупателя
                begin
                 if (mdOrderDArticul.AsString <> '') and (PostNo > 0)  then  // если существует соответствующее поле в XML
                  begin
                   quWork.Close;
                   quWork.Parameters.Clear;
                   quWork.SQL.Clear;
                   quWork.SQL.Add('SELECT Top 1 Tovar.TovarNo, NameTovar FROM Tovar, TovarArticle TA '+
                                  'WHERE Tovar.TovarNo = TA.TovarNo and TA.PostNo = :PostNo and TA.Article = :Article ');
                   quWork.Parameters.FindParam('Article').Value:= mdOrderDArticul.AsString;//nodesPosition.Get(nodesPosition.IndexOf('PRODUCTIDBUYER')).NodeValue;
                   quWork.Parameters.FindParam('PostNo').Value:= PostNo;
                   quWork.Open;
                   if quWork.RecordCount > 0 then    // позиция по артикулу покупателя найдена
                    begin
                     mdOrderDTovarNo.AsInteger:=quWork.FieldValues['TovarNo'];
                     mdOrderDNameTovar.AsString:=quWork.FieldValues['NameTovar'];
                    end
                  end
                end;

               if (nodesPosition.IndexOf('CHARACTERISTIC')) >= 0 then      // описание продукта у покупателя
                begin
                 nodesDes:=nodesPosition.Get(nodesPosition.IndexOf('CHARACTERISTIC')).ChildNodes;
                 if (nodesDes.IndexOf('DESCRIPTION')) >= 0 then
                  mdOrderDDescription.AsString:=IsNull(nodesDes.Get(nodesDes.IndexOf('DESCRIPTION')).NodeValue,'');
                end;

       //        if (nodesPosition.IndexOf('BUYERPARTNUMBER')) >= 0 then    // артикул покупателя
       //         mdOrderDArticul.AsString:= nodesPosition.Get(nodesPosition.IndexOf('BUYERPARTNUMBER')).NodeValue;

               mdOrderD.Post;
              end;
            except
             //mdOrderD.Cancel;
            end; // except
          end; // For


         mdOrderM.Post;
         DirListBox.Items.Add('Загружен файл с локального каталога: '+SearchRec.Name);
       // end; //123
         // ShowMessage(IntToStr(nodesHead.IndexOf('POSITION')));
        //    ShowMessage(nodes.Get(nodesHead.IndexOf('DELIVERYPLACE')).NodeName);
        //  ShowMessage(nodes.Get(i).NodeValue);

     end; // end if ErrorLoadFile
     except
      on E : EBadGLN   do DirListBox.Items.Add(E.Message) ;
      on E : ENotOrder do DirListBox.Items.Add(E.Message) ;
      on E : Exception do
        begin
         ShowMessage('Ошибка преобразования файла XML : '+SearchRec.name+chr(13) +E.Message);
         DirListBox.Items.Add('Ошибка загрузки файла с локального каталога: '+SearchRec.Name);
        end;
     end; // except

    end;  // if SearchRec.Attr <> faDirectory
   iIndex := FindNext(SearchRec);
 end;

 FindClose(SearchRec);
 mdOrderM.First;
 fmExiteOrders.ActiveControl:=DBGrid1;

 finally
 DateSeparator:=OldDateSeparator;
// DecimalSeparator:=OldDecimalSeparator;
 ShortDateFormat:=OldShortDateFormat;
 xmlDocument1.Active :=False;
 quWork.Close;
 ADOConnection.Close;
 end;
end;



procedure TfmExiteOrders.mdOrderDFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept:= (DataSet.FieldByName('FileName').AsString = CurRecord);
end;

procedure TfmExiteOrders.mdOrderMAfterScroll(DataSet: TDataSet);
begin
 CurRecord:= mdOrderM.Fields[0].AsString;
 mdOrderD.Refresh;
 
end;

procedure TfmExiteOrders.aLoadFileExecute(Sender: TObject);
begin
 try
 tbLoad.Enabled := false;
 ADOConnection.Open;
 quHostList.Close;
 quHostList.Open;
 Self.CreateFolders(cPathOrdersSource,cPathOrdersDest,cPathDesadv);
 while not  quHostList.Eof do      // цикл по всем возможным ftp-серверам с заказами
  begin
      try
      if IdFTP1.Connected then try
        if TransferrignData then IdFTP1.Abort;
        IdFTP1.Quit;
      finally
      //    DirectoryListBox.Items.Clear;
      end
      else with IdFTP1 do try
        Username := quHostListUserName.AsString;
        Password := quHostListPassword.AsString;
        Host     := quHostListServer.AsString;
        Port     := quHostListPort.AsInteger;
        Passive  := True;
        Connect;

        Self.ChangeDir(quHostListInputDir.AsString, quHostListHostName.AsString);    // чтение папки с заказами в каталоге на ftp
      except
       on E : Exception do  begin
        DirListBox.Items.Add('Ошибка подключения: '+E.Message);
        ShowMessage('Ошибка подключения: '+E.Message);
       end;
      end;

      Self.Download(PathEdi+cPathOrdersSource, quHostListHostName.AsString,quHostListHostNo.AsString ); // загрузка файлов с ftp-сервера на сетевую шару
      finally
      IdFtp1.Quit;
      end;

      quHostList.Next;
  end; //while
 Self.LoadFromXML(PathEdi+cPathOrdersSource);     // загрузка заказов из файлов, находящихся на сетевой шаре, в грид !!!!!!!!!!!!!!

 finally
 DirListBox.TopIndex:= DirListBox.Items.Count-1;
 tbLoad.Enabled := true;
 quHostList.Close;
 ADOConnection.Close;
 end;

end;



procedure TfmExiteOrders.aExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmExiteOrders.ToolButton6Click(Sender: TObject);
var
 i, ZakazNo, SotrudNo:integer;
begin
 try
 mdOrderD.DisableControls;
 mdOrderM.DisableControls;

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT TovarNo FROM Tovar WHERE TovarNo=-1 ');
 quWork.Open;
 if quWork.RecordCount = 0 then  begin
  quWork.Close;
  quWork.SQL.Clear;
  quWork.SQL.Add('INSERT INTO Tovar(TovarNo,NameTovar,Tip,BarCode,TipNDS) VALUES(-1,''ПРЕДОПЛАТА'',1,''ПРЕДОПЛАТА'',1)') ;
  quWork.ExecSQL;
 end;
 quWork.Close;

 if mdOrderM.RecordCount = 0 then exit;
 mdOrderM.First;
 for i:=0 to mdOrderM.RecordCount-1 do
  begin
   if (mdOrderMPostNo.AsInteger = 0) or (mdOrderMAddressNo.AsInteger =0) then
    begin
     DirListBox.Items.Add('Файл '+mdOrderMFileName.AsString+ ': Нет соответствия покупателя и(или) адреса покупателя');
     mdOrderM.Next;
     continue;
    end;

   quWork.Close;
   quWork.SQL.Clear;
   quWork.SQL.Add('SELECT OrderM.NaklNo, ISNULL(NaklR.NaklNo,0) NaklRNo '+
                  'FROM OrderM left Outer join NaklR on NaklR.OrderNo = OrderM.NaklNo '+
                  'WHERE OrderM.PostNo= :PostNo and EdiOrderNumber= :EdiOrderNumber  and DATEDIFF(year,OrderM.DateNakl,:DateOrder)=0');
   quWork.Parameters.FindParam('PostNo').Value:= mdOrderMPostNo.AsString;
   quWork.Parameters.FindParam('DateOrder').Value:=mdOrderMDateOrder.AsDateTime;
   quWork.Parameters.FindParam('EdiOrderNumber').Value:=mdOrderMOrderNo.AsString;
   quWork.Open;
   if quWork.RecordCount > 0 then  begin // заказ уже существует
     quWork.First;
     if quWork.FieldValues['NaklRNo'] =0 then begin  // из заказа еще не сформирована расходная накладная
       // обновление некоторых полей заказа
       ZakaZNo:= quWork.FieldValues['NaklNo'];
       quWork.Close;
       quWork.SQL.Clear;
       quWork.SQL.Add('UPDATE OrderM SET IsReady=0, DateNakl= :DateNakl, EdiOrderDate= :EdiOrderDate, AddressNo= :AddressNo WHERE NaklNo= :NaklNo');
       quWork.Parameters.FindParam('DateNakl').Value:= mdOrderMDateDeliv.AsDateTime;
       quWork.Parameters.FindParam('EdiOrderDate').Value:= mdOrderMDateOrder.AsDateTime;
       quWork.Parameters.FindParam('AddressNo').Value:=mdOrderMAddressNo.AsInteger;
       quWork.Parameters.FindParam('NaklNo').Value:=ZakazNo;
       quWork.ExecSQL;

       //удаление всех товаров из заказа
       quWork.Close;
       quWork.SQL.Clear;
       quWork.SQL.Add('DELETE FROM OrderD WHERE NaklNo= :NaklNo');
       quWork.Parameters.FindParam('NaklNo').Value:=ZakazNo;
       quWork.ExecSQL;

       //добавление товаров в заказ
       InsTovars(ZakazNo);
       //рассчитать отсрочки
       CountingDelays(ZakazNo);

       DirListBox.Items.Add('Заказ из файла '+mdOrderMFileName.AsString+ ' уже существует в системе (код заказа '+IntToStr(ZakazNo)+'). Заказ обновлен.')
     end
     else
      DirListBox.Items.Add('Заказ из файла '+mdOrderMFileName.AsString+ ' уже существует в системе (код заказа '+IntToStr(quWork.FieldValues['NaklNo'])+') и из него уже сформирована накладная (код накладной  '+IntToStr(quWork.FieldValues['NaklRNo'])+')');
   end //1
   else   // нужно создавать новый заказ
    begin
     // определение агента
     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('SELECT Top 1 SotrudNo FROM AddressPostToSotrud '+
                    'WHERE PostNo = :PostNo and AddressNo = :AddressNo '+
                    'ORDER BY SotrudNo ');
     quWork.Parameters.FindParam('PostNo').Value:= mdOrderMPostNo.AsInteger ;
     quWork.Parameters.FindParam('AddressNo').Value:=mdOrderMAddressNo.AsInteger;
     quWork.Open;
     if quWork.RecordCount > 0 then
      SotrudNo:= quWork.FieldValues['SotrudNo']
     else
      SotrudNo:= 0;

     // создаем заказ
     spOrderM.Close;
     spOrderM.Parameters.FindParam('@DateInsert').Value:= Date;
     spOrderM.Parameters.FindParam('@PostNo').Value    := mdOrderMPostNo.AsInteger;
     spOrderM.Parameters.FindParam('@AddressNo').Value := mdOrderMAddressNo.AsInteger;
     spOrderM.Parameters.FindParam('@Buh').Value       := 2;
     spOrderM.Parameters.FindParam('@Tara').Value      := 1;
     spOrderM.Parameters.FindParam('@SotrudNo').Value  := SotrudNo;
     spOrderM.Parameters.FindParam('@TipNo').Value     := 4; // заказы из EDI
     spOrderM.Open;
     ZakazNo:=spOrderM.FieldValues['ZakazNo'];

     quWork.Close;
     quWork.SQL.Clear;
     quWork.SQL.Add('UPDATE OrderM SET EdiOrderNumber=:EdiOrderNumber,DateNakl=:DateNakl,EdiOrderDate=:EdiOrderDate WHERE NaklNo=:NaklNo');
     quWork.Parameters.FindParam('EdiOrderNumber').Value:=mdOrderMOrderNo.AsString;
     quWork.Parameters.FindParam('EdiOrderDate').Value:= mdOrderMDateOrder.AsDateTime;
     quWork.Parameters.FindParam('DateNakl').Value:= mdOrderMDateDeliv.AsDateTime;
     quWork.Parameters.FindParam('NaklNo').Value:= ZakazNo;
     quWork.ExecSQL;

     //добавление товаров в заказ
     InsTovars(ZakazNo);

     //рассчитать отсрочки
     CountingDelays(ZakazNo);

     DirListBox.Items.Add('Заказ из файла '+mdOrderMFileName.AsString+ ' создан. Код заказа ('+IntToStr(ZakazNo)+')')  ;

    end;

   // перемещение XML-файла с заказом в архивную папку
   MoveCurFile(mdOrderMFileName.asString);
   //
   mdOrderM.Next;
  end;
  finally
  DirListBox.TopIndex:= DirListBox.Items.Count-1;
  mdOrderD.EnableControls;
  mdOrderM.EnableControls;
  quWork.Close;
  spOrderM.Close;
  spGetPriceOutForPost.Close;
  spGetDayDelay.Close;
  end;
end;

procedure TfmExiteOrders.MoveCurFile(FileName:string);
var
 sFileName, dFileName:string;
begin
 sFileName := PathEdi+'\'+cPathOrdersSource+'\'+FileName;
 dFileName := PathEdi+'\'+cPathOrdersDest +'\'+FileName;
 if not FileExists(dFileName) then
  MoveFile(PAnsiChar(sFileName),PAnsiChar(dFileName))
 else
  DeleteFile(sFileName);
end;

procedure TfmExiteOrders.InsTovars(ZakazNo:integer);
var
 TovarTip, ColnPrice, TovarNo,Count: integer;
 pOut, sOut: double;
 TmpStr1, TmpStr2:string;

begin
  try
  mdOrderD.First;
  count:=1;
  while not mdOrderD.Eof do
  begin
   if (mdOrderDFileName.AsString = CurRecord) and (mdOrderDKol.AsString <> '') then
    begin
     try
         if mdOrderDTovarNo.AsInteger > 0 then
          begin
           // определяем цены
           spGetPriceOutForPost.Close;
           spGetPriceOutForPost.Parameters.FindParam('@PostNo').Value:=  mdOrderMPostNo.AsInteger;
           spGetPriceOutForPost.Parameters.FindParam('@TovarNo').Value:= mdOrderDTovarNo.AsInteger;
           spGetPriceOutForPost.Open;
           pOut:= spGetPriceOutForPost.FieldValues['PriceOut'];
           sOut:= spGetPriceOutForPost.FieldValues['SurPrice'];
           TovarTip:=spGetPriceOutForPost.FieldValues['Tip'];
           ColnPrice:= spGetPriceOutForPost.FieldValues['ColnPrice'];
          end
         else
          begin
           pOut:=0;
           sOut:=0;
           TovarTip:=1;
           ColnPrice:=1;
          end;

         if mdOrderDTovarNo.AsInteger > 0 then TovarNo := mdOrderDTovarNo.AsInteger
         else TovarNo := -1;
         quWork.Close;
         quWork.SQL.Clear;
         quWork.SQL.Add('INSERT	INTO OrderD	'+
                        '(NaklNo,RasNo,Kol,KolB,KolToNakl,KolToNaklB,TovarNo,TovarTip,ColnPrice,PriceOut,SurPrice) '+
                        'VALUES '+
                        '(:NaklNo,:RasNo,:Kol,:KolB,:KolToNakl,:KolToNaklB,:TovarNo,:TovarTip,:ColnPrice,:PriceOut,:SurPrice)');
         quWork.Parameters.FindParam('NaklNo').Value    := ZakazNo;
         quWork.Parameters.FindParam('RasNo').Value     := Count;

       //  ShowMessage(SysUtils.DecimalSeparator);
         TmpStr1:=AnsiReplaceStr(mdOrderDKol.AsString, '.', SysUtils.DecimalSeparator);
         TmpStr2:=AnsiReplaceStr(TmpStr1, ',', SysUtils.DecimalSeparator);
         quWork.Parameters.FindParam('Kol').Value       := TmpStr2; //mdOrderDKol.AsCurrency;
         quWork.Parameters.FindParam('KolB').Value      := 0;
         quWork.Parameters.FindParam('KolToNakl').Value := TmpStr2; //mdOrderDKol.AsCurrency;
         quWork.Parameters.FindParam('KolToNaklB').Value:= 0;
         quWork.Parameters.FindParam('TovarNo').Value   := TovarNo;
         quWork.Parameters.FindParam('TovarTip').Value  := TovarTip;
         quWork.Parameters.FindParam('ColnPrice').Value := ColnPrice;
         quWork.Parameters.FindParam('PriceOut').Value  := pOut;
         quWork.Parameters.FindParam('SurPrice').Value  := sOut;
         quWork.ExecSQL;

         inc(Count);
     except
     end;
    end;
   mdOrderD.Next;
  end;

  finally
  quWork.Close;
  spGetPriceOutForPost.Close;
  end;
end;

procedure TfmExiteOrders.CountingDelays(ZakazNo:integer);
var
 DayDelayBank, DayDelayKassa: integer;
begin
 try
 spGetDayDelay.Close;
 spGetDayDelay.Parameters.FindParam('@Tip').Value   := 2;
 spGetDayDelay.Parameters.FindParam('@NaklNo').Value:= ZakazNo;
 spGetDayDelay.Open;
 if spGetDayDelay.FieldValues['DayDelayBank'] = null then
  DayDelayBank:=0
 else
  DayDelayBank:= spGetDayDelay.FieldValues['DayDelayBank'];
 if spGetDayDelay.FieldValues['DayDelayKASSA'] = null then
  DayDelayKASSA:=0
 else
  DayDelayKASSA:= spGetDayDelay.FieldValues['DayDelayKASSA'];

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('update OrderM set IsReady=1, DateOpl1=:DateOplBank, DateOpl2=:DateOplKASSA where NaklNo=:NaklNo');
 quWork.Parameters.FindParam('DateOplBank').Value:= IncDay( mdOrderMDateDeliv.AsDateTime,DayDelayBank) ;
 quWork.Parameters.FindParam('DateOplKASSA').Value:= IncDay( mdOrderMDateDeliv.AsDateTime,DayDelayKASSA) ;
 quWork.Parameters.FindParam('NaklNo').Value:= ZakazNo;
 quWork.ExecSQL;

 finally
 quWork.Close;
 spGetDayDelay.Close;
 end;
end;

procedure TfmExiteOrders.aDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
  begin
   if mdOrderMDateDeliv.AsDateTime >= Date then
    begin
     Application.MessageBox('Удалить заказ с датой доставки больше или равной текущей нельзя!','Информация',MB_OK);
     exit;
    end;
   DirListBox.Items.Add('Удален файл '+mdOrderMFileName.AsString)  ;
   MoveCurFile(mdOrderMFileName.asString);
   mdOrderM.Delete;

  end;
end;

procedure TfmExiteOrders.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
 formDateTime: string;
 f: Textfile;
 i:integer;
begin
 try
 DateTimeToString(formDateTime,'dd.mm.yyyy hh:mm:ss.zzz',Now) ;
 DirListBox.Items.Add('Завершение сеанса работы: '+ formDateTime+chr(10)+chr(13));
 AssignFile(f, PathEdi+'edi.log') ;
 if FileExists(PathEdi+'edi.log') then
  Append(f)
 else
   ReWrite(f);
 for i:=0 to DirListBox.Items.count-1 do
  writeln(f,DirListBox.Items[i]);
 finally
 CloseFile(f);
 end;
end;

procedure TfmExiteOrders.FormCreate(Sender: TObject);
var
 Ini:TIniFile;
 formDateTime: string;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 ADOConnection.DefaultDatabase := Ini.ReadString('Options','AliasName','NS');

 ADOConnection.ConnectionString :='Provider=SQLOLEDB.1;Password='+GetGP+';Persist Security Info=True;User ID='+GetGL+';'+
 'Initial Catalog='+Ini.ReadString('Options','AliasName','NS')+';Data Source='+Ini.ReadString('Options','Server','XEON');

 PathEdi:= Ini.ReadString('Options','PathEdi','');
 Ini.Free;
 if (PathEdi = '') then PathEdi:= ExtractFilePath(ParamStr(0))
 else
  if (RightStr(PathEdi,1) <> '\') then
     PathEdi:=PathEdi+'\';

 DateTimeToString(formDateTime,'dd.mm.yyyy hh:mm:ss.zzz',Now) ;
 DirListBox.Items.Add('Начало сеанса работы: '+ formDateTime);
end;

function Coder(Value:string):string;
var i:integer;
begin
 Result:='';
 for i:=1 to length(Value) do
  Result:=Result+Chr(Ord(Value[i]) xor $A5);
end;

procedure TfmExiteOrders.CreateOrdrspFile(NaklNo:integer; SelfGLN: string; Mode: integer);
var
// ServerIni: TIniFile;
 XML: IXMLDocument;
 RootNode, HeadNode,CurNode,PosNode: IXMLNode;
 formatDate, formatDateOrder,DateTimeFile, FileName, FileName2: string;
 count: smallint;
 OldDateSeparator, OldDecimalSeparator: char;
 OldShortDateFormat: string;
 GLNPost,GLNAddress: string;

// EdiOrderNumber, GLNPost, GLNAddress: string;
begin
 OldDateSeparator:= SysUtils.DateSeparator;
 OldDecimalSeparator:=SysUtils.DecimalSeparator;
 OldShortDateFormat:=SysUtils.ShortDateFormat;

 try
 DateSeparator:='-';
 DecimalSeparator:='.';
 ShortDateFormat := 'yyyy-mm-dd';

 XML := NewXMLDocument;
 XML.Encoding := 'utf-8';
 XML.Options:= [doNodeAutoIndent];
 RootNode := XML.AddChild('ORDRSP');

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT NaklR.Nom,NaklR.DateNakl, OrderM.EdiOrderNumber, OrderM.EdiOrderDate, RTRIM(LTRIM(ISNULL(Post.GLNPost,''''))) GLNPost, RTRIM(LTRIM(ISNULL(AddressPost.GLNAddress,''''))) GLNAddress '+
                'FROM NaklR left outer join OrderM on NaklR.OrderNo = OrderM.NaklNo, Post, AddressPost  '+
                'WHERE NaklR.PostNo = Post.PostNo '+
                ' and  NaklR.AddressNo = AddressPost.AddressNo'+
                ' and  Post.PostNo = AddressPost.PostNo'+
                ' and  NaklR.NaklNo = :NaklNo');
 quWork.Parameters.FindParam('NaklNo').Value:= NaklNo;
 quWork.Open;
 if quWork.RecordCount > 0 then  begin
{  if quWork.FieldValues['EdiOrderNumber'] = null then   begin
   Application.MessageBox('Отсутствует номер заказа покупателя!','Информация',MB_OK);
   exit;
  end; }

  if quWork.FieldValues['GLNAddress'] = '' then begin
//   Application.MessageBox('Отсутствует GLN номер точки доставки!','Информация',MB_OK+MB_ICONERROR);
   SendMessageList.Add('Подтверждение заказа по накладной '+IntToStr(NaklNo)+' не сформировано. Отсутствует GLN номер точки доставки!');
   exit;
   end
  else
   GLNAddress:= quWork.FieldValues['GLNAddress'];

  GLNPost:=quWork.FieldValues['GLNPost'];
  if (GLNPost = '') then GLNPost:= quWork.FieldValues['GLNAddress'];

  CurNode:=RootNode.AddChild('NUMBER');
  CurNode.Text:= quWork.FieldValues['Nom'];
  CurNode:=RootNode.AddChild('DATE');
  DateTimeToString(formatDate,'yyyy-mm-dd', quWork.FieldValues['DateNakl']);
  CurNode.Text:=formatDate;
  CurNode:=RootNode.AddChild('DELIVERYDATE');
  CurNode.Text:=formatDate;
  CurNode:=RootNode.AddChild('ORDERNUMBER');
  if quWork.FieldValues['EdiOrderNumber'] = null then
   CurNode.Text:= 'NotOrder'
  else
   CurNode.Text:= quWork.FieldValues['EdiOrderNumber'];
  CurNode:=RootNode.AddChild('ORDERDATE');
  if quWork.FieldValues['EdiOrderNumber'] = null then begin
   CurNode.Text:=formatDate;
  end
  else begin
   DateTimeToString(formatDateOrder,'yyyy-mm-dd', quWork.FieldValues['EdiOrderDate']);
   CurNode.Text:= formatDateOrder;
  end;
{  CurNode:=RootNode.AddChild('DELIVERYNOTENUMBER');
  CurNode.Text:= quWork.FieldValues['Nom'];
  CurNode:=RootNode.AddChild('DELIVERYNOTEDATE');
  CurNode.Text:= formatDate;}

  HeadNode:=RootNode.AddChild('HEAD');
  CurNode:=HeadNode.AddChild('SUPPLIER');
  CurNode.Text:= SelfGLN;
  CurNode:=HeadNode.AddChild('BUYER');
  CurNode.Text:= GLNPost;
  CurNode:=HeadNode.AddChild('DELIVERYPLACE');
  CurNode.Text:= quWork.FieldValues['GLNAddress'];
  CurNode:=HeadNode.AddChild('SENDER');
  CurNode.Text:= SelfGLN;
  CurNode:=HeadNode.AddChild('RECIPIENT');
  CurNode.Text:= GLNPost;

 { PacNode:= HeadNode.AddChild('PACKINGSEQUENCE');
  CurNode:= PacNode.AddChild('HIERARCHICALID');
  CurNode.Text:='1';}

  spExiteDataOut.Close;
  spExiteDataOut.Parameters.FindParam('@NaklNo').Value:=  NaklNo;
  spExiteDataOut.Parameters.FindParam('@Tip').Value:=  2;
  spExiteDataOut.Open;

  if spExiteDataOut.RecordCount > 0 then begin
   spExiteDataOut.First;
   count:=0;
   while not spExiteDataOut.Eof do begin
    inc(count);
    PosNode:= HeadNode.AddChild('POSITION');
    CurNode:= PosNode.AddChild('POSITIONNUMBER');
    CurNode.Text:= IntToStr(count);
    CurNode:= PosNode.AddChild('PRODUCT');
    CurNode.Text:= spExiteDataOut.FieldValues['BarCode'];
    CurNode:= PosNode.AddChild('DESCRIPTION');
    CurNode.Text:= spExiteDataOut.FieldValues['NameTovar'];
    CurNode:= PosNode.AddChild('PRODUCTIDBUYER');
    CurNode.Text:= spExiteDataOut.FieldValues['Article'];
    CurNode:= PosNode.AddChild('PRODUCTTYPE');
    CurNode.Text:= spExiteDataOut.FieldValues['Type'];
    CurNode:= PosNode.AddChild('ORDEREDQUANTITY');
    CurNode.Text:= FormatFloat('0.###',spExiteDataOut.FieldValues['KolZ']);
    CurNode:= PosNode.AddChild('ACCEPTEDQUANTITY');
    CurNode.Text:= FormatFloat('0.###',spExiteDataOut.FieldValues['Kol']);
    CurNode:= PosNode.AddChild('PRICE');
    CurNode.Text:= FormatFloat('0.##',spExiteDataOut.FieldValues['PriceWithOutNDS']);
    CurNode:= PosNode.AddChild('PRICEWITHVAT');
    CurNode.Text:= FormatFloat('0.##',spExiteDataOut.FieldValues['PriceOut']);
//    CurNode:= PosNode.AddChild('VAT');
//    CurNode.Text:= FormatFloat('0.##',quWork.FieldValues['TipNDSValue']);
    spExiteDataOut.Next;
   end;
  end;

 end;
 DateTimeToString(DateTimeFile,'yyyymmddhhmmss', Now);
 FileName:= PathEdi+cPathDesadv +'\ordrsp_'+DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
 FileName2:='ordrsp_'+DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
 XML.SaveToFile(FileName);
 //////////////////////////////////////////////////////////////////////
 if Mode = 0 then
  SendFile(FileName,FileName2,'Подтверждение заказа',NaklNo);

 if Mode = 1 then
  begin
    SaveDialog.FileName:= DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
    if SaveDialog.Execute then
     begin
      XML.SaveToFile(SaveDialog.FileName);
      SendMessageList.Add('Файл '+SaveDialog.FileName+' успешно записан на диск');
     end;
  end;
 ////////////////////////////////////////////////////////////////////////

 finally
 DateSeparator:=OldDateSeparator;
 DecimalSeparator:=OldDecimalSeparator;
 ShortDateFormat:=OldShortDateFormat;
 spExiteDataOut.Close;
 end;
end;

procedure ExiteDocExport(ListNakl:TStringList;  TipDoc: smallint);
var
 Path: string;
 NaklNo1,i: integer;
 SelfGLN:string;
begin
 dmDataModule.quGetPost.Close;
 dmDataModule.quGetPost.ParamByName('PostNo').AsInteger:= dmDataModule.FirmNo;
 dmDataModule.quGetPost.Open;
 SelfGLN:=dmDataModule.quGetPost.FieldByName('GLNPost').AsString;
 dmDataModule.quGetPost.Close;

 if Trim(SelfGLN) = '' then
  begin
   Application.MessageBox('Не задан собственный код GLN!','Информация',MB_OK);
   exit;
  end;

 fmExiteOrders:=TfmExiteOrders.Create(Application);
 try
 fmExiteOrders.CreateFolders(cPathOrdersSource,cPathOrdersDest,cPathDesadv);
 Path:= ExtractFilePath(ParamStr(0))+cPathOrdersDest;
 fmExiteOrders.SendMessageList:=TStringList.Create;
 Screen.Cursor:=crHourGlass;

 for i:=0 to ListNakl.Count-1 do
   begin
     NaklNo1:= StrToInt(ListNakl[i]);
     case TipDoc of
      1: fmExiteOrders.CreateDesadvFile(NaklNo1, SelfGLN, 0);  // с отправкой на ftp
      2: fmExiteOrders.CreateOrdrspFile(NaklNo1, SelfGLN, 0);  // с отправкой на ftp
      3: fmExiteOrders.CreateInvoiceFile(NaklNo1, SelfGLN);
      4: fmExiteOrders.CreateDesadvFile(NaklNo1, SelfGLN, 1);  // с сохраненеим в файл
      5: fmExiteOrders.CreateComdoc6File(NaklNo1, SelfGLN, 0);  // с отправкой на ftp
      6: fmExiteOrders.CreateComdoc6File(NaklNo1, SelfGLN, 1);  // с сохраненеим в файл
      7: fmExiteOrders.CreateOrdrspFile(NaklNo1, SelfGLN, 1);   // с сохраненеим в файл
     end;
   end;
 Screen.Cursor:=crDefault;
 ViewList(fmExiteOrders.SendMessageList);
 finally
 Screen.Cursor:=crDefault;
 fmExiteOrders.SendMessageList.Free;
 fmExiteOrders.xmlDocument1.Free;
 fmExiteOrders.Free;
 end;

end;

procedure TfmExiteOrders.CreateInvoiceFile(NaklNo:integer; SelfGLN: string);
var
// ServerIni: TIniFile;
 XML: IXMLDocument;
 RootNode, HeadNode,CurNode,PosNode,TaxNode: IXMLNode;
 formatDate, formatDateOrder,DateTimeFile, FileName, FileName2: string;
 count: smallint;
 OldDateSeparator, OldDecimalSeparator: char;
 OldShortDateFormat: string;
 GLNPost,GLNAddress: string;
 SummaNDS,SummaNakl, SummaWithOutNDS :double;
 TipNDSValue:currency;
// EdiOrderNumber, GLNPost, GLNAddress: string;
begin
 OldDateSeparator:= SysUtils.DateSeparator;
 OldDecimalSeparator:=SysUtils.DecimalSeparator;
 OldShortDateFormat:=SysUtils.ShortDateFormat;

 try
 DateSeparator:='-';
 DecimalSeparator:='.';
 ShortDateFormat := 'yyyy-mm-dd';

 XML := NewXMLDocument;
 XML.Encoding := 'utf-8';
 XML.Options:= [doNodeAutoIndent];
 RootNode := XML.AddChild('INVOICE');

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT NaklR.Nom,NaklR.DateNakl, OrderM.EdiOrderNumber, OrderM.EdiOrderDate, RTRIM(LTRIM(ISNULL(Post.GLNPost,''''))) GLNPost, RTRIM(LTRIM(ISNULL(AddressPost.GLNAddress,''''))) GLNAddress '+
                'FROM NaklR left outer join OrderM on NaklR.OrderNo = OrderM.NaklNo, Post, AddressPost  '+
                'WHERE NaklR.PostNo = Post.PostNo '+
                ' and  NaklR.AddressNo = AddressPost.AddressNo'+
                ' and  Post.PostNo = AddressPost.PostNo'+
                ' and  NaklR.NaklNo = :NaklNo');
 quWork.Parameters.FindParam('NaklNo').Value:= NaklNo;
 quWork.Open;
 if quWork.RecordCount > 0 then  begin
{  if quWork.FieldValues['EdiOrderNumber'] = null then   begin
   Application.MessageBox('Отсутствует номер заказа покупателя!','Информация',MB_OK);
   exit;
  end; }
  if quWork.FieldValues['GLNAddress'] = '' then begin
//   Application.MessageBox('Отсутствует GLN номер точки доставки!','Информация',MB_OK);
   SendMessageList.Add('Счет по накладной '+IntToStr(NaklNo)+' не сформирован. Отсутствует GLN номер точки доставки!');
   exit;
   end
  else
  GLNAddress:= quWork.FieldValues['GLNAddress'];

  GLNPost:=quWork.FieldValues['GLNPost'];
  if (GLNPost = '') then GLNPost:= quWork.FieldValues['GLNAddress'];

  CurNode:=RootNode.AddChild('DOCUMENTNAME');
  CurNode.Text:= '380';
  CurNode:=RootNode.AddChild('NUMBER');
  CurNode.Text:= quWork.FieldValues['Nom'];
  CurNode:=RootNode.AddChild('DATE');
  DateTimeToString(formatDate,'yyyy-mm-dd', Date());
  CurNode.Text:=formatDate;
  CurNode:=RootNode.AddChild('DELIVERYDATE');
  DateTimeToString(formatDate,'yyyy-mm-dd', quWork.FieldValues['DateNakl']);
  CurNode.Text:=formatDate;
  CurNode:=RootNode.AddChild('CURRENCY');
  CurNode.Text:= 'грн';
  CurNode:=RootNode.AddChild('ORDERNUMBER');
  if quWork.FieldValues['EdiOrderNumber'] = null then
   CurNode.Text:= 'NotOrder'
  else
   CurNode.Text:= quWork.FieldValues['EdiOrderNumber'];
  CurNode:=RootNode.AddChild('ORDERDATE');
  if quWork.FieldValues['EdiOrderNumber'] = null then begin
   CurNode.Text:=formatDate;
  end
  else begin
   DateTimeToString(formatDateOrder,'yyyy-mm-dd', quWork.FieldValues['EdiOrderDate']);
   CurNode.Text:= formatDateOrder;
  end;
  CurNode:=RootNode.AddChild('DELIVERYNOTENUMBER');
  CurNode.Text:= quWork.FieldValues['Nom'];
  CurNode:=RootNode.AddChild('DELIVERYNOTEDATE');
  CurNode.Text:= formatDate;
  //---------------------------------
  SummaNDS:=0;
  SummaNakl:=0;

  spExiteDataOut.Close;
  spExiteDataOut.Parameters.FindParam('@NaklNo').Value:=  NaklNo;
  spExiteDataOut.Parameters.FindParam('@Tip').Value:=  1;
  spExiteDataOut.Open;
  spExiteDataOut.First;
  TipNDSValue:=spExiteDataOutTipNDSValue.AsCurrency;
  while not spExiteDataOut.Eof do
   begin
    SummaNDS:=SummaNDS+(spExiteDataOutKol.AsFloat*(spExiteDataOutPriceOut.AsFloat-spExiteDataOutPriceWithOutNDS.AsFloat));
    SummaNakl:=SummaNakl+spExiteDataOutKol.AsFloat*spExiteDataOutPriceOut.AsFloat;
    spExiteDataOut.Next;
   end;
  SummaNakl:=RoundTo(SummaNakl +0.00000001,-2);
  SummaNds :=RoundTo(SummaNDS,-2);
  SummaWithOutNDS:=RoundTo(SummaNakl+0.00000001,-2)-RoundTo(SummaNDS,-2);

  //---------------------------------
  CurNode:=RootNode.AddChild('GOODSTOTALAMOUNT');
  CurNode.Text:= FloatToStr(SummaWithOutNDS);
  CurNode:=RootNode.AddChild('POSITIONSAMOUNT');
  CurNode.Text:= FloatToStr(SummaWithOutNDS);
  CurNode:=RootNode.AddChild('VATSUM');
  CurNode.Text:= FloatToStr(SummaNDS);
  CurNode:=RootNode.AddChild('INVOICETOTALAMOUNT');
  CurNode.Text:= FloatToStr(SummaNakl);
  CurNode:=RootNode.AddChild('TAXABLEAMOUNT');
  CurNode.Text:= FloatToStr(SummaWithOutNDS);
  CurNode:=RootNode.AddChild('VAT');
  CurNode.Text:= FloatToStr(TipNDSValue);

  HeadNode:=RootNode.AddChild('HEAD');
  CurNode:=HeadNode.AddChild('SUPPLIER');
  CurNode.Text:= SelfGLN;
  CurNode:=HeadNode.AddChild('BUYER');
  CurNode.Text:= GLNPost ;
  CurNode:=HeadNode.AddChild('DELIVERYPLACE');
  CurNode.Text:= quWork.FieldValues['GLNAddress'];
  CurNode:=HeadNode.AddChild('SENDER');
  CurNode.Text:= SelfGLN;
  CurNode:=HeadNode.AddChild('RECIPIENT');
  CurNode.Text:= GLNPost;

  if spExiteDataOut.RecordCount > 0 then begin
   spExiteDataOut.First;
   count:=0;
   while not spExiteDataOut.Eof do begin
    inc(count);
    PosNode:= HeadNode.AddChild('POSITION');
    CurNode:= PosNode.AddChild('POSITIONNUMBER');
    CurNode.Text:= IntToStr(count);
    CurNode:= PosNode.AddChild('PRODUCT');
    CurNode.Text:= spExiteDataOut.FieldValues['BarCode'];
    CurNode:= PosNode.AddChild('PRODUCTIDBUYER');
    CurNode.Text:= spExiteDataOut.FieldValues['Article'];
    CurNode:= PosNode.AddChild('INVOICEDQUANTITY');
    CurNode.Text:= FormatFloat('0.###',spExiteDataOut.FieldValues['Kol']);
    CurNode:= PosNode.AddChild('UNITPRICE');
    CurNode.Text:= FormatFloat('0.##########',spExiteDataOut.FieldValues['PriceWithOutNDS']);
    CurNode:= PosNode.AddChild('AMOUNT');
    CurNode.Text:= FormatFloat('0.##########',spExiteDataOut.FieldValues['PriceWithOutNDS']* spExiteDataOutKol.AsFloat);

    TaxNode:= PosNode.AddChild('TAX');
    CurNode:= TaxNode.AddChild('FUNCTION');
    CurNode.Text:= '7';
    CurNode:= TaxNode.AddChild('TAXTYPECODE');
    CurNode.Text:= 'НДС';
    CurNode:= TaxNode.AddChild('TAXRATE');
    CurNode.Text:= FormatFloat('0.##',spExiteDataOut.FieldValues['TipNDSValue']);
    CurNode:= TaxNode.AddChild('TAXAMOUNT');
    CurNode.Text:= FormatFloat('0.##########',spExiteDataOutKol.AsFloat * (spExiteDataOutPriceOut.AsFloat - spExiteDataOut.FieldValues['PriceWithOutNDS']));
    CurNode:= TaxNode.AddChild('CATEGORY');
    CurNode.Text:= 'S';

    spExiteDataOut.Next;
   end;
  end;

 end;
 DateTimeToString(DateTimeFile,'yyyymmddhhmmss', Now);
 FileName:= PathEdi+cPathDesadv +'\invoice_'+DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
 FileName2:='invoice_'+DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
 XML.SaveToFile(FileName);
 //////////////////////////////////////////////////////////////////////
 SendFile(FileName,FileName2,'Счет',NaklNo);
 ////////////////////////////////////////////////////////////////////////

 finally
 DateSeparator:=OldDateSeparator;
 DecimalSeparator:=OldDecimalSeparator;
 ShortDateFormat:=OldShortDateFormat;
 spExiteDataOut.Close;
 end;
end;

procedure TfmExiteOrders.SendFile(FileNameSource, FileNameDest, TipDocName: string;NaklNo:integer );
begin
  if IdFTP1.Connected then
   try
    if TransferrignData then
     IdFTP1.Abort;
    IdFTP1.Quit;   
   finally
//    DirectoryListBox.Items.Clear;
   end;

  with IdFTP1 do try
    quHostToSend.Close;
    quHostToSend.Parameters.FindParam('NaklNo').Value:= NaklNo;
    quHostToSend.Open;
    if quHostToSend.RecordCount = 0 then
     begin
      //Application.MessageBox('Не задан сервер для отправки файлов по партнеру','Ошибка!',MB_OK+MB_ICONERROR);
      SendMessageList.Add('Накладная '+IntToStr(NaklNo)+'. '+TipDocName+' не отправлен(о). Не задан сервер для отправки файлов по партнеру');
      quHostToSend.Close;
      exit;
     end;

    UserName := quHostToSendUserName.AsString;
    Password := quHostToSendPassword.AsString;
    Host     := quHostToSendServer.AsString;
    Port     := quHostToSendPort.AsInteger;
    Passive  := True;
    Connect;
    ChangeDir(quHostToSendOutPutDir.AsString);
    quHostToSend.Close;
    Put(FileNameSource,FileNameDest,false);
//    Application.MessageBox(PChar(TipDocName+' успешно отправлен(о)'),'Статус передачи',MB_OK+MB_ICONINFORMATION);
    SendMessageList.Add('Расходная накладная '+IntToStr(NaklNo)+'. '+TipDocName+' успешно отправлена')
  except
   on E : Exception do
//    ShowMessage('Ошибка подключения или передачи файла: '+E.Message);
    SendMessageList.Add('Накладная '+IntToStr(NaklNo)+' .Ошибка подключения или передачи файла');
  end;

end;

function IsNull(Arg1:variant; Arg2:variant):variant;
begin
  if Arg1 <> null then
   Result:=Arg1
  else
   Result:=Arg2;
end;

procedure TfmExiteOrders.CreateComdoc6File(NaklNo:integer; SelfGLN: string; Mode: integer);
var
// ServerIni: TIniFile;
 XML: IXMLDocument;
 RootNode, HeadNode,CurNode,PacNode,PosNode: IXMLNode;
 formatDate, formatDateOrder,DateTimeFile, FileName, FileName2: string;
 count: smallint;
 OldDateSeparator, OldDecimalSeparator: char;
 OldShortDateFormat: string;
 GLNPost, GLNAddress: string;

// EdiOrderNumber, GLNPost, GLNAddress: string;
begin
 OldDateSeparator:= SysUtils.DateSeparator;
 OldDecimalSeparator:=SysUtils.DecimalSeparator;
 OldShortDateFormat:=SysUtils.ShortDateFormat;

 try
 DateSeparator:='-';
 DecimalSeparator:='.';
 ShortDateFormat := 'yyyy-mm-dd';

 XML := NewXMLDocument;
 XML.Encoding := 'utf-8';
 XML.Options:= [doNodeAutoIndent];
 RootNode := XML.AddChild('ЕлектроннийДокумент');

 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('SELECT NaklR.Nom,NaklR.DateNakl, OrderM.EdiOrderNumber, OrderM.EdiOrderDate, RTRIM(LTRIM(ISNULL(Post.GLNPost,''''))) GLNPost, RTRIM(LTRIM(ISNULL(AddressPost.GLNAddress,''''))) GLNAddress '+
                'FROM NaklR left outer join OrderM on NaklR.OrderNo = OrderM.NaklNo, Post, AddressPost  '+
                'WHERE NaklR.PostNo = Post.PostNo '+
                ' and  NaklR.AddressNo = AddressPost.AddressNo'+
                ' and  Post.PostNo = AddressPost.PostNo'+
                ' and  NaklR.NaklNo = :NaklNo');
 quWork.Parameters.FindParam('NaklNo').Value:= NaklNo;
 quWork.Open;
 if quWork.RecordCount > 0 then  begin
{  if quWork.FieldValues['EdiOrderNumber'] = null then   begin
   Application.MessageBox('Отсутствует номер заказа покупателя!','Информация',MB_OK);
   exit;
  end; }
  if quWork.FieldValues['GLNAddress'] = '' then begin
//   Application.MessageBox('Отсутствует GLN номер точки доставки!','Информация',MB_OK);
   SendMessageList.Add('Уведомление по накладной '+IntToStr(NaklNo)+' не сформировано. Отсутствует GLN номер точки доставки!');
   exit;
   end
  else
   GLNAddress:=quWork.FieldValues['GLNAddress'];

  GLNPost:=quWork.FieldValues['GLNPost'];
  if (GLNPost = '') then GLNPost:= quWork.FieldValues['GLNAddress'];

  HeadNode:=RootNode.AddChild('Заголовок');
  CurNode:=HeadNode.AddChild('НомерДокументу');
  CurNode.Text:= quWork.FieldValues['Nom'];
  CurNode:=HeadNode.AddChild('ДатаДокументу');
  DateTimeToString(formatDate,'yyyy-mm-dd', quWork.FieldValues['DateNakl']);
  //CurNode.Text:=formatDate;
  //CurNode:=HeadNode.AddChild('DELIVERYDATE');
  CurNode.Text:=formatDate;
  CurNode:=HeadNode.AddChild('НомерЗамовлення');
  if quWork.FieldValues['EdiOrderNumber'] = null then
   CurNode.Text:= 'NotOrder'
  else
   CurNode.Text:= quWork.FieldValues['EdiOrderNumber'];
  CurNode:=HeadNode.AddChild('ДатаЗамовлення');
  if quWork.FieldValues['EdiOrderNumber'] = null then begin
   CurNode.Text:=formatDate;
  end
  else begin
   DateTimeToString(formatDateOrder,'yyyy-mm-dd', quWork.FieldValues['EdiOrderDate']);
   CurNode.Text:= formatDateOrder;
  end;
  CurNode:=HeadNode.AddChild('ТипДокументу');
  CurNode.Text:='Видаткова накладна';
  CurNode:=HeadNode.AddChild('КодТипуДокументу');
  CurNode.Text:='006';
 end;

  //CurNode:=HeadNode.AddChild('DELIVERYNOTENUMBER');
 // CurNode.Text:= quWork.FieldValues['Nom'];
 // CurNode:=HeadNode.AddChild('DELIVERYNOTEDATE');
 // CurNode.Text:= formatDate;
 {
  HeadNode:=RootNode.AddChild('HEAD');
  CurNode:=HeadNode.AddChild('SUPPLIER');
  CurNode.Text:= SelfGLN;
  CurNode:=HeadNode.AddChild('BUYER');
  CurNode.Text:= GLNPost ;
  CurNode:=HeadNode.AddChild('DELIVERYPLACE');
  CurNode.Text:= quWork.FieldValues['GLNAddress'];
  CurNode:=HeadNode.AddChild('SENDER');
  CurNode.Text:= SelfGLN;
  CurNode:=HeadNode.AddChild('RECIPIENT');
  CurNode.Text:= GLNPost;

  PacNode:= HeadNode.AddChild('PACKINGSEQUENCE');
  CurNode:= PacNode.AddChild('HIERARCHICALID');
  CurNode.Text:='1';

   }
{  quWork.SQL.Add('SELECT MAX(RasNo) RN,LTRIM(RTRIM(Tovar.BarCode)) BarCode,CONVERT(Decimal(18,3),SUM(Kol)) Kol, '+
                '       cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as float) PriceWithOutNDS, TipNDS.TipNDSValue '+
                'FROM  Rashod,Tovar, TipNDS '+
                'WHERE NaklNo= :NaklNo  and  Tovar.TovarNo = Rashod.TovarNo and Rashod.TipNDS = TipNDS.TipNDS '+
                'GROUP BY Tovar.BarCode, Rashod.PriceOut,TipNDS.TipNDSValue  ORDER BY RN');
  quWork.Parameters.FindParam('NaklNo').Value:= NaklNo;}
  {
  spExiteDataOut.Close;
  spExiteDataOut.Parameters.FindParam('@NaklNo').Value:=  NaklNo;
  spExiteDataOut.Parameters.FindParam('@Tip').Value:=  1;

  spExiteDataOut.Open;
  if spExiteDataOut.RecordCount > 0 then begin
   spExiteDataOut.First;
   count:=0;
   while not spExiteDataOut.Eof do begin
    inc(count);
    PosNode:= PacNode.AddChild('POSITION');
    CurNode:= PosNode.AddChild('POSITIONNUMBER');
    CurNode.Text:= IntToStr(count);
    CurNode:= PosNode.AddChild('PRODUCT');
    CurNode.Text:= spExiteDataOut.FieldValues['BarCode'];
    CurNode:= PosNode.AddChild('PRODUCTIDBUYER');
    CurNode.Text:= spExiteDataOut.FieldValues['Article'];
    CurNode:= PosNode.AddChild('DELIVEREDQUANTITY');
    CurNode.Text:= FormatFloat('0.###',spExiteDataOut.FieldValues['Kol']);
    CurNode:= PosNode.AddChild('ORDEREDQUANTITY');
    CurNode.Text:= FormatFloat('0.###',spExiteDataOut.FieldValues['KolZ']);
    CurNode:= PosNode.AddChild('PRICE');
    CurNode.Text:= FormatFloat('0.##########',spExiteDataOut.FieldValues['PriceWithOutNDS']);
    CurNode:= PosNode.AddChild('TAXRATE');
    CurNode.Text:= FormatFloat('0.##',spExiteDataOut.FieldValues['TipNDSValue']);
    spExiteDataOut.Next;
   end;
  end;

 end; }
 DateTimeToString(DateTimeFile,'yyyymmddhhmmss', Now);
 FileName:= PathEdi+cPathDesadv +'\COMDOC_'+DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
 FileName2:='COMDOC_'+DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
 XML.SaveToFile(FileName);
 //////////////////////////////////////////////////////////////////////
 if Mode = 0 then
  SendFile(FileName,FileName2,'Расходная накладная',NaklNo);

 if Mode = 1 then
  begin
    SaveDialog.FileName:= DateTimeFile+'_'+IntToStr(NaklNo)+'_'+GLNAddress+'.xml';
    if SaveDialog.Execute then
     begin
      XML.SaveToFile(SaveDialog.FileName);
      SendMessageList.Add('Файл '+SaveDialog.FileName+' успешно записан на диск');
     end;
  end;
 ////////////////////////////////////////////////////////////////////////

 finally
 DateSeparator:=OldDateSeparator;
 DecimalSeparator:=OldDecimalSeparator;
 ShortDateFormat:=OldShortDateFormat;
 spExiteDataOut.Close;
 end;
end;


end.
