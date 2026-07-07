unit NaklForKoreshok;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ActnList, Menus, ToolWin, ComCtrls, Db, DBTables, Grids, DBGrids,
  RXDBCtrl, sotrud, RxQuery, DBGridEh, DBSumLst;

type
  TPlanOplata = class
     NaklNo : integer;
     PostNo : integer;
     AddressNo : integer;
     Oplata : Real;
     Tip    :integer;
     DateNakl : TDateTime;
     Buh : integer;
     Saved : Boolean;
     constructor Create(nNaklNo, nPostNo, nTip, nBuh, nAddressNo : integer; rOplata:Double;rDateNakl:TDateTime );
   end;
  TfmNaklForKoreshok = class(TForm)
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    PopupMenu1: TPopupMenu;
    acExit: TAction;
    ToolButton1: TToolButton;
    dsNaklWithDolg: TDataSource;
    acEnter: TAction;
    N1: TMenuItem;
    N2: TMenuItem;
    UpdateSQL1: TUpdateSQL;
    acToOplata: TAction;
    N3: TMenuItem;
    spNaklWithDolg: TRxQuery;
    spNaklWithDolgNaklNo: TIntegerField;
    spNaklWithDolgNom: TIntegerField;
    spNaklWithDolgPostNo: TSmallintField;
    spNaklWithDolgDateNakl: TDateTimeField;
    spNaklWithDolgSumma: TBCDField;
    spNaklWithDolgSummaDolg: TBCDField;
    spNaklWithDolgOplata: TBCDField;
    spNaklWithDolgName: TStringField;
    DBGridEh1: TDBGridEh;
    spNaklWithDolgTipName: TStringField;
    spNaklWithDolgSrok: TIntegerField;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    acChangeSotrud: TAction;
    ToolButton5: TToolButton;
    acFromOplata: TAction;
    ToolButton6: TToolButton;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    spNaklWithDolgTip: TSmallintField;
    spNaklWithDolgSotrudName: TStringField;
    spNaklWithDolgBuh: TSmallintField;
    spNaklWithDolgAddress: TStringField;
    spNaklWithDolgAddressNo: TSmallintField;
    procedure acEnterExecute(Sender: TObject);
    procedure acExitExecute(Sender: TObject);
    procedure acToOplataExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBGridEh1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEh1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEh);
    procedure FormShow(Sender: TObject);
    procedure DBGridEh1DblClick(Sender: TObject);
    procedure DBGridEh1DrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
    procedure DBGridEh1GetCellParams(Sender: TObject; Column: TColumnEh;
      AFont: TFont; var Background: TColor; State: TGridDrawState);
    procedure acFromOplataExecute(Sender: TObject);
    procedure acChangeSotrudExecute(Sender: TObject);
  private
    SearchString : string;
    { Private declarations }
  public
    ListPlanOplata : TList;
    AutoGenerate : boolean;
    procedure ReadToListPlanOplata;
    procedure WriteFromListPlanOplata;
    { Public declarations }
  end;

var
  fmNaklForKoreshok: TfmNaklForKoreshok;
function NaklWDolg(SelectPost:string;RecSotrud:TRecAllSotrud):TList;
function NaklWDolgForGenerate(DateNakl:TDateTime;Auto:Boolean=False):TList;
function NaklWDolgForGenerateWeek(DateEndWeek:TDateTime;sotrudNo:integer;Auto:Boolean):TList;

implementation

uses Data, IUtils;

