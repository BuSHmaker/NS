unit UGroupTovar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, StdCtrls, Buttons, DB, DBTables, RxQuery, Mask,
  DBCtrls, ComCtrls, ToolWin, ExtCtrls;

type
  TfmGroupTovar = class(TForm)
    DBGridEh1: TDBGridEh;
    GroupBox1: TGroupBox;
    QSelectGT: TRxQuery;
    QSelectGTTovarGroupNo: TIntegerField;
    QSelectGTTovarGroupName: TStringField;
    QSelectGTColor: TStringField;
    dsGT: TDataSource;
    Button1: TButton;
    procedure FormCreate(Sender: TObject);
    procedure DBGridEh1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumnEh; State: TGridDrawState);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }

  public
    { Public declarations }
    procedure loadData();
  end;

var
  fmGroupTovar: TfmGroupTovar;
  procedure GroupTovar();
implementation

uses data, UInsertAtrTovargroup;

{$R *.dfm}


procedure GroupTovar();
begin
 fmGroupTovar:=TfmGroupTovar.Create(Application);
 fmGroupTovar.Show;

end;
procedure TfmGroupTovar.loadData();
begin
 QSelectGT.Close;
 QSelectGT.Open;
end;
procedure TfmGroupTovar.FormCreate(Sender: TObject);
begin
 loadData();
end;

procedure TfmGroupTovar.DBGridEh1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumnEh;
  State: TGridDrawState);
  var
  Color: TColor;
begin

  if Column.FieldName = 'Color' then
  begin
      If QSelectGT.Fields[2].IsNull  = false Then
        begin
        Color:=QSelectGT.Fields[2].AsVariant;
        end
           else
               begin
                Color:=-1;
               end;
        DBGridEh1.Canvas.Brush.Color:=Color;
        DBGridEh1.DefaultDrawColumnCell(Rect, DataCol, Column, State);

   end;
   if Column.FieldName = 'TovarGroupName' then
     begin
      DBGridEh1.DefaultDrawColumnCell(Rect, DataCol, Column, State);
     end;
end;

procedure TfmGroupTovar.DBGridEh1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case  Key Of
  VK_INSERT: begin
               QSelectGT.Append;
               LoadForm();
             end;
  VK_RETURN:begin
               //Key:=0;
               QSelectGT.Edit;
               LoadForm();
             end;
  VK_DELETE:begin
              if (Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=ID_YES) then
                 QSelectGT.Delete;
             end;
  end;
end;

procedure TfmGroupTovar.Button1Click(Sender: TObject);
begin
 fmGroupTovar.Close;
end;

procedure TfmGroupTovar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 //fmGroupTovar.Free;
end;

end.
