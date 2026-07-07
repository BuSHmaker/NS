unit SaveToFilial0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Gauges, ActnList, ComCtrls, ToolWin,
  ADODB, ZipMstr, Data0, RxQuery, xmldom, XMLIntf, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdFTP, msxmldom, XMLDoc;

type
  TFTPHost=record
     UserName  : string;
     Password  : string;
     Host      : string;
     Port      : integer;
  end;

  TfmSaveToFilial = class(TForm)
    Label1: TLabel;
    Memo1: TMemo;
    quInsertDemandM: TQuery;
    quExistsDemand: TQuery;
    ActionList1: TActionList;
    acTest: TAction;
    acLoad: TAction;
    acExit: TAction;
    acEMail: TAction;
    Action5: TAction;
    Action6: TAction;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    CoolBar2: TCoolBar;
    ProgressBar: TProgressBar;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    quInsertDemandD: TQuery;
    quADODemand: TADOQuery;
    ZipMaster1: TZipMaster;
    quContract1: TQuery;
    quContract1ContractNo: TSmallintField;
    quContract1DateContract: TDateTimeField;
    quToPoint: TQuery;
    quToPointFromPointNo: TSmallintField;
    quToPointToPointNo: TSmallintField;
    quToPointPercentPrice: TBCDField;
    quToPointPostNo: TIntegerField;
    quToPointAddressNo: TSmallintField;
    quFromPoint: TQuery;
    quFromPointFromPointNo: TSmallintField;
    quFromPointToPointNo: TSmallintField;
    quFromPointPercentPrice: TBCDField;
    quFromPointPostNo: TIntegerField;
    quFromPointAddressNo: TSmallintField;
    quInsertOrderM: TQuery;
    quInsertOrderD: TQuery;
    quADOOrder1: TADOQuery;
    quADOOrder: TADOQuery;
    quGetSotrudNo1: TQuery;
    quGetSotrudNo1SotrudNo: TSmallintField;
    quWork: TQuery;
    ToolButton6: TToolButton;
    acSendEmail: TAction;
    quSelfInfo: TRxQuery;
    quSelfInfoName: TStringField;
    quSelfInfoNameLong: TStringField;
    quSelfInfoAddress: TStringField;
    quWork2: TQuery;
    quColumn: TQuery;
    quColumnName: TStringField;
    quColumnwidth: TIntegerField;
    quColumnOrd: TIntegerField;
    quColumnDBName: TStringField;
    quGetEmail: TRxQuery;
    quGetEmailEmail: TStringField;
    ToolButton7: TToolButton;
    acSendEDI: TAction;
    quGetEmailGLNPost: TStringField;
    quSelfInfoGLNPost: TStringField;
    quSelfInfoGLNAddress: TStringField;
    XMLDocument1: TXMLDocument;
    IdFTP1: TIdFTP;
    quHostToSend: TRxQuery;
    quHostToSendServer: TStringField;
    quHostToSendUserName: TStringField;
    quHostToSendPassword: TStringField;
    quHostToSendPort: TIntegerField;
    quHostToSendCInputDir: TStringField;
    quHostToSendCOutputDir: TStringField;
    procedure acExitExecute(Sender: TObject);
    procedure acTestExecute(Sender: TObject);
    procedure acLoadExecute(Sender: TObject);
    procedure acEMailExecute(Sender: TObject);
    procedure acSendEmailExecute(Sender: TObject);
    procedure acSendEDIExecute(Sender: TObject);
    procedure IdFTP1WorkBegin(Sender: TObject; AWorkMode: TWorkMode;
      const AWorkCountMax: Integer);
    procedure IdFTP1WorkEnd(Sender: TObject; AWorkMode: TWorkMode);
  private
    { Private declarations }
    TransferrignData: Boolean;
    function  GetSubjectMail:string;
    function  InfoDemand:TInfoDemand;
    function  InsertDemandM : integer;
    function  InsertOrderM : integer;
    procedure InsertDemandD(NaklNo : integer);
    procedure InsertOrderD(NaklNo : integer);
    function  TestDemandD : string;
    procedure SaveDemandD(NaklNo : integer);
    procedure SaveOrderD(NaklNo : integer);
    procedure SaveAllDemand;
    procedure SaveAllMoving;
    function  GetFileNameXML : string;
    procedure SaveDemandToXML(NameFileXML:string);
    procedure ZipXML(NameFileXML:string);
    function  CreateZipWithXML : string;
    procedure GetFromPost(var AddressNo : integer);
    procedure GetToPost(var PostNo,AddressNo : integer);
    function  SendFile(FileNameSource, TipDocName,OKPO: string ):string;

  public
    BaseName, ServerName, FirmName: string;
    PostNo : integer;
    LAttachments: TStringList;
    RecipientsString: string;
    { Public declarations }
  end;

var
 fmSaveToFilial: TfmSaveToFilial;
 procedure SaveDemand;
 procedure SaveToExcel(PointNo: integer; PointName,SelfName,SelfAddress:string);
 procedure SendMail(SelfName:string);
 function SaveToEdiXML(PointNo:integer;GLNPost,SelfGLN,SelfGLNAddress:string):string;

implementation

uses  EditDemand0, Demand0, IUtils, IniFiles, ShlObj,ComObj;

{$R *.dfm}
procedure SaveDemand;
begin
  fmSaveToFilial:=TfmSaveToFilial.Create(Application);
  try
    with fmSaveToFilial do
    begin
     ShowModal;
    end;
  finally
    fmSaveToFilial.Free;
  end;

end;


procedure TfmSaveToFilial.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmSaveToFilial.acTestExecute(Sender: TObject);
begin
   with fmEditDemand do
    begin
      quDemandR.First;
      ProgressBar.Max := quDemandR.RecordCount;
      ProgressBar.Position := 0;
      while not quDemandR.Eof do
       begin
         if Points.TestDataBase(quDemandRPointNo.AsInteger) then
             Memo1.Lines.Add(Points.CurrentItem.PointName+'...OK')
             else Memo1.Lines.Add(Points.CurrentItem.PointName+'...Нет связи');
         ProgressBar.Position := ProgressBar.Position + 1;
         quDemandR.Next;
       end;
      quDemandR.First;
    end;
end;

procedure TfmSaveToFilial.acLoadExecute(Sender: TObject);
begin
if fmDemand.ServiceNo <> 5 then SaveAllDemand
                           else SaveAllMoving;
end;