{$R *.DFM}
function NaklWDolgForGenerate(DateNakl:TDateTime;Auto:Boolean):TList;
begin
 Result := TList.Create;
 fmNaklForKoreshok := TfmNaklForKoreshok.Create(Application);
 with fmNaklForKoreshok do
  begin
   try
    with spNaklWithDolg do
      begin
      SQL.Clear;
      SQL.Add(
       '  SELECT NaklR.NaklNo, NaklR.Nom, NaklR.PostNo, NaklR.DateNakl, NaklR.Summa, NaklR.SummaDolg, cast(0 as decimal(18,2)) Oplata , Post.Name, TipNakl.TipName, DATEDIFF(day, getdate(), NaklR.DateOpl) Srok, NaklR.Buh, '+
       '  (CAST(2 as smallint)) Tip, '+
       '  (''Экспедицию'') SotrudName, AddressPost.Address, NaklR.AddressNo '+
       '  FROM NaklR, Post, TipNakl, AddressPost '+
       '  WHERE NaklR.SummaDolg > 0          and '+
       '        Post.PostNo = NaklR.PostNo   and '+
       '        NaklR.DateNakl = :DateNakl   and '+
       '        NaklR.AddressNo =AddressPost.AddressNo and '+
       '        NaklR.PostNo =AddressPost.PostNo and '+
       '        NaklR.Closed = 1             and '+
       '        NaklR.DateOpl=NaklR.DateNakl and '+
       '        TipNakl.TipNo = NaklR.Buh    and '+
       '        EXISTS (SELECT TovarNo FROM Rashod WHERE Rashod.NaklNo = NaklR.NaklNo) and '+
       '        NaklR.NaklNo NOT IN '+
       '                    (SELECT NaklNo '+
       '                     From KoreshokNakl,Koreshok '+
       '                     Where (Koreshok.Condition = 1 and '+
       '                           Koreshok.KoreshokNo = KoreshokNakl.KoreshokNo) OR '+
       '                           (Koreshok.DateKoreshok = :DateNakl)) '+
       '  ORDER BY %_OrderBy');
       Prepare;
       ParamByName('DateNakl').AsDate := DateNakl;
       MacroByName('_OrderBy').AsString := 'Srok, Post.Name';
       Open;
      end;
   Caption := 'Список накладных для генерации корешков для экспедиции на '+DateToStr(DateNakl);
   AutoGenerate := True;
   if Auto then
     begin
      with spNaklWithDolg do
         begin
           First;
           while not Eof do
            begin
                Edit;
                  spNaklWithDolgOplata.AsFloat := spNaklWithDolgSummaDolg.AsFloat;
                Post;
             Next;
            end;
        end;
      ReadToListPlanOplata;
      Result := ListPlanOplata;
     end
     else
       if ShowModal = mrOk then
          begin
            ReadToListPlanOplata;
            Result := ListPlanOplata;
          end;
    finally
      spNaklWithDolg.Close;
      fmNaklForKoreshok.Free;
    end;
  end;
end;

function NaklWDolgForGenerateWeek(DateEndWeek:TDateTime;sotrudNo:integer;Auto:Boolean):TList;
var DateBeginWeek : TDate;
begin
 Result := TList.Create;
 fmNaklForKoreshok := TfmNaklForKoreshok.Create(Application);
 with fmNaklForKoreshok do
  begin
   try
    with spNaklWithDolg do
      begin
      SQL.Clear;
      SQL.Add(
       '  SELECT NaklR.NaklNo, NaklR.Nom, NaklR.PostNo, CASE WHEN NaklR.DateOpl > :DateBeginWeek THEN NaklR.DateOpl ELSE :DateBeginWeek END DateNakl, NaklR.Summa, NaklR.SummaDolg, '+
       '  cast(0 as decimal(18,2)) Oplata , Post.Name, TipNakl.TipName, DATEDIFF(day, getdate(), NaklR.DateOpl) Srok, NaklR.Buh, '+
       '  (CAST(1 as smallint)) Tip, '+
       '  Sotrud.SotrudName SotrudName, AddressPost.Address, NaklR.AddressNo '+
       '  FROM NaklR, Post, TipNakl, Sotrud, AddressPost '+
       '  WHERE NaklR.SummaDolg > 0 and '+
       '       Post.PostNo = NaklR.PostNo and '+
       '       NaklR.Closed = 1           and '+
       '       NaklR.SotrudNo = Sotrud.SotrudNo  and '+
       '       NaklR.SotrudNo = :SotrudNo and '+
       '       NaklR.AddressNo =AddressPost.AddressNo and '+
       '       NaklR.PostNo =AddressPost.PostNo and '+
       '       NaklR.DateOpl <= :DateEndWeek and '+
       '       TipNakl.TipNo = NaklR.Buh  and '+
       '       NaklR.NaklNo NOT IN '+
       '                    (SELECT NaklNo '+
       '                     From KoreshokNakl,Koreshok '+
       '                     Where ((Koreshok.Condition  = 1) and '+
       '                            (Koreshok.KoreshokNo = KoreshokNakl.KoreshokNo)))  '+
       '  ORDER BY %_OrderBy');
       Prepare;
       if Date() < (DateEndWeek-6) then DateBeginWeek := DateEndWeek-6
                                   else DateBeginWeek := Date() + 1;
       ParamByName('DateBeginWeek').AsDate := DateBeginWeek;
       ParamByName('DateEndWeek').AsDate := DateEndWeek;
