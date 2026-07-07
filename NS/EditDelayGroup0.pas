unit EditDelayGroup0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Mask, DBCtrls, Db, Buttons;

type
  TfmEditDelayGroup = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    deDelayNo: TDBEdit;
    deDelayName: TDBEdit;
    deDefaultDayDelayBank: TDBEdit;
    deDefaultDayDelayKASSA: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label1: TLabel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmEditDelayGroup: TfmEditDelayGroup;
  procedure EditDelayGroup;
implementation

uses data;

{$R *.dfm}
procedure EditDelayGroup;
begin
 fmEditDelayGroup:=TfmEditDelayGroup.Create(Application);
 try
 if fmEditDelayGroup.ShowModal=mrOK then
  begin
   if dmDataModule.quDelayGroup.State=dsEdit then
    dmDataModule.quDelayGroup.Post;
   if dmDataModule.quDelayGroup.State=dsInsert then
    begin
     dmDataModule.quDelayGroup.Post;
     if Application.MessageBox('Добавить эту группу в каждого клиента?',PChar(dmDataModule.quDelayGroupDelayName.AsString),MB_YESNO)=ID_YES then
      begin
       dmDataModule.quWork.Close;
       dmDataModule.quWork.SQL.Clear;
       dmDataModule.quWork.SQL.Add('insert into PostToDelayGroup '+
                                   ' (PostNo,DelayNo,DayDelayKASSA,DayDelayBank) '+
                                   'SELECT Post.PostNo,:DelayNo,:DayDelayKASSA,:DayDelayBank '+
                                   'FROM Post ');
       dmDataModule.quWork.ParamByName('DelayNo').AsString:=dmDataModule.quDelayGroupDelayNo.AsString;
       dmDataModule.quWork.ParamByName('DayDelayKASSA').AsInteger:=dmDataModule.quDelayGroupDefaultDayDelayKASSA.AsInteger;
       dmDataModule.quWork.ParamByName('DayDelayBank').AsInteger:=dmDataModule.quDelayGroupDefaultDayDelayBank.AsInteger;
       dmDataModule.quWork.ExecSQL;

      end;
    end;
  end
 else
  begin
   if dmDataModule.quDelayGroup.State in [dsInsert,dsEdit] then
    dmDataModule.quDelayGroup.Cancel;
  end;
 finally
 fmEditDelayGroup.Free;
 end;
end;
end.