procedure TfmSaveToFilial.SaveAllDemand;
var NewNaklNo  : integer;
    ErrorTovar : string;
    Saved : Boolean;
begin
  with fmEditDemand do
    begin
      quDemandR.First;
      ProgressBar.Max := quDemandR.RecordCount;
      ProgressBar.Position := 0;
      while not quDemandR.Eof do
       begin
       if not quDemandRSaved.AsBoolean then
        begin
         Saved := False;
         if Points.TestDataBase(quDemandRPointNo.AsInteger) then
          begin
                Points.CurrentItem.OpenDataBase;
                if (InfoDemand.GlobalDemandNo=-1) then
                 begin
                  try
                  ErrorTovar := TestDemandD;
                  if ErrorTovar = '' then
                   begin
                      NewNaklNo := InsertDemandM;
                      if NewNaklNo <> -1 then
                       begin
                            SaveDemandD(NewNaklNo);
                            Memo1.Lines.Add(Points.CurrentItem.PointName+'...OK');
                            Saved := True;
                       end
                      else
                       Memo1.Lines.Add(Points.CurrentItem.PointName+'...Поставщик или договор закупки отсутсвует. Закупка не записана');
                   end
                  else
                   begin
                    Memo1.Lines.Add(Points.CurrentItem.PointName+'...На филиале товар отсутсвует.'+ErrorTovar);
                   end;

                  except on E: Exception do
                    begin
                     Memo1.Lines.Add(Points.CurrentItem.PointName+'...Сбой записи:'+E.Message +'. Закупка не записана');
                     Saved := False;
                    end;
                  end;
                 end
                else
                 begin
                  if InfoDemand.NaklPNo>0 then
                   begin
                    Memo1.Lines.Add(Points.CurrentItem.PointName+'...Закупка уже записана и сброшена в накладную!. Игнорирована!');
                    Saved := not quDemandRSaved.AsBoolean;
                   end
                  else
                   begin
                    if Application.MessageBox('Закупка уже записана! Перезаписать закупку?','Запись на филиал',MB_YESNO)=ID_YES then
                     begin
                      quWork.DatabaseName:=Points.DataBase.DatabaseName;
                      quWork.Close;
                      quWork.SQL.Clear;
                      quWork.SQL.Add('delete from DemandD from DemandM where DemandM.GlobalDemandNo=:DemandNo and DemandM.NaklNo=DemandD.NaklNo');
                      quWork.ParamByName('DemandNo').AsInteger:=InfoDemand.GlobalDemandNo;
                      quWork.ExecSQL;
                      quWork.SQL.Clear;
                      quWork.SQL.Add('delete from DemandM where DemandM.GlobalDemandNo=:DemandNo');
                      quWork.ParamByName('DemandNo').AsInteger:=InfoDemand.GlobalDemandNo;
                      quWork.ExecSQL;
                      try
                      ErrorTovar := TestDemandD;
                      if ErrorTovar = '' then
                       begin
                          NewNaklNo := InsertDemandM;
                          if NewNaklNo <> -1 then
                           begin
                                SaveDemandD(NewNaklNo);
                                Memo1.Lines.Add(Points.CurrentItem.PointName+'...OK');
                                Saved := True;
                           end
                          else
                           Memo1.Lines.Add(Points.CurrentItem.PointName+'...Поставщик или договор закупки отсутсвует. Закупка не записана');
                       end
                      else
                       begin
                        Memo1.Lines.Add(Points.CurrentItem.PointName+'...На филиале товар отсутсвует.'+ErrorTovar);
                       end;

                      except on E: Exception do
                        begin
                         Memo1.Lines.Add(Points.CurrentItem.PointName+'...Сбой записи:'+E.Message +'. Закупка не записана');
                         Saved := False;
                        end;
                      end;
                      Memo1.Lines.Add(Points.CurrentItem.PointName+'Закупка перезаписана!');
                      Saved:=True;
                     end;
                   end;
                 end;
          end
         else
          Memo1.Lines.Add(Points.CurrentItem.PointName+'...Нет связи');

         ProgressBar.Position := ProgressBar.Position + 1;
         if Saved then
           begin
             quDemandR.Edit;
             quDemandRSaved.AsBoolean := True;
             quDemandR.Post;
           end;


         end//not quDemandRSaved.AsBoolean then
        else
         begin
          Memo1.Lines.Add(quDemandRPointName.AsString+'...Закупка помечена как записанная. Игнорирована...');
         end;
        quDemandR.Next;
       end;
      quDemandR.First;
      if Assigned(Points.CurrentItem) then
       Points.CurrentItem.CloseDataBase;
    end;
end;

function TfmSaveToFilial.InfoDemand: TInfoDemand;
begin
  Result.GlobalDemandNo:=-1;
  Result.NaklPNo:=-1;
  quExistsDemand.Close;
  quExistsDemand.DatabaseName := Points.DataBase.DatabaseName;
  quExistsDemand.ParamByName('GlobalDemandNo').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
  quExistsDemand.Open;
  if not quExistsDemand.IsEmpty then
   begin
    Result.GlobalDemandNo:=quExistsDemand.FieldByName('GlobalDemandNo').AsInteger;
    Result.NaklPNo:=quExistsDemand.FieldByName('NaklPNo').AsInteger;
   end;
  quExistsDemand.Close;
end;

