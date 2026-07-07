unit LimitDolgTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DBTables, Db, ExtCtrls, Grids, DBGrids, RXDBCtrl,
  RxQuery;

type
  TfmLimitDolgTara = class(TForm)
    quLimitDolgTara: TRxQuery;
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    dsLimitDolgTara: TDataSource;
    UpdateLimitDolgTara: TUpdateSQL;
    bbOk: TBitBtn;
    quLimitDolgTaraPostNo: TSmallintField;
    quLimitDolgTaraName: TStringField;
    bbPrint: TBitBtn;
    quLimitDolgTaraAddressNo: TSmallintField;
    quLimitDolgTaraAddress: TStringField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure bbPrintClick(Sender: TObject);
    procedure quLimitDolgTaraBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmLimitDolgTara: TfmLimitDolgTara;
  procedure LimitDolgTara;
implementation

uses EditLimitDolgTara0, PrintNakl2;

{$R *.DFM}

procedure LimitDolgTara;
begin
 fmLimitDolgTara:=TfmLimitDolgTara.Create(Application);
 try
 with fmLimitDolgTara do
  begin
   quLimitDolgTara.Open;
   fmLimitDolgTara.RxDBGrid1.Col:=2;
   fmLimitDolgTara.ShowModal;
  end;
 finally
 fmLimitDolgTara.quLimitDolgTara.Close;
 fmLimitDolgTara.Free;
 end;
end;

procedure TfmLimitDolgTara.RxDBGrid1DblClick(Sender: TObject);
begin
 if not quLimitDolgTara.IsEmpty then
  EditLimitDolgTara;
end;

procedure TfmLimitDolgTara.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_DELETE:begin
             if not quLimitDolgTara.IsEmpty then
             if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO)=IDYES then
              quLimitDolgTara.Delete;
            end;
  VK_RETURN:begin
             Key:=0;
             if not quLimitDolgTara.IsEmpty then
              EditLimitDolgTara;
            end;
  VK_INSERT:begin
             Key:=0;
             quLimitDolgTara.Append;
             EditLimitDolgTara;
            end;
 end;
end;

procedure TfmLimitDolgTara.RxDBGrid1TitleBtnClick(Sender: TObject;
  ACol: Integer; Field: TField);
var
 PostNo:integer;
begin
 PostNo:=quLimitDolgTaraPostNo.AsInteger;
 quLimitDolgTara.Close;
 case ACol of
  0:quLimitDolgTara.MacroByName('_order').AsString:='LimitDolgTara.PostNo';
  1:quLimitDolgTara.MacroByName('_order').AsString:='Post.Name';
  2:quLimitDolgTara.MacroByName('_order').AsString:='Address';
 end;
 quLimitDolgTara.Open;
 quLimitDolgTara.Locate('PostNo',PostNo,[]);
end;

procedure TfmLimitDolgTara.bbPrintClick(Sender: TObject);
begin
 PrintLimitDolgTara;
end;

procedure TfmLimitDolgTara.quLimitDolgTaraBeforeDelete(DataSet: TDataSet);
begin
   fmLimitDolgTara.UpdateLimitDolgTara.Apply(ukDelete);
end;

end.
