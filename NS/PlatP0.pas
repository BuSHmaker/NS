unit PlatP0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, ExtCtrls, DBTables, RxQuery, Grids, DBGrids,
  RXDBCtrl, Data, Menus ;

type
  TfmPlatP = class(TForm)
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
  fmPlatP: TfmPlatP;
  procedure PlatP(RetSelPlat:TRetSelNakl;Buh : integer);
  procedure InputPlatPKassa(Buh : integer);
implementation

uses  EditPlatP0, qrPlatP0, EditHistoryDoc0;

{$R *.DFM}
procedure PlatP(RetSelPlat:TRetSelNakl;Buh : integer);
var
 WhereStr:string;
begin
 WhereStr:='';
 if RetSelPlat.DateBegin>0 then
  begin
   WhereStr:=WhereStr+'(DatePlat>=:DateBegin) and (DatePlat<=:DateEnd) ';
  end;
 if RetSelPlat.PostNo>0 then
  begin
   if Length(WhereStr)>0 then
    WhereStr:=WhereStr+' and ';
   WhereStr:=WhereStr+'(PlatPKassa.PostNo='+IntToStr(RetSelPlat.PostNo)+')';
  end;

 if Buh>0 then
  begin
   if Length(WhereStr)>0 then
    WhereStr:=WhereStr+' and ';
   WhereStr:=WhereStr+'(PlatPKassa.Buh='+IntToStr(Buh)+')';
  end;
 if WhereStr<>'' then
  WhereStr:=WhereStr+' and ';

 case dmDataModule.FinCentreNo of
  0:WhereStr:=WhereStr+'0=0';
  else WhereStr:=WhereStr+' PlatPKassa.FinCentreNo='+IntToStr(dmDataModule.FinCentreNo);
 end;


 fmPlatP:=TfmPlatP.Create(Application);
 try
  fmPlatP.Buh := Buh;
 if Length(WhereStr)>0 then
  dmDataModule.quPlatPKassa.MacroByName('_where').AsString:=WhereStr;
 dmDataModule.quPlatPKassa.Prepare;

 if RetSelPlat.DateBegin>0 then
  begin
   if RetSelPlat.DateBegin <> RetSelPlat.DateEnd then fmPlatP.Caption := fmPlatP.Caption + ' c '+DateToStr(RetSelPlat.DateBegin)+ ' по '+DateToStr(RetSelPlat.DateEnd)
                                                 else fmPlatP.Caption := fmPlatP.Caption + ' за '+DateToStr(RetSelPlat.DateBegin);
   dmDataModule.quPlatPKassa.ParamByName('DateBegin').AsDate:=RetSelPlat.DateBegin;
   dmDataModule.quPlatPKassa.ParamByName('DateEnd').AsDate:=RetSelPlat.DateEnd;
  end;

 dmDataModule.quTipPlat.Open;
 dmDataModule.quPlatPKassa.Open;
 fmPlatP.ShowModal;
 finally
 dmDataModule.quPlatPKassa.Close;
 dmDataModule.quTipPlat.Close;
 fmPlatP.Free;
 end;
end;


procedure InputPlatPKassa(Buh:integer);
begin
 fmPlatP:=TfmPlatP.Create(Application);
 try
 dmDataModule.quPlatPKassa.MacroByName('_where').AsString:='0=1';
 dmDataModule.quPlatPKassa.Open;
 dmDataModule.quPlatPKassa.Append;
 EditPlatP(Buh);
 finally
 dmDataModule.quPlatPKassa.Close;
 dmDataModule.quTipPlat.Close;
 fmPlatP.Free;
 end;
end;

procedure TfmPlatP.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             Key:=0;
             if GetInfoDay(dmDataModule.quPlatPKassaDatePlat.AsDateTime)=0 then
               begin
                if {(not dmDataModule.GetUsersReadOnlyPlatKassa) and }(dmDataModule.quPlatPKassaFinCentreNo.AsInteger=dmDataModule.FinCentreNo) then
                  begin
                    if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES then
                     begin
                      dmDataModule.quPlatPKassa.Delete;
                     end
                  end
                   else Application.MessageBox('У вас нет прав удалять платежи!','Удаление',MB_OK);
                end
                else Application.MessageBox('День закрыт. Удалить нельзя!','Удаление',MB_OK);
            end;
  VK_RETURN:begin
             Key:=0;
             EditPlatP(Buh);
            end;
  VK_INSERT:begin
             Key:=0;
             dmDataModule.quPlatPKassa.Insert;
             EditPlatP(Buh);
            end;
  VK_SPACE:begin
            Key:=0;
            RxDBGrid1.SelectedRows.CurrentRowSelected:=not RxDBGrid1.SelectedRows.CurrentRowSelected;
           end;
 end;
end;

procedure TfmPlatP.RxDBGrid1DblClick(Sender: TObject);
begin
 EditPlatP(Buh);
end;

procedure TfmPlatP.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 PlatNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 PlatNo:=dmDataModule.quPlatPKassaPlatNo.AsInteger;
 dmDataModule.quPlatPKassa.Close;
 case ACol of
  0:dmDataModule.quPlatPKassa.MacroByName('_order').AsString:='PlatNo';
  1:dmDataModule.quPlatPKassa.MacroByName('_order').AsString:='DatePlat,NamePost';
  2:dmDataModule.quPlatPKassa.MacroByName('_order').AsString:='NamePost,DatePlat';
  3:dmDataModule.quPlatPKassa.MacroByName('_order').AsString:='Summa,DatePlat';
  4:dmDataModule.quPlatPKassa.MacroByName('_order').AsString:='FincentreNo,DatePlat';
 end;
 dmDataModule.quPlatPKassa.Prepare;
 dmDataModule.quPlatPKassa.Open;
 dmDataModule.quPlatPKassa.Locate('PlatNo',PlatNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmPlatP.bbPrintClick(Sender: TObject);
begin
 qrPlatP:=TqrPlatP.Create(Application);
 try
 qrPlatP.Preview;
 finally
 qrPlatP.Free;
 end;
end;

procedure TfmPlatP.N1Click(Sender: TObject);
begin
 EditHistoryDoc(7,dmDataModule.quPlatPKassaPlatNo.AsInteger);
end;

end.