function TfmSaveToFilial.InsertDemandM : integer;
var NewNaklNo, PostNo, ContractNo, AddressNo : integer;
begin
  quInsertDemandM.Close;
  AddressNo := 0;
  NewNaklNo := Points.CurrentItem.AutoIncrement('NaklNo', 'DemandM');
  PostNo    := Points.CurrentItem.GetPostNo(fmDemand.spSelectListDemandOKPO.AsString);
  ContractNo := Points.CurrentItem.GetContractNo(PostNo);
  if fmDemand.ServiceNo = 5 then
   begin
      ContractNo := 0;
      GetToPost(PostNo, AddressNo);
   end;
  quInsertDemandM.DatabaseName := Points.CurrentItem.DataBase.DatabaseName;
  quInsertDemandM.ParamByName('NaklNo').AsInteger := NewNaklNo;
  quInsertDemandM.ParamByName('GlobalDemandNo').AsInteger    := fmDemand.spSelectListDemandNaklNo.AsInteger;
  quInsertDemandM.ParamByName('Nom').AsInteger    := fmDemand.spSelectListDemandNom.AsInteger;
  quInsertDemandM.ParamByName('PostNo').AsInteger := PostNo;
  quInsertDemandM.ParamByName('DateNakl').AsDate :=  fmDemand.spSelectListDemandDateNakl.AsDateTime;
  quInsertDemandM.ParamByName('SkladNo').AsInteger := 1;
  quInsertDemandM.ParamByName('AddressNo').AsInteger := AddressNo;
  quInsertDemandM.ParamByName('ContractNo').AsInteger := ContractNo;
  quInsertDemandM.ParamByName('ServiceNo').AsInteger := fmDemand.spSelectListDemandServiceNo.AsInteger;
  quInsertDemandM.ParamByName('DelayDay').AsInteger := fmDemand.spSelectListDemandDelayDay.AsInteger;
  quInsertDemandM.ParamByName('DateTimeBegin').AsDateTime := fmEditDemand.quDemandRDateTimeBegin.AsDateTime;
  quInsertDemandM.ParamByName('DateTimeEnd').AsDateTime := fmEditDemand.quDemandRDateTimeEnd.AsDateTime;
  if (PostNo <> -1) AND (ContractNo <> -1) then
     begin
      quInsertDemandM.ExecSQL;
      Result := NewNaklNo;
     end else Result := -1;
end;

procedure TfmSaveToFilial.InsertDemandD(NaklNo : integer);
var NewPrihNo, TovarNo : integer;
begin
  quInsertDemandD.Close;
  NewPrihNo := Points.CurrentItem.AutoIncrement('PrihNo', 'DemandD', 'NaklNo', NaklNo);
  TovarNo    := Points.CurrentItem.GetTovarNo(fmEditDemand.spSelectDemandTovarBarCode.AsString);
  quInsertDemandD.DatabaseName := Points.CurrentItem.DataBase.DatabaseName;
  quInsertDemandD.ParamByName('NaklNo').AsInteger := NaklNo;
  quInsertDemandD.ParamByName('PrihNo').AsInteger    := NewPrihNo;
  quInsertDemandD.ParamByName('TovarNo').AsInteger := TovarNo;
  quInsertDemandD.ParamByName('Kol').AsCurrency :=  fmEditDemand.spSelectDemandTovarKol.AsCurrency;
  quInsertDemandD.ParamByName('Price').AsCurrency :=  fmEditDemand.spSelectDemandTovarPrice.AsCurrency;
  if TovarNo <> -1 then
      quInsertDemandD.ExecSQL;
end;

procedure TfmSaveToFilial.SaveDemandD(NaklNo: integer);
begin
  with fmEditDemand do
    begin
     spSelectDemandTovar.First;
     while not spSelectDemandTovar.Eof do
      begin
       InsertDemandD(NaklNo);
       spSelectDemandTovar.Next;
      end;
    end;
end;

function TfmSaveToFilial.TestDemandD: string;
 var TovarNo : integer;
begin
  with fmEditDemand do
    begin
      spSelectDemandTovar.First;
      Result := '';
      while not spSelectDemandTovar.Eof do
        begin
         TovarNo := Points.CurrentItem.GetTovarNo(fmEditDemand.spSelectDemandTovarBarCode.AsString);
         if TovarNo = -1 then  Result := Result + fmEditDemand.spSelectDemandTovarNameTovar.AsString + ' штрих-код: '+fmEditDemand.spSelectDemandTovarBarCode.AsString+CHR(13)+CHR(10);
         spSelectDemandTovar.Next;
        end;
    end;
end;

procedure TfmSaveToFilial.SaveDemandToXML(NameFileXML:string);
var PostNo, AddressNo : integer;
   BaseName : string;
