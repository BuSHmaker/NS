unit USelectGroup;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, CheckLst, DB, DBTables, RxQuery, Spin,
   frxDBSet, ComCtrls, RxMemDS, frxCross, frxClass, Grids, DBGridEh,
  DBGrids;

type
  TfmSelectGroup = class(TForm)
    GroupBox1: TGroupBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    qrGroups: TRxQuery;
    GroupBox2: TGroupBox;
    CLBGroups: TCheckListBox;
    qrGroupsGroupSotrudNo: TSmallintField;
    qrGroupsGroupSotrudName: TStringField;
    frxDBDataset_GroupsYear: TfrxDBDataset;
    spPrint: TStoredProc;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    ComboBox3: TComboBox;
    ComboBox4: TComboBox;
    SpinEdit1: TSpinEdit;
    SpinEdit2: TSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    mdYear: TRxMemoryData;
    mdYearGroupAgent: TStringField;
    mdYearNameAgent: TStringField;
    mdYearNameNavuk: TStringField;
    mdYearT1: TStringField;
    mdYearPredMarkPlan: TFloatField;
    mdYearDatePlan: TStringField;
    mdMonth: TRxMemoryData;
    frxDBDataset_GroupsMonth: TfrxDBDataset;
    mdMonthGroupAgent: TStringField;
    mdMonthNameAgent: TStringField;
    mdMonthNameNavuk: TStringField;
    mdMonthT1: TStringField;
    mdMonthPredMarkPlan: TFloatField;
    mdMonthDatePlan: TStringField;
    mdWeek: TRxMemoryData;
    mdWeekDatePlan: TStringField;
    mdWeekGroupAgent: TStringField;
    mdWeekNameAgent: TStringField;
    mdWeekNameNavuk: TStringField;
    mdWeekT1: TStringField;
    mdWeekPredMarkPlan: TFloatField;
    dsWeek: TfrxDBDataset;
    spPrintDatePlan: TDateTimeField;
    spPrintGroupAgent: TStringField;
    spPrintNameAgent: TStringField;
    spPrintNameNavuk: TStringField;
    spPrintCurrMarkPlan: TBCDField;
    spPrintCurrMarkFact: TBCDField;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    SpinEdit3: TSpinEdit;
    SpinEdit4: TSpinEdit;
    mdWork: TRxMemoryData;
    mdWorkDatePlan: TStringField;
    mdWorkGroupAgent: TStringField;
    mdWorkNameAgent: TStringField;
    mdWorkNameNavuk: TStringField;
    mdWorkT1: TStringField;
    mdWorkPredMarkPlan: TFloatField;
    frxReport1: TfrxReport;
    frxReport3: TfrxReport;
    frxReport2: TfrxReport;
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CLBGroupsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    SelectReport: integer;
    GroupAgents: string;
     s1,s2:string;
    DateBegin, DateEnd: TDate;
    ListWeek: TStringList;
    { Private declarations }
  public
  procedure SelectGroup();
  procedure WeekInYear();
  procedure ReportYear(Proc:TStoredProc;MemoryData: TRxMemoryData);
  procedure ReportMonth(Proc:TStoredProc;MemoryData: TRxMemoryData);
  procedure ReportWeek(Proc:TStoredProc;MemoryData: TRxMemoryData);

    { Public declarations }
  end;

var
  fmSelectGroup: TfmSelectGroup;

implementation

uses data, UMatrixNavukovTP2, IUtils, DateUtils;

{$R *.dfm}
procedure TfmSelectGroup.SelectGroup();
begin
  fmSelectGroup:=TfmSelectGroup.Create(Application);
  fmSelectGroup.ShowModal;

end;
procedure  TfmSelectGroup.ReportYear(Proc:TStoredProc;MemoryData: TRxMemoryData);
var
  Year,Month,Day: Word;
  count: integer;