//       ParamByName('CurDate').AsDate := dmDataModule.GetDateFromSQL;
       ParamByName('SotrudNo').AsInteger := SotrudNo;
       MacroByName('_OrderBy').AsString := 'Srok, Post.Name';
       Open;
      end;
   Caption := 'Список накладных для генерации корешков для агента на '+DateToStr(Date());
   AutoGenerate := True;
   if Auto then
     begin
      with spNaklWithDolg do
         begin
           First;
           while not Eof do
            begin
                Edit;
                  spNaklWithDolgOplata.AsFloat := spNaklWithDolgSummaDolg.AsFloat;
                Post;
             Next;
            end;
        end;
      ReadToListPlanOplata;
      Result := ListPlanOplata;
     end
     else
       if ShowModal = mrOk then
          begin
            ReadToListPlanOplata;
            Result := ListPlanOplata;
          end;
    finally
      spNaklWithDolg.Close;
      fmNaklForKoreshok.Free;
    end;
  end;
end;

function NaklWDolg(SelectPost:string;RecSotrud:TRecAllSotrud):TList;
var CheckStr : string;
begin
 Result := TList.Create;
 fmNaklForKoreshok := TfmNaklForKoreshok.Create(Application);
 with fmNaklForKoreshok do
  begin
   try
    with spNaklWithDolg do
      begin
      if 1 = RecSotrud.Tip then CheckStr := ' and  NaklR.SotrudNo = ' + IntToStr(RecSotrud.No)
                           else CheckStr := '';
      SQL.Clear;
      SQL.Add(
       '  SELECT NaklR.NaklNo, NaklR.Nom, NaklR.PostNo, NaklR.DateNakl, NaklR.Summa, NaklR.SummaDolg, cast(0 as decimal(18,2)) Oplata , Post.Name, TipNakl.TipName, DATEDIFF(day, getdate(), NaklR.DateOpl) Srok, NaklR.Buh,'+
       '  (CASE WHEN :TipNo = 1 THEN CAST(1 as smallint) ELSE CAST(2 as smallint) END) Tip, '+
       '  (CASE WHEN :TipNo = 1 THEN ''Менеджера'' ELSE ''Экспедицию'' END) SotrudName, AddressPost.Address, NaklR.AddressNo '+
       '  FROM NaklR, Post, Sotrud, TipNakl, AddressPost '+
       '  WHERE NaklR.SummaDolg > 0 and '+
       '       Post.PostNo = NaklR.PostNo and '+
       '       NaklR.AddressNo =AddressPost.AddressNo and '+
       '       NaklR.PostNo =AddressPost.PostNo and '+
       '       TipNakl.TipNo = NaklR.Buh and '+
       '       NaklR.NaklNo NOT IN '+
       '                    (SELECT NaklNo '+
       '                     From KoreshokNakl,Koreshok '+
       '                     Where Koreshok.Condition = 1 and '+
       '                           Koreshok.KoreshokNo = KoreshokNakl.KoreshokNo ) and '+
       '       Post.PostNo in '+  SelectPost +' and '+
       '       NaklR.SotrudNo = Sotrud.SotrudNo '+ CheckStr+
       '  ORDER BY %_OrderBy');
       Prepare;
       ParamByName('TipNo').AsInteger := RecSotrud.Tip;
       MacroByName('_OrderBy').AsString := 'Srok, Post.Name';
       Open;
      end;
   if RecSotrud.Tip = 1 then Caption := 'Список накладных для менеджера '+RecSotrud.Name
                        else
                        begin
                         Caption := 'Список накладных';
                         acChangeSotrud.Enabled := False;
                        end;

   if ShowModal = mrOk then
      begin
        ReadToListPlanOplata;
        Result := ListPlanOplata;
      end;
    finally
      spNaklWithDolg.Close;
      fmNaklForKoreshok.Free;
    end;
  end;
