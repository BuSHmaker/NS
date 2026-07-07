unit UPostOnMatrix;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, Buttons, DB, DBTables, RxQuery;

     
type
  TfmPosttoMatrix = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    CLBox: TCheckListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    QDataPost: TRxQuery;
    QDataPostName: TStringField;
    QDataPostPostNo: TSmallintField;
    QDataPostAddressNo: TSmallintField;
    QDataPostAddress: TStringField;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CLBoxKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    No: String;

  end;

var
  fmPosttoMatrix: TfmPosttoMatrix;

implementation

uses data, UMatrix;

{$R *.dfm}

procedure TfmPosttoMatrix.BitBtn1Click(Sender: TObject);
begin
 //fmMatrix.ToolButton2.Enabled:=false;
 fmPosttoMatrix.Close;
end;

procedure TfmPosttoMatrix.FormCreate(Sender: TObject);
var
AdrNo: Integer;
begin
  fmMatrix.KlientList.Clear;
  fmMatrix.ListNo.Clear;

  QDataPost.Active:=false;
  QDataPost.ParamByName('Sot').AsString:=fmMatrix.SotrudNoM;
  QDataPost.Active:=true;

  CLBox.Items.Clear;

  While not QDataPost.Eof do
       begin
       New(fmMatrix.Klient_Adres);
       fmMatrix.Klient_Adres.AdressNo:=QDataPost.FieldValues['AddressNo'];
       fmMatrix.Klient_Adres.PostNo:=QDataPost.FieldValues['PostNo'];
       fmMatrix.KlientList.Add(fmMatrix.Klient_Adres);


       CLBox.Items.AddObject(QDataPost.FieldValues['Name']+' ['+QDataPost.FieldValues['Address']+']',TObject(QDataPostPostNo.AsInteger));

       QDataPost.Next;
       end;

end;

procedure TfmPosttoMatrix.CLBoxKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  var i: integer;
begin
   case Key of
  VK_SUBTRACT:begin
               for i:=0 to CLBox.Items.Count-1 do
                CLBox.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to CLBox.Items.Count-1 do
                CLBox.Checked[i]:=True;
              end;
 end;
end;

procedure TfmPosttoMatrix.BitBtn2Click(Sender: TObject);
var
  i: integer;
begin
 No:='';
 For i:=0 to CLBox.Items.Count-1 do
   begin
     If CLBox.Checked[i] = true Then
       begin
        fmMatrix.ListNo.Add(IntTostr(i));
        No:=No+','+IntToStr(Integer(CLBox.Items.Objects[i])) ;
       end;
          end;
 Delete(No,1,1);
 If No <> '' Then
   begin
    fmMatrix.ToolButton1.Enabled:=true;
   end;
 //fmMatrix.ToolButton2.Enabled:=false;
 fmPosttoMatrix.Close;
end;

end.