begin
  MemoryData.Close;
  MemoryData.Open;

  Proc.First;
  While not Proc.Eof do
    begin
     DecodeDate(Proc.FieldValues['DatePlan'],Year,Month,Day);
     For count:=0 to 1 do
       begin
            If count=1 Then
      begin
     MemoryData.Append;
     MemoryData.FieldByName('DatePlan').AsString:=IntToStr(Year);
     MemoryData.FieldByName('GroupAgent').AsString:=Proc.FieldValues['GroupAgent'];
     MemoryData.FieldByName('NameAgent').AsString:=Proc.FieldValues['NameAgent'];
     MemoryData.FieldByName('NameNavuk').AsString:=Proc.FieldValues['NameNavuk'];



      MemoryData.FieldByName('T1').AsString:='Факт';
    { If count=0 Then
      begin
       MemoryData.FieldByName('T1').AsString:='План';
      end
         else
             begin
              MemoryData.FieldByName('T1').AsString:='Факт';
             end;

      If count=0 Then
       begin
        If Proc.FieldByName('CurrMarkPlan').IsNull = False Then
           begin
            MemoryData.FieldByName('PredMarkPlan').AsFloat:=0.00;//Proc.FieldValues['PredMarkPlan'];
           end
             else
                begin
                 MemoryData.FieldByName('PredMarkPlan').AsFloat:=0.00;
                end;
        end
           else
               begin }
     If Proc.FieldByName('CurrMarkFact').IsNull = False Then
       begin

        MemoryData.FieldByName('PredMarkPlan').AsFloat:=Proc.FieldValues['CurrMarkFact'];
       end
          else
              begin

                MemoryData.FieldByName('PredMarkPlan').AsFloat:=0.00;
              end;

     MemoryData.Post;
     end;
      end;
     Proc.Next;
    end;

  fmSelectGroup.frxReport1.LoadFromFile(PathFR3+'MatrixTP2_Year.fr3',true);
  fmSelectGroup.frxReport1.ShowReport(true);
end;
procedure TfmSelectGroup.ReportMonth(Proc:TStoredProc;MemoryData: TRxMemoryData);
var
  Year,Month,Day: Word;
  count: integer;
begin
  MemoryData.Close;
  MemoryData.Open;



  Proc.First;
  While not Proc.Eof do
    begin
     DecodeDate(Proc.FieldValues['DatePlan'],Year,Month,Day);
     For count:=0 to 1 do
       begin

     MemoryData.Append;
     MemoryData.FieldByName('DatePlan').AsString:=MonthToString(Month,false)+' '+IntToStr(Year);
     MemoryData.FieldByName('GroupAgent').AsString:=Proc.FieldValues['GroupAgent'];
     MemoryData.FieldByName('NameAgent').AsString:=Proc.FieldValues['NameAgent'];
     MemoryData.FieldByName('NameNavuk').AsString:=Proc.FieldValues['NameNavuk'];
     If count=0 Then
      begin
       MemoryData.FieldByName('T1').AsString:='План';
      end
         else
             begin
              MemoryData.FieldByName('T1').AsString:='Факт';
             end;

      If count=0 Then
       begin
        If Proc.FieldByName('CurrMarkPlan').IsNull = False Then
           begin
            MemoryData.FieldByName('PredMarkPlan').AsFloat:=Proc.FieldValues['CurrMarkPlan'];
           end
             else
                begin
                 MemoryData.FieldByName('PredMarkPlan').AsFloat:=0.00;

                end;
        end
           else
               begin
     If Proc.FieldByName('CurrMarkFact').IsNull = False Then
       begin

        MemoryData.FieldByName('PredMarkPlan').AsFloat:=Proc.FieldValues['CurrMarkFact'];
       end
          else
              begin

                MemoryData.FieldByName('PredMarkPlan').AsFloat:=0.00;
              end;
               end;
     MemoryData.Post;
      end;
     Proc.Next;
    end;



  fmSelectGroup.frxReport2.LoadFromFile(PathFR3+'MatrixTP2_Month.fr3',true);
  fmSelectGroup.frxReport2.ShowReport(true);

end;
procedure TfmSelectGroup.ReportWeek(Proc:TStoredProc;MemoryData: TRxMemoryData);
var
  Year,Month,Day: Word;
  count,WeekCount: integer;
  DateWeekBegin,DateWeekEnd: TDate;
  StrDateB,StrDateE,StrDateB_B,StrDateE_E:String;