end;


procedure TfmNaklForKoreshok.acEnterExecute(Sender: TObject);
begin
Close;
ModalResult := mrOk;
end;

procedure TfmNaklForKoreshok.acExitExecute(Sender: TObject);
begin
Close;
end;

procedure TfmNaklForKoreshok.acToOplataExecute(Sender: TObject);
var Rec : string;
begin
with spNaklWithDolg do
 if DBGridEh1.SelectedRows.Count=0 then
  begin
     Edit;
       spNaklWithDolgOplata.AsFloat := spNaklWithDolgSummaDolg.AsFloat;
     Post;
  end
else
   begin
     Rec:=Bookmark;
     DisableControls;
     First;
     while not Eof do
      begin
       if DBGridEh1.SelectedRows.CurrentRowSelected then
        begin
          Edit;
            spNaklWithDolgOplata.AsFloat := spNaklWithDolgSummaDolg.AsFloat;
          Post;
        end;
       Next;
      end;
     Bookmark:=Rec;
     EnableControls;
  end;

end;

{ TPlanOplata }

constructor TPlanOplata.Create(nNaklNo, nPostNo, nTip,nBuh, nAddressNo: integer; rOplata: Double; rDateNakl:TDateTime);
begin
 NaklNo:= nNaklNo;
 PostNo := nPostNo;
 AddressNo := nAddressNo;
 Oplata:= rOplata;
 Tip:= nTip;
 DateNakl := rDateNakl;
 Buh := nBuh;
 Saved := False;
end;

procedure TfmNaklForKoreshok.ReadToListPlanOplata;
begin
 ListPlanOplata.Clear;
 with spNaklWithDolg do
   begin
     First;
     while not Eof do
        begin
         if spNaklWithDolgOplata.AsFloat > 0 then
         ListPlanOplata.Add(TPlanOplata.Create(spNaklWithDolgNaklNo.AsInteger,spNaklWithDolgPostNo.AsInteger, spNaklWithDolgTip.AsInteger, spNaklWithDolgBuh.AsInteger, spNaklWithDolgAddressNo.AsInteger, spNaklWithDolgOplata.AsFloat,spNaklWithDolgDateNakl.AsDateTime ));
         Next;
        end;
   end;
end;

procedure TfmNaklForKoreshok.WriteFromListPlanOplata;
var i : integer;
    PlanOplata : TPlanOplata;
begin
 for i:= 0 to ListPlanOplata.Count-1 do
    begin
      PlanOplata := ListPlanOplata[i];
      spNaklWithDolg.First;
      spNaklWithDolg.Locate('NaklNo',PlanOplata.NaklNo,[]);
      spNaklWithDolg.Edit;
      spNaklWithDolgOplata.AsFloat := PlanOplata.Oplata;
      if PlanOplata.Tip  = 1 then
        begin
         spNaklWithDolgTip.AsInteger := 1;
         spNaklWithDolgSotrudName.AsString := 'Менеджера';
        end
        else
        begin
         spNaklWithDolgTip.AsInteger := 2;
         spNaklWithDolgSotrudName.AsString := 'Экспедицию';
        end;
      spNaklWithDolg.Post;
    end;
end;

procedure TfmNaklForKoreshok.FormCreate(Sender: TObject);
begin
 ListPlanOplata := TList.Create;
 AutoGenerate := False;
end;

procedure TfmNaklForKoreshok.DBGridEh1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  SelectRowInDBGridEhKeyDown(DBGridEh1, Key, SearchString);
 case Key of
  VK_RETURN: acEnterExecute(Sender);
  VK_ESCAPE: acExitExecute(Sender);
 end;
