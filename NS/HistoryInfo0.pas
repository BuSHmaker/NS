unit HistoryInfo0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Mask, GetDate0, DB, DBTables,
  CheckLst, frxClass, frxDBSet;

type
  TfmHistoryInfo = class(TForm)
    pa1: TPanel;
    bbOK: TBitBtn;
    bbCancel: TBitBtn;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    mdDate: TMaskEdit;
    mdDate2: TMaskEdit;
    clbDocs: TCheckListBox;
    clbEvents: TCheckListBox;
    quWork: TQuery;
    spHistoryInfo: TStoredProc;
    dsHistoryInfo: TDataSource;
    frxDBHistoryInfoNew: TfrxDBDataset;
    frxReportHistoryInfo: TfrxReport;
    Panel1: TPanel;
    GroupBox4: TGroupBox;
    rbAND: TRadioButton;
    rbOR: TRadioButton;
    Label1: TLabel;
    te1: TEdit;
    Label2: TLabel;
    te2: TEdit;
    Label3: TLabel;
    MaskEdit1: TMaskEdit;
    procedure clbDocsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure clbEventsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmHistoryInfo: TfmHistoryInfo;
  Period : TPeriodDate;

  procedure  HistoryInfoNew;

implementation

{$R *.dfm}

uses data;

procedure HistoryInfoNew;
var
 OldFormat:string;
 vYear,vMonth,vDay:word;
 i:integer;

begin
 fmHistoryInfo:=TfmHistoryInfo.Create(Application);

 OldFormat:=SysUtils.ShortDateFormat;
// SysUtils.ShortDateFormat:='dd.mm.yyyy';

 try
 fmHistoryInfo.rbAND.Checked := True;

 DecodeDate(Date(),vYear,vMonth,vDay);
 fmHistoryInfo.mdDate.Text:=DateToStr(EncodeDate(vYear,vMonth,1));
   if vMonth=12 then
    begin
     vMonth:=0;
     Inc(vYear)
    end;
 fmHistoryInfo.mdDate2.Text:=DateToStr(EncodeDate(vYear,vMonth+1,1));
 fmHistoryInfo.mdDate.Focused;

 fmHistoryInfo.quWork.Close;
 fmHistoryInfo.quWork.SQL.Clear;
 fmHistoryInfo.quWork.SQL.Add('SELECT TipDocNo, TipDocName FROM TipDoc WHERE TipDocNo not in (5,6,7)');
 fmHistoryInfo.quWork.Open;
 fmHistoryInfo.quWork.First;
 i:=0;
 While Not fmHistoryInfo.quWork.Eof do
      begin
       fmHistoryInfo.clbDocs.Items.AddObject(fmHistoryInfo.quWork.FieldValues['TipDocName'],TObject(fmHistoryInfo.quWork.FieldByName('TipDocNo').AsInteger));
       fmHistoryInfo.clbDocs.Checked[i]:=true;
       fmHistoryInfo.quWork.Next;
       Inc(i);
      end;

 fmHistoryInfo.quWork.Close;
 fmHistoryInfo.quWork.SQL.Clear;
 fmHistoryInfo.quWork.SQL.Add('SELECT TipNo, TipName FROM TipChange ');
 fmHistoryInfo.quWork.Open;
 fmHistoryInfo.quWork.First;
 i:=0;
 While Not fmHistoryInfo.quWork.Eof do
      begin
       fmHistoryInfo.clbEvents.Items.AddObject(fmHistoryInfo.quWork.FieldValues['TipName'],TObject(fmHistoryInfo.quWork.FieldByName('TipNo').AsInteger));
       fmHistoryInfo.clbEvents.Checked[i]:=true;
       Inc(i);
       fmHistoryInfo.quWork.Next;
      end;

 fmHistoryInfo.ShowModal;

 finally
 Screen.Cursor:=crDefault;
 fmHistoryInfo.quWork.Close;
 fmHistoryInfo.spHistoryInfo.Close;
 fmHistoryInfo.Free;
 end;
