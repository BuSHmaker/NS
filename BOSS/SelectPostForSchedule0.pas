unit SelectPostForSchedule0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, Grids, DBGridEh, Menus, ActnList,
  ComCtrls, ToolWin;

type
  TRPost = class
              OKPO     : string;
              Name     : string;
              NameLong : string;
              constructor Create(sOKPO,sName,sNameLong : string);
            end;

  TfmSelectPostForSchedule = class(TForm)
    ToolBar1: TToolBar;
    ToolButton3: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acExit: TAction;
    acSelect: TAction;
    acRefresh: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N4: TMenuItem;
    N3: TMenuItem;
    quPost: TRxQuery;
    dsPost: TDataSource;
    quPostOkpo: TStringField;
    quPostName: TStringField;
    quPostNameLong: TStringField;
    DBGridEh1: TDBGridEh;
    procedure acExitExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acSelectExecute(Sender: TObject);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
  private
    SearchString: String;  
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectPostForSchedule: TfmSelectPostForSchedule;
  function SelectPostForSchedule(ScheduleDemandNo: Integer):TList;
  function SelectPostForReport():TList;

implementation

uses IUtils;

{$R *.dfm}

function SelectPostForSchedule(ScheduleDemandNo: Integer):TList;
var TmpStr: string;
    i : integer;
begin
 fmSelectPostForSchedule:=TfmSelectPostForSchedule.Create(Application);
 Result := TList.Create;
 try
 with fmSelectPostForSchedule do
  begin
   quPost.Close;
   quPost.ParamByName('ScheduleDemandNo').AsInteger:=ScheduleDemandNo;
   quPost.Open;
   if ShowModal = mrOK then
    begin
     if DBGridEh1.SelectedRows.Count > 0 then
       begin
        for i := 0 to DBGridEh1.SelectedRows.Count-1 do
          begin
           quPost.Bookmark := DBGridEh1.SelectedRows[i];
         //  TmpStr:=TmpStr+','+''''+quPostOkpo.AsString+'''';
           Result.Add(TRPost.Create(quPostOkpo.asString, quPostName.AsString,quPostNameLong.AsString ));
         end;
       end
     else Result.Add(TRPost.Create(quPostOkpo.asString, quPostName.AsString,quPostNameLong.AsString ));
  //   Delete(TmpStr,1,1);
  //   Result:='('+Tmpstr+')';
    end;
  end;
 finally
 fmSelectPostForSchedule.quPost.Close;
 fmSelectPostForSchedule.Free;
 end;
end ;

function SelectPostForReport():TList;
var TmpStr: string;
    i : integer;
begin
 fmSelectPostForSchedule:=TfmSelectPostForSchedule.Create(Application);
 Result := TList.Create;
 try
 with fmSelectPostForSchedule do
  begin
   quPost.Close;
   quPost.SQL.Clear;
   quPost.SQL.Add('select Post.Okpo, Post.Name, Post.NameLong from Post order by Post.Name')  ;
   quPost.Open;
   if ShowModal = mrOK then
    begin
     if DBGridEh1.SelectedRows.Count > 0 then
       begin
        for i := 0 to DBGridEh1.SelectedRows.Count-1 do
          begin
           quPost.Bookmark := DBGridEh1.SelectedRows[i];
         //  TmpStr:=TmpStr+','+''''+quPostOkpo.AsString+'''';
           Result.Add(TRPost.Create(quPostOkpo.asString, quPostName.AsString,quPostNameLong.AsString ));
         end;
       end
     else Result.Add(TRPost.Create(quPostOkpo.asString, quPostName.AsString,quPostNameLong.AsString ));
  //   Delete(TmpStr,1,1);
  //   Result:='('+Tmpstr+')';
    end;
  end;
 finally
 fmSelectPostForSchedule.quPost.Close;
 fmSelectPostForSchedule.Free;
 end;
end ;


procedure TfmSelectPostForSchedule.acExitExecute(Sender: TObject);
begin
 Close;
end;

procedure TfmSelectPostForSchedule.FormShow(Sender: TObject);
begin
 DBGridEh1.Col:=2;
end;

procedure TfmSelectPostForSchedule.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var Rec:string;  
begin
 case Key of
  VK_SPACE:begin
            DBGridEh1.SelectedRows.CurrentRowSelected:=not DBGridEh1.SelectedRows.CurrentRowSelected;
            SearchString:='';
           end;
  VK_ADD:begin
          with DBGridEh1.DataSource.DataSet do
            begin
              Rec:=Bookmark;
              DisableControls;
              First;
              while not Eof do
               begin
                DBGridEh1.SelectedRows.CurrentRowSelected:=True;
                Next;
               end;
              Bookmark:=Rec;
              EnableControls;
             end;
           end;
  VK_SUBTRACT:begin
              with DBGridEh1.DataSource.DataSet do
               begin
                 Rec:=Bookmark;
                 DisableControls;
                 First;
                 while not Eof do
                  begin
                   DBGridEh1.SelectedRows.CurrentRowSelected:=False;
                   Next;
                  end;
                 Bookmark:=Rec;
                 EnableControls;
                end;
              end;
 VK_MULTIPLY:begin
              with DBGridEh1.DataSource.DataSet do
               begin
                 Rec:=Bookmark;
                 DisableControls;
                 First;
                 while not Eof do
                  begin
                   DBGridEh1.SelectedRows.CurrentRowSelected:=not DBGridEh1.SelectedRows.CurrentRowSelected;
                   Next;
                  end;
                 Bookmark:=Rec;
                 EnableControls;
              end;
             end;
  VK_DOWN,VK_UP : SearchString := '';
 end;

end;

procedure TfmSelectPostForSchedule.acSelectExecute(Sender: TObject);
begin
 ModalResult := mrOk;
end;

constructor TRPost.Create(sOKPO, sName, sNameLong: string);
begin
 OKPO   := sOKPO;
 Name   := sName;
 NameLong := sNameLong;
end;

procedure TfmSelectPostForSchedule.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
  SearchInDBGridEhKeyPress(DBGridEh1,Key, SearchString, True);
end;

end.
