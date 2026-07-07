unit DolgTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, ExtCtrls, StdCtrls,
  Buttons, frxClass, frxDBSet, ComCtrls, ActnList, Menus, ToolWin;

type
  TfmDolgTara = class(TForm)
    Panel1: TPanel;
    bbExit: TBitBtn;
    bbOtchet: TBitBtn;
    bbDolgAll: TBitBtn;
    spDolgTara: TStoredProc;
    dsDolgTara: TDataSource;
    spTara_WriteSaldo: TStoredProc;
    spDolgTaraCross: TStoredProc;
    dsDolgTaraCross: TDataSource;
    frxUserDataset1: TfrxUserDataset;
    frxDBDolgTaraCross: TfrxDBDataset;
    quWork: TQuery;
    spDolgTaraName: TStringField;
    spDolgTaraPostNo: TSmallintField;
    spDolgTaraDateSaldoIn: TDateTimeField;
    spDolgTaraSummaDolg: TBCDField;
    spDolgTaraSotrudName: TStringField;
    spDolgTaraSummaIn: TBCDField;
    spDolgTaraSummaRas: TBCDField;
    spDolgTaraSummaPrih: TBCDField;
    spDolgTaraSummaOplat: TBCDField;
    bbSvod: TBitBtn;
    frxDBDolgTara: TfrxDBDataset;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    RxDBGrid1: TRxDBGrid;
    ActionList1: TActionList;
    PopupMenuPrint: TPopupMenu;
    acPrintOnTara: TAction;
    acPrintSvod: TAction;
    acPrintAllDolg: TAction;
    acExit: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    N1: TMenuItem;
    acPrintOnTara1: TMenuItem;
    N2: TMenuItem;
    acEditDolgTara: TAction;
    ToolButton4: TToolButton;
    acPrintAllDolgOnDate: TAction;
    N3: TMenuItem;
    spDolgTaraCrossOnDate: TStoredProc;
    dsDolgTaraCrossOnDate: TDataSource;
    frxDBDolgTaraCrossOnDate: TfrxDBDataset;
    frxUserDataset2: TfrxUserDataset;
    frxReport2: TfrxReport;
    frxReport1: TfrxReport;
    acTaraDolgToMoney: TAction;
    frxReport3: TfrxReport;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure bbOtchetClick(Sender: TObject);
    procedure bbDolgAllClick(Sender: TObject);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure frxUserDataset1First(Sender: TObject);
    procedure frxUserDataset1Next(Sender: TObject);
    procedure frxUserDataset1CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxReport2GetValue(const ParName: String;
      var ParValue: Variant);
    procedure bbSvodClick(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acPrintSvodExecute(Sender: TObject);
    procedure acPrintOnTaraExecute(Sender: TObject);
    procedure acPrintAllDolgExecute(Sender: TObject);
    procedure acEditDolgTaraExecute(Sender: TObject);
    procedure acPrintAllDolgOnDateExecute(Sender: TObject);
    procedure frxUserDataset2CheckEOF(Sender: TObject; var EOF: Boolean);
    procedure frxUserDataset2First(Sender: TObject);
    procedure frxUserDataset2Next(Sender: TObject);
    procedure frxReport3GetValue(const ParName: String;
      var ParValue: Variant);
    procedure DolgTaraCrossOnDate(TipTara : integer);
  private
    { Private declarations }
   SearchString:string;
   Coln:integer;
  public
   RepTitle : String;
    { Public declarations }
  end;

type PSumTara=^TSumTara;
     TSumTara = record
      TaraNo  :integer;
      Summa   :double;
     end;

var
  fmDolgTara: TfmDolgTara;
  procedure DolgTara;
  procedure DolgSaleTaraCrossOnDate;
implementation


uses data, EditDolgTara0, qrTaraPost0, GetDate0, GetMonth0, SelectItem0,
  SelectTara0;

{$R *.DFM}
var
 ListTara:TList;

procedure DolgSaleTaraCrossOnDate;
begin
 fmDolgTara:=TfmDolgTara.Create(Application);
 try
 fmDolgTara.DolgTaraCrossOnDate(3);
 finally
 fmDolgTara.Free;
 end;
end;
procedure DolgTara;
begin
 Screen.Cursor:=crHourGlass;
 fmDolgTara:=TfmDolgTara.Create(Application);
 try
 with fmDolgTara do
  begin
   spDolgTara.Open;
  end;
 Screen.Cursor:=crDefault;
 fmDolgTara.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmDolgTara.spDolgTara.Close;
 fmDolgTara.Free;
 end;
end;
procedure TfmDolgTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DOWN,VK_UP:SearchString:='';
  VK_RETURN:EditDolgTara(spDolgTaraPostNo.AsInteger);
 end;
end;

procedure TfmDolgTara.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
 if Key in data.SearchSet then
  begin
   SearchString:=SearchString+Key;
   if not spDolgTara.Locate('Name',SearchString,[loPartialKey,loCaseInsensitive])then
    begin
     SysUtils.Beep;
     SearchString:=Copy(SearchString,1,length(SearchString)-1);
    end
  end
 else
  SearchString:='';
end;

procedure TfmDolgTara.RxDBGrid1DblClick(Sender: TObject);
begin
 acEditDolgTara.Execute;
 {
 EditDolgTara(spDolgTaraPostNo.AsInteger);}
end;

procedure TfmDolgTara.bbOtchetClick(Sender: TObject);
begin
{ TaraPost(spDolgTaraPostNo.AsInteger,
          0,
          0                );}
end;

procedure TfmDolgTara.bbDolgAllClick(Sender: TObject);
{var
 P:PSumTara;
 i,l:integer;   }
begin
{ l:=SelectItem('Печать',['Без лимитов','С лимитами']);
 if l=-1 then exit;

 ListTara:=TList.Create;
 Screen.Cursor:=crHourGlass;
 spDolgTaraCross.Open;
 for i:=2 to spDolgTaraCross.FieldCount-1 do
  begin
   New(P);
   P^.TaraNo:=StrToInt(Copy(spDolgTaraCross.Fields[i].FieldName,2,10));
   P^.Summa:=0;
   ListTara.Add(P);
  end;
  ChDir(ExtractFilePath(ParamStr(0)));
 case l of
   //переделать на фр3
  0:frxReport1.LoadFromFile(PathFR3+'DolgTara0.fr3');
  1:frxReport1.LoadFromFile(PathFR3+'DolgTara1.fr3');
 end;
 Screen.Cursor:=crDefault;
 frxReport1.ShowReport;
 spDolgTaraCross.Close;
 for i:=0 to ListTara.Count-1 do
  FreeMem(PSumTara(ListTara.Items[i]));
 ListTara.Free;}
end;

procedure TfmDolgTara.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
var
 i:integer;
begin
  if ParName='RepTitle' then ParValue:=RepTitle;

  if ParName='Cell' then
  begin
   ParValue:='';
    begin
     spDolgTaraCross.Fields[Coln].AsFloat;
     ParValue:=format('%.0f',[spDolgTaraCross.Fields[Coln].AsFloat]);
     for i:=0 to ListTara.Count-1 do
      begin
       if PSumTara(ListTara.Items[i])^.TaraNo =StrToInt(Copy(spDolgTaraCross.Fields[Coln].FieldName,2,10)) then
        begin
         PSumTara(ListTara.Items[i])^.Summa:=PSumTara(ListTara.Items[i])^.Summa+spDolgTaraCross.Fields[Coln].AsFloat;
         break;
        end;
      end;
    end;
  end;

 if ParName='SummaCell' then
  begin
   ParValue:=0;
   for i:=0 to ListTara.Count-1 do
    begin
     if PSumTara(ListTara.Items[i])^.TaraNo=StrToInt(Copy(spDolgTaraCross.Fields[Coln].FieldName,2,10)) then
      begin
       ParValue:=PSumTara(ListTara.Items[i])^.Summa;
       break;
      end
    end;
  end;

 if ParName='NameCol' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select NameTara from Tara where TaraNo=:TaraNo');
   quWork.ParamByName('TaraNo').AsString:=Copy(spDolgTaraCross.Fields[Coln].FieldName,2,10);
   quWork.Open;
   ParValue:=quWork.FieldByName('NameTara').AsString;
   quWork.Close;
  end;

 if ParName='LimitDolg' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Kol from LimitDolgTara where PostNo=:PostNo and TaraNo=:TaraNo');
   quWork.ParamByName('PostNo').AsInteger:=spDolgTaraCross.FieldByName('PostNo').AsInteger;
   quWork.ParamByName('TaraNo').AsString:=Copy(spDolgTaraCross.Fields[Coln].FieldName,2,10);
   quWork.Open;
   ParValue:=quWork.FieldByName('Kol').AsFloat;
   quWork.Close;
  end;

 if ParName='SotrudName' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select SotrudName from Sotrud,AddressPost where AddressPost.PostNo=:PostNo and AddressPost.SotrudNo=Sotrud.SotrudNo and AddressPost.AddressNo=1 ');
   quWork.ParamByName('PostNo').AsInteger:=spDolgTaraCross.FieldByName('PostNo').AsInteger;
   quWork.Open;
   ParValue:=quWork.FieldByName('SotrudName').AsString;
   quWork.Close;
  end;
end;

procedure TfmDolgTara.frxUserDataset1First(Sender: TObject);
begin
 Coln:=2;
end;

procedure TfmDolgTara.frxUserDataset1Next(Sender: TObject);
begin
 Inc(Coln);
end;

procedure TfmDolgTara.frxUserDataset1CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(spDolgTaraCross.FieldCount=Coln);
end;

procedure TfmDolgTara.frxReport2GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
    ParValue:=RepTitle;
end;

procedure TfmDolgTara.bbSvodClick(Sender: TObject);
{var l, k, m : integer;
    DopRepTitle, DopRepTitle1, sFilter : string;}
begin
{ spDolgTara.DisableConstraints;
 l:=SelectItem('Печать',['По партнерам','По менеджерам']);
 if l=-1 then exit;
 k:=SelectItem('Печать',['По всем партнерам','Только с долгами','Только дебиторы','Только кредиторы']);
 if k=-1 then exit;
 DopRepTitle := '';
 m:=SelectItem('Печать',['По всем ','Только с актами сверки','Только без актов сверки']);
 if m=-1 then exit;
 DopRepTitle1 := '';
 spDolgTara.Filter := '';
 spDolgTara.Filtered := False;
 case m of
  1:begin
       spDolgTara.Filter := '( DateSaldoIn is not null )';
       DopRepTitle1 := ' с актами сверки';
     end;
  2:begin
       spDolgTara.Filter := '( DateSaldoIn is null )';
       DopRepTitle1 := ' без актов сверки';
     end;
 end;
 if (k = 0) and (m > 0) then spDolgTara.Filtered := True;
 case k of
  1: begin
       if (m > 0) then spDolgTara.Filter:= spDolgTara.Filter +' and ( SummaDolg <> 0 )'
       else spDolgTara.Filter :=  '( SummaDolg <> 0 )';
       spDolgTara.Filtered := True;
       DopRepTitle := ' (с ненулевым долгом)';
     end;
  2:begin
       if (m > 0) then spDolgTara.Filter:= spDolgTara.Filter +' and ( SummaDolg > 0 )'
       else spDolgTara.Filter := '( SummaDolg > 0 )';
       spDolgTara.Filtered := True;
       DopRepTitle := ' (только дебиторы)';
     end;
  3:begin
       if (m > 0) then spDolgTara.Filter:= spDolgTara.Filter +' and ( SummaDolg < 0 )'
       else spDolgTara.Filter := '( SummaDolg < 0 )';
       spDolgTara.Filtered := True;
       DopRepTitle := ' (только кредиторы)';
     end;
 end;

  ChDir(ExtractFilePath(ParamStr(0)));
 case l of
  0: begin
       RepTitle := 'Долги по таре по партнерам' + DopRepTitle + DopRepTitle1;
       frxReport2.LoadFromFile(PathFR3+'DolgTara2.fr3');
     end;
  1:  begin
       RepTitle := 'Долги по таре по менеджерам' + DopRepTitle+ DopRepTitle1;
       if (k > 0) and (m > 0) then sFilter := spDolgTara.Filter;
       spDolgTara.Close;
       spDolgTara.ParamByName('@Order').asInteger := 2;
       spDolgTara.Open;
       if (k > 0) and (m > 0) then
         begin
          spDolgTara.Filter := sFilter;
          spDolgTara.Filtered := True;
         end;
       frxReport2.LoadFromFile(PathFR3+'DolgTara3.fr3');
     end;
 end;
 frxReport2.ShowReport;
 if l = 1 then
    begin
       spDolgTara.Close;
       spDolgTara.ParamByName('@Order').asInteger := 1;
       spDolgTara.Open;
    end;
 if (k > 0) and (m > 0) then
    begin
       spDolgTara.Filter := '';
       spDolgTara.Filtered := False;
    end;
 spDolgTara.EnableConstraints;
 }
end;

procedure TfmDolgTara.acExitExecute(Sender: TObject);
begin
  close;
end;

procedure TfmDolgTara.acPrintSvodExecute(Sender: TObject);
var l, k, m : integer;
    DopRepTitle, DopRepTitle1, sFilter : string;
begin
 spDolgTara.DisableConstraints;
 l:=SelectItem('Печать',['По партнерам','По менеджерам']);
 if l=-1 then exit;
 k:=SelectItem('Печать',['По всем партнерам','Только с долгами','Только дебиторы','Только кредиторы']);
 if k=-1 then exit;
 DopRepTitle := '';
 m:=SelectItem('Печать',['По всем ','Только с актами сверки','Только без актов сверки']);
 if m=-1 then exit;
 DopRepTitle1 := '';
 spDolgTara.Filter := '';
 spDolgTara.Filtered := False;
 case m of
  1:begin
       spDolgTara.Filter := '( DateSaldoIn is not null )';
       DopRepTitle1 := ' с актами сверки';
     end;
  2:begin
       spDolgTara.Filter := '( DateSaldoIn is null )';
       DopRepTitle1 := ' без актов сверки';
     end;
 end;
 if (k = 0) and (m > 0) then spDolgTara.Filtered := True;
 case k of
  1: begin
       if (m > 0) then spDolgTara.Filter:= spDolgTara.Filter +' and ( SummaDolg <> 0 )'
       else spDolgTara.Filter :=  '( SummaDolg <> 0 )';
       spDolgTara.Filtered := True;
       DopRepTitle := ' (с ненулевым долгом)';
     end;
  2:begin
       if (m > 0) then spDolgTara.Filter:= spDolgTara.Filter +' and ( SummaDolg > 0 )'
       else spDolgTara.Filter := '( SummaDolg > 0 )';
       spDolgTara.Filtered := True;
       DopRepTitle := ' (только дебиторы)';
     end;
  3:begin
       if (m > 0) then spDolgTara.Filter:= spDolgTara.Filter +' and ( SummaDolg < 0 )'
       else spDolgTara.Filter := '( SummaDolg < 0 )';
       spDolgTara.Filtered := True;
       DopRepTitle := ' (только кредиторы)';
     end;
 end;

  ChDir(ExtractFilePath(ParamStr(0)));
 case l of
  0: begin
       RepTitle := 'Долги по таре по партнерам' + DopRepTitle + DopRepTitle1;
       frxReport2.LoadFromFile(PathFR3+'DolgTara2.fr3');
     end;
  1:  begin
       RepTitle := 'Долги по таре по менеджерам' + DopRepTitle+ DopRepTitle1;
       if (k > 0) and (m > 0) then sFilter := spDolgTara.Filter;
       spDolgTara.Close;
       spDolgTara.ParamByName('@Order').asInteger := 2;
       spDolgTara.Open;
       if (k > 0) and (m > 0) then
         begin
          spDolgTara.Filter := sFilter;
          spDolgTara.Filtered := True;
         end;
       frxReport2.LoadFromFile(PathFR3+'DolgTara3.fr3');
     end;
 end;
 frxReport2.ShowReport;
 if l = 1 then
    begin
       spDolgTara.Close;
       spDolgTara.ParamByName('@Order').asInteger := 1;
       spDolgTara.Open;
    end;
 if (k > 0) and (m > 0) then
    begin
       spDolgTara.Filter := '';
       spDolgTara.Filtered := False;
    end;
 spDolgTara.EnableConstraints;
end;

procedure TfmDolgTara.acPrintOnTaraExecute(Sender: TObject);
begin
 TaraPost(spDolgTaraPostNo.AsInteger, 0, 0);
end;

procedure TfmDolgTara.acPrintAllDolgExecute(Sender: TObject);
var
 P:PSumTara;
 i,l:integer;
begin
 l:=SelectItem('Печать',['Без лимитов','С лимитами']);
 if l=-1 then exit;

 ListTara:=TList.Create;
 Screen.Cursor:=crHourGlass;
 spDolgTaraCross.Open;
 for i:=2 to spDolgTaraCross.FieldCount-1 do
  begin
   New(P);
   P^.TaraNo:=StrToInt(Copy(spDolgTaraCross.Fields[i].FieldName,2,10));
   P^.Summa:=0;
   ListTara.Add(P);
  end;
  ChDir(ExtractFilePath(ParamStr(0)));
 case l of
  0:frxReport1.LoadFromFile(PathFR3+'DolgTara0.fr3');
  1:frxReport1.LoadFromFile(PathFR3+'DolgTara1.fr3');
 end;
 Screen.Cursor:=crDefault;
 frxReport1.ShowReport;
 spDolgTaraCross.Close;
 for i:=0 to ListTara.Count-1 do
  FreeMem(PSumTara(ListTara.Items[i]));
 ListTara.Free;
end;

procedure TfmDolgTara.acEditDolgTaraExecute(Sender: TObject);
begin
  EditDolgTara(spDolgTaraPostNo.AsInteger);
end;

procedure TfmDolgTara.acPrintAllDolgOnDateExecute(Sender: TObject);
begin
 DolgTaraCrossOnDate(1);
end;
procedure TfmDolgTara.DolgTaraCrossOnDate(TipTara : integer);
var
 P:PSumTara;
 i:integer;
 Period : TPeriodDate;
 TaraNos : String;
begin
 Period:=ZapDate(1);
 if Period[1]=0 then Exit;

 TaraNos := SelectTara;
 if TaraNos='' then Exit;

 ListTara:=TList.Create;
 Screen.Cursor:=crHourGlass;
 RepTitle := 'Долги на ' + DateToStr(Period[1]);

 spDolgTaraCrossOnDate.ParamByName('@DateEnd').AsDate    := Period[1];
 spDolgTaraCrossOnDate.ParamByName('@TipTara').AsInteger := TipTara;
 spDolgTaraCrossOnDate.ParamByName('@TaraNos').AsString  := TaraNos;
 spDolgTaraCrossOnDate.Open;
 for i:=2 to spDolgTaraCrossOnDate.FieldCount-1 do
  begin
   New(P);
   P^.TaraNo:=StrToInt(Copy(spDolgTaraCrossOnDate.Fields[i].FieldName,2,10));
   P^.Summa:=0;
   ListTara.Add(P);
  end;
  ChDir(ExtractFilePath(ParamStr(0)));
  frxReport3.LoadFromFile(PathFR3+'DolgTara4.fr3');
 Screen.Cursor:=crDefault;
 frxReport3.ShowReport;
 spDolgTaraCrossOnDate.Close;
 for i:=0 to ListTara.Count-1 do
  FreeMem(PSumTara(ListTara.Items[i]));
 ListTara.Free;
end;

procedure TfmDolgTara.frxUserDataset2CheckEOF(Sender: TObject;
  var EOF: Boolean);
begin
 EOF:=(spDolgTaraCrossOnDate.FieldCount=Coln);
end;

procedure TfmDolgTara.frxUserDataset2First(Sender: TObject);
begin
 Coln:=2;
end;

procedure TfmDolgTara.frxUserDataset2Next(Sender: TObject);
begin
 Inc(Coln);
end;

procedure TfmDolgTara.frxReport3GetValue(const ParName: String;
  var ParValue: Variant);
var
 i:integer;
begin
  if ParName='RepTitle' then ParValue:=RepTitle;

  if ParName='Cell' then
  begin
   ParValue:='';
    begin
     spDolgTaraCrossOnDate.Fields[Coln].AsFloat;
     ParValue:=format('%.0f',[spDolgTaraCrossOnDate.Fields[Coln].AsFloat]);
     for i:=0 to ListTara.Count-1 do
      begin
       if PSumTara(ListTara.Items[i])^.TaraNo =StrToInt(Copy(spDolgTaraCrossOnDate.Fields[Coln].FieldName,2,10)) then
        begin
         PSumTara(ListTara.Items[i])^.Summa:=PSumTara(ListTara.Items[i])^.Summa+spDolgTaraCrossOnDate.Fields[Coln].AsFloat;
         break;
        end;
      end;
    end;
  end;

 if ParName='SummaCell' then
  begin
   ParValue:=0;
   for i:=0 to ListTara.Count-1 do
    begin
     if PSumTara(ListTara.Items[i])^.TaraNo=StrToInt(Copy(spDolgTaraCrossOnDate.Fields[Coln].FieldName,2,10)) then
      begin
       ParValue:=PSumTara(ListTara.Items[i])^.Summa;
       break;
      end
    end;
  end;

 if ParName='NameCol' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select NameTara from Tara where TaraNo=:TaraNo');
   quWork.ParamByName('TaraNo').AsString:=Copy(spDolgTaraCrossOnDate.Fields[Coln].FieldName,2,10);
   quWork.Open;
   ParValue:=quWork.FieldByName('NameTara').AsString;
   quWork.Close;
  end;

 if ParName='LimitDolg' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Kol from LimitDolgTara where PostNo=:PostNo and TaraNo=:TaraNo');
   quWork.ParamByName('PostNo').AsInteger:=spDolgTaraCrossOnDate.FieldByName('PostNo').AsInteger;
   quWork.ParamByName('TaraNo').AsString:=Copy(spDolgTaraCrossOnDate.Fields[Coln].FieldName,2,10);
   quWork.Open;
   ParValue:=quWork.FieldByName('Kol').AsFloat;
   quWork.Close;
  end;

 if ParName='SotrudName' then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select SotrudName from Sotrud,AddressPost where AddressPost.PostNo=:PostNo and AddressPost.SotrudNo=Sotrud.SotrudNo and AddressPost.AddressNo=1 ');
   quWork.ParamByName('PostNo').AsInteger:=spDolgTaraCrossOnDate.FieldByName('PostNo').AsInteger;
   quWork.Open;
   ParValue:=quWork.FieldByName('SotrudName').AsString;
   quWork.Close;
  end;
end;

end.

