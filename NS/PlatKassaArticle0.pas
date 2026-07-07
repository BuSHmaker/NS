unit PlatKassaArticle0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, ComCtrls, Menus, ActnList, Grids,
  DBGridEh, ToolWin, frxClass, frxDBSet;

type
  TfmPlatKassaArticle = class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    DBGridEh1: TDBGridEh;
    acExit: TAction;
    acPrint: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    dsPlatKassa: TDataSource;
    frxDBDataset1: TfrxDBDataset;
    frxReport1: TfrxReport;
    spInputPlanArticlesItem: TStoredProc;
    spInputPlanArticlesItemPlatNo: TIntegerField;
    spInputPlanArticlesItemNom: TIntegerField;
    spInputPlanArticlesItemDatePlat: TDateTimeField;
    spInputPlanArticlesItemTipName: TStringField;
    spInputPlanArticlesItemNamePost: TStringField;
    spInputPlanArticlesItemSummaPrih: TBCDField;
    spInputPlanArticlesItemSummaRash: TBCDField;
    spInputPlanArticlesItemSpravka: TStringField;
    spInputPlanArticlesItemTip: TSmallintField;
    procedure acExitExecute(Sender: TObject);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure frxReport1GetValue(const VarName: String;
      var Value: Variant);
    procedure acPrintExecute(Sender: TObject);
  private
    { Private declarations }
  public
     SearchString : String;
     procedure SortOnColumn(ColumnNo: integer);
    { Public declarations }
  end;

var
  fmPlatKassaArticle: TfmPlatKassaArticle;

procedure PlatKassaArticle(DateBegin, DateEnd : TDate; ArticleID : integer; Buhs, ArticleName : string);
implementation

uses data, IUtils;

{$R *.dfm}
procedure PlatKassaArticle(DateBegin, DateEnd : TDate; ArticleID : integer; Buhs, ArticleName : string);
begin
  fmPlatKassaArticle := TfmPlatKassaArticle.Create(Application);
try
  with fmPlatKassaArticle do
  begin
    spInputPlanArticlesItem.ParamByName('@DateBegin').AsDate := DateBegin;
    spInputPlanArticlesItem.ParamByName('@DateEnd').AsDate := DateEnd;
    spInputPlanArticlesItem.ParamByName('@ArticleID').AsInteger := ArticleID;
    spInputPlanArticlesItem.ParamByName('@Buhs').AsString := Buhs;
    Caption := Caption+ ' за период с ' +DateToStr(DateBegin)+' по '+DateToStr(DateEnd)+ ' по статье "'+ArticleName +'"';
    SortOnColumn(-1);
    ShowModal;
  end;
finally
  fmPlatKassaArticle.Free;
end;
end;

procedure TfmPlatKassaArticle.acExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmPlatKassaArticle.SortOnColumn(ColumnNo: integer);
begin
   SetSortingInDBGridEhSP(spInputPlanArticlesItem, DBGridEh1, ColumnNo, 'PlatNo; Tip', VarArrayOf([spInputPlanArticlesItemPlatNo.AsInteger, spInputPlanArticlesItemTip.AsInteger]));
end;

procedure TfmPlatKassaArticle.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
begin
  SortOnColumn(ACol);
end;

procedure TfmPlatKassaArticle.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, True);
end;

procedure TfmPlatKassaArticle.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
end;

procedure TfmPlatKassaArticle.frxReport1GetValue(const VarName: String;
  var Value: Variant);
begin
 if VarName='RepTitle' then Value:=Caption;
end;

procedure TfmPlatKassaArticle.acPrintExecute(Sender: TObject);
begin
 frxReport1.LoadFromFile(PathFR3+'PlatKassaArticle0.FR3');
 frxReport1.ShowReport(True);
end;

end.
