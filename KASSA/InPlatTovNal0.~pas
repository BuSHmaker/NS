unit InPlatTovNal0;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,Dialogs,
  StdCtrls, Forms, DBCtrls, DB, Mask, ExtCtrls, Buttons, DBTables, Grids,
  DBGrids, RXDBCtrl, IniFiles, DBSumLst, RxQuery;

type
  ECashError = class (Exception);

  TfmInPlatTovNal = class(TForm)
    ScrollBox: TScrollBox;
    Label1: TLabel;
    Label4: TLabel;
    EditDate: TDBEdit;
    Label5: TLabel;
    EditSumma: TDBEdit;
    Label6: TLabel;
    EditSpravka: TDBEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    Label2: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quDolg: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    dsDolg: TDataSource;
    quDolgNaklNo: TIntegerField;
    quDolgNom: TIntegerField;
    deNom: TDBEdit;
    quMaxNom: TQuery;
    quMaxNomNom: TIntegerField;
    UpdateSQL1: TUpdateSQL;
    quRashod: TQuery;
    lcPost: TDBLookupComboBox;
    lcTipNakl: TDBLookupComboBox;
    quDolgSotrudNo: TSmallintField;
    quRashodNameCash: TStringField;
    quRashodTovarNo: TIntegerField;
    Label3: TLabel;
    quRashodNaklNo: TIntegerField;
    quPlatToNakl: TQuery;
    quWork: TQuery;
    quPlatP: TQuery;
    dsPlatP: TDataSource;
    UpdatePlatP: TUpdateSQL;
    quPlatPPlatNo: TIntegerField;
    quPlatPPostNo: TSmallintField;
    quPlatPNom: TIntegerField;
    quPlatPSumma: TBCDField;
    quPlatPSummaDolg: TBCDField;
    quPlatPDatePlat: TDateTimeField;
    quPlatPBuh: TSmallintField;
    quPlatPTipPlat: TSmallintField;
    quPlatPUserNo: TSmallintField;
    quPlatPServiceNo: TSmallintField;
    quPlatPSpravka: TStringField;
    quPlatPSotrudNo: TSmallintField;
    quPost: TQuery;
    quPostPostNo: TSmallintField;
    quPostName: TStringField;
    quPlatPNamePost: TStringField;
    quTipNakl: TQuery;
    quTipNaklTipNo: TSmallintField;
    quTipNaklTipName: TStringField;
    quPlatPBuhName: TStringField;
    quDolgSumma: TBCDField;
    quDolgSummaDolg: TBCDField;
    quDolgSummaBreak: TBCDField;
    quDolgDateNakl: TDateTimeField;
    quDolgTransport: TBCDField;
    quNaklR: TQuery;
    quDolgSumOplat: TBCDField;
    quNaklRNaklNo: TIntegerField;
    quNaklRPostNo: TSmallintField;
    quNaklRSummaDolg: TBCDField;
    quNaklRRealDateOpl: TDateTimeField;
    UpdateNaklR: TUpdateSQL;
    quRashodKol: TBCDField;
    quRashodKolBreak: TBCDField;
    quRashodPriceOut: TBCDField;
    quRashodKolOpl: TBCDField;
    UpdateRashod: TUpdateSQL;
    quRashodRasNo: TSmallintField;
    quDolgSummaBonus: TBCDField;
    quDolgSummaSurPrice: TBCDField;
    quDolgBuh: TSmallintField;
    quNaklRBuh: TSmallintField;
    quNaklRIsArh: TSmallintField;
    sbOplatAll: TSpeedButton;
    quKoreshokNakl: TQuery;
    quKoreshok: TQuery;
    quDolgSumOplatTara: TBCDField;
    quDolgSummaSaleTara: TBCDField;
    quDolgSotrudName: TStringField;
    quDolgAddress: TStringField;
    quPlatPFinCentreNo: TSmallintField;
    procedure bbOkClick(Sender: TObject);
    procedure quDolgAfterPost(DataSet: TDataSet);
    procedure quDolgSumOplatChange(Sender: TField);
    procedure RxDBGrid1Exit(Sender: TObject);
    procedure quDolgAfterInsert(DataSet: TDataSet);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure lcTipNaklExit(Sender: TObject);
    procedure quPlatPBeforePost(DataSet: TDataSet);
    procedure quPlatPNewRecord(DataSet: TDataSet);
    procedure quNaklRBeforePost(DataSet: TDataSet);
    procedure quRashodBeforePost(DataSet: TDataSet);
    procedure sbOplatAllClick(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
  private
    { private declarations }
    PostNo:integer;
   SummaTara, Summa :double;
   SpravkaForOplatTara: string;
   function SavePlatTara: integer;
   function CopyPlatToPlatTara: integer;
  public
    { public declarations }
  end;

var
  fmInPlatTovNal: TfmInPlatTovNal;
  procedure  InPlatTovNal(Buh:SmallInt;ServiceNo:integer);
implementation

uses EditDebet, Data ;

{$R *.DFM}

procedure  InPlatTovNal(Buh:SmallInt;ServiceNo:integer);
var
 PostNo:integer;
 SummaDolg:double;
begin
 PostNo:=EditDebetors(3,0);
 if PostNo=0 then exit;

 fmInPlatTovNal:=TfmInPlatTovNal.Create(Application);
 try
 fmInPlatTovNal.PostNo:=PostNo;
 with fmInPlatTovNal do
  begin
   Summa:=0;
   SummaTara := 0;
   quDolg.ParamByName('PostNo').AsInteger:=PostNo;
   quDolg.Open;
   SummaDolg:=0;
   while not(quDolg.EOF) do
    begin
     SummaDolg:=SummaDolg+quDolgSummaDolg.AsFloat;
     quDolg.Next;
    end;
   quDolg.First;
   quTipNakl.Open;
   quPost.Open;
   quPlatP.Open;
   quPlatP.Insert;
   quPlatPSotrudNo.AsInteger:=quDolgSotrudNo.AsInteger;
   quPlatPServiceNo.AsInteger := ServiceNo;
   quPlatPPostNo.AsInteger := PostNo;
   quPlatPTipPlat.AsInteger := 1;
   quPlatPUserNo.AsInteger := Data.UserNo;
   quPlatPBuh.AsInteger := 3;
   fmInPlatTovNal.Caption:=format('%s :сумма долга %2f',[quPlatPNamePost.AsString,SummaDolg]);
   fmInPlatTovNal.ActiveControl:=fmInPlatTovNal.RxDBGrid1;
   RxDBGrid1.Col:=5;
  end;
 fmInPlatTovNal.ShowModal;
 finally
 fmInPlatTovNal.quDolg.Close;
 fmInPlatTovNal.quPost.Close;
 fmInPlatTovNal.quTipNakl.Close;
 fmInPlatTovNal.quPlatP.Close;
 fmInPlatTovNal.Free;
 end;
end;

procedure TfmInPlatTovNal.bbOkClick(Sender: TObject);
var
 PlatNoTara, i : integer;
begin
 i:=GetInfoDay(quPlatPDatePlat.AsDateTime);
 if i<>0 then
  begin
   if i=-1 then
    ShowMessage('День не открыт!')
   else
    ShowMessage('День закрыт!');
   exit;
  end;

// dmDataModuleNS.dbDataBaseNS.StartTransaction;
// try
 if Summa > 0 then
  begin
   quPlatP.Post;
   if SummaTara > 0 then
   PlatNoTara := CopyPlatToPlatTara;
  end
  else if SummaTara > 0 then PlatNoTara := SavePlatTara else Exit;
 quDolg.First;
 while not(quDolg.EOF) do
  begin
   if quDolgSumOplat.AsFloat>0.01 then
    begin
     quNaklR.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
     quNaklR.Open;
     quNaklR.Edit;
     quNaklRSummaDolg.AsCurrency:=quNaklRSummaDolg.AsCurrency-quDolgSumOplat.AsCurrency;
     if (abs(quDolgSumOplat.AsFloat-quDolgSummaDolg.AsFloat)<0.01) then
      quNaklRBuh.AsInteger:=quPlatPBuh.AsInteger;
     if abs(quNaklRSummaDolg.AsFloat)<=0.01 then
      begin
       quNaklRRealDateOpl.AsDateTime:=quPlatPDatePlat.AsDateTime;
       quNaklRIsArh.AsInteger:=1;
      end;
     quNaklR.Post;
     quNaklR.Close;

     quPlatToNakl.ParamByName('PlatNo').AsInteger:=quPlatPPlatNo.AsInteger;
     quPlatToNakl.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
     quPlatToNakl.ParamByName('Summa').AsFloat:=quDolgSumOplat.AsFloat;
     quPlatToNakl.ExecSQL;
     // Авто запись корешков
     quKoreshokNakl.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
     quKoreshokNakl.ParamByName('Summa').AsFloat:=quDolgSumOplat.AsFloat;
     quKoreshokNakl.ExecSQL;
     quKoreshok.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
     quKoreshok.ExecSQL;

    end;
    // Оплата тары
   if quDolgSumOplatTara.AsFloat>0.01 then
    begin
     quNaklR.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
     quNaklR.Open;
     quNaklR.Edit;
     quNaklRSummaDolg.AsCurrency:=quNaklRSummaDolg.AsCurrency-quDolgSumOplatTara.AsCurrency;
     if (abs(quDolgSumOplatTara.AsFloat-quDolgSummaDolg.AsFloat)<0.01) then
      quNaklRBuh.AsInteger:=quPlatPBuh.AsInteger;
     if abs(quNaklRSummaDolg.AsFloat)<=0.01 then
      begin
       quNaklRRealDateOpl.AsDateTime:=quPlatPDatePlat.AsDateTime;
       quNaklRIsArh.AsInteger:=1;
      end;
     quNaklR.Post;
     quNaklR.Close;
     quPlatToNakl.ParamByName('PlatNo').AsInteger:=PlatNoTara;
     quPlatToNakl.ParamByName('NaklNo').AsInteger:=quDolgNaklNo.AsInteger;
     quPlatToNakl.ParamByName('Summa').AsFloat:=quDolgSumOplatTara.AsFloat;
     quPlatToNakl.ExecSQL;
    end;
   quDolg.Next;
  end;
// except
//   dmDataModuleNS.dbDatabaseNS.Rollback;
// raise
// end;
// dmDataModuleNS.dbDatabaseNS.Commit;
 fmInPlatTovNal.ModalResult:=mrOk;
 fmInPlatTovNal.Close;
end;

procedure TfmInPlatTovNal.quDolgAfterPost(DataSet: TDataSet);
var
 Rec:TBookmarkStr;
begin
 Rec:=quDolg.Bookmark;
 quDolg.DisableControls;
 quDolg.First;
 Summa:=0;
 SummaTara := 0;
 while not quDolg.EOF do
  begin
   Summa:=Summa+quDolgSumOplat.AsFloat;
   SummaTara := SummaTara + quDolgSumOplatTara.AsFloat;
   quDolg.Next;
  end;
 if Summa > 0 then
  quPlatPSumma.AsFloat:=Summa
  else
   if SummaTara > 0 then
      quPlatPSumma.AsFloat:=SummaTara
        else quPlatPSumma.AsFloat:=0;
 quDolg.Bookmark:=Rec;
 quDolg.EnableControls;
end;

procedure TfmInPlatTovNal.quDolgSumOplatChange(Sender: TField);
begin
 if (quDolgSumOplat.AsCurrency+quDolgSumOplatTara.AsCurrency)>quDolgSummaDolg.AsCurrency then
  begin
   SysUtils.Beep;
   //quDolgSumOplat.AsFloat:=0;
  end;
end;

procedure TfmInPlatTovNal.RxDBGrid1Exit(Sender: TObject);
var
 Rec:TBookmarkStr;
 Spravka, SpravkaTara :string;
 ListNo,ListDate:TStringList;
 ListNoTara,ListDateTara:TStringList;
 i:integer;
begin
 Spravka := '';
 SpravkaTara := '';
 if RxDBGrid1.DataSource.DataSet.State in [dsEdit] then
  RxDBGrid1.DataSource.DataSet.Post;

 ListNo:=TStringList.Create;;
 ListDate:=TStringList.Create;
 ListNoTara:=TStringList.Create;;
 ListDateTara:=TStringList.Create;
 Rec:=quDolg.Bookmark;
 quDolg.DisableControls;
 quDolg.First;
 while not quDolg.EOF do
  begin
   if quDolgSumOplat.AsFloat>0 then
    begin
     ListNo.Add(quDolgNom.AsString);
     ListDate.Add(quDolgDateNakl.AsString);
    end;
   if quDolgSumOplatTara.AsFloat>0 then
    begin
     ListNoTara.Add(quDolgNom.AsString);
     ListDateTara.Add(quDolgDateNakl.AsString);
    end;
   quDolg.Next;
  end;
 quDolg.Bookmark:=Rec;
 quDolg.EnableControls;
 if ListNo.Count>1 then
  Spravka:='Накладные №№ '
  else
  Spravka:='Накладная № ';
 for i:=0 to ListNo.Count-1 do
  Spravka:=Spravka+ListNo.Strings[i]+',';
 Spravka:=Spravka+' от ';
 for i:=0 to ListDate.Count-1 do
  Spravka:=Spravka+ListDate.Strings[i]+',';
  if Spravka <> '' then
  Spravka:=Copy(Spravka, 1, Length(Spravka)-1);
 // Подпись для тары
 if ListNoTara.Count>1 then
  SpravkaTara:='За тару накл. №№ '
  else
  SpravkaTara:='За тару накл. № ';
 for i:=0 to ListNoTara.Count-1 do
  SpravkaTara:=SpravkaTara+ListNoTara.Strings[i]+',';
 SpravkaTara:=SpravkaTara+' от ';
 for i:=0 to ListDateTara.Count-1 do
  SpravkaTara :=SpravkaTara + ListDateTara.Strings[i]+',';
  if SpravkaTara <> '' then
     SpravkaTara :=Copy(SpravkaTara, 1, Length(SpravkaTara)-1);
  if ListNo.Count > 0 then quPlatPSpravka.AsString:=Spravka
   else
   if ListNoTara.Count > 0 then quPlatPSpravka.AsString:=SpravkaTara;
   if ListNoTara.Count > 0 then SpravkaForOplatTara := SpravkaTara;

 lcTipNaklExit(Sender);
end;

procedure TfmInPlatTovNal.quDolgAfterInsert(DataSet: TDataSet);
begin
 quDolg.Cancel;
end;

procedure TfmInPlatTovNal.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (quDolgSumOplat.AsCurrency>quDolgSummaDolg.AsCurrency) or
    ((quDolgSummaBonus.AsFloat>0) and (quDolgSummaSurPrice.AsFloat=0) and (quDolgBuh.AsInteger=1))
  then
  AFont.Color:=clRed;
end;

procedure TfmInPlatTovNal.lcTipNaklExit(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 quMaxNom.Close;
 quMaxNom.ParamByName('Buh').AsInteger:=quPlatPBuh.AsInteger;
 quMaxNom.Open;
 quPlatPNom.AsInteger:=quMaxNomNom.AsInteger+1;
 quMaxNom.Close;
 Screen.Cursor:=crDefault;
end;

procedure TfmInPlatTovNal.quPlatPBeforePost(DataSet: TDataSet);
begin
 if quPlatP.State=dsInsert then
  begin
   dmDataModule.spGetPlatNoPlatP.Open;
   quPlatPPlatNo.AsInteger:=dmDataModule.spGetPlatNoPlatPPlatNo.AsInteger;
   dmDataModule.spGetPlatNoPlatP.Close;
   UpdatePlatP.Apply(ukInsert)
  end
 else
  UpdatePlatP.Apply(ukModify);
end;

procedure TfmInPlatTovNal.quPlatPNewRecord(DataSet: TDataSet);
begin
 quPlatPDatePlat.AsDateTime:=Data.GetDateFromSQL;
 quPlatPSummaDolg.AsFloat := 0;
 quPlatPFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
end;

procedure TfmInPlatTovNal.quNaklRBeforePost(DataSet: TDataSet);
begin
 UpdateNaklR.Apply(ukModify);
end;

procedure TfmInPlatTovNal.quRashodBeforePost(DataSet: TDataSet);
begin
 if quRashod.State=dsEdit then
  UpdateRashod.Apply(ukModify);
end;

procedure TfmInPlatTovNal.sbOplatAllClick(Sender: TObject);
var
 AP:TDataSetNotifyEvent;
begin
 quDolg.DisableControls;
 AP:=quDolgAfterPost;
 quDolg.AfterPost:=nil;
 try
 quDolg.First;
 while not quDolg.Eof do
  begin
   quDolg.Edit;
   quDolgSumOplat.AsCurrency:=quDolgSummaDolg.AsCurrency;
   quDolg.Post;
   quDolg.Next;
  end;
 finally
 quDolg.AfterPost:=AP;
 quDolg.EnableControls;
 end;
 quDolg.Edit;
 quDolg.Post;
end;

function TfmInPlatTovNal.SavePlatTara: integer;
begin
  quPlatPTipPlat.AsInteger := 5;
  quPlatPSpravka.AsString := SpravkaForOplatTara;
  quPlatP.Post;
  Result := quPlatPPlatNo.AsInteger;
end;

function TfmInPlatTovNal.CopyPlatToPlatTara: integer;
var  PlatNo : integer;
begin
 quWork.Close;
 quWork.SQL.Clear;
 quWork.SQL.Add('INSERT INTO PlatP_(PlatNo, Nom, PostNo, DatePlat, Summa, '+
                ' SummaDolg, Buh, Spravka, SotrudNo, TipPlat, UserNo, ServiceNo) '+
                ' VALUES(:PlatNo, :Nom, :PostNo, :DatePlat, :Summa, :SummaDolg, '+
                ' :Buh, :Spravka, :SotrudNo, 5, :UserNo, :ServiceNo)' );
 quWork.Prepare;
 quMaxNom.Close;
 quMaxNom.ParamByName('Buh').AsInteger:=quPlatPBuh.AsInteger;
 quMaxNom.Open;
 quWork.ParamByName('Nom').AsInteger := quMaxNomNom.AsInteger+1;
 quMaxNom.Close;
 dmDataModule.spGetPlatNoPlatP.Open;
 PlatNo := dmDataModule.spGetPlatNoPlatPPlatNo.AsInteger;
 quWork.ParamByName('PlatNo').AsInteger := PlatNo;
 quWork.ParamByName('PostNo').AsInteger := quPlatPPostNo.AsInteger;
 quWork.ParamByName('DatePlat').AsDateTime := quPlatPDatePlat.AsDateTime;
 quWork.ParamByName('Summa').AsFloat := SummaTara;
 quWork.ParamByName('SummaDolg').AsInteger := 0;
 quWork.ParamByName('Buh').AsInteger := quPlatPBuh.AsInteger;
 quWork.ParamByName('Spravka').AsString := SpravkaForOplatTara;
 quWork.ParamByName('SotrudNo').AsInteger := quPlatPSotrudNo.AsInteger;
 quWork.ParamByName('UserNo').AsInteger := quPlatPUserNo.AsInteger;
 quWork.ParamByName('ServiceNo').AsInteger := quPlatPServiceNo.AsInteger;
 quWork.ExecSQL;
 Result := PlatNo;
end;

procedure TfmInPlatTovNal.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
begin
 quDolg.Close;
 case ACol of
  0:quDolg.MacroByName('_order').AsString:='NaklR.Nom';
  1:quDolg.MacroByName('_order').AsString:='NaklR.DateNakl';
  2:quDolg.MacroByName('_order').AsString:='NaklR.Summa';
  3:quDolg.MacroByName('_order').AsString:='NaklR.SummaSaleTara';
  4:quDolg.MacroByName('_order').AsString:='NaklR.SummaDolg';
  7:quDolg.MacroByName('_order').AsString:='Sotrud.SotrudName';
  8:quDolg.MacroByName('_order').AsString:='AddressPost.Address, NaklR.DateNakl';
 end;
 quDolg.Open;
 quDolg.Edit;
 quDolgSumOplatChange(nil);
 quDolg.Post; 
end;

end.
