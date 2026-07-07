unit TovarOnPostAddress0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ActnList, ComCtrls, StdCtrls, Mask, ToolEdit, Grids, DBGrids,
  RXDBCtrl, ToolWin, DB, DBTables, RxQuery, frxClass, frxDBSet;

type
  TfmTovarOnPostAddress = class(TForm)
    CoolBar1: TCoolBar;
    StatusBar1: TStatusBar;
    RxDBGrid1: TRxDBGrid;
    ToolBar1: TToolBar;
    deDateBegin: TDateEdit;
    deDateEnd: TDateEdit;
    Label1: TLabel;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acStart: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    quRashod: TRxQuery;
    quRashodSotrudName: TStringField;
    quRashodNameTovar: TStringField;
    quRashodCompanyName: TStringField;
    quRashodName: TStringField;
    quRashodAddress: TStringField;
    quRashodKol: TBCDField;
    quRashodSummaOut: TBCDField;
    dsRashod: TDataSource;
    acExit: TAction;
    ToolButton5: TToolButton;
    ToolBar2: TToolBar;
    cbCompany: TComboBox;
    cbSotrud: TComboBox;
    Label2: TLabel;
    ToolButton6: TToolButton;
    Label3: TLabel;
    Label4: TLabel;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    ToolButton9: TToolButton;
    frxDBDataset1: TfrxDBDataset;
    acPrint: TAction;
    ToolButton10: TToolButton;
    quCompany: TQuery;
    quCompanyCompanyName: TStringField;
    frxReport1: TfrxReport;
    quSotrud: TRxQuery;
    quSotrudSotrudName: TStringField;
    procedure acStartExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure cbSotrudChange(Sender: TObject);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
  private
    { Private declarations }
    pDateBegin,pDateEnd:TDate;
  public
    { Public declarations }
  end;

var
  fmTovarOnPostAddress: TfmTovarOnPostAddress;
  procedure TovarOnPostAddress;
implementation

uses data, Math;

{$R *.dfm}
procedure TovarOnPostAddress;
begin
 fmTovarOnPostAddress:=TfmTovarOnPostAddress.Create(Application);
 try
 with fmTovarOnPostAddress do
  begin
   deDateBegin.Date:=Date();
   deDateEnd.Date:=Date();
   cbCompany.Items.Clear;
   cbCompany.Items.Add('(все бренды)');
   quCompany.Open;
   while not quCompany.Eof do
    begin
     cbCompany.Items.Add(quCompanyCompanyName.AsString);
     quCompany.Next;
    end;
   quCompany.Close; 

   cbSotrud.Items.Clear;
   cbSotrud.Items.Add('(все агенты)');
   if data.UsersGroups <> '' then
    quSotrud.MacroByName('_Groups').AsString:= ' and GroupNo in '+data.UsersGroups
   else
    quSotrud.MacroByName('_Groups').AsString:= ' and 0=0 ';
   quSotrud.Open;
   while not quSotrud.Eof do
    begin
     cbSotrud.Items.Add(quSotrudSotrudName.AsString);
     quSotrud.Next;
    end;
   quSotrud.Close;

   cbCompany.ItemIndex:=0;
   cbSotrud.ItemIndex:=0;
   fmTovarOnPostAddress.ShowModal;
  end;
 finally
 fmTovarOnPostAddress.Free;
 end;
end;

procedure TfmTovarOnPostAddress.acStartExecute(Sender: TObject);
begin
 pDateBegin:=deDateBegin.Date;
 pDateEnd:=deDateEnd.Date;
 quRashod.Close;
 quRashod.ParamByName('DateBegin').AsDate:=pDateBegin;
 quRashod.ParamByName('DateEnd').AsDate:=pDateEnd;
 if data.UsersGroups = '' then
  quRashod.MacroByName('_Sotruds').AsString:= ' 0=0'
 else
  quRashod.MacroByName('_Sotruds').AsString:= ' Sotrud.GroupNo in '+data.UsersGroups;

 quRashod.Open;
end;

procedure TfmTovarOnPostAddress.acExitExecute(Sender: TObject);
begin
 fmTovarOnPostAddress.Close;
end;

procedure TfmTovarOnPostAddress.acPrintExecute(Sender: TObject);
begin
 frxReport1.LoadFromFile(PathFR3+'TovarOnPostAddress0.fr3');
 frxReport1.ShowReport();
end;

procedure TfmTovarOnPostAddress.cbSotrudChange(Sender: TObject);
var
 FExpr:string;
begin
 FExpr:='';
 quRashod.Filtered:=False;
 quRashod.Filter:='';
 if cbSotrud.ItemIndex<>0 then
  begin
   FExpr:='SotrudName='+QuotedStr(cbSotrud.Text);
  end;

 if cbCompany.ItemIndex<>0 then
  begin
   if (FExpr<>'') then
    FExpr:=FExpr+' and ';

   FExpr:=FExpr+'CompanyName='+QuotedStr(cbCompany.Text);
  end;
 if FExpr<>'' then
  begin
   quRashod.Filter:=FExpr;
   quRashod.Filtered:=True;
  end;
end;

procedure TfmTovarOnPostAddress.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='RepTitle' then
  Value:=fmTovarOnPostAddress.Caption+' за '+DateToStr(pDateBegin)+' - '+DateToStr(pDateEnd);
end;

end.
