unit UInsertAtrTovargroup;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls;

type
  TfmInsertAtrTovarGroup = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    GroupBox1: TGroupBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Shape1: TShape;
    ColorDialog1: TColorDialog;
    Edit1: TEdit;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Shape1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    
  end;

var
  fmInsertAtrTovarGroup: TfmInsertAtrTovarGroup;
  procedure LoadForm();
implementation

uses UGroupTovar, DB;

{$R *.dfm}

procedure LoadForm();
begin
 fmInsertAtrTovarGroup:=TfmInsertAtrTovarGroup.Create(Application);
 fmInsertAtrTovarGroup.ShowModal;
end;
procedure TfmInsertAtrTovarGroup.BitBtn2Click(Sender: TObject);
begin
 fmGroupTovar.QSelectGT.Cancel;
 fmGroupTovar.loadData();
 fmInsertAtrTovarGroup.Close;
end;

procedure TfmInsertAtrTovarGroup.BitBtn1Click(Sender: TObject);
begin
 If Edit1.Text <> '' Then
  begin
  If Shape1.Brush.Color =  -1 then
    begin
     fmGroupTovar.QSelectGT.FieldByName('Color').AsString:='0';
    end;
 fmGroupTovar.QSelectGT.FieldByName('TovarGroupName').AsString:=Edit1.Text;
 fmGroupTovar.QSelectGT.Post;
 fmGroupTovar.loadData();
 fmInsertAtrTovarGroup.Close;
 end
   else
       begin
        fmGroupTovar.QSelectGT.Cancel;
        fmGroupTovar.loadData();
        fmInsertAtrTovarGroup.Close;
       end;
end;

procedure TfmInsertAtrTovarGroup.Shape1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  If ColorDialog1.Execute then
     begin
     Shape1.Brush.Color:=ColorDialog1.Color;
     fmGroupTovar.QSelectGT.Edit;
     fmGroupTovar.QSelectGT.FieldByName('Color').AsVariant:=Shape1.Brush.Color;
     end;

end;

procedure TfmInsertAtrTovarGroup.FormCreate(Sender: TObject);
begin
 If  fmGroupTovar.QSelectGT.FieldByName('Color').IsNull = false Then
   begin
    Shape1.Brush.Color:=fmGroupTovar.QSelectGT.FieldByName('Color').AsVariant;
   end
      else
         begin
           Shape1.Brush.Color:=-1;
         end;
  Edit1.Text:=fmGroupTovar.QSelectGT.FieldByName('TovarGroupName').AsString;
end;

procedure TfmInsertAtrTovarGroup.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 fmGroupTovar.QSelectGT.Cancel;
 //fmInsertAtrTovarGroup.Free;
end;

end.
