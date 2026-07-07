unit InfoPlat0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, ActnList, Menus,
  ComCtrls;

type
  TfmInfoPlat = class(TForm)
    quPlat: TRxQuery;
    quPlatDatePlat: TDateTimeField;
    quPlatSummaPlat: TBCDField;
    quPlatNom: TIntegerField;
    quPlatSummaToNakl: TBCDField;
    quPlatName: TStringField;
    dsPlat: TDataSource;
    quPlatPlatNo: TIntegerField;
    quPlatTipName: TStringField;
    UpdatePlatToNakl: TUpdateSQL;
    quPlatTip: TSmallintField;
    quPlatNaklNo: TIntegerField;
    ActionList1: TActionList;
    acDel: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    quNaklPToNaklR: TRxQuery;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    RxDBGrid2: TRxDBGrid;
    PageControl2: TPageControl;
    TabSheet2: TTabSheet;
    RxDBGrid1: TRxDBGrid;
    dsNaklPToNaklR: TDataSource;
    quNaklPToNaklRNaklNo: TIntegerField;
    quNaklPToNaklRDateNakl: TDateTimeField;
    quNaklPToNaklRNom: TIntegerField;
    quNaklPToNaklRSumma: TBCDField;
    quNaklPToNaklRSummaToClose: TBCDField;
    quNaklPToNaklRDateClose: TDateTimeField;
    PageControl3: TPageControl;
    TabSheet3: TTabSheet;
    RxDBGrid3: TRxDBGrid;
    quNaklRToNaklRRet: TRxQuery;
    dsNaklRToNaklRRet: TDataSource;
    quNaklRToNaklRRetNaklNo: TIntegerField;
    quNaklRToNaklRRetNom: TStringField;
    quNaklRToNaklRRetDateNakl: TDateTimeField;
    quNaklRToNaklRRetSummaOut: TBCDField;
    quNaklRToNaklRRetSumma: TBCDField;
    quNaklRToNaklRRetDateClose: TDateTimeField;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acDelExecute(Sender: TObject);
    procedure quPlatBeforePost(DataSet: TDataSet);
    procedure quPlatBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    procedure HidePanels;
  public
    { Public declarations }
  end;

var
  fmInfoPlat: TfmInfoPlat;
  procedure InfoPlat(Tip:SmallInt;NaklNo:Integer);
implementation

uses data;

{$R *.DFM}

procedure InfoPlat(Tip:SmallInt;NaklNo:Integer);
begin
 fmInfoPlat:=TfmInfoPlat.Create(Application);
 try
 with fmInfoPlat do
  begin
   if Tip=1 then
    begin
     quPlat.MacroByName('_Plat').AsString:='PlatP_';
     quNaklPToNaklR.MacroByName('Nakl').AsString:='NaklP';
     quNaklPToNaklR.MacroByName('_where').AsString:='NaklR.NaklNo=:NaklNo and Nakl.NaklNo=NaklPToNaklR.NaklP_NaklNo';
     quNaklRToNaklRRet.ParamByName('NaklNo').AsInteger:=NaklNo;
     quNaklRToNaklRRet.Open;
    end
   else
    begin
     quPlat.MacroByName('_Plat').AsString:='PlatR';
     quNaklPToNaklR.MacroByName('Nakl').AsString:='NaklR';
     quNaklPToNaklR.MacroByName('_where').AsString:='NaklP.NaklNo=:NaklNo  and Nakl.NaklNo=NaklPToNaklR.NaklR_NaklNo';
    end;
   quPlat.Prepare;
   quPlat.ParamByName('Tip').AsInteger:=Tip;
   quPlat.ParamByName('NaklNo').AsInteger:=NaklNo;
   quPlat.Open;

   quNaklPToNaklR.Prepare;
   quNaklPToNaklR.ParamByName('NaklNo').AsInteger:=NaklNo;
   quNaklPToNaklR.Open;

   fmInfoPlat.acDel.Enabled:=(data.CodeAccess=1);
   if (data.CodeAccess=1) then
    fmInfoPlat.RxDBGrid1.Options:=fmInfoPlat.RxDBGrid1.Options+[dgEditing];
   HidePanels;
   fmInfoPlat.ShowModal;
  end;
 finally
 fmInfoPlat.quPlat.Close;
 fmInfoPlat.quNaklPToNaklR.Close;
 fmInfoPlat.quNaklRToNaklRRet.Close;;
 fmInfoPlat.Free;
 end;
end;

procedure TfmInfoPlat.HidePanels;
var
 FormHeight:integer;
begin
 FormHeight:=24+230+164+164;
 if (not quNaklRToNaklRRet.Active) or (quNaklRToNaklRRet.IsEmpty) then
  begin
   PageControl3.Visible:=False;
   //fmInfoPlat.Height:=fmInfoPlat.Height div 2;
   FormHeight:=FormHeight-164;
  end;

 if (not quNaklPToNaklR.Active) or (quNaklPToNaklR.IsEmpty) then
  begin
   PageControl1.Visible:=False;
   //fmInfoPlat.Height:=fmInfoPlat.Height div 2;
   FormHeight:=FormHeight-164;
  end;

 fmInfoPlat.Height:=FormHeight;

end;

procedure TfmInfoPlat.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key = VK_ESCAPE then
  fmInfoPlat.Close;
end;

procedure TfmInfoPlat.acDelExecute(Sender: TObject);
begin
 if Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES then
  quPlat.Delete;
end;

procedure TfmInfoPlat.quPlatBeforePost(DataSet: TDataSet);
begin
 if quPlat.State=dsEdit then
  UpdatePlatToNakl.Apply(ukModify);
end;

procedure TfmInfoPlat.quPlatBeforeDelete(DataSet: TDataSet);
begin
 UpdatePlatToNakl.Apply(ukDelete);
end;

end.
