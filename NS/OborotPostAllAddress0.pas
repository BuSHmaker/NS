unit OborotPostAllAddress0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, ActnList, ComCtrls, ToolWin, StdCtrls, Mask,
  ToolEdit, Grids, DBGridEh, RxMemDS, DBGrids;

type
  TfmOborotPostAllAddress = class(TForm)
    spOborotPostAllAddress: TStoredProc;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    DateBegin: TDateTimePicker;
    DateEnd: TDateTimePicker;
    ActionList1: TActionList;
    AcExec: TAction;
    AcPrint: TAction;
    AcExit: TAction;
    cePost: TComboEdit;
    DBGridEh1: TDBGridEh;
    dsOborotPostAllAddress: TDataSource;
    mdOborotPostAllAddress: TRxMemoryData;
    qAddressPost: TQuery;
    qAddressPostAddressNo: TSmallintField;
    qAddressPostAddress: TStringField;
    procedure AcExecExecute(Sender: TObject);
    procedure cePostButtonClick(Sender: TObject);
    procedure cePostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure AcExitExecute(Sender: TObject);
    procedure DBGridEh1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure AcPrintExecute(Sender: TObject);
    procedure spOborotPostAllAddressFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure ActionList1Update(Action: TBasicAction;
      var Handled: Boolean);
  private
    { Private declarations }
    DDD:TDate;
  public
    { Public declarations }
  end;

var
  fmOborotPostAllAddress: TfmOborotPostAllAddress;
  Procedure OborotPostAllAddress;
implementation

uses data, Post, DateUtils, DBGridExportToExcel;

{$R *.dfm}

Procedure OborotPostAllAddress;
Begin
//
try
 fmOborotPostAllAddress:=TfmOborotPostAllAddress.Create(Application);
 with fmOborotPostAllAddress do
 Begin
  DateEnd.date:=now;
  DateBegin.Date:=now-DayOfTheMonth(now)+1;
  ShowModal;
 end;
finally
 fmOborotPostAllAddress.Free;
end;
end;

procedure TfmOborotPostAllAddress.AcExecExecute(Sender: TObject);
var d:TDate;
    i,j:integer;
    sum, sum2:Currency;
    s:string;
const dw:array [1..7] of string[12]=
      ('Понедельник','Вторник','Среда','Четверг','Пятница','Субота','Воскресенье');

begin
//
try
 mdOborotPostAllAddress.DisableControls;
 DBGridEh1.FrozenCols:=0;

 spOborotPostAllAddress.Close;
 if (cePost.tag=0) or (DateBegin.Date>DAteEnd.Date) then
 Begin
  showMessage('Неверно заданы параметры отчёта!');
  exit;
 end;
 spOborotPostAllAddress.ParamByName('@PostNo').AsInteger:=cePost.Tag;
 spOborotPostAllAddress.ParamByName('@DateBegin').AsDate:=DateBegin.Date;
 spOborotPostAllAddress.ParamByName('@DateEnd').AsDate:=DateEnd.Date;
 spOborotPostAllAddress.Open;

 qAddressPost.Close;
 qAddressPost.ParamByName('PostNo').AsInteger:=cePost.Tag;
 qAddressPost.Open;
 with mdOborotPostAllAddress do
 Begin
  Close;
  Fields.Clear;
  FieldDefs.Clear;
  FieldDefs.Add('Date',ftDate);
  FieldDefs.Add('DayWeek',ftString,12);
  while not(qAddressPost.Eof) do
  Begin
   FieldDefs.Add('Oborot_'+qAddressPostAddressNo.AsString,ftCurrency);
   FieldDefs.Add('Ostatok_'+qAddressPostAddressNo.AsString,ftCurrency);

//   FieldByName('Address_'+qAddressPostAddressNo.AsString).DisplayLabel:=qAddressPostAddress.AsString;
   qAddressPost.Next;
  end;
  FieldDefs.Add('Itogo',ftCurrency);
  FieldDefs.Add('AGV',ftCurrency);
  Open;
  FieldByName('Date').DisplayLabel:='Дата';
  FieldByName('DayWeek').DisplayLabel:='День недели';
  FieldByName('Itogo').DisplayLabel:='Итого';
  (FieldByName('Itogo') as TCurrencyField).DisplayFormat:=',0.00';
  FieldByName('AGV').DisplayLabel:='Средняя за день';
  (FieldByName('AGV') as TCurrencyField).DisplayFormat:=',0.00';
  qAddressPost.First;
  while not(qAddressPost.Eof) do
  Begin