begin
  MemoryData.Close;
  MemoryData.Open;
  
  Proc.First;
  While not Proc.Eof do
    begin
    // DecodeDate(Proc.FieldValues['DatePlan'],Year,Month,Day);
     For count:=0 to 1 do
       begin

       MemoryData.Append;
     For WeekCount:=0 to ListWeek.Count-1 do
        begin

          DateWeekBegin:=StrToDate(ListWeek.Strings[WeekCount]);
          DecodeDate(DateWeekBegin,Year,Month,Day);
          DateWeekBegin:=EncodeDate(Year,Month,Day)-7;
          s1:=DateToStr(DateWeekBegin);

          DateWeekEnd:=StrToDate(ListWeek.Strings[WeekCount]);
          DecodeDate(DateWeekEnd,Year,Month,Day);
          DateWeekEnd:=EncodeDate(Year,Month,Day)-1;
          s2:=DateToStr(DateWeekEnd);


          If (Proc.FieldValues['DatePlan']>=DateWeekBegin) and (Proc.FieldValues['DatePlan']<=DateWeekEnd) Then
           begin
        StrDateB:=DateToStr(DateWeekBegin);
        StrDateB_B:=StrDateB;
        Delete(StrDateB,7,8);
        Delete(StrDateB_B,1,8);
        StrDateB:=StrDateB+StrDateB_B;


        StrDateE:=DateToStr(DateWeekEnd);
        StrDateE_E:=StrDateE;
        Delete(StrDateE,7,8);
        Delete(StrDateE_E,1,8);
        StrDateE:=StrDateE+StrDateE_E;



     MemoryData.FieldByName('DatePlan').AsString:='('+StrDateB+')'+'-'+'('+StrDateE+')';
     MemoryData.FieldByName('GroupAgent').AsString:=Proc.FieldValues['GroupAgent'];
     MemoryData.FieldByName('NameAgent').AsString:=Proc.FieldValues['NameAgent'];
     MemoryData.FieldByName('NameNavuk').AsString:=Proc.FieldValues['NameNavuk'];

     MemoryData.FieldByName('T1').AsString:='Факт';
           If count=1 Then
         begin
    { MemoryData.FieldByName('DatePlan').AsString:='('+DateToStr(DateWeekBegin)+')'+'-'+'('+DateToStr(DateWeekEnd)+')';
     MemoryData.FieldByName('GroupAgent').AsString:=Proc.FieldValues['GroupAgent'];
     MemoryData.FieldByName('NameAgent').AsString:=Proc.FieldValues['NameAgent'];
     MemoryData.FieldByName('NameNavuk').AsString:=Proc.FieldValues['NameNavuk'];

     MemoryData.FieldByName('T1').AsString:='Факт' ;  }

     If Proc.FieldByName('CurrMarkFact').IsNull = False Then
       begin

        MemoryData.FieldByName('PredMarkPlan').AsFloat:=Proc.FieldValues['CurrMarkFact'];
       end
          else
              begin

                MemoryData.FieldByName('PredMarkPlan').AsFloat:=0.00;
              end;

              MemoryData.Post;
      end;
           end;
            end;//------ppoverka datu
      end; //Cukl datu
     Proc.Next;

    end;

  fmSelectGroup.mdWork.Close;
  fmSelectGroup.mdWork.Open;

  MemoryData.First;


  fmSelectGroup.frxReport3.LoadFromFile(PathFR3+'MatrixTP2_Week.fr3',true);
  fmSelectGroup.frxReport3.ShowReport(true);
end;

procedure TfmSelectGroup.WeekInYear();
var
   count,week: integer;
   Year,Month,Day: Word;
   DateCurr: TDateTime;
   DateW: String;
begin
 ListWeek:=TStringList.Create;
 ListWeek.Clear;

 DecodeDate(DateTimePicker1.Date,Year,Month,Day);
 DecodeDate(StrToDate('01.01.'+IntToStr(Year)),Year,Month,Day);


 For count:=0 to 51 do
    begin
    If count = 0 Then
      begin
      DateW:=DateToStr(StrToDate('01.01.'+IntToStr(Year)));

      ListWeek.Add(DateW) ;

      end
          else
              begin
               DateCurr:=EncodeDate(Year,Month,Day)+(7*count);
               DateW:=DateToStr(DateCurr);
               ListWeek.Add(DateW) ;
             end;  
    end;

 DecodeDate(DateTimePicker2.Date,Year,Month,Day);
 DecodeDate(StrToDate('01.01.'+IntToStr(Year)),Year,Month,Day);


 For count:=0 to 51 do
    begin
    If count = 0 Then
      begin
      DateW:=DateToStr(StrToDate('01.01.'+IntToStr(Year)));
      ListWeek.Add(DateW) ;

      end
          else
              begin
               DateCurr:=EncodeDate(Year,Month,Day)+(7*count);
               DateW:=DateToStr(DateCurr);
               ListWeek.Add(DateW) ;
             end;  
    end;

end;
procedure TfmSelectGroup.BitBtn2Click(Sender: TObject);
begin
 fmSelectGroup.Close;
end;

procedure TfmSelectGroup.FormCreate(Sender: TObject);
var
 Year,Month,Day: Word;
