unit InPlatTovNal1;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,Dialogs,
  StdCtrls, Forms, DBCtrls, DB, Mask, ExtCtrls, Buttons, DBTables, Grids,
  DBGrids, RXDBCtrl, IniFiles, RxMemDS, Menus, ActnList, DBGridEh, RxQuery,
  DBSumLst;

type
  ECashError = class (Exception);

  TfmInPlatTovNalSotrud = class(TForm)
    ScrollBox: TScrollBox;
    Panel1: TPanel;
    Panel2: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    dsDolg: TDataSource;
    quMaxNom: TQuery;
    quMaxNomNom: TIntegerField;
    UpdateSQL1: TUpdateSQL;
    quRashod: TQuery;
    quRashodNameCash: TStringField;
    quRashodTovarNo: TIntegerField;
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
    quNaklR: TQuery;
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
    quNaklRBuh: TSmallintField;
    quNaklRIsArh: TSmallintField;
    sbOplatAll: TSpeedButton;
    quKoreshokNakl: TQuery;
    quKoreshok: TQuery;
    mdPlat: TRxMemoryData;
    mdPlatPostNo: TIntegerField;
    mdPlatPostName: TStringField;
    mdPlatSumma: TFloatField;
    dsPlat: TDataSource;
    mdPlatNom: TIntegerField;
    mdPlatDatePlat: TDateField;
    mdPlatSpravka: TStringField;
    ActionList1: TActionList;
    acAdd: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    DBGridEh1: TDBGridEh;
    quDolg: TRxQuery;
    quDolgKoreshokNo: TIntegerField;
    quDolgDateKoreshok: TDateTimeField;
    quDolgSotrudTip: TSmallintField;
    quDolgSummaZayavkiInKoreshok: TBCDField;
    quDolgDatePolucheno: TDateTimeField;
    quDolgPostNo: TSmallintField;
    quDolgName: TStringField;
    quDolgCondition: TSmallintField;
    quDolgSotrudName: TStringField;
    quDolgTipName: TStringField;
    quDolgAddress: TStringField;
    quDolgSumma: TBCDField;
    quDolgSummaDolg: TBCDField;
    quDolgSummaBreak: TBCDField;
    quDolgDateNakl: TDateTimeField;
    quDolgSumOplat: TBCDField;
    quDolgNom: TIntegerField;
    quDolgNaklNo: TIntegerField;
    quDolgTransport: TBCDField;
    quDolgSummaBonus: TBCDField;
    quDolgSummaSurPrice: TBCDField;
    quDolgBuh: TSmallintField;
    Label1: TLabel;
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
    procedure ReloadMemoryPlatTable;
    procedure acAddExecute(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { private declarations }
    CountNakl,
    Buh, ServiceNo,  SotrudNo:integer;
    SearchString : string;
  public
    { public declarations }
  end;

var
  fmInPlatTovNalSotrud: TfmInPlatTovNalSotrud;
  procedure  InPlatTovNalSotrud(Buh:SmallInt;ServiceNo:integer);
  procedure  InPlatTovNalExpedition(Buh:SmallInt;ServiceNo:integer);
implementation

uses  sotrud, Data;

{$R *.DFM}

procedure  InPlatTovNalExpedition(Buh:SmallInt;ServiceNo:integer);
var
 SummaDolg:double;
begin

 fmInPlatTovNalSotrud:=TfmInPlatTovNalSotrud.Create(Application);
 try
 fmInPlatTovNalSotrud.SotrudNo:=0;
 fmInPlatTovNalSotrud.Buh := Buh;
 fmInPlatTovNalSotrud.ServiceNo := ServiceNo;
 with fmInPlatTovNalSotrud do
  begin
   quDolg.ParamByName('SotrudNo').AsInteger:=0;
//   quDolg.MacroByName('_where').AsString :=
//   ' (NaklR.NaklNo in (Select HodkaD.NaklNo from HodkaD, HodkaM where HodkaM.HodkaNo = HodkaD.HodkaNo and HodkaM.ExpeditorNo = :ExpeditorNo))';
   quDolg.MacroByName('_order').AsString :='Post.Name, NaklR.DateNakl';
   quDolg.Prepare;
//   quDolg.ParamByName('ExpeditorNo').AsInteger:=RecAllSotrud2.No;
   quDolg.Open;
   quDolg.First;
   SummaDolg:=0;
   while not(quDolg.EOF) do
    begin
     SummaDolg:=SummaDolg+quDolgSummaDolg.AsFloat;
     quDolg.Next;
    end;
   quDolg.First;
//   S1 := 'экспедиции'; //RecAllSotrud2.Name;
   fmInPlatTovNalSotrud.Caption:=format('Не оплаченные накладные по экспедиции на сумму %8.2f',[SummaDolg]);
   fmInPlatTovNalSotrud.ActiveControl:=fmInPlatTovNalSotrud.RxDBGrid1;
   RxDBGrid1.Col:=6;
  end;
 fmInPlatTovNalSotrud.ShowModal;
 finally
 fmInPlatTovNalSotrud.quDolg.Close;
 fmInPlatTovNalSotrud.Free;
 end;
end;


procedure  InPlatTovNalSotrud(Buh:SmallInt;ServiceNo:integer);
var
 RecAllSotrud, RecAllSotrud2 : TRecAllSotrud;
 SummaDolg:double;
 s1:string;
begin
 RecAllSotrud:= AllSotrud;
 if RecAllSotrud.No=-1 then exit;

 fmInPlatTovNalSotrud:=TfmInPlatTovNalSotrud.Create(Application);
 try
 fmInPlatTovNalSotrud.SotrudNo:=RecAllSotrud.No;
 fmInPlatTovNalSotrud.Buh := Buh;
 fmInPlatTovNalSotrud.ServiceNo := ServiceNo;
 with fmInPlatTovNalSotrud do
  begin
   quDolg.ParamByName('SotrudNo').AsInteger:=SotrudNo;
   if RecAllSotrud.Tip = 2 then
     begin
        RecAllSotrud2 := AllSotrud(False);
        if RecAllSotrud2.No=-1 then exit;
        quDolg.MacroByName('_where').AsString :=
        ' (NaklR.NaklNo in (Select HodkaD.NaklNo from HodkaD, HodkaM where HodkaM.HodkaNo = HodkaD.HodkaNo and HodkaM.ExpeditorNo = :ExpeditorNo))';
        quDolg.MacroByName('_order').AsString :='NaklR.Buh, Koreshok.DateKoreshok, NaklR.DateNakl, Post.PostNo';
        quDolg.Prepare;
        quDolg.ParamByName('ExpeditorNo').AsInteger:=RecAllSotrud2.No;
     end;
   quDolg.Open;
   quDolg.First;
   SummaDolg:=0;
   while not(quDolg.EOF) do
    begin
     SummaDolg:=SummaDolg+quDolgSummaDolg.AsFloat;
     quDolg.Next;
    end;
   if RecAllSotrud.Tip = 2 then S1 := RecAllSotrud2.Name
                           else S1 := RecAllSotrud.Name;
   fmInPlatTovNalSotrud.Caption:=format('Не оплаченные накладные по  %s на сумму %8.2f',[S1,SummaDolg]);
   fmInPlatTovNalSotrud.ActiveControl:=fmInPlatTovNalSotrud.RxDBGrid1;
   RxDBGrid1.Col:=6;
  end;
 fmInPlatTovNalSotrud.ShowModal;
 finally
 fmInPlatTovNalSotrud.quDolg.Close;
 fmInPlatTovNalSotrud.Free;
 end;
end;

procedure TfmInPlatTovNalSotrud.bbOkClick(Sender: TObject);
var
 i:integer;
begin
 mdPlat.First;
 while not mdPlat.Eof do
  begin
   i:=GetInfoDay(mdPlatDatePlat.AsDateTime);
   if i<>0 then
    begin
     if i=-1 then
      ShowMessage(mdPlatDatePlat.AsString+' День не открыт!')
     else
      ShowMessage(mdPlatDatePlat.AsString+' День закрыт!');
     //break;
     exit;
    end;
   mdPlat.Next;
  end;

 quPlatP.Open;
 mdPlat.First;
 while not mdPlat.Eof do
  begin
     quPlatP.Insert;
     quPlatPPostNo.AsInteger := mdPlatPostNo.AsInteger;
     quPlatPDatePlat.AsDateTime := mdPlatDatePlat.AsDateTime;
     quPlatPSumma.AsFloat := mdPlatSumma.AsFloat;
     quPlatPSpravka.AsString := mdPlatSpravka.AsString;
     quPlatPSotrudNo.AsInteger := SotrudNo;
     quPlatPTipPlat.AsInteger := 1;
     quPlatPBuh.AsInteger := Buh;
     quPlatPServiceNo.AsInteger := ServiceNo;
     quPlatP.Post;
     quDolg.First;
     quDolg.DisableControls;  /////////////
     while not(quDolg.EOF) do
      begin
       if (quDolgSumOplat.AsFloat>0.01) and
          (mdPlatPostNo.AsInteger = quDolgPostNo.AsInteger) then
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
       quDolg.Next;
      end;
      mdPlat.Next;
   end;
   quPlatP.Close;
   quDolg.EnableControls;  /////////////

 fmInPlatTovNalSotrud.ModalResult:=mrOk;
 fmInPlatTovNalSotrud.Close;
end;

procedure TfmInPlatTovNalSotrud.quDolgAfterPost(DataSet: TDataSet);
var
 Rec:TBookmarkStr;
begin
 Rec:=quDolg.Bookmark;
  quDolg.DisableControls;
    ReloadMemoryPlatTable;
  quDolg.Bookmark:=Rec;
 quDolg.EnableControls;
end;

procedure TfmInPlatTovNalSotrud.quDolgSumOplatChange(Sender: TField);
begin
 if quDolgSumOplat.AsCurrency>quDolgSummaDolg.AsCurrency then
  begin
   SysUtils.Beep;
   //quDolgSumOplat.AsFloat:=0;
  end;
end;

procedure TfmInPlatTovNalSotrud.RxDBGrid1Exit(Sender: TObject);
begin
 if RxDBGrid1.DataSource.DataSet.State in [dsEdit] then
  RxDBGrid1.DataSource.DataSet.Post;
end;

procedure TfmInPlatTovNalSotrud.quDolgAfterInsert(DataSet: TDataSet);
begin
 quDolg.Cancel;
end;

procedure TfmInPlatTovNalSotrud.RxDBGrid1GetCellParams(Sender: TObject;
  Field: TField; AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (quDolgSumOplat.AsCurrency>quDolgSummaDolg.AsCurrency) or
    ((quDolgSummaBonus.AsFloat>0) and (quDolgSummaSurPrice.AsFloat=0) and (quDolgBuh.AsInteger=1))
  then
  AFont.Color:=clRed;
end;

procedure TfmInPlatTovNalSotrud.lcTipNaklExit(Sender: TObject);
begin
 Screen.Cursor:=crHourGlass;
 Screen.Cursor:=crDefault;
end;

procedure TfmInPlatTovNalSotrud.quPlatPBeforePost(DataSet: TDataSet);
begin
 Screen.Cursor:=crHourGlass;
 if quPlatP.State=dsInsert then
  begin
   dmDataModule.spGetPlatNoPlatP.Open;
   quPlatPPlatNo.AsInteger:=dmDataModule.spGetPlatNoPlatPPlatNo.AsInteger;
   dmDataModule.spGetPlatNoPlatP.Close;
   quMaxNom.Close;
//   quPlatPBuh.AsInteger := 3;
   quMaxNom.ParamByName('Buh').AsInteger:=quPlatPBuh.AsInteger;
   quMaxNom.Open;
   quPlatPNom.AsInteger:=quMaxNomNom.AsInteger+1;
   quMaxNom.Close;
   UpdatePlatP.Apply(ukInsert)
  end
 else
  UpdatePlatP.Apply(ukModify);
 Screen.Cursor:=crDefault;
end;

procedure TfmInPlatTovNalSotrud.quPlatPNewRecord(DataSet: TDataSet);
begin
 quPlatPDatePlat.AsDateTime:=Data.GetDateFromSQL;
 quPlatPFinCentreNo.AsInteger:=dmDataModule.FinCentreNo;
end;

procedure TfmInPlatTovNalSotrud.quNaklRBeforePost(DataSet: TDataSet);
begin
 UpdateNaklR.Apply(ukModify);
end;

procedure TfmInPlatTovNalSotrud.quRashodBeforePost(DataSet: TDataSet);
begin
 if quRashod.State=dsEdit then
  UpdateRashod.Apply(ukModify);
end;

procedure TfmInPlatTovNalSotrud.sbOplatAllClick(Sender: TObject);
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

procedure TfmInPlatTovNalSotrud.ReloadMemoryPlatTable;
var NaklNo : integer;
begin
 quDolg.DisableConstraints;
 NaklNo := quDolgNaklNo.AsInteger;
 quDolg.Filter := 'SumOplat > 0';
 quDolg.Filtered := True;
 quDolg.First;
 CountNakl := 0;
 mdPlat.Close;
 mdPlat.Open;
 mdPlat.SortOnFields('PostNo',False,True);
 while not quDolg.Eof do
   begin
     CountNakl := CountNakl+1;
     if mdPlat.Locate('PostNo',quDolgPostNo.AsInteger,[]) then
       begin
         mdPlat.Edit;
         mdPlatSumma.AsFloat := mdPlatSumma.AsFloat + quDolgSumOplat.AsFloat;
         mdPlatSpravka.AsString := mdPlatSpravka.AsString + '; '+
           'Накл. № '+ quDolgNom.AsString + ' от '+ quDolgDateNakl.AsString;
         mdPlat.Post;
       end
       else
       begin
         mdPlat.Insert;
         mdPlatPostNo.AsInteger := quDolgPostNo.AsInteger;
         mdPlatPostName.AsString := quDolgName.AsString;
         mdPlatSpravka.AsString := 'Накл. № '+ quDolgNom.AsString + ' от '+ quDolgDateNakl.AsString;
         mdPlatSumma.AsFloat := quDolgSumOplat.AsFloat;
         mdPlatDatePlat.AsDateTime := Data.GetDateFromSQL;
         mdPlat.Post;
       end;
     quDolg.Next;
   end;
 quDolg.Filter := '';
 quDolg.Filtered := False;
 quDolg.Locate('NaklNo',NaklNo,[]);
 quDolg.EnableConstraints;
 Label1.Caption := IntToStr(CountNakl);
end;

procedure TfmInPlatTovNalSotrud.acAddExecute(Sender: TObject);
begin
 quDolg.Edit;
   quDolgSumOplat.AsCurrency:=quDolgSummaDolg.AsCurrency;
 quDolg.Post;
end;

procedure TfmInPlatTovNalSotrud.RxDBGrid1KeyPress(Sender: TObject;
  var Key: Char);
var Found:boolean;
begin
 if (Key in ['+','*','-']) then Key:=Chr(0);
 if (Key in SearchSetWithoutDigits) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[2].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   Found:=False;
   SearchString:='';
   end;
   if RxDBGrid1.Columns[2].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  SearchString:='';
end;

procedure TfmInPlatTovNalSotrud.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

end.