end;

procedure TfmHistoryInfo.clbDocsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 i:smallint;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbDocs.Items.Count-1 do
                clbDocs.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbDocs.Items.Count-1 do
                clbDocs.Checked[i]:=True;
              end;
 end;

end;

procedure TfmHistoryInfo.clbEventsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 i:smallint;
begin
 case Key of
  VK_SUBTRACT:begin
               for i:=0 to clbEvents.Items.Count-1 do
                clbEvents.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to clbEvents.Items.Count-1 do
                clbEvents.Checked[i]:=True;
              end;
 end;

end;

procedure TfmHistoryInfo.bbOKClick(Sender: TObject);
var
 ListDocs, ListEvents, Spravka: string;
 i: integer;
begin
 ListDocs:='';
 ListEvents:='';
 for i:=0 to clbDocs.Items.Count-1 do
  if (clbDocs.Checked[i]=True) then
       ListDocs:=ListDocs + ','+IntToStr(Integer(clbDocs.Items.Objects[i]));

 for i:=0 to clbEvents.Items.Count-1 do
  if (clbEvents.Checked[i]=True) then
       ListEvents:=ListEvents + ','+IntToStr(Integer(clbEvents.Items.Objects[i]));
 if (ListDocs <> '') then
  Delete(ListDocs,1,1)
 else
  begin
   ShowMessage('Выделите хотя бы один документ');
   exit;
  end;

 if (ListEvents <> '') then
  Delete(ListEvents,1,1)
 else
  begin
   ShowMessage('Выделите хотя бы одно событие');
   exit;
  end;

 Spravka:= '';
 if Trim(te1.Text) <> '' then
  begin
   Spravka:= ' and (Spravka like ''%'+ te1.Text+ '%''';
   if Trim(te2.Text) <> '' then
    begin
     if rbAND.Checked then
      Spravka:= Spravka+ ' and '
     else
      Spravka:= Spravka+ ' or ';
     Spravka:=Spravka+ ' Spravka like ''%'+ te2.Text+ '%'')';
    end
   else Spravka:=Spravka+')';
  end;
 if Trim(MaskEdit1.Text) <> '' then
  if StrToInt(Trim(MaskEdit1.Text)) > 0 then
   begin
    Spravka:=Spravka+' and DocNo='+Trim(MaskEdit1.Text);
   end;

// ShowMessage(Spravka);
 fmHistoryInfo.spHistoryInfo.Close;
 fmHistoryInfo.spHistoryInfo.ParamByName('@DateBegin').AsDate:=StrToDate(fmHistoryInfo.mdDate.Text);
 fmHistoryInfo.spHistoryInfo.ParamByName('@DateEnd').AsDate:=StrToDate(fmHistoryInfo.mdDate2.Text);
 fmHistoryInfo.spHistoryInfo.ParamByName('@ListDocs').AsString:='('+ListDocs+')';
 fmHistoryInfo.spHistoryInfo.ParamByName('@ListEvents').AsString:='('+ListEvents+')';
 fmHistoryInfo.spHistoryInfo.ParamByName('@Spravka').AsString:=Spravka;
 fmHistoryInfo.spHistoryInfo.Open;

 ChDir(ExtractFilePath(ParamStr(0)));
 fmHistoryInfo.frxReportHistoryInfo.LoadFromFile(PathFR3+'HistoryInfo.fr3');

 fmHistoryInfo.frxReportHistoryInfo.Variables.Clear;
 fmHistoryInfo.frxReportHistoryInfo.Script.Variables['RepTitle']:= 'Журнал изменений документов с '+
         fmHistoryInfo.mdDate.Text+' 00:00  по '+fmHistoryInfo.mdDate2.Text+' 23:59';

 Screen.Cursor:=crDefault;

 fmHistoryInfo.frxReportHistoryInfo.ShowReport;

end;

end.