begin
 if (fmDemand.ServiceNo = 5) and (fmEditDemand.quDemandROrderNo.AsInteger = 1) then
  begin
    Points.SetCurrentItem(fmEditDemand.quDemandRPointNo.AsInteger);
    BaseName := Points.CurrentItem.BaseName;
    quADOOrder.Close;
    quADOOrder.SQL.Clear;
    GetFromPost(AddressNo);
    quADOOrder.SQL.Add('SELECT DemandM.NaklNo GlobalDemandNo, DemandM.Nom, DemandM.DateNakl,'+
                       '       DemandM.DelayDay, DemandM.ServiceNo, '+
                       '       '''+dmDataModule.FirmOKPO+''' OKPO, DemandM.DateNeedOplat, DemandR.DateTimeBegin, '+
                       '       DemandR.DateTimeEnd, DemandD.PrihNo, DemandD.BarCode , DemandD.Kol, '+
                       '       DemandD.Price, '+IntToStr(AddressNo) +' AddressNo, PostColnPrice.ColnPrice '+
                       'FROM   DemandM, DemandR, DemandD,'+BaseName+'.dbo.PostColnPrice PostColnPrice, '+
                       '       '+BaseName+'.dbo.Post Post,'+BaseName+'.dbo.Tovar Tovar '+
                       'WHERE  DemandM.NaklNo        = DemandR.NaklNo  AND '+
                       '       DemandM.NaklNo        = DemandD.NaklNo  AND '+
                       '       DemandM.NaklNo        = '+fmEditDemand.quDemandRNaklNo.AsString+'         AND '+
                       '       DemandR.PointNo       = DemandD.PointNo AND '+
                       '       DemandR.PointNo       = '+fmEditDemand.quDemandRPointNo.AsString+'        AND '+
                       '       PostColnPrice.PostNo  = Post.PostNo     AND '+
                       '       PostColnPrice.CompanyNo = Tovar.CompanyNo AND '+
                       '       Post.OKPO             = '''+dmDataModule.FirmOKPO+'''  AND '+
                       '       DemandD.BarCode       = Tovar.BarCode    ');
    quADOOrder.Prepared := True;
{    quADOOrder.Parameters.ParamByName('AddressNo').Value := AddressNo;
    quADOOrder.Parameters.ParamByName('OKPO').Value := dmDataModule.FirmOKPO;
    quADOOrder.Parameters.ParamByName('NaklNo').Value := fmEditDemand.quDemandRNaklNo.AsInteger;
    quADOOrder.Parameters.ParamByName('PointNo').Value := fmEditDemand.quDemandRPointNo.AsInteger;}
    quADOOrder.Open;
    quADOOrder.SaveToFile(NameFileXML+'.xml', pfXML);
    quADOOrder.Close;
    end
  else
  begin
  quADODemand.Close;
  quADODemand.Prepared := True;
  if fmDemand.ServiceNo <> 5 then
    begin
     quADODemand.Parameters.ParamByName('AddressNo').Value := 0;
     quADODemand.Parameters.ParamByName('OKPO').Value := fmDemand.spSelectListDemandOKPO.AsString;
    end
    else
    begin
     GetToPost(PostNo, AddressNo);
     quADODemand.Parameters.ParamByName('AddressNo').Value := AddressNo;
     quADODemand.Parameters.ParamByName('OKPO').Value := dmDataModule.FirmOKPO;
    end;
  quADODemand.Parameters.ParamByName('NaklNo').Value := fmEditDemand.quDemandRNaklNo.AsInteger;
  quADODemand.Parameters.ParamByName('PointNo').Value := fmEditDemand.quDemandRPointNo.AsInteger;
  quADODemand.Open;
  quADODemand.SaveToFile(NameFileXML+'.xml', pfXML);
  quADODemand.Close;
  end;
end;

procedure TfmSaveToFilial.ZipXML(NameFileXML: string);
begin
 ZipMaster1.ZipFilename := ExtractFilePath(ParamStr(0))+'\'+NameFileXML+'.zip';
 ZipMaster1.FSpecArgs.Clear;
 ZipMaster1.FSpecArgs.Add(ExtractFilePath(ParamStr(0))+'\'+NameFileXML+'.xml');
 ZipMaster1.Add;
 Windows.DeleteFile(PChar(ExtractFilePath(ParamStr(0))+'\'+NameFileXML+'.xml'));
end;

function TfmSaveToFilial.GetFileNameXML: string;
var Post : TPost;
    d,m,y : Word;
    s : string;
begin
  DecodeDate(fmDemand.spSelectListDemandDateNakl.AsDateTime,y,m,d);
  s:= IntToStr(d)+'_'+IntToStr(m)+'_'+IntToStr(y);
  Post :=  GetPost(Points.CurrentItem.BaseName,fmDemand.spSelectListDemandOKPO.AsString );
  Result := Post.Name +'_№_'+fmDemand.spSelectListDemandNom.AsString+'_от_'+s+'_'+GetPointName(fmEditDemand.quDemandRPointNo.AsInteger);
  Result := StringReplace(Result, ' ','_',[rfReplaceAll]);
  Result := StringReplace(Result, '"','',[rfReplaceAll]);
  Result := StringReplace(Result, ',','',[rfReplaceAll]);
  if fmDemand.ServiceNo = 5 then
   begin
    if fmEditDemand.quDemandROrderNo.AsInteger=1 then Result := Result + '_отправитель'
                                                 else Result := Result + '_получатель';
   end;
end;

function TfmSaveToFilial.CreateZipWithXML: string;
var NameFile : string;
begin
 NameFile := GetFileNameXML;
 SaveDemandToXML(NameFile);
 ZipXML(NameFile);
 Result := NameFile;
end;

procedure TfmSaveToFilial.acEMailExecute(Sender: TObject);
var FileName, Subject : string;

begin
    with fmEditDemand do
    begin
      quDemandR.First;
      ProgressBar.Max := quDemandR.RecordCount;
      ProgressBar.Position := 0;
      while not quDemandR.Eof do
       begin
        Points.SetCurrentItem(quDemandRPointNo.AsInteger);
        FileName := CreateZipWithXML;
        Memo1.Lines.Add(Points.CurrentItem.PointName+' ...создан файл: '+FileName);
        ProgressBar.Position := ProgressBar.Position + 1;
        Subject := GetSubjectMail;
        SendEMail(Points.CurrentItem.Email,Subject, ExtractFilePath(ParamStr(0))+FileName+'.zip');
        quDemandR.Next;
       end;
      quDemandR.First;
      Points.CurrentItem.CloseDataBase;
    end;
end;



procedure TfmSaveToFilial.SaveAllMoving;
var NewNaklNo  : integer;
    ErrorTovar : string;
    Saved : Boolean;
begin
  with fmEditDemand do
    begin
      quDemandR.First;
      ProgressBar.Max := quDemandR.RecordCount;
      ProgressBar.Position := 0;
      while not quDemandR.Eof do
       begin
       if not quDemandRSaved.AsBoolean then
        begin
         Saved := False;
         if Points.TestDataBase(quDemandRPointNo.AsInteger)
            then
              begin
                Points.CurrentItem.OpenDataBase;
                if (InfoDemand.GlobalDemandNo=-1) or (quDemandROrderNo.AsInteger = 2) then
                  begin
                  try
                   ErrorTovar := TestDemandD;
                   if ErrorTovar = '' then
                      begin
                       NewNaklNo:=-1;
                       if quDemandROrderNo.AsInteger = 2 then NewNaklNo := InsertDemandM;
                       if quDemandROrderNo.AsInteger = 1 then NewNaklNo := InsertOrderM;
                       if NewNaklNo <> -1 then
                        begin
                           if quDemandROrderNo.AsInteger = 2 then SaveDemandD(NewNaklNo);
                           if quDemandROrderNo.AsInteger = 1 then SaveOrderD(NewNaklNo);
                            Memo1.Lines.Add(Points.CurrentItem.PointName+'...OK');
                            Saved := True;
                        end else Memo1.Lines.Add(Points.CurrentItem.PointName+'...Поставщик или договор отсутсвует. Перемещение не записано');
                      end else Memo1.Lines.Add(Points.CurrentItem.PointName+'...На филиале товар отсутсвует.'+ErrorTovar);
                  except on E: Exception do
                    begin
                     Memo1.Lines.Add(Points.CurrentItem.PointName+'...Сбой записи:'+E.Message +'. Перемещение не записано');
                     Saved := False;
                    end;
                  end;
                  end else
                      begin
                       Memo1.Lines.Add(Points.CurrentItem.PointName+'...Перемещение записывалось ранее. Перемещение не записано');
                       Saved := not quDemandRSaved.AsBoolean;
                      end;
                end
               else Memo1.Lines.Add(Points.CurrentItem.PointName+'...Нет связи');
         ProgressBar.Position := ProgressBar.Position + 1;
         if Saved then
           begin
             quDemandR.Edit;
             quDemandRSaved.AsBoolean := True;
             quDemandR.Post;
           end;
         end;
         quDemandR.Next;
       end;
      quDemandR.First;
      Points.CurrentItem.CloseDataBase;
    end;
end;

function TfmSaveToFilial.InsertOrderM: integer;
var NewNaklNo, AddressNo, SotrudNo : integer;
begin
  GetFromPost(AddressNo);
  SotrudNo := Points.CurrentItem.GetSotrudNo(PostNo, AddressNo);
  quInsertOrderM.Close;
  NewNaklNo := Points.CurrentItem.AutoIncrement('NaklNo', 'OrderM');
  quInsertOrderM.DatabaseName := Points.CurrentItem.DataBase.DatabaseName;
  quInsertOrderM.ParamByName('NaklNo').AsInteger := NewNaklNo;
  quInsertOrderM.ParamByName('Nom').AsString     := fmDemand.spSelectListDemandNom.AsString;
  quInsertOrderM.ParamByName('PostNo').AsInteger := PostNo;
  quInsertOrderM.ParamByName('DateNakl').AsDate :=  fmDemand.spSelectListDemandDateNakl.AsDateTime;
  quInsertOrderM.ParamByName('AddressNo').AsInteger := AddressNo;
  quInsertOrderM.ParamByName('SotrudNo').AsInteger := SotrudNo;
  quInsertOrderM.ParamByName('ServiceNo').AsInteger := fmDemand.spSelectListDemandServiceNo.AsInteger;
  quInsertOrderM.ParamByName('DateOpl1').AsDate := GetDateFromSQL + fmDemand.spSelectListDemandDelayDay.AsInteger;
  if (PostNo <> -1) AND (AddressNo <> -1) then
     begin
      quInsertOrderM.ExecSQL;
      Result := NewNaklNo;
     end else Result := -1;
end;

procedure TfmSaveToFilial.InsertOrderD(NaklNo: integer);
var NewRasNo, TovarNo, ColnPrice : integer;
begin
  quInsertOrderD.Close;
  NewRasNo := Points.CurrentItem.AutoIncrement('RasNo', 'OrderD', 'NaklNo', NaklNo);
  TovarNo    := Points.CurrentItem.GetTovarNo(fmEditDemand.spSelectDemandTovarBarCode.AsString);
  ColnPrice  := Points.CurrentItem.GetColnPriceNo(PostNo, TovarNo);
  quInsertOrderD.DatabaseName := Points.CurrentItem.DataBase.DatabaseName;
  quInsertOrderD.ParamByName('NaklNo').AsInteger := NaklNo;
  quInsertOrderD.ParamByName('RasNo').AsInteger    := NewRasNo;
  quInsertOrderD.ParamByName('ColnPrice').AsInteger := ColnPrice;
  quInsertOrderD.ParamByName('TovarNo').AsInteger := TovarNo;
  quInsertOrderD.ParamByName('Kol').AsFloat :=  fmEditDemand.spSelectDemandTovarKol.AsFloat;
  quInsertOrderD.ParamByName('KolToNakl').AsFloat :=  fmEditDemand.spSelectDemandTovarKol.AsFloat;
  quInsertOrderD.ParamByName('PriceOut').AsFloat :=  fmEditDemand.spSelectDemandTovarPrice.AsFloat;
  if TovarNo <> -1 then
      quInsertOrderD.ExecSQL;
end;

procedure TfmSaveToFilial.SaveOrderD(NaklNo: integer);
begin
  with fmEditDemand do
    begin
     spSelectDemandTovar.First;
     while not spSelectDemandTovar.Eof do
      begin
       InsertOrderD(NaklNo);
       spSelectDemandTovar.Next;
      end;
    end;
end;

procedure TfmSaveToFilial.GetFromPost(var AddressNo: integer);
begin
  quFromPoint.Close;
  quFromPoint.ParamByName('NaklNo').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
  quFromPoint.Open;
  if quFromPoint.RecordCount > 0 then
    begin
      PostNo    := quFromPointPostNo.AsInteger;
      AddressNo := quFromPointAddressNo.AsInteger;
    end
    else
    begin
      PostNo    := -1;
      AddressNo := -1;
    end
end;

procedure TfmSaveToFilial.GetToPost(var PostNo, AddressNo: integer);
begin
  quToPoint.Close;
  quToPoint.ParamByName('NaklNo').AsInteger := fmDemand.spSelectListDemandNaklNo.AsInteger;
  quToPoint.Open;
  if quToPoint.RecordCount > 0 then
    begin
      PostNo    := quToPointPostNo.AsInteger;
      AddressNo := quToPointAddressNo.AsInteger;
    end
    else
    begin
      PostNo    := -1;
      AddressNo := -1;
    end
end;

function TfmSaveToFilial.GetSubjectMail: string;
begin
  if fmDemand.ServiceNo = 5 then
                              begin
                                Result := 'Перемещение ';
                                if fmEditDemand.quDemandROrderNo.AsInteger = 1 then Result := Result + '(заказ) '
                                                                               else Result := Result + '(закупка) ';
                              end
                            else Result := 'Закупка ('+ fmDemand.spSelectListDemandName.AsString+ ') ';
  Result := Result + '№ '+fmDemand.spSelectListDemandNom.AsString+ ' от '+fmDemand.spSelectListDemandDateNakl.AsString;
  Result := '"'+Result+'"';
end;


procedure TfmSaveToFilial.acSendEmailExecute(Sender: TObject);
var
    BaseName,SelfName,SelfAddress: string;
    Ini:TIniFile;
begin
try
 with fmEditDemand do
  begin
   Memo1.Lines.Clear;
  { if fmDemand.spSelectListDemandEmail.AsString = '' then
    begin
       Memo1.Lines.Add('Не задан Email для поставщика '+fmDemand.spSelectListDemandName.AsString+' в базе. Заказ не будет отправлен! ');
       exit;
    end; }

   Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
   FirmName:=Ini.ReadString('Options','FirmName','');
   Ini.Free;
   LAttachments:= TStringList.Create;

   quWork2.close;
   quWork2.SQL.Clear;
   quWork2.SQL.Add('SELECT DataBaseName FROM Points WHERE PointNo = 1');
   quWork2.Open;
   BaseName:=quWork2.fieldByName('DataBaseName').AsString;
   quWork2.Close;

   quGetEmail.Close;
   quGetEmail.ParamByName('OKPO').AsString:=fmDemand.spSelectListDemandOKPO.AsString;
   quGetEmail.MacroByName('DBName').AsString:=BaseName ;
   quGetEmail.Open;
   RecipientsString:=quGetEmail.fieldByName('Email').AsString;

   quColumn.Open;
   quDemandR.First;
   ProgressBar.Max := quDemandR.RecordCount;
   ProgressBar.Position := 0;
   while not quDemandR.Eof do
    begin
     Memo1.Lines.Add(quDemandRPointName.AsString+'. Формирование заказа..');
     quSelfInfo.Close;
     quSelfInfo.ParamByName('ToPointNo').AsInteger:=quDemandRPointNo.AsInteger;
     quSelfInfo.MacroByName('DBName').AsString:=BaseName ;
     quSelfInfo.Open;
     SelfName:=quSelfInfo.fieldByName('NameLong').AsString;
     SelfAddress:=quSelfInfo.fieldByName('Address').AsString;

     try
     Memo1.Lines.Add(quDemandRPointName.AsString+'. Запись заказа в Excel..');
     SaveToExcel(quDemandRPointNo.AsInteger,quDemandRPointName.AsString, SelfName,SelfAddress);
     except
     Memo1.Lines.Add(quDemandRPointName.AsString+'. Ошибка сброса заказа в Excel.');
     end;

     Memo1.Lines.Add(' ');
     ProgressBar.Position := ProgressBar.Position + 1;
     quDemandR.Next;
    end;
//////////////////////////////////
   try
   Memo1.Lines.Add('Отправка файлов заказа через Outlook..');
   if RecipientsString = '' then
       Memo1.Lines.Add('Не задан Email для поставщика '+fmDemand.spSelectListDemandName.AsString+' в базе. Заказ не будет отправлен! ')
   else
    SendMail(SelfName);

   except
   Memo1.Lines.Add('Ошибка формирования или отправки Email.');
   end;

  end;
finally
LAttachments.Free;
quSelfInfo.Close;
quGetEmail.Close;
quColumn.Close;
end;
end;

procedure SendMail(SelfName:string);
const
 olMailItem = 0;
var
 Outlook: OLEVariant;
 MailItem: Variant;
 i: integer;
 SL: TStringList;
begin
 if  CheckOutlookInstall then
  begin
   try
    Outlook:=GetActiveOleObject('Outlook.Application') ;
   except
    Outlook:=CreateOleObject('Outlook.Application') ;
   end
  end
 else
  begin
   fmSaveToFilial.Memo1.Lines.Add('Outlook не установлен. Отправляйте заказы самостоятельно.');
  end;

  try
  if  CheckOutlookInstall() then
   begin

    MailItem := Outlook.CreateItem(olMailItem) ;
    MailItem.Body := '';
    MailItem.Subject := 'Заказ от '+ SelfName;
    for i:=0 to fmSaveToFilial.LAttachments.Count-1 do
     begin
      //ShowMessage(fmSaveToFilial.LAttachments[i]);
      MailItem.Attachments.Add(fmSaveToFilial.LAttachments[i]) ;
     end;

    SL:=TStringList.Create;
    try
    SL.Delimiter:=';';
    SL.DelimitedText := fmSaveToFilial.RecipientsString;
    for i:=0 to SL.Count-1 do
     MailItem.Recipients.Add(SL[i])  ;
    finally
    SL.Free;
    end;

 //   MailItem.Recipients.Add(fmDemand.spSelectListDemandEmail.AsString) ;
    MailItem.Send;
   end;
   fmSaveToFilial.Memo1.Lines.Add('Заказ отправлен поставщику ');
  except
   fmSaveToFilial.Memo1.Lines.Add('Ошибка отправки заказа ');
  end;
end;

procedure SaveToExcel(PointNo: integer; PointName,SelfName,SelfAddress:string);
var Excel : TExcel;
    i,nRow,nCol,nColKol,nColSumma,nColTovar:integer;
    TempStr, FileName, Path:string;
    SummaKol,SummaZakaz: double;
begin
 try
  Screen.Cursor:=crHourGlass;
  Path:=GetSpecialPath(CSIDL_PERSONAL)+'\Orders\';
  if not DirectoryExists(Path) then
    CreateDirectory(PChar(Path),nil);

  FileName := Path+'Заказ '+PointName+' № '+fmDemand.spSelectListDemandNaklNo.AsString+' '+fmDemand.spSelectListDemandName.AsString+'.xlsx';

  Excel := TExcel.Create(0,FileName);
  with Excel do
  begin
   NameSheet(1,'Заказ');
   nRow:=1; nCol:=1;
   BoldRow(1, nRow);
   InsertCell(1, nCol, nRow, 'Заказ поставщику № '+fmDemand.spSelectListDemandNaklNo.AsString+'/'+IntToStr(PointNo)+' от '+fmDemand.spSelectListDemandDateNakl.AsString);
   FormatCell(1,1,1,13,true,false);

   InsertCell(1,1,3,'Поставщик:');
   FormatCell(1,1,3,10,True,True);
   InsertCell(1,3,3,fmDemand.spSelectListDemandNameLong.AsString);
   FormatCell(1,3,3,11,True,False);

   InsertCell(1,1,5,'Покупатель:');
   FormatCell(1,1,5,10,True,True);
   InsertCell(1,3,5,SelfName);
   FormatCell(1,3,5,11,True,False);

   InsertCell(1,1,6,'Адрес доставки:');
   FormatCell(1,1,6,10,True,True);
   InsertCell(1,3,6,SelfAddress);
   FormatCell(1,3,6,11,True,False);

   InsertCell(1,1,8,'№ п/п');
   FormatCell(1,1,8,11,True,false);

   fmSaveToFilial.quColumn.First;
   i:=0;
   XLApp.WorkBooks[1].WorkSheets[1].Rows[8].HorizontalAlignment := 3;
   while not fmSaveToFilial.quColumn.Eof do
    begin
      InsertCell(1,i+1,8,fmSaveToFilial.quColumnName.asString);
      FormatCell(1,i+1,8,11,True,false);

      XLApp.WorkBooks[1].WorkSheets[1].cells[8,i+1].Borders.LineStyle := 1;
      XLApp.WorkBooks[1].WorkSheets[1].Columns[i+1].ColumnWidth := fmSaveToFilial.quColumnwidth.asInteger;
      fmSaveToFilial.quColumn.Next;
      inc(i);
    end;

   SummaKol:=0; SummaZakaz:=0;
   nRow:=9;
   with fmEditDemand do
    begin
     spSelectDemandTovar.First;
     while not spSelectDemandTovar.EOF do  begin
      for i:=0 to spSelectDemandTovar.FieldCount-1 do begin
       fmSaveToFilial.quColumn.First;
       while not fmSaveToFilial.quColumn.Eof do
        begin
         if spSelectDemandTovar.Fields.Fields[i].FieldName = fmSaveToFilial.quColumnDBName.AsString then
          begin
           if (spSelectDemandTovar.Fields.Fields[i].ClassType.ClassName = 'TBCDField') or (spSelectDemandTovar.Fields.Fields[i].ClassType.ClassName = 'TCurrencyField') then
            begin
             TempStr:= ReplaceStr(spSelectDemandTovar.Fields.Fields[i].AsString,',','.');
     //        XLApp.WorkBooks[1].WorkSheets[1].cells[nRow,fmSaveToFilial.quColumnOrd.asInteger].HorizontalAlignment := 1;
            end
           else
            TempStr:= spSelectDemandTovar.Fields.Fields[i].AsString;
           InsertCell(1, fmSaveToFilial.quColumnOrd.asInteger, nRow,TempStr );
           XLApp.WorkBooks[1].WorkSheets[1].cells[nRow,fmSaveToFilial.quColumnOrd.asInteger].Borders.LineStyle := 1;
           if fmSaveToFilial.quColumnDBName.asString = 'BarCode'  then
            XLApp.WorkBooks[1].WorkSheets[1].cells[nRow,fmSaveToFilial.quColumnOrd.asInteger].numberFormat := '000000000000';

          end;
         fmSaveToFilial.quColumn.Next;
        end;
      end;
      SummaKol:=SummaKol + spSelectDemandTovarKol.AsCurrency;
      nRow := nRow+1;
      spSelectDemandTovar.Next;
     end;
    end;

   with fmSaveToFilial do
    begin
     quColumn.First;
     while not quColumn.Eof do
      begin
        if quColumnDBName.AsString = 'Kol'   then nColKol := quColumnOrd.AsInteger;
        if quColumnDBName.AsString = 'Summa' then nColSumma := quColumnOrd.AsInteger;
        if quColumnDBName.AsString = 'NameTovar' then nColTovar := quColumnOrd.AsInteger;
         quColumn.Next;
      end;
    end;
   Inc(nRow);
   InsertCell(1,nColTovar,nRow,'Всего по заказу:');
   FormatCell(1,nColTovar,nRow,11,True,false);
   XLApp.WorkBooks[1].WorkSheets[1].cells[nRow,nColTovar].HorizontalAlignment := 4;

   InsertCell(1,nColKol,nRow,FloatTostr(SummaKol));
   FormatCell(1,nColKol,nRow,11,True,false);
   XLApp.WorkBooks[1].WorkSheets[1].cells[nRow,nColKol].HorizontalAlignment := 4;

   InsertCell(1,nColSumma,nRow,FloatTostr(fmEditDemand.quDemandRSumma.AsCurrency));
   FormatCell(1,nColSumma,nRow,11,True,false);
   XLApp.WorkBooks[1].WorkSheets[1].cells[nRow,nColSumma].HorizontalAlignment := 4;

  // Show;
  // if FileExists(FileName) then
  //  DeleteFile(FileName);
   Save;
   fmSaveToFilial.LAttachments.Add(FileName);
  end;

  Screen.Cursor:=crDefault;

 finally
 Excel.XLApp.Quit;
 Excel.XLApp:= Unassigned;
 Excel.Free;

 // spOborotTovar.Close;
 end;

end;

function SaveToEdiXML(PointNo:integer;GLNPost,SelfGLN,SelfGLNAddress:string):string;
var
// ServerIni: TIniFile;
 XML: IXMLDocument;
 RootNode, HeadNode,CurNode,PosNode,CharacteristicNode: IXMLNode;
 formatDate, DateTimeFile, FileName, Path: string;
 OldDateSeparator, OldDecimalSeparator: char;
 OldShortDateFormat,ZakazNom: string;
begin
 Result:='';
 OldDateSeparator:= SysUtils.DateSeparator;
 OldDecimalSeparator:=SysUtils.DecimalSeparator;
 OldShortDateFormat:=SysUtils.ShortDateFormat;

 try
 DateSeparator:='-';
 DecimalSeparator:='.';
 ShortDateFormat := 'yyyy-mm-dd';
 ZakazNom:=fmDemand.spSelectListDemandNom.AsString+'_'+IntToStr(PointNo);

 XML := NewXMLDocument;
 XML.Encoding := 'utf-8';
 XML.Options:= [doNodeAutoIndent];
 RootNode := XML.AddChild('ORDER');
 CurNode:=RootNode.AddChild('DOCUMENTNAME');
 CurNode.Text:= '220';
 CurNode:=RootNode.AddChild('NUMBER');
 CurNode.Text:= ZakazNom;
 CurNode:=RootNode.AddChild('DATE');
 DateTimeToString(formatDate,'yyyy-mm-dd', fmDemand.spSelectListDemandDateNakl.AsDateTime);
 CurNode.Text:=formatDate;
 CurNode:=RootNode.AddChild('DELIVERYDATE');
 CurNode.Text:=formatDate;

 HeadNode:=RootNode.AddChild('HEAD');
 CurNode:=HeadNode.AddChild('SUPPLIER');
 CurNode.Text:= GLNPost;
 CurNode:=HeadNode.AddChild('BUYER');
 CurNode.Text:= SelfGLN ;
 CurNode:=HeadNode.AddChild('DELIVERYPLACE');
 CurNode.Text:= SelfGLNAddress;
 CurNode:=HeadNode.AddChild('SENDER');
 CurNode.Text:= SelfGLN;
 CurNode:=HeadNode.AddChild('RECIPIENT');
 CurNode.Text:= GLNPost;

 with fmEditDemand do
  begin
   spSelectDemandTovar.First;
   while not spSelectDemandTovar.EOF do
    begin
     PosNode:= HeadNode.AddChild('POSITION');
     CurNode:= PosNode.AddChild('POSITIONNUMBER');
     CurNode.Text:= spSelectDemandTovar.FieldValues['PrihNo'];
     CurNode:= PosNode.AddChild('PRODUCT');
     CurNode.Text:= Copy(spSelectDemandTovar.FieldValues['BarCode'],1,13);
     CurNode:= PosNode.AddChild('ORDEREDQUANTITY');
     CurNode.Text:= spSelectDemandTovar.FieldValues['Kol'];
     CurNode:= PosNode.AddChild('PRICEWITHVAT');
     CurNode.Text:= spSelectDemandTovar.FieldValues['Price'];
     CharacteristicNode := PosNode.AddChild('CHARACTERISTIC');
     CurNode:= CharacteristicNode.AddChild('DESCRIPTION');
     CurNode.Text:= Copy(spSelectDemandTovar.FieldValues['NameTovar'],1,70);
     spSelectDemandTovar.Next;
    end;
  end;


 DateTimeToString(DateTimeFile,'yyyymmddhhmmss', Now);
// FileName:= PathEdi+cPathOrder +'\order_'+DateTimeFile+'_'+ZakazNom+'_'+GLNPost+'.xml';
 FileName:='order_'+DateTimeFile+'_'+ZakazNom+'_'+GLNPost+'.xml';
 Path:= ExtractFilePath(ParamStr(0))+'EdiOrder\';
 if not DirectoryExists(Path) then
  CreateDirectory(PChar(Path),nil);

 XML.SaveToFile(Path+FileName);
 Result:= Path+FileName;
 finally
 DateSeparator:=OldDateSeparator;
 DecimalSeparator:=OldDecimalSeparator;
 ShortDateFormat:=OldShortDateFormat;
 end;
end;

procedure TfmSaveToFilial.acSendEDIExecute(Sender: TObject);
var
 GLNPost,SelfGLN,SelfGLNAddress,FileName:string;
begin
try
 with fmEditDemand do
  begin
   Memo1.Lines.Clear;

   quWork2.close;
   quWork2.SQL.Clear;
   quWork2.SQL.Add('SELECT DataBaseName FROM Points WHERE PointNo = 1');
   quWork2.Open;
   BaseName:=quWork2.fieldByName('DataBaseName').AsString;
   quWork2.Close;

   quGetEmail.Close;
   quGetEmail.ParamByName('OKPO').AsString:=fmDemand.spSelectListDemandOKPO.AsString;
   quGetEmail.MacroByName('DBName').AsString:=BaseName ;
   quGetEmail.Open;
   GLNPost:=quGetEmail.fieldByName('GLNPost').AsString;
   if GLNPost = '' then
    begin
     ShowMessage('Не задан GLN номер поставщика!');
     exit;
    end;

   quDemandR.First;
   ProgressBar.Max := quDemandR.RecordCount;
   ProgressBar.Position := 0;
   while not quDemandR.Eof do
    begin
     Memo1.Lines.Add(quDemandRPointName.AsString+'. Формирование заказа..');
     quSelfInfo.Close;
     quSelfInfo.ParamByName('ToPointNo').AsInteger:=quDemandRPointNo.AsInteger;
     quSelfInfo.MacroByName('DBName').AsString:=BaseName ;
     quSelfInfo.Open;
     SelfGLN:=quSelfInfo.fieldByName('GLNPost').AsString;
     SelfGLNAddress:=quSelfInfo.fieldByName('GLNAddress').AsString;

     if (SelfGLN = '') or (SelfGLNAddress = '') then
      begin
       Memo1.Lines.Add(quDemandRPointName.AsString+'. Отсутствует собственный GLN фирмы или(и) GLN адреса доставки! ');
       Memo1.Lines.Add(quDemandRPointName.AsString+'. Заказ не сформирован !');
      end
     else
      begin
       Memo1.Lines.Add(quDemandRPointName.AsString+'. Запись заказа в EDI XML..');
       try
       FileName:=SaveToEdiXML(quDemandRPointNo.AsInteger,GLNPost,SelfGLN,SelfGLNAddress);
       except
        on E: exception do
         ShowMessage('Ошибка формирования файда XML ('+quDemandRPointName.AsString+'): '+E.Message)
       end;
       if FileName = '' then
        Memo1.Lines.Add(quDemandRPointName.AsString+'. Ошибка сброса заказа в EDI XML.')
       else
        Memo1.Lines.Add (quDemandRPointName.AsString+'. '+SendFile(FileName,'Заказ поставщику',fmDemand.spSelectListDemandOKPO.AsString));

      end;
     Memo1.Lines.Add(' ');
     ProgressBar.Position := ProgressBar.Position + 1;
     quDemandR.Next;
    end;
  end;
finally
quSelfInfo.Close;
quGetEmail.Close;
quColumn.Close;
end;
end;

function TfmSaveToFilial.SendFile(FileNameSource, TipDocName,OKPO: string ):string;
var FileNameDest:string;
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
    quHostToSend.ParamByName('OKPO').Value:= OKPO;
    quHostToSend.Open;
    if quHostToSend.RecordCount = 0 then
     begin
      Result:= 'Заказ не отправлен. Не задан ftp сервер для отправки файлов поставщику';
      quHostToSend.Close;
      exit;
     end;
    if (quHostToSendServer.AsString = '') or (quHostToSendPort.AsString = '') then
     begin
      Result:= 'Заказ не отправлен. Не задан сервер  и(или) порт в настройках подключения EDI';
      quHostToSend.Close;
      exit;
     end;
    if (quHostToSendUserName.AsString = '') or (quHostToSendPassword.AsString = '') then
     begin
      Result:= 'Заказ не отправлен. Не задан логин  и(или) пароль в настройках подключения EDI';
      quHostToSend.Close;
      exit;
     end;
    if quHostToSendCOutputDir.AsString = '' then
     begin
      Result:= 'Заказ не отправлен. Не задан исходящий каталог для отправки собственных заказов в настройках подключения EDI';
      quHostToSend.Close;
      exit;
     end;

    UserName := quHostToSendUserName.AsString;
    Password := quHostToSendPassword.AsString;
    Host     := quHostToSendServer.AsString;
    Port     := quHostToSendPort.AsInteger;
    Passive  := True;
    Connect;
    ChangeDir(quHostToSendCOutputDir.AsString);
    quHostToSend.Close;
    FileNameDest:= ExtractFileName(FileNameSource);
    Put(FileNameSource,FileNameDest,false);
    Result:='Заказ поставщика успешно отправлен на ftp';
  except
   on E : Exception do
    Result:='Ошибка подключения или передачи файла на ftp. '+E.message;
  end;

end;


procedure TfmSaveToFilial.IdFTP1WorkBegin(Sender: TObject;
  AWorkMode: TWorkMode; const AWorkCountMax: Integer);
begin
  TransferrignData := true;
end;

procedure TfmSaveToFilial.IdFTP1WorkEnd(Sender: TObject;
  AWorkMode: TWorkMode);
begin
  TransferrignData := false;
end;

end.