end;

procedure TfmNaklForKoreshok.DBGridEh1KeyPress(Sender: TObject;
  var Key: Char);
begin
   SearchInDBGridEhKeyPress(DBGridEh1, Key, SearchString, False);
end;

procedure TfmNaklForKoreshok.DBGridEh1TitleBtnClick(Sender: TObject;
  ACol: Integer; Column: TColumnEh);
var NaklNo : Integer;
begin
 spNaklWithDolg.DisableConstraints;
 NaklNo := spNaklWithDolgNaklNo.AsInteger;
 ReadToListPlanOplata;
 SetSortingInDBGridEh(spNaklWithDolg, DBGridEh1, ACol, 'NaklNo',NaklNo);
 WriteFromListPlanOplata;
 spNaklWithDolg.Locate('NaklNo',NaklNo,[]);
 Screen.Cursor:=crDefault;
 spNaklWithDolg.EnableConstraints;
end;

procedure TfmNaklForKoreshok.FormShow(Sender: TObject);
var Rec : string;
begin
 DBGridEh1.SetFocus;
 DBGridEh1.Col := 8;
 if AutoGenerate then
   begin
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
    acToOplata.Execute;
   end;
end;

procedure TfmNaklForKoreshok.DBGridEh1DblClick(Sender: TObject);
begin
  acEnterExecute(Sender);
end;

procedure TfmNaklForKoreshok.DBGridEh1DrawDataCell(Sender: TObject;
  const Rect: TRect; Field: TField; State: TGridDrawState);
begin
// if spNaklWithDolgSrok.AsInteger < 0 then

end;

procedure TfmNaklForKoreshok.DBGridEh1GetCellParams(Sender: TObject;
  Column: TColumnEh; AFont: TFont; var Background: TColor;
  State: TGridDrawState);
begin
   if spNaklWithDolgSrok.AsInteger < 0 then AFont.Color:=clBlue;
   if spNaklWithDolgSrok.AsInteger < -3 then AFont.Color:=clRed;
end;

procedure TfmNaklForKoreshok.acFromOplataExecute(Sender: TObject);
var Rec : string;
begin
with spNaklWithDolg do
 if DBGridEh1.SelectedRows.Count=0 then
  begin
     Edit;
       spNaklWithDolgOplata.AsFloat := 0;
     Post;
  end
else
   begin
     Rec:=Bookmark;
     DisableControls;
     First;
     while not Eof do
      begin
       if DBGridEh1.SelectedRows.CurrentRowSelected then
        begin
         Edit;
          spNaklWithDolgOplata.AsFloat := 0;
         Post;
        end; 
       Next;
      end;
     Bookmark:=Rec;
     EnableControls;
  end;
end;

procedure TfmNaklForKoreshok.acChangeSotrudExecute(Sender: TObject);
var Rec : string;
begin
with spNaklWithDolg do
 if DBGridEh1.SelectedRows.Count=0 then
  begin
     Edit;
      if spNaklWithDolgTip.AsInteger = 1 then
       begin
         spNaklWithDolgTip.AsInteger := 2;
         spNaklWithDolgSotrudName.AsString := 'Экспедицию';
       end
       else
       begin
         spNaklWithDolgTip.AsInteger := 1;
         spNaklWithDolgSotrudName.AsString := 'Менеджера';
       end;
     Post;
  end
else
   begin
     Rec:=Bookmark;
     DisableControls;
     First;
     while not Eof do
      begin
       if DBGridEh1.SelectedRows.CurrentRowSelected then
        begin
          Edit;
          if spNaklWithDolgTip.AsInteger = 1 then
           begin
             spNaklWithDolgTip.AsInteger := 2;
             spNaklWithDolgSotrudName.AsString := 'Экспедицию';
           end
           else
           begin
             spNaklWithDolgTip.AsInteger := 1;
             spNaklWithDolgSotrudName.AsString := 'Менеджера';
           end;
          Post;
        end;
       Next;
      end;
     Bookmark:=Rec;
     EnableControls;
  end;

end;

end.