//   FieldDefs.Add('Address_'+qAddressPostAddressNo.AsString,ftCurrency);
   FieldByName('Oborot_'+qAddressPostAddressNo.AsString).DisplayLabel:=qAddressPostAddress.AsString+'|Оборот';
   (FieldByName('Oborot_'+qAddressPostAddressNo.AsString) as TCurrencyField).DisplayFormat:=',0.00';
   FieldByName('Ostatok_'+qAddressPostAddressNo.AsString).DisplayLabel:=qAddressPostAddress.AsString+'|Долг';
   (FieldByName('Ostatok_'+qAddressPostAddressNo.AsString) as TCurrencyField).DisplayFormat:=',0.00';
   qAddressPost.Next;
  end;
 end;
 d:=DateBegin.Date;
 while d<= DateEnd.Date do
 Begin
  //Добавим дату
  mdOborotPostAllAddress.Append;
  mdOborotPostAllAddress.FieldByName('Date').AsDateTime:=d;
  mdOborotPostAllAddress.FieldByName('dayWeek').AsString:=dw[DayofTheWeek(d)];
  //заполняем цифрами
  i:=2;
  sum:=0;
  j:=0;
  while i<mdOborotPostAllAddress.FieldCount-2 do
  Begin
   s:=mdOborotPostAllAddress.Fields[i].FieldName;
   delete(s,1,pos('_',s));
   spOborotPostAllAddress.Filtered:=false;
   DDD:=d;
   spOborotPostAllAddress.Filtered:=true;
   if spOborotPostAllAddress.Locate('AddressNo',strtoint(s),[]) then
   Begin
    mdOborotPostAllAddress.Fields[i].AsCurrency:=spOborotPostAllAddress.fieldByName('SummaPlat').AsCurrency;
    mdOborotPostAllAddress.Fields[i+1].AsCurrency:=spOborotPostAllAddress.fieldByName('SummaDolg').AsCurrency;
   end
   else
   Begin
    mdOborotPostAllAddress.Fields[i].AsCurrency:=0;
    mdOborotPostAllAddress.Fields[i+1].AsCurrency:=0;
   end;
   sum:=sum+mdOborotPostAllAddress.Fields[i].AsCurrency;
   inc(j);
   i:=i+2;
  end;
  mdOborotPostAllAddress.FieldByName('Itogo').AsCurrency:=sum;
  mdOborotPostAllAddress.FieldByName('AGV').AsCurrency:=sum/j;
  mdOborotPostAllAddress.Post;
  if DayOfTheWeek(d)=7 then
  Begin
   mdOborotPostAllAddress.Append;
   mdOborotPostAllAddress.FieldByName('DayWeek').Asstring:='Итого неделя';
   mdOborotPostAllAddress.Post;

   mdOborotPostAllAddress.Append;
   mdOborotPostAllAddress.FieldByName('DayWeek').Asstring:='Ср. выторг';
   mdOborotPostAllAddress.Post;

   mdOborotPostAllAddress.Append;
   mdOborotPostAllAddress.Post;
  end;
  d:=d+1;
 end;
 mdOborotPostAllAddress.Append;
 mdOborotPostAllAddress.FieldByName('DayWeek').Asstring:='Итого неделя';
 mdOborotPostAllAddress.Post;
 mdOborotPostAllAddress.Append;
 mdOborotPostAllAddress.FieldByName('DayWeek').Asstring:='Ср. выторг';
 mdOborotPostAllAddress.Post;
 mdOborotPostAllAddress.Append;
 mdOborotPostAllAddress.Post;
 mdOborotPostAllAddress.Append;
 mdOborotPostAllAddress.FieldByName('DayWeek').Asstring:='Всего';
 mdOborotPostAllAddress.Post;
 mdOborotPostAllAddress.Append;
 mdOborotPostAllAddress.FieldByName('DayWeek').Asstring:='Ср. за пер.';
 mdOborotPostAllAddress.Post;

 i:=2;
 while i<mdOborotPostAllAddress.FieldCount-1 do
 Begin
  sum:=0;
  sum2:=0;
  j:=1;
  mdOborotPostAllAddress.First;
  while not mdOborotPostAllAddress.Eof do
  Begin
   if mdOborotPostAllAddress.FieldByName('DayWeek').AsString='Итого неделя' then
   Begin
    mdOborotPostAllAddress.Edit;
    mdOborotPostAllAddress.Fields[i].AsCurrency:=sum;
    if i=mdOborotPostAllAddress.FieldCount-2 then
    Begin
     mdOborotPostAllAddress.FieldByName('AGV').AsCurrency:=sum/qAddressPost.RecordCount;
    end;
    mdOborotPostAllAddress.Post;
   end
   else
   if mdOborotPostAllAddress.FieldByName('DayWeek').AsString='Ср. выторг' then
   Begin
    mdOborotPostAllAddress.Edit;
    mdOborotPostAllAddress.Fields[i].AsCurrency:=sum/(j-1);
    mdOborotPostAllAddress.Post;
    sum2:=sum2+sum;
    sum:=0;
    j:=0;
   end
   else
   if mdOborotPostAllAddress.FieldByName('DayWeek').AsString='Всего' then
   Begin
    mdOborotPostAllAddress.Edit;
    mdOborotPostAllAddress.Fields[i].AsCurrency:=sum2;
    if i=mdOborotPostAllAddress.FieldCount-2 then
    Begin
     mdOborotPostAllAddress.FieldByName('AGV').AsCurrency:=sum2/qAddressPost.RecordCount;
    end;
    mdOborotPostAllAddress.Post;
   end
   else
   if mdOborotPostAllAddress.FieldByName('DayWeek').AsString='Ср. за пер.' then
   Begin
    mdOborotPostAllAddress.Edit;
    mdOborotPostAllAddress.Fields[i].AsCurrency:=sum2/(DateEnd.Date-DateBegin.Date);
    mdOborotPostAllAddress.Post;
   end
   else
   Begin
    sum:=sum+mdOborotPostAllAddress.Fields[i].AsCurrency;
    inc(j);
   end;
   mdOborotPostAllAddress.Next;
  end;
  i:=i+2;
 end;
 DBGridEh1.FrozenCols:=2;
 spOborotPostAllAddress.Filter:='';
 spOborotPostAllAddress.Filtered:=false;
