unit UDolgSotrudOpcii;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, DB, DBTables, CheckLst, inifiles;

type
  TfmDolgSotrudOpcii = class(TForm)
    GroupBox1: TGroupBox;
    Edit1: TEdit;
    Label1: TLabel;
    GroupBox2: TGroupBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBox3: TGroupBox;
    CheckLBox: TCheckListBox;
    QCompany: TQuery;
    QCompanyCompanyNo: TSmallintField;
    QCompanyCompanyName: TStringField;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CheckLBoxKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDolgSotrudOpcii: TfmDolgSotrudOpcii;

implementation

uses DolgSotrud0, data;

{$R *.dfm}

procedure TfmDolgSotrudOpcii.BitBtn1Click(Sender: TObject);
begin
 fmDolgSotrudOpcii.Close;
end;

procedure TfmDolgSotrudOpcii.BitBtn2Click(Sender: TObject);
var
  IniFile : TIniFile;
  i: integer;
  No,ItemCheck:String;
begin
 IniFile:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 No:='';
 fmDolgSotrud0.CompanyNo:='';
 fmDolgSotrud0.ProcentDolga:=StrToFloat(Edit1.Text);
 For i:=0 to CheckLBox.Items.Count-1 do
   begin
     If CheckLBox.Checked[i] = true Then
       begin
        No:=No+','+IntToStr(Integer(CheckLBox.Items.Objects[i]) );
        ItemCheck:=ItemCheck+','+IntToStr(Integer(CheckLBox.Items.Objects[i]) );
       end;
   end;
   Delete(No,1,1);
   Delete(ItemCheck,1,1);
   IniFile.WriteString('AgentDolg','Items',ItemCheck);
   IniFile.WriteFloat('AgentDolg','Procent',StrToInt(Edit1.Text));
   IniFile.Free;
   fmDolgSotrud0.CompanyNo:='('+No+')';
   fmDolgSotrudOpcii.Close;
end;

procedure TfmDolgSotrudOpcii.FormCreate(Sender: TObject);
 var
 i,Search: integer;
 Tmp, Tmp2: String ;
 IniFile: TIniFile;
begin
  Tmp:='';
  IniFile:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
  CheckLBox.Items.Clear;
  QCompany.Close;
  QCompany.Open;
  While Not QCompany.Eof do
      begin
      CheckLBox.Items.AddObject(QCompany.FieldValues['CompanyName'],TObject(QCompanyCompanyNo.AsInteger));
      QCompany.Next;
      end;
    Edit1.Text:=FloatToStr(IniFile.ReadFloat('AgentDolg','Procent',40) );
    Tmp:=IniFile.ReadString('AgentDolg','Items','') ;
    IniFile.Free;
    While Length(Tmp)<>0 do
        begin
         Tmp2:='';
         Search:=Pos(',',Tmp);
         If Search <> 0 Then
           begin
            Tmp2:=Copy(Tmp,1,Search-1);
            Delete(Tmp,1,Search);
            For i:=0 to CheckLBox.Count-1 do
              begin
                If IntToStr(Integer(CheckLBox.Items.Objects[i]))=Tmp2 Then
                 CheckLBox.Checked[i]:=true;
              end;

           end
              else
                 begin
                  For i:=0 to CheckLBox.Count-1 do
                    begin
                      If IntToStr(Integer(CheckLBox.Items.Objects[i]))=Tmp Then
                       CheckLBox.Checked[i]:=true;
                    end;
                 Delete(Tmp,1,Length(Tmp));
                 end;
        end;


end;

procedure TfmDolgSotrudOpcii.CheckLBoxKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
  var i: integer;
begin
   case Key of
  VK_SUBTRACT:begin
               for i:=0 to CheckLBox.Items.Count-1 do
                CheckLBox.Checked[i]:=False;
              end;
  VK_ADD     :begin
               for i:=0 to CheckLBox.Items.Count-1 do
                CheckLBox.Checked[i]:=True;
              end;
 end;
end;

end.
