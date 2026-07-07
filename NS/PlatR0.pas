unit PlatR0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids,
  RXDBCtrl, data, Menus;

type
  TfmPlatR = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    bbPrint: TBitBtn;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure bbPrintClick(Sender: TObject);
    procedure N1Click(Sender: TObject);
  private
    { Private declarations }
  public
    Buh : integer;
    { Public declarations }
  end;

var
  fmPlatR: TfmPlatR;
  procedure PlatR(RetSelPlat:TRetSelNakl; Buh:integer);
  procedure InputPlatRKassa(Buh:integer);

implementation

uses EditPlatR0,  qrPlatR0, EditHistoryDoc0;

{$R *.DFM}
procedure PlatR(RetSelPlat:TRetSelNakl; Buh:integer);
var
 WhereStr:string;
begin
 WhereStr:='';

 if RetSelPlat.DateBegin>0 then
  begin
   WhereStr:=WhereStr+'(DatePlat>=:DateBegin) and (DatePlat<=:DateEnd)';
  end;
 if RetSelPlat.PostNo>0 then
  begin
   if Length(WhereStr)>0 then
    WhereStr:=WhereStr+' and ';
   WhereStr:=WhereStr+'(PlatRKassa.PostNo='+IntToStr(RetSelPlat.PostNo)+')';
  end;
 if Buh > 0 then
  begin
   if Length(WhereStr)>0 then WhereStr:=WhereStr+' and ';
   WhereStr:=WhereStr+'(PlatRKassa.Buh='+IntToStr(Buh)+')';
  end;
 if WhereStr<>'' then
  WhereStr:=WhereStr+' and ';

 case dmDataModule.FinCentreNo of
  0:WhereStr:=WhereStr+'0=0';
  else WhereStr:=WhereStr+' PlatRKassa.FinCentreNo='+IntToStr(dmDataModule.FinCentreNo);
 end;

 fmPlatR:=TfmPlatR.Create(Application);
 try
 fmPlatR.Buh := Buh;
 dmDataModule.quTipPlat.Open;

 if Length(WhereStr)>0 then
  dmDataModule.quPlatRKassa.MacroByName('_where').AsString:=WhereStr;
 dmDataModule.quPlatRKassa.Prepare;

 if RetSelPlat.DateBegin>0 then
  begin
    if RetSelPlat.DateBegin <> RetSelPlat.DateEnd then fmPlatR.Caption := fmPlatR.Caption + ' c '+DateToStr(RetSelPlat.DateBegin)+ ' по '+DateToStr(RetSelPlat.DateEnd)
                                                 else fmPlatR.Caption := fmPlatR.Caption + ' за '+DateToStr(RetSelPlat.DateBegin);

   dmDataModule.quPlatRKassa.ParamByName('DateBegin').AsDate:=RetSelPlat.DateBegin;
   dmDataModule.quPlatRKassa.ParamByName('DateEnd').AsDate:=RetSelPlat.DateEnd;
  end;

 dmDataModule.quTipPlat.Open;
 dmDataModule.quPlatRKassa.Open;
 fmPlatR.ShowModal;
 finally
 dmDataModule.quPlatRKassa.Close;
 dmDataModule.quTipPlat.Close;
 fmPlatR.Free;
 end;
end;

procedure InputPlatRKassa(Buh:integer);
begin
 fmPlatR:=TfmPlatR.Create(Application);
 try
 dmDataModule.quPlatRKassa.MacroByName('_where').AsString:='0=1';
 dmDataModule.quTipPlat.Open;
 dmDataModule.quPlatRKassa.Open;
 dmDataModule.quPlatRKassa.Append;
 EditPlatR(Buh);
 finally
 dmDataModule.quPlatRKassa.Close;
 dmDataModule.quTipPlat.Close;
 fmPlatR.Free;
 end;
end;

procedure TfmPlatR.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             Key:=0;
             if GetInfoDay(dmDataModule.quPlatRKassaDatePlat.AsDateTime)=0 then
               begin
                if {(not dmDataModule.GetUsersReadOnlyPlatKassa) and }(dmDataModule.FinCentreNo=dmDataModule.quPlatRKassaFinCentreNo.AsInteger) then
                 begin
                 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES then
                   dmDataModule.quPlatRKassa.Delete;
                 end
                   else Application.MessageBox('У вас нет прав удалять платежи!','Удаление',MB_OK);
               end
                else Application.MessageBox('День закрыт. Удалить нельзя!','Удаление',MB_OK);
            end;
  VK_RETURN:begin
             Key:=0;
             EditPlatR(Buh);
            end;
  VK_INSERT:begin
             Key:=0;
             dmDataModule.quPlatRKassa.Insert;
             EditPlatR(Buh);
            end;
  VK_SPACE:begin
            Key:=0;
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
           end;
 end;
end;

procedure TfmPlatR.RxDBGrid1DblClick(Sender: TObject);
begin
 EditPlatR(Buh);
end;

procedure TfmPlatR.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 PlatNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 PlatNo:=dmDataModule.quPlatRKassaPlatNo.AsInteger;
 dmDataModule.quPlatRKassa.Close;
 case ACol of
  0:dmDataModule.quPlatRKassa.MacroByName('_order').AsString:='PlatNo';
  1:dmDataModule.quPlatRKassa.MacroByName('_order').AsString:='DatePlat,NamePost';
  2:dmDataModule.quPlatRKassa.MacroByName('_order').AsString:='NamePost,DatePlat';
  3:dmDataModule.quPlatRKassa.MacroByName('_order').AsString:='Summa,NamePost,DatePlat';
  4:dmDataModule.quPlatRKassa.MacroByName('_order').AsString:='FinCentreNo,DatePlat';
 end;
 dmDataModule.quPlatRKassa.Open;
 dmDataModule.quPlatRKassa.Locate('PlatNo',PlatNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmPlatR.bbPrintClick(Sender: TObject);
begin
 qrPlatR:=TqrPlatR.Create(Application);
 try
 qrPlatR.Preview;
 finally
 qrPlatR.Free;
 end;
end;

procedure TfmPlatR.N1Click(Sender: TObject);
begin
 EditHistoryDoc(8,dmDataModule.quPlatRKassaPlatNo.AsInteger);
end;

end.
