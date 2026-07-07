{$A+,B-,C+,D+,E-,F-,G+,H+,I+,J+,K-,L+,M-,N+,O+,P+,Q-,R-,S-,T-,U-,V+,W-,X+,Y+,Z1}
{$MINSTACKSIZE $00004000}
{$MAXSTACKSIZE $00100000}
{$IMAGEBASE $00400000}
{$APPTYPE GUI}
unit CorrectPost;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, Grids, DBGridEh, Db, DBTables, SelectPosts0,
  RxQuery;

type
  TfmCorrectPostNo = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edNum: TEdit;
    dtpDateNakl: TDateTimePicker;
    DBGridEh1: TDBGridEh;
    BitBtn1: TBitBtn;
    dsNakl: TDataSource;
    GroupBox2: TGroupBox;
    edPost: TEdit;
    BitBtn2: TBitBtn;
    quNakl: TRxQuery;
    quNaklNaklNo: TIntegerField;
    quNaklPostNo: TSmallintField;
    quNaklSumma: TBCDField;
    quNaklNom: TIntegerField;
    quNaklDateNakl: TDateTimeField;
    quNaklName: TStringField;
    Label3: TLabel;
    Label4: TLabel;
    edNaklNo: TEdit;
    quReplace: TRxQuery;
    procedure FormCreate(Sender: TObject);
    procedure edPostEnter(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure ReOpenNakl;
  private
    { Private declarations }
  public
     RPost : TRPost;
    { Public declarations }
  end;

var
  fmCorrectPostNo: TfmCorrectPostNo;
procedure CorrectPostInNaklR;
implementation

uses data;

{$R *.DFM}
procedure CorrectPostInNaklR;
begin
 fmCorrectPostNo:= TfmCorrectPostNo.Create(Application);
 try
   fmCorrectPostNo.ShowModal;
 finally
   fmCorrectPostNo.Free;
 end;
end;
procedure TfmCorrectPostNo.FormCreate(Sender: TObject);
begin
  dtpDateNakl.DateTime := Date();
  RPost.PostNo := -1;
end;

procedure TfmCorrectPostNo.edPostEnter(Sender: TObject);
begin
 RPost := SelectPost;
 if RPost.PostNo <> -1 then edPost.Text := RPost.Name;
end;

procedure TfmCorrectPostNo.BitBtn1Click(Sender: TObject);
begin
 ReOpenNakl;
end;

procedure TfmCorrectPostNo.BitBtn2Click(Sender: TObject);
begin
  ReOpenNakl;
  if quNakl.RecordCount = 0 then Application.MessageBox('Накладных для замены не найдено','Внимание!',IDOK)
      else if quNakl.RecordCount > 1 then Application.MessageBox('Накладных найдено более 2, замена не производиться','Внимание!',IDOK)
      else
       begin
        if RPost.PostNo <> -1 then
            begin
             quReplace.Close;
             if edNaklNo.Text <> '' then quReplace.MacroByName('_where').AsString := ' NaklNo = '+edNaklNo.Text;
             quReplace.ParamByName('Nom').AsString := edNum.Text;
             quReplace.ParamByName('DateNakl').AsDate := dtpDateNakl.Date;
             quReplace.ParamByName('PostNo').AsInteger := RPost.PostNo;
             quReplace.Prepare;
             quReplace.ExecSQL;
             ReOpenNakl;
            end else Application.MessageBox('Покупатель не выбран','Внимание!',IDOK);
       end;
end;

procedure TfmCorrectPostNo.ReOpenNakl;
begin
  quNakl.Close;
  if edNaklNo.Text <> '' then quNakl.MacroByName('_where').AsString := ' NaklNo = '+edNaklNo.Text;
  quNakl.ParamByName('Nom').AsString := edNum.Text;
  quNakl.ParamByName('DateNakl').AsDate := dtpDateNakl.Date;
  quNakl.Prepare;
  quNakl.Open;
end;

end.