begin
   qrGroups.Close;
   If data.UsersGroups = '' Then
 begin
  If (IntToStr(Data.GroupNo) <> '') and (Data.GroupNo <> 0) Then
    begin
     qrGroups.MacroByName('Where').AsString:='where GroupSotrudNo   in ('+IntToStr(Data.GroupNo)+')' ;
    end
       else
           begin
            qrGroups.MacroByName('Where').AsString:='';
           end;
 end
    else
        begin
         qrGroups.MacroByName('Where').AsString:='where GroupSotrudNo   in '+data.UsersGroups;

        end;
      qrGroups.Open;



  CLBGroups.Items.Clear;
  While not qrGroups.Eof do
      begin
       CLBGroups.Items.AddObject(qrGroups.FieldValues['GroupSotrudName'],TObject(qrGroupsGroupSotrudNo.AsInteger));
       qrGroups.Next;
      end;

  DecodeDate(Date,Year,Month,Day);
  ComboBox3.ItemIndex:=Month-1;
  ComboBox4.ItemIndex:=Month;

  DateTimePicker1.Date:=Date;
  DateTimePicker2.Date:=Date;

  SpinEdit1.Value:=Year;
  SpinEdit2.Value:=Year;

  
end;

procedure TfmSelectGroup.CLBGroupsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
   i: integer;
begin
Case  Key of
 VK_ADD:begin
          For i:=0 to CLBGroups.Items.Count-1 do
            begin
               CLBGroups.Checked[i]:=True;
            end;
        end;
 VK_SUBTRACT:begin
          For i:=0 to CLBGroups.Items.Count-1 do
            begin
               CLBGroups.Checked[i]:=False;
            end;
        end;
 end;

end;

procedure TfmSelectGroup.BitBtn1Click(Sender: TObject);
var
 Year,Month,Day: Word;
 count, State: Integer;
 s:string;

begin
 GroupAgents:='';
 DecodeDate(Date,Year,Month,Day);

 If PageControl1.ActivePageIndex=2 Then
   begin
    State:=3;
    SelectReport:=1;
    DateBegin:=StrToDate('01.01.'+IntToStr(SpinEdit1.Value));
    DateEnd:=StrToDate('31.12.'+IntToStr(SpinEdit2.Value));
   end;
 If PageControl1.ActivePageIndex=1 Then
   begin
    State:=2;
    SelectReport:=2;
    DateBegin:=StrToDate('01.'+IntToStr(ComboBox3.ItemIndex+1)+'.'+IntToStr(SpinEdit3.Value));
    If  ComboBox4.ItemIndex <> 11 Then
      begin
       DateEnd:=StrToDate('01.'+IntToStr(ComboBox4.ItemIndex+2)+'.'+IntToStr(SpinEdit4.Value));
      end
          else
              begin
                DateEnd:=StrToDate('01.01'+'.'+IntToStr(SpinEdit4.Value+1));
              end;
       DecodeDate(DateEnd,Year,Month,Day);
    DateEnd:=EncodeDate(Year,Month,Day)-1;
    s:=DateToString(DateEnd);
   end;
  If PageControl1.ActivePageIndex=0 Then
   begin
    State:=1;
    SelectReport:=3;
    {DateBegin:=StrToDate(ListWeek.Strings[ComboBox1.ItemIndex]);
    DecodeDate(DateBegin,Year,Month,Day);
    //DateBegin:=EncodeDate(Year,Month,Day)-7;


    DateEnd:=StrToDate(ListWeek.Strings[ComboBox2.ItemIndex]);
    DecodeDate(DateEnd,Year,Month,Day);
    DateEnd:=EncodeDate(Year,Month,Day)+7;    }
    WeekInYear();

    DateBegin:=DateTimePicker1.Date;
    DateEnd:=DateTimePicker2.Date;
   end;

 For count:=0 to CLBGroups.Items.Count-1 do
    begin
     If CLBGroups.Checked[count] = true Then
       begin
        GroupAgents:=GroupAgents+','+IntToStr(Integer(CLBGroups.Items.Objects[count]));
       end;
    end;

 Delete(GroupAgents,1,1);
 GroupAgents:='('+GroupAgents+')';

  spPrint.Close;
  spPrint.ParamByName('@DateStart').AsDate:=DateBegin;
  spPrint.ParamByName('@DateStop').AsDate:=DateEnd;
  spPrint.ParamByName('@State').AsInteger:=State;
  spPrint.ParamByName('@Groups').AsString:=GroupAgents;
  spPrint.Open;

 //mdWeek.SortOnFields('DatePlan;GroupAgent;NameAgent',false);
  Case SelectReport of
  1:begin
     spPrint.Filtered:=false;
     ReportYear(spPrint,mdYear);
    end;
  2:begin
     spPrint.Filtered:=false;
     ReportMonth(spPrint,mdMonth);
    end;
  3:begin
     spPrint.Filtered:=false;
     ReportWeek(spPrint,mdWeek);
    end;
  end;
end;

end.
