unit ReestrNalogNakl0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl,
  ExtCtrls, data,SelNakl0, IniFiles, frxDBSet, frxClass, ComCtrls,
  ActnList, ToolWin, Menus;

type
  TfmReestrNalogNakl = class(TForm)
    RxDBGrid1: TRxDBGrid;
    quReestrNaklM: TRxQuery;
    dsReestrNaklM: TDataSource;
    UpdateReestrNaklM: TUpdateSQL;
    quReestrNaklMReestrNo: TIntegerField;
    quReestrNaklMNalogNom: TStringField;
    quReestrNaklMPostNo: TSmallintField;
    quReestrNaklMName: TStringField;
    quWork: TQuery;
    quTipDoc: TQuery;
    quTipDocTipDocNo: TSmallintField;
    quTipDocTipDocName: TStringField;
    quReestrNaklMTipDocNo: TSmallintField;
    quReestrNaklMTipDocName: TStringField;
    quReestrNaklMSumma: TBCDField;
    quReestrNaklMSummaNDS: TBCDField;
    frxDBReestrNaklM: TfrxDBDataset;
    quReestrNaklMDateReestr: TDateTimeField;
    quReestrNaklMIsExport: TBooleanField;
    quReestrNaklMIsCorrect: TBooleanField;
    quReestrNaklMTipReestr: TSmallintField;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    acPrint: TAction;
    acExit: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acAdd: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    acDel: TAction;
    N2: TMenuItem;
    frxReport1: TfrxReport;
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure quReestrNaklMBeforePost(DataSet: TDataSet);
    procedure quReestrNaklMBeforeDelete(DataSet: TDataSet);
    procedure quReestrNaklMNewRecord(DataSet: TDataSet);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure acPrintExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acDelExecute(Sender: TObject);
  private
    { Private declarations }
    RepTitle:string;
  public
    { Public declarations }
  end;

var
  fmReestrNalogNakl: TfmReestrNalogNakl;
  procedure ReestrNalogNakl(RetSelNakl:TRetSelNakl);

implementation

uses EditReestrNalogNakl0;

{$R *.DFM}

procedure ReestrNalogNakl(RetSelNakl:TRetSelNakl);
var
 TmpSql:string;
begin
 fmReestrNalogNakl:=TfmReestrNalogNakl.Create(Application);
 try
 with fmReestrNalogNakl do
  begin
   RepTitle:='Реестр налоговых накладных ';
   if RetSelNakl.DateBegin>0 then
    RepTitle:=RepTitle+DateToStr(RetSelNakl.DateBegin)+' - '+DateToStr(RetSelNakl.DateEnd);
   TmpSql:='';
   if RetSelNakl.PostNo>0 then
    TmpSql:='R.PostNo='+IntToStr(RetSelNakl.PostNo);

   if RetSelNakl.DateBegin>0 then
    begin
     if TmpSql<>'' then
      TmpSql:=TmpSql+' and ';
     TmpSql:=TmpSql+' (DateReestr>=:DateBegin) and (DateReestr<=:DateEnd) ';
    end;

   if TmpSql<>'' then
    begin
     quReestrNaklM.MacroByName('_where').AsString:=TmpSql;
     quReestrNaklM.Prepare;
    end;

   if RetSelNakl.DateBegin>0 then
    begin
     quReestrNaklM.ParamByName('DateBegin').AsDate:=RetSelNakl.DateBegin;
     quReestrNaklM.ParamByName('DateEnd').AsDate:=RetSelNakl.DateEnd;
    end;
   quReestrNaklM.Open;
   fmReestrNalogNakl.ShowModal;
  end
 finally
 fmReestrNalogNakl.quReestrNaklM.Close;
 fmReestrNalogNakl.quTipDoc.Close;
 fmReestrNalogNakl.Free;
 end;
end;

procedure TfmReestrNalogNakl.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 ReestrNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 ReestrNo:=quReestrNaklMReestrNo.Asinteger;
 quReestrNaklM.Close;
 case ACol of
  0:quReestrNaklM.MacroByName('_order').AsString:='ReestrNo';
  1:quReestrNaklM.MacroByName('_order').AsString:='NalogNom,DateReestr';
  2:quReestrNaklM.MacroByName('_order').AsString:='DateReestr,Post.Name';
  3:quReestrNaklM.MacroByName('_order').AsString:='Post.Name,DateReestr';
  4:quReestrNaklM.MacroByName('_order').AsString:='Summa,DateReestr';
  5:quReestrNaklM.MacroByName('_order').AsString:='SummaNDS,DateReestr';
 end;
 quReestrNaklM.Prepare;
 quReestrNaklM.Open;
 quReestrNaklM.Locate('ReestrNo',ReestrNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmReestrNalogNakl.RxDBGrid1DblClick(Sender: TObject);
begin
 EditReestrNalogNakl;
end;

procedure TfmReestrNalogNakl.RxDBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 case Key of
  VK_RETURN:begin
             Key:=0;
             EditReestrNalogNakl;
            end;
 end;
end;

procedure TfmReestrNalogNakl.quReestrNaklMBeforePost(DataSet: TDataSet);
begin
 if quReestrNaklM.State=dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(ReestrNo) ReestrNo from ReestrNalogNaklM');
   quWork.Open;
   quReestrNaklMReestrNo.AsInteger:=quWork.FieldByName('ReestrNo').AsInteger+1;
   quWork.Close;
   UpdateReestrNaklM.Apply(ukInsert);
  end
 else
  UpdateReestrNaklM.Apply(ukModify);
end;

procedure TfmReestrNalogNakl.quReestrNaklMBeforeDelete(DataSet: TDataSet);
begin
 UpdateReestrNaklM.Apply(ukDelete);
end;

procedure TfmReestrNalogNakl.quReestrNaklMNewRecord(DataSet: TDataSet);
begin
 quReestrNaklMDateReestr.AsDateTime:=Date();
 quReestrNaklMTipDocNo.AsInteger:=2;
 quReestrNaklMIsExport.AsBoolean:=False;
 quReestrNaklMIsCorrect.AsBoolean:=False;
 quReestrNaklMTipReestr.AsInteger:=1;
end;

procedure TfmReestrNalogNakl.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure TfmReestrNalogNakl.acPrintExecute(Sender: TObject);
begin
 quReestrNaklM.DisableControls;
 try
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'ReestrNakl1.fr3');
 frxReport1.ShowReport;
 finally
 quReestrNaklM.EnableControls;
 end;
end;

procedure TfmReestrNalogNakl.acExitExecute(Sender: TObject);
begin
 fmReestrNalogNakl.Close;
end;

procedure TfmReestrNalogNakl.acAddExecute(Sender: TObject);
begin
 quReestrNaklM.Append;
 EditReestrNalogNakl;
end;

procedure TfmReestrNalogNakl.acDelExecute(Sender: TObject);
begin
 if (Application.MessageBox('Вы уверены ?','Удаление',MB_YESNO)=IDYES) then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('delete from ReestrNalogNaklD where ReestrNo=:ReestrNo');
   quWork.ParamByName('ReestrNo').AsInteger:=quReestrNaklMReestrNo.AsInteger;
   quWork.ExecSQL;
   quReestrNaklM.Delete;
  end;
end;

end.