finally
 mdOborotPostAllAddress.EnableControls;
end;
end;

procedure TfmOborotPostAllAddress.cePostButtonClick(Sender: TObject);
Var APost:TRetPost;
begin
 //
 APost:=EditPost(True,false);
 if APost.PostNo = 0 then exit;
 cePost.Tag:=APost.PostNo;
 cePost.Text:=APost.NamePost;
end;

procedure TfmOborotPostAllAddress.cePostKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
case key of
     VK_ESCAPE:Begin
                cePost.Text:='';
                cePost.Tag:=0;
               end;
     else Begin
           cePostButtonClick(nil);
           key:=0;
          end;
end;
end;

procedure TfmOborotPostAllAddress.AcExitExecute(Sender: TObject);
begin
//
fmOborotPostAllAddress.Close;
end;

procedure TfmOborotPostAllAddress.DBGridEh1GetCellParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  State: TGridDrawState);
begin
if mdOborotPostAllAddress.FieldByName('DayWeek').AsString='Итого неделя' then
Afont.Style:=[fsBold];
if mdOborotPostAllAddress.FieldByName('DayWeek').AsString='Ср. выторг' then
Afont.Style:=[fsBold];
if mdOborotPostAllAddress.FieldByName('DayWeek').AsString='Всего' then
Begin
 Afont.Style:=[fsBold];
 Afont.Color:=clHighlight;
end;
if mdOborotPostAllAddress.FieldByName('DayWeek').AsString='Ср. за пер.' then
Begin
 Afont.Style:=[fsBold,fsItalic];
 Afont.Color:=clHighlight;
end;

end;

procedure TfmOborotPostAllAddress.AcPrintExecute(Sender: TObject);
begin
 SendtoExcel(nil,DBGridEh1,nil);
end;

procedure TfmOborotPostAllAddress.spOborotPostAllAddressFilterRecord(
  DataSet: TDataSet; var Accept: Boolean);
begin
Accept:=spOborotPostAllAddress.FieldByName('DateOborot').AsDateTime=DateOf(DDD);
end;

procedure TfmOborotPostAllAddress.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
AcPrint.Enabled:=not(mdOborotPostAllAddress.IsEmpty);
end;

end.
