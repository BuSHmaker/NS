unit post;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBCtrls, StdCtrls, Buttons, Grids, DBGrids, RXDBCtrl, ExtCtrls, DB, DBTables,
  RxQuery, Menus, ActnList, frxClass, frxDBSet, ComCtrls, IniFiles, ToolWin;

type
  TfmPost = class(TForm)
    Panel3: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    quWork: TQuery;
    quPost: TRxQuery;
    dsPost: TDataSource;
    quPostName: TStringField;
    quPostNoSvidNDS: TStringField;
    quPostCodeNDS: TStringField;
    quPostAddress: TStringField;
    quPostPhone: TStringField;
    quPostMFO: TStringField;
    quPostNameBank: TStringField;
    quPostAddressBank: TStringField;
    quPostOKPO: TStringField;
    quPostSotrud: TBooleanField;
    quPostDopNo: TStringField;
    quPostDateDop: TDateTimeField;
    quPostSaldo: TBooleanField;
    quPostNotShowMonopol: TBooleanField;
    UpdatePost: TUpdateSQL;
    quSotrud: TQuery;
    quSotrudSotrudNo: TIntegerField;
    quSotrudSotrudName: TStringField;
    quPostPostNo: TSmallintField;
    quPostArhiv: TBooleanField;
    ActionList1: TActionList;
    acDelete: TAction;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    acInsert: TAction;
    acKart: TAction;
    N4: TMenuItem;
    acArh: TAction;
    N3: TMenuItem;
    quCategorPost: TQuery;
    quCategorPostCategorNo: TSmallintField;
    quCategorPostCategorName: TStringField;
    quPostCategorNo: TSmallintField;
    quPostCategorName: TStringField;
    quAddressPost: TQuery;
    quAddressPostPostNo: TSmallintField;
    quAddressPostAddressNo: TSmallintField;
    quAddressPostAddress: TStringField;
    dsAddressPost: TDataSource;
    UpdateAddressPost: TUpdateSQL;
    quPostEndLicense: TQuery;
    frxDBDataset1: TfrxDBDataset;
    dsPostEndLicense: TDataSource;
    quPostEndLicenseSotrudName: TStringField;
    quPostEndLicenseName: TStringField;
    quPostEndLicenseLicenseEndDate: TDateTimeField;
    quAddressPostRegionName: TStringField;
    quAddressPostWorkTime: TStringField;
    quPostDayDelay: TSmallintField;
    quPostTovarKredit: TBCDField;
    quPostNameLong: TStringField;
    quPostAsk: TBooleanField;
    quPostCommentAsk: TStringField;
    quPostWithAsk: TQuery;
    dsPostWithAsk: TDataSource;
    frxDBDataset2: TfrxDBDataset;
    quPostWithAskSotrudName: TStringField;
    quPostWithAskName: TStringField;
    quPostWithAskCommentAsk: TStringField;
    quPostUserNoAdd: TSmallintField;
    quUsers: TQuery;
    quPostUserName: TStringField;
    quPostEndDogovor: TQuery;
    quPostEndDogovorSotrudName: TStringField;
    quPostEndDogovorName: TStringField;
    quPostEndDogovorDateDogovor: TDateTimeField;
    quPostEndDogovorDogovorNo: TStringField;
    frxDBDataset3: TfrxDBDataset;
    dsPostEndDogovor: TDataSource;
    quAddressPostNotWork: TBooleanField;
    quPostDayDelayKASSA: TSmallintField;
    quPostDayDelayBank: TSmallintField;
    quAddressPostLicenseDate: TDateTimeField;
    quAddressPostLicenseVidNo: TSmallintField;
    quAddressPostLicenseEndDate: TDateTimeField;
    quAddressPostTobacoLicenseDate: TDateTimeField;
    quAddressPostTobacoLicenseVidNo: TSmallintField;
    quAddressPostTobacoLicenseEndDate: TDateTimeField;
    quPostTipNDS: TSmallintField;
    quPostSurname: TStringField;
    quPostTitul: TStringField;
    quPostFirstname: TStringField;
    quPostPatronymic: TStringField;
    quPostFoundation: TStringField;
    RxDBGrid1: TRxDBGrid;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PopupMenu2: TPopupMenu;
    acPrintLateContract: TAction;
    acPrintWithAsk: TAction;
    N7: TMenuItem;
    ToolButton2: TToolButton;
    acCopyPostToNSLtd: TAction;
    LTD1: TMenuItem;
    spCopyPostToNSLTD: TStoredProc;
    quPostTTN: TBooleanField;
    quPostEMail: TStringField;
    quAddressPostSpravDostavka: TStringField;
    quAddressPostTimeDelivery: TDateTimeField;
    acOnlyWorked: TAction;
    N8: TMenuItem;
    quAddressPostCountNotCloseNaklR: TSmallintField;
    quPostEndLicenseSotrudNo: TIntegerField;
    quPostEndLicenseAddress: TStringField;
    quPostDefaultTipTaraNo: TSmallintField;
    quAddressPostWeekdayNo: TSmallintField;
    quAddressPostWeekdayNo2: TSmallintField;
    acShowAgents: TAction;
    N5: TMenuItem;
    frxReport1: TfrxReport;
    quAddressPostMaxTonnage: TBCDField;
    quAddressPostTipAddr: TStringField;
    quTipAddessPost: TQuery;
    quTipAddessPostTipAddr: TStringField;
    quTipAddessPostTipAddrName: TStringField;
    quAddressPostTipAddrName: TStringField;
    quPostGLNPost: TStringField;
    quAddressPostGLNAddress: TStringField;
    quPostLimitDolg: TIntegerField;
    quAddressPostTradePointNo: TSmallintField;
    quAddressPostEMail: TStringField;
    quPostDateInsert: TDateTimeField;
    quAddressPostPhoneTT: TStringField;
    quAddressPostLicenseNo: TStringField;
    quAddressPostTobacoLicenseNo: TStringField;
    quPostRS: TStringField;
    quAddressPostAddInfo: TStringField;
    procedure RxDBGrid1DblClick(Sender: TObject);
    procedure RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
      Field: TField);
    procedure quPostBeforePost(DataSet: TDataSet);
    procedure quPostBeforeDelete(DataSet: TDataSet);
    procedure quPostNewRecord(DataSet: TDataSet);
    procedure acDeleteExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acKartExecute(Sender: TObject);
    procedure acArhExecute(Sender: TObject);
    procedure RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
      AFont: TFont; var Background: TColor; Highlight: Boolean);
    procedure quAddressPostBeforePost(DataSet: TDataSet);
    procedure quAddressPostBeforeDelete(DataSet: TDataSet);
    procedure frxReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure quAddressPostNewRecord(DataSet: TDataSet);
    procedure quAddressPostLicenseDateSetText(Sender: TField;
      const Text: String);
    procedure acPrintWithAskExecute(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure acCopyPostToNSLtdExecute(Sender: TObject);
    procedure acOnlyWorkedExecute(Sender: TObject);
    procedure acShowAgentsExecute(Sender: TObject);
    procedure quPostAfterEdit(DataSet: TDataSet);
  private
    { Private declarations }
    SearchString:string;
    RepTitle:string;
    ArhString : string;
    lAll : Boolean;
    LimitDolg_OldValue: integer;
  public
    { Public declarations }
  end;

type
  TRetPost=record
   PostNo   : integer;
   NamePost : string;
   CategorNo : SmallInt;
   OKPO : string;
end;

var
  fmPost: TfmPost;
  function EditPost(Select,ShowArhiv:boolean):TRetPost;
  procedure EditPostEx(PostNo:integer);
implementation

uses data, EditPost, SelectItem0, GetDate0, PrintPost0, InfoSotrudOnPost0;

{$R *.DFM}
function EditPost(Select,ShowArhiv:boolean):TRetPost;
begin
 Result.PostNo:=0;
 fmPost:=TfmPost.Create(Application);
 try
 //Копирование партнеров в НС Ltd
 with fmPost do
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select * from dbo.sysobjects where id = object_id(N''[dbo].[CopyPostToNSLtd]'') and OBJECTPROPERTY(id, N''IsProcedure'') = 1');
   quWork.Open;
   acCopyPostToNSLtd.Enabled:=not quWork.IsEmpty;
   quWork.Close;
 end;
 //

 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 fmPost.acArh.Checked:=ShowArhiv;
 if fmPost.acArh.Checked then
  fmPost.quPost.MacroByName('_Arh').AsString:='0=0'
 else
  fmPost.quPost.MacroByName('_Arh').AsString:='Arhiv=0';
 fmPost.bbOk.Default:=Select;
 fmPost.quSotrud.Open;
 fmPost.quPost.Open;
 fmPost.lAll := true;
 fmPost.quPost.Locate('PostNo',dmDataModule.PrevPostNo,[]);
 if fmPost.ShowModal=mrOk then
  begin
   Result.PostNo:=fmPost.quPostPostNo.AsInteger;
   Result.NamePost:=fmPost.quPostName.AsString;
   //Result.SotrudNo:=fmPost.quPostSotrudNo.AsInteger;
   Result.CategorNo:=fmPost.quPostCategorNo.AsInteger;
   Result.OKPO:=fmPost.quPostOKPO.AsString;
  end;
 finally
 dmDataModule.PrevPostNo:=fmPost.quPostPostNo.AsInteger;
 fmPost.quPost.Close;
 fmPost.quSotrud.Close;
 fmPost.quCategorPost.Close;
 fmPost.Free;
 end;
end;

procedure EditPostEx(PostNo:integer);
begin
 fmPost:=TfmPost.Create(Application);
 try
 fmPost.quPost.MacroByName('_Arh').AsString:='PostNo=:PostNo';
 fmPost.quPost.Prepare;
 fmPost.quPost.ParamByName('PostNo').AsInteger:=PostNo;
 fmPost.quSotrud.Open;
 fmPost.quPost.Open;
 KartPost;
 finally
 fmPost.quSotrud.Close;
 fmPost.quPost.Close;
 fmPost.Free;
 end
end;

procedure TfmPost.RxDBGrid1DblClick(Sender: TObject);
begin
 KartPost;
end;

procedure TfmPost.RxDBGrid1KeyPress(Sender: TObject; var Key: Char);
var
 Found:boolean;
begin
 if (Key in Data.SearchSet) then
  begin
   SearchString:=SearchString+Key;
   Key:=Chr(0);
   try
   Found:=RxDBGrid1.DataSource.DataSet.Locate(RxDBGrid1.Columns[RxDBGrid1.Col-1].FieldName,SearchString,[loCaseInsensitive,loPartialKey]);
   except
   Found:=False;
   SearchString:='';
   end;
   if RxDBGrid1.Columns[RxDBGrid1.Col-1].Field.DataType=ftString then
    if not Found then SearchString:=Copy(SearchString,1,Length(SearchString)-1);
  end
 else
  fmPost.SearchString:='';
end;

procedure TfmPost.FormShow(Sender: TObject);
begin
 fmPost.SearchString:='';
end;

procedure TfmPost.RxDBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 case Key of
  VK_RETURN: acKart.Execute;
  VK_DELETE:begin
             acDelete.Execute;
            end;

  VK_INSERT: begin
              acInsert.Execute;
              Key:=0;
             end;
  VK_DOWN,VK_UP:SearchString:='';
 end;
end;

procedure TfmPost.RxDBGrid1TitleBtnClick(Sender: TObject; ACol: Integer;
  Field: TField);
var
 PostNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 PostNo:=quPostPostNo.AsInteger;
 quPost.Close;
 case ACol of
  0:quPost.MacroByName('_order').AsString:='Name';
  1:quPost.MacroByName('_order').AsString:='NameLong';
  2:quPost.MacroByName('_order').AsString:='PostNo';
  3:quPost.MacroByName('_order').AsString:='Okpo,Name';
 end;
 quPost.Prepare;
 quPost.Open;
 quPost.Locate('PostNo',PostNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmPost.quPostBeforePost(DataSet: TDataSet);
begin
 if quPost.State = dsInsert then
  begin
   quWork.SQL.Clear;
   quWork.SQL.Add('select Max(PostNo) PostNo from Post');
   quWork.Open;
   quPostPostNo.AsInteger:=quWork.FieldByName('PostNo').AsInteger+1;
   quWork.Close;
   UpdatePost.Apply(ukInsert);
  end
 else
  begin
   UpdatePost.Apply(ukModify);
   if (LimitDolg_OldValue <> quPostLimitDolg.AsInteger) then
    begin
     quWork.SQL.Clear;
     quWork.SQL.Add('INSERT INTO HistoryDoc(TipDoc,DocNo,Spravka, UserNo,TipChange) VALUES (19, :PostNo, :Spravka, :UserNo,3)')  ;
     quWork.ParamByName('PostNo').AsInteger:= fmPost.quPostPostNo.AsInteger;
     quWork.ParamByName('Spravka').AsString:='Изменен лимит по партнеру <'+fmPost.quPostName.AsString+'>' +
                                             ' c '+ IntToStr(LimitDolg_OldValue)+ ' на '+quPostLimitDolg.AsString;
     quWork.ParamByName('UserNo').AsInteger:=Data.UserNo;
     quWork.ExecSQL;
     quWork.Close;
    end;
  end;
end;

procedure TfmPost.quPostBeforeDelete(DataSet: TDataSet);
begin
 UpdatePost.Apply(ukDelete);
end;

procedure TfmPost.quPostNewRecord(DataSet: TDataSet);
begin
 quPostSaldo.AsBoolean:=False;
 quPostSotrud.AsBoolean:=False;
 quPostDefaultTipTaraNo.AsInteger:=3;
 quPostNotShowMonopol.AsBoolean:=False;
 quPostArhiv.AsBoolean:=False;
 quPostAsk.AsBoolean:=False;
 quPostUserNoAdd.AsInteger:=Data.UserNo;
 quPostDayDelayBank.AsCurrency:=13;
 quPostDayDelayKASSA.AsCurrency:=7;
 quPostTipNDS.AsInteger:=1;
 quPostTTN.AsBoolean:=False;
 quPostLimitDolg.AsInteger:=0;
end;

procedure TfmPost.acDeleteExecute(Sender: TObject);
begin
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if not dmDataModule.quGetUsersEnableEditPost.AsBoolean then
  begin
   dmDataModule.quGetUsers.Close;
   exit;
  end;
 dmDataModule.quGetUsers.Close;

 try
 if data.CodeAccess<=2 then
  begin
   if Application.MessageBox('Вы уверены?','Удаление',MB_YESNO or MB_DEFBUTTON2)=IDYES then
     quPost.Delete;
  end;
 except
  ShowMessage('Есть документы!')
 end;
end;

procedure TfmPost.acInsertExecute(Sender: TObject);
begin
 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 if (dmDataModule.quGetUsersEnableEditPost.AsBoolean) then
  begin
   RxDBGrid1.DataSource.DataSet.Insert;
   KartPost;
  end;
 dmDataModule.quGetUsers.Close;
end;

procedure TfmPost.acKartExecute(Sender: TObject);
begin
 KartPost;
end;

procedure TfmPost.acArhExecute(Sender: TObject);
var
 PostNo:integer;
begin
 Screen.Cursor:=crHourGlass;
 acArh.Checked:=not acArh.Checked;
 PostNo:=quPostPostNo.AsInteger;
 quPost.Close;
 if acArh.Checked then
  quPost.MacroByName('_Arh').AsString:='0=0'
 else
  quPost.MacroByName('_Arh').AsString:='Arhiv=0';
 quPost.Prepare;
 quPost.Open;
 quPost.Locate('PostNo',PostNo,[]);
 Screen.Cursor:=crDefault;
end;

procedure TfmPost.RxDBGrid1GetCellParams(Sender: TObject; Field: TField;
  AFont: TFont; var Background: TColor; Highlight: Boolean);
begin
 if (not Highlight) and
    (quPostArhiv.AsBoolean) then
  AFont.Color:=clBlue;
end;

procedure TfmPost.quAddressPostBeforePost(DataSet: TDataSet);
begin
 if (quPost.State=dsInsert) then
  quPost.Post;

 if quAddressPost.State=dsInsert then
  begin
   quAddressPostPostNo.AsInteger:=quPostPostNo.AsInteger;
   quWork.SQL.Clear;
   quWork.SQL.Add('select max(AddressNo) from AddressPost where PostNo=:PostNo');
   quWork.ParamByName('PostNo').AsInteger:=quPostPostNo.AsInteger;
   quWork.Open;
   quAddressPostAddressNo.AsInteger:=quWork.Fields[0].AsInteger+1;
   quWork.Close;
   UpdateAddressPost.Apply(ukInsert);
  end
 else
  UpdateAddressPost.Apply(ukModify);
end;

procedure TfmPost.quAddressPostBeforeDelete(DataSet: TDataSet);
begin
 UpdateAddressPost.Apply(ukDelete);
end;

procedure TfmPost.frxReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
 if ParName='RepTitle' then
  ParValue:=RepTitle;
end;

procedure TfmPost.quAddressPostNewRecord(DataSet: TDataSet);
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 quAddressPostCountNotCloseNaklR.AsInteger := Ini.ReadInteger('Options', 'CountKASSANaklR', 2);
 Ini.Free;
 quAddressPostNotWork.AsBoolean:=False;
 quAddressPostWeekdayNo.AsInteger := 0;
end;

procedure TfmPost.quAddressPostLicenseDateSetText(Sender: TField;
  const Text: String);
begin
 try
  //StrToDate(Text);
  Sender.AsString:=Text;
 except
  //on EConvertError do
   Sender.AsString:='';
 end;

end;

procedure TfmPost.acPrintWithAskExecute(Sender: TObject);
begin
 quPostWithAsk.Open;
 ChDir(ExtractFilePath(ParamStr(0)));
 frxReport1.LoadFromFile(PathFR3+'PostAsk0.fr3');
 frxReport1.ShowReport;
 quPostWithAsk.Close;
end;

procedure TfmPost.ToolButton2Click(Sender: TObject);
begin
 PrintPost;
end;

procedure TfmPost.acCopyPostToNSLtdExecute(Sender: TObject);
begin
 spCopyPostToNSLTD.ParamByName('@PostNo').AsInteger:=quPostPostNo.AsInteger;
 try
 spCopyPostToNSLTD.ExecProc;
 ShowMessage('Скопировано!')
 except
  on E: Exception do ShowMessage('Ошибка при копировании! '+E.Message);
 end;
end;

procedure TfmPost.acOnlyWorkedExecute(Sender: TObject);
begin
 if lAll then
 begin
   quPost.Close;
   ArhString := fmPost.quPost.MacroByName('_Arh').AsString;
   quPost.MacroByName('_Arh').AsString:=
   quPost.MacroByName('_Arh').AsString +
   ' and (exists(select * from AddressPost where (AddressPost.PostNo=Post.PostNo) and (NotWork = 0)))';
   quPost.Open;
   lAll := False;
   acOnlyWorked.Caption := 'Все партнеры';
 end
 else
 begin
   quPost.Close;
   fmPost.quPost.MacroByName('_Arh').AsString := ArhString;
   quPost.Open;
   lAll := True;
   acOnlyWorked.Caption := 'Только работающие';
 end;
end;

procedure TfmPost.acShowAgentsExecute(Sender: TObject);
begin
 InfoSotrudOnPost(quPostPostNo.AsInteger);
end;

procedure TfmPost.quPostAfterEdit(DataSet: TDataSet);
begin
 LimitDolg_OldValue:= quPostLimitDolg.AsInteger;
end;

end.
