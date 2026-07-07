unit PlanSaleRakirovka;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, RxMemDS, Grids, DBGrids, StdCtrls,
  ComCtrls, ExtCtrls, Buttons;

type
  TfmRakirovka = class(TForm)
    PageControl1: TPageControl;
    Panel1: TPanel;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Agent1: TComboBox;
    Agent2: TComboBox;
    dbBrend1Go: TDBGrid;
    dbGrend1: TDBGrid;
    dbBrend2: TDBGrid;
    dbBrend2Go: TDBGrid;
    mdBrend1Go: TRxMemoryData;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    RxQuery1: TRxQuery;
    DataSource3: TDataSource;
    RxQuery1CompanyNo: TSmallintField;
    RxQuery1CompanyName: TStringField;
    RxQuery2: TRxQuery;
    DataSource4: TDataSource;
    mdBrend1GoCompanyNo: TIntegerField;
    mdBrend1GoCompanyName: TStringField;
    mdBrend2Go: TRxMemoryData;
    mdBrend2GoCompanyName: TStringField;
    mdBrend2GoCompanyNo: TIntegerField;
    QuWork: TRxQuery;
    QuWorkSotrudNo: TIntegerField;
    QuWorkSotrudName: TStringField;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    QuApply: TRxQuery;
    RxQuery2CompanyNo: TSmallintField;
    RxQuery2CompanyName: TStringField;
    TipRakirovki: TRadioGroup;
    QuPoluchatel: TRxQuery;
    QuIstocnick: TRxQuery;
    QuEdit: TRxQuery;
    UpdateSQL1: TUpdateSQL;
    procedure Agent1Change(Sender: TObject);
    procedure Agent2Change(Sender: TObject);
    procedure dbGrend1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbBrend2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbGrend1DblClick(Sender: TObject);
    procedure dbBrend2DblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmRakirovka: TfmRakirovka;
  Coms:String;
  function PlanSaleRakirovka_1:integer;

implementation

uses data, PlanSale0, RXSpin;

{$R *.dfm}
function PlanSaleRakirovka_1:integer;
var
  I: Integer;
  Kol:Currency;
  Begin
try
 fmRakirovka:=TfmRakirovka.Create(Application);
 with fmRakirovka do
 begin
  result:=0;
  mdBrend1Go.Close;
  mdBrend1Go.Open;
  mdBrend2Go.Close;
  mdBrend2Go.Open;
  RxQuery1.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.Value);
  RxQuery2.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.Value);
  RxQuery1.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
  RxQuery2.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
  QuWork.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.Value);
  QuWork.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
  QuWork.Open;
  while not(QuWork.Eof) do
  begin
   Agent1.Items.AddObject(QuWorkSotrudName.AsString,TObject(QuWorkSotrudNo.AsInteger));
   Agent2.Items.AddObject(QuWorkSotrudName.AsString,TObject(QuWorkSotrudNo.AsInteger));
   QuWork.Next;
  end;    // while
  ShowModal;
  ///>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  if ModalResult=mrOk then
  Begin
   if not(mdBrend1Go.IsEmpty) then
   Begin
    mdBrend1Go.First;
    Coms:='(';
    while not(mdBrend1Go.Eof) do
    begin
     Coms:=Coms+mdBrend1GoCompanyNo.AsString+',';
     mdBrend1Go.Next;
    end;    // while
    Coms[Length(Coms)]:=')';
    case TipRakirovki.ItemIndex of    //
      0: Begin
          QuIstocnick.Close;
          QuPoluchatel.Close;
          QuIstocnick.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuIstocnick.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuIstocnick.ParamByName('SotrudNoOld').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
          QuIstocnick.MacroByName('_CompanyNo').AsString:=Coms;
          QuPoluchatel.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuPoluchatel.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuPoluchatel.ParamByName('SotrudNoNew').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
          QuPoluchatel.MacroByName('_CompanyNo').AsString:=Coms;
          QuIstocnick.Open;
          QuPoluchatel.Open;
          while not(QuIstocnick.Eof) do
          begin
           QuPoluchatel.filter:='DatePlan>'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)-1)+''''+
                                ' and DatePlan<'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)+1)+''''+
                                ' and SotrudNo='+inttostr(Integer(Agent2.Items.Objects[Agent2.ItemIndex]))+
                                ' and PostNo='+QuIstocnick.fieldByName('PostNo').AsString+
                                ' and AddressNo='+QuIstocnick.fieldByName('AddressNo').AsString+
                                ' and TovarNo='+QuIstocnick.fieldByName('TovarNo').AsString;
           QuPoluchatel.Filtered:=true;
           Kol:=0;
           if not(QuPoluchatel.IsEmpty) then
           Begin
            Kol:=QuPoluchatel.fieldByName('Kol').AsCurrency;
            QuEdit.SQL.Text:='delete from PlanSale '+
                             'where '+
                             ' Year(DatePlan) = :Year and'+
                             ' Month(DatePlan) = :Month and'+
                             ' SotrudNo = :SotrudNo and'+
                             ' PostNo = :PostNo and'+
                             ' AddressNo = :AddressNo and'+
                             ' TovarNo = :TovarNo';
            QuEdit.Prepare;
            QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
            QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
            QuEdit.ParamByName('SotrudNo').AsInteger:=QuPoluchatel.FieldByName('SotrudNo').AsInteger;
            QuEdit.ParamByName('PostNo').AsInteger:=QuPoluchatel.FieldByName('PostNo').AsInteger;
            QuEdit.ParamByName('AddressNo').AsInteger:=QuPoluchatel.FieldByName('AddressNo').AsInteger;
            QuEdit.ParamByName('TovarNo').AsInteger:=QuPoluchatel.FieldByName('TovarNo').AsInteger;
            QuEdit.ExecSQL;
           end;
           QuEdit.SQL.Text:='UPDATE PlanSale set '+
                            'SotrudNo = :NewSotrudNo, Kol = :NewKol '+
                            'where'+
                            ' Year(DatePlan) = :Year and'+
                            ' Month(DatePlan) = :Month and'+
                            ' SotrudNo = :SotrudNo and'+
                            ' PostNo = :PostNo and'+
                            ' AddressNo = :AddressNo and'+
                            ' TovarNo = :TovarNo';
           QuEdit.Prepare;
           QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
           QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
           QuEdit.ParamByName('SotrudNo').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
           QuEdit.ParamByName('PostNo').AsInteger:=QuIstocnick.FieldByName('PostNo').AsInteger;
           QuEdit.ParamByName('AddressNo').AsInteger:=QuIstocnick.FieldByName('AddressNo').AsInteger;
           QuEdit.ParamByName('TovarNo').AsInteger:=QuIstocnick.FieldByName('TovarNo').AsInteger;
           QuEdit.ParamByName('NewSotrudNo').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
           QuEdit.ParamByName('NewKol').AsCurrency:=QuIstocnick.FieldByName('Kol').AsCurrency+kol;
           QuEdit.ExecSQL;
           QuIstocnick.Next;
          end;    // while
         end;
      1: Begin
          QuIstocnick.Close;
          QuPoluchatel.Close;
          QuIstocnick.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuIstocnick.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuIstocnick.ParamByName('SotrudNoOld').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
          QuIstocnick.MacroByName('_CompanyNo').AsString:=Coms;
          QuPoluchatel.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuPoluchatel.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuPoluchatel.ParamByName('SotrudNoNew').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
          QuPoluchatel.MacroByName('_CompanyNo').AsString:=Coms;
          QuIstocnick.Open;
          QuPoluchatel.Open;
          while not(QuIstocnick.Eof) do
          begin
           QuPoluchatel.filter:='DatePlan>'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)-1)+''''+
                                ' and DatePlan<'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)+1)+''''+
                                ' and SotrudNo='+inttostr(Integer(Agent2.Items.Objects[Agent2.ItemIndex]))+
                                ' and PostNo='+QuIstocnick.fieldByName('PostNo').AsString+
                                ' and AddressNo='+QuIstocnick.fieldByName('AddressNo').AsString+
                                ' and TovarNo='+QuIstocnick.fieldByName('TovarNo').AsString;
           QuPoluchatel.Filtered:=true;
           if not(QuPoluchatel.IsEmpty) then
           Begin
            QuEdit.SQL.Text:='delete from PlanSale '+
                             'where '+
                             ' Year(DatePlan) = :Year and'+
                             ' Month(DatePlan) = :Month and'+
                             ' SotrudNo = :SotrudNo and'+
                             ' PostNo = :PostNo and'+
                             ' AddressNo = :AddressNo and'+
                             ' TovarNo = :TovarNo';
            QuEdit.Prepare;
            QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
            QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
            QuEdit.ParamByName('SotrudNo').AsInteger:=QuPoluchatel.FieldByName('SotrudNo').AsInteger;
            QuEdit.ParamByName('PostNo').AsInteger:=QuPoluchatel.FieldByName('PostNo').AsInteger;
            QuEdit.ParamByName('AddressNo').AsInteger:=QuPoluchatel.FieldByName('AddressNo').AsInteger;
            QuEdit.ParamByName('TovarNo').AsInteger:=QuPoluchatel.FieldByName('TovarNo').AsInteger;
            QuEdit.ExecSQL;
           end;
           QuEdit.SQL.Text:='UPDATE PlanSale set '+
                            'SotrudNo = :NewSotrudNo '+
                            'where'+
                            ' Year(DatePlan) = :Year and'+
                            ' Month(DatePlan) = :Month and'+
                            ' SotrudNo = :SotrudNo and'+
                            ' PostNo = :PostNo and'+
                            ' AddressNo = :AddressNo and'+
                            ' TovarNo = :TovarNo';
           QuEdit.Prepare;
           QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
           QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
           QuEdit.ParamByName('SotrudNo').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
           QuEdit.ParamByName('PostNo').AsInteger:=QuIstocnick.FieldByName('PostNo').AsInteger;
           QuEdit.ParamByName('AddressNo').AsInteger:=QuIstocnick.FieldByName('AddressNo').AsInteger;
           QuEdit.ParamByName('TovarNo').AsInteger:=QuIstocnick.FieldByName('TovarNo').AsInteger;
           QuEdit.ParamByName('NewSotrudNo').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
           QuEdit.ExecSQL;
           QuIstocnick.Next;
          end;    // while
         end;
      2: Begin
          QuIstocnick.Close;
          QuPoluchatel.Close;
          QuIstocnick.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuIstocnick.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuIstocnick.ParamByName('SotrudNoOld').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
          QuIstocnick.MacroByName('_CompanyNo').AsString:=Coms;
          QuPoluchatel.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuPoluchatel.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuPoluchatel.ParamByName('SotrudNoNew').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
          QuPoluchatel.MacroByName('_CompanyNo').AsString:=Coms;
          QuIstocnick.Open;
          QuPoluchatel.Open;
          while not(QuIstocnick.Eof) do
          begin
           QuPoluchatel.filter:='DatePlan>'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)-1)+''''+
                                ' and DatePlan<'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)+1)+''''+
                                ' and SotrudNo='+inttostr(Integer(Agent2.Items.Objects[Agent2.ItemIndex]))+
                                ' and PostNo='+QuIstocnick.fieldByName('PostNo').AsString+
                                ' and AddressNo='+QuIstocnick.fieldByName('AddressNo').AsString+
                                ' and TovarNo='+QuIstocnick.fieldByName('TovarNo').AsString;
           QuPoluchatel.Filtered:=true;
           if not(QuPoluchatel.IsEmpty) then
           Begin
            QuEdit.SQL.Text:='delete from PlanSale '+
                             'where '+
                             ' Year(DatePlan) = :Year and'+
                             ' Month(DatePlan) = :Month and'+
                             ' SotrudNo = :SotrudNo and'+
                             ' PostNo = :PostNo and'+
                             ' AddressNo = :AddressNo and'+
                             ' TovarNo = :TovarNo';
            QuEdit.Prepare;
            QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
            QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
            QuEdit.ParamByName('SotrudNo').AsInteger:=QuIstocnick.FieldByName('SotrudNo').AsInteger;
            QuEdit.ParamByName('PostNo').AsInteger:=QuIstocnick.FieldByName('PostNo').AsInteger;
            QuEdit.ParamByName('AddressNo').AsInteger:=QuIstocnick.FieldByName('AddressNo').AsInteger;
            QuEdit.ParamByName('TovarNo').AsInteger:=QuIstocnick.FieldByName('TovarNo').AsInteger;
            QuEdit.ExecSQL;
           end
           else
           begin
            QuEdit.SQL.Text:='UPDATE PlanSale set '+
                             'SotrudNo = :NewSotrudNo '+
                             'where'+
                             ' Year(DatePlan) = :Year and'+
                             ' Month(DatePlan) = :Month and'+
                             ' SotrudNo = :SotrudNo and'+
                             ' PostNo = :PostNo and'+
                             ' AddressNo = :AddressNo and'+
                             ' TovarNo = :TovarNo';
            QuEdit.Prepare;
            QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
            QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
            QuEdit.ParamByName('SotrudNo').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
            QuEdit.ParamByName('PostNo').AsInteger:=QuIstocnick.FieldByName('PostNo').AsInteger;
            QuEdit.ParamByName('AddressNo').AsInteger:=QuIstocnick.FieldByName('AddressNo').AsInteger;
            QuEdit.ParamByName('TovarNo').AsInteger:=QuIstocnick.FieldByName('TovarNo').AsInteger;
            QuEdit.ParamByName('NewSotrudNo').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
            QuEdit.ExecSQL;
           end;
           QuIstocnick.Next;
          end;    // while
         end;
    end;    // case
   end;

   if not(mdBrend2Go.IsEmpty) then
   Begin
        mdBrend2Go.First;
    Coms:='(';
    while not(mdBrend2Go.Eof) do
    begin
     Coms:=Coms+mdBrend2GoCompanyNo.AsString+',';
     mdBrend2Go.Next;
    end;    // while
    Coms[Length(Coms)]:=')';
    case TipRakirovki.ItemIndex of    //
      0: Begin
          QuIstocnick.Close;
          QuPoluchatel.Close;
          QuIstocnick.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuIstocnick.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuIstocnick.ParamByName('SotrudNoOld').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
          QuIstocnick.MacroByName('_CompanyNo').AsString:=Coms;
          QuPoluchatel.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuPoluchatel.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuPoluchatel.ParamByName('SotrudNoNew').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
          QuPoluchatel.MacroByName('_CompanyNo').AsString:=Coms;
          QuIstocnick.Open;
          QuPoluchatel.Open;
          while not(QuIstocnick.Eof) do
          begin
           QuPoluchatel.filter:='DatePlan>'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)-1)+''''+
                                ' and DatePlan<'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)+1)+''''+
                                ' and SotrudNo='+inttostr(Integer(Agent1.Items.Objects[Agent1.ItemIndex]))+
                                ' and PostNo='+QuIstocnick.fieldByName('PostNo').AsString+
                                ' and AddressNo='+QuIstocnick.fieldByName('AddressNo').AsString+
                                ' and TovarNo='+QuIstocnick.fieldByName('TovarNo').AsString;
           QuPoluchatel.Filtered:=true;
           Kol:=0;
           if not(QuPoluchatel.IsEmpty) then
           Begin
            Kol:=QuPoluchatel.fieldByName('Kol').AsCurrency;
            QuEdit.SQL.Text:='delete from PlanSale '+
                             'where '+
                             ' Year(DatePlan) = :Year and'+
                             ' Month(DatePlan) = :Month and'+
                             ' SotrudNo = :SotrudNo and'+
                             ' PostNo = :PostNo and'+
                             ' AddressNo = :AddressNo and'+
                             ' TovarNo = :TovarNo';
            QuEdit.Prepare;
            QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
            QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
            QuEdit.ParamByName('SotrudNo').AsInteger:=QuPoluchatel.FieldByName('SotrudNo').AsInteger;
            QuEdit.ParamByName('PostNo').AsInteger:=QuPoluchatel.FieldByName('PostNo').AsInteger;
            QuEdit.ParamByName('AddressNo').AsInteger:=QuPoluchatel.FieldByName('AddressNo').AsInteger;
            QuEdit.ParamByName('TovarNo').AsInteger:=QuPoluchatel.FieldByName('TovarNo').AsInteger;
            QuEdit.ExecSQL;
           end;
           QuEdit.SQL.Text:='UPDATE PlanSale set '+
                            'SotrudNo = :NewSotrudNo, Kol = :NewKol '+
                            'where'+
                            ' Year(DatePlan) = :Year and'+
                            ' Month(DatePlan) = :Month and'+
                            ' SotrudNo = :SotrudNo and'+
                            ' PostNo = :PostNo and'+
                            ' AddressNo = :AddressNo and'+
                            ' TovarNo = :TovarNo';
           QuEdit.Prepare;
           QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
           QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
           QuEdit.ParamByName('SotrudNo').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
           QuEdit.ParamByName('PostNo').AsInteger:=QuIstocnick.FieldByName('PostNo').AsInteger;
           QuEdit.ParamByName('AddressNo').AsInteger:=QuIstocnick.FieldByName('AddressNo').AsInteger;
           QuEdit.ParamByName('TovarNo').AsInteger:=QuIstocnick.FieldByName('TovarNo').AsInteger;
           QuEdit.ParamByName('NewSotrudNo').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
           QuEdit.ParamByName('NewKol').AsCurrency:=QuIstocnick.FieldByName('Kol').AsCurrency+kol;
           QuEdit.ExecSQL;
           QuIstocnick.Next;
          end;    // while
         end;
      1: Begin
          QuIstocnick.Close;
          QuPoluchatel.Close;
          QuIstocnick.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuIstocnick.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuIstocnick.ParamByName('SotrudNoOld').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
          QuIstocnick.MacroByName('_CompanyNo').AsString:=Coms;
          QuPoluchatel.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuPoluchatel.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuPoluchatel.ParamByName('SotrudNoNew').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
          QuPoluchatel.MacroByName('_CompanyNo').AsString:=Coms;
          QuIstocnick.Open;
          QuPoluchatel.Open;
          while not(QuIstocnick.Eof) do
          begin
           QuPoluchatel.filter:='DatePlan>'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)-1)+''''+
                                ' and DatePlan<'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)+1)+''''+
                                ' and SotrudNo='+inttostr(Integer(Agent1.Items.Objects[Agent1.ItemIndex]))+
                                ' and PostNo='+QuIstocnick.fieldByName('PostNo').AsString+
                                ' and AddressNo='+QuIstocnick.fieldByName('AddressNo').AsString+
                                ' and TovarNo='+QuIstocnick.fieldByName('TovarNo').AsString;
           QuPoluchatel.Filtered:=true;
           if not(QuPoluchatel.IsEmpty) then
           Begin
            QuEdit.SQL.Text:='delete from PlanSale '+
                             'where '+
                             ' Year(DatePlan) = :Year and'+
                             ' Month(DatePlan) = :Month and'+
                             ' SotrudNo = :SotrudNo and'+
                             ' PostNo = :PostNo and'+
                             ' AddressNo = :AddressNo and'+
                             ' TovarNo = :TovarNo';
            QuEdit.Prepare;
            QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
            QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
            QuEdit.ParamByName('SotrudNo').AsInteger:=QuPoluchatel.FieldByName('SotrudNo').AsInteger;
            QuEdit.ParamByName('PostNo').AsInteger:=QuPoluchatel.FieldByName('PostNo').AsInteger;
            QuEdit.ParamByName('AddressNo').AsInteger:=QuPoluchatel.FieldByName('AddressNo').AsInteger;
            QuEdit.ParamByName('TovarNo').AsInteger:=QuPoluchatel.FieldByName('TovarNo').AsInteger;
            QuEdit.ExecSQL;
           end;
           QuEdit.SQL.Text:='UPDATE PlanSale set '+
                            'SotrudNo = :NewSotrudNo '+
                            'where'+
                            ' Year(DatePlan) = :Year and'+
                            ' Month(DatePlan) = :Month and'+
                            ' SotrudNo = :SotrudNo and'+
                            ' PostNo = :PostNo and'+
                            ' AddressNo = :AddressNo and'+
                            ' TovarNo = :TovarNo';
           QuEdit.Prepare;
           QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
           QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
           QuEdit.ParamByName('SotrudNo').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
           QuEdit.ParamByName('PostNo').AsInteger:=QuIstocnick.FieldByName('PostNo').AsInteger;
           QuEdit.ParamByName('AddressNo').AsInteger:=QuIstocnick.FieldByName('AddressNo').AsInteger;
           QuEdit.ParamByName('TovarNo').AsInteger:=QuIstocnick.FieldByName('TovarNo').AsInteger;
           QuEdit.ParamByName('NewSotrudNo').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
           QuEdit.ExecSQL;
           QuIstocnick.Next;
          end;    // while
         end;
      2: Begin
          QuIstocnick.Close;
          QuPoluchatel.Close;
          QuIstocnick.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuIstocnick.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuIstocnick.ParamByName('SotrudNoOld').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
          QuIstocnick.MacroByName('_CompanyNo').AsString:=Coms;
          QuPoluchatel.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
          QuPoluchatel.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
          QuPoluchatel.ParamByName('SotrudNoNew').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
          QuPoluchatel.MacroByName('_CompanyNo').AsString:=Coms;
          QuIstocnick.Open;
          QuPoluchatel.Open;
          while not(QuIstocnick.Eof) do
          begin
           QuPoluchatel.filter:='DatePlan>'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)-1)+''''+
                                ' and DatePlan<'''+DateToStr(EncodeDate(strToInt(fmPlanSale.YEdit.Text),fmPlanSale.MBox.ItemIndex+1,1)+1)+''''+
                                ' and SotrudNo='+inttostr(Integer(Agent1.Items.Objects[Agent1.ItemIndex]))+
                                ' and PostNo='+QuIstocnick.fieldByName('PostNo').AsString+
                                ' and AddressNo='+QuIstocnick.fieldByName('AddressNo').AsString+
                                ' and TovarNo='+QuIstocnick.fieldByName('TovarNo').AsString;
           QuPoluchatel.Filtered:=true;
           if not(QuPoluchatel.IsEmpty) then
           Begin
            QuEdit.SQL.Text:='delete from PlanSale '+
                             'where '+
                             ' Year(DatePlan) = :Year and'+
                             ' Month(DatePlan) = :Month and'+
                             ' SotrudNo = :SotrudNo and'+
                             ' PostNo = :PostNo and'+
                             ' AddressNo = :AddressNo and'+
                             ' TovarNo = :TovarNo';
            QuEdit.Prepare;
            QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
            QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
            QuEdit.ParamByName('SotrudNo').AsInteger:=QuIstocnick.FieldByName('SotrudNo').AsInteger;
            QuEdit.ParamByName('PostNo').AsInteger:=QuIstocnick.FieldByName('PostNo').AsInteger;
            QuEdit.ParamByName('AddressNo').AsInteger:=QuIstocnick.FieldByName('AddressNo').AsInteger;
            QuEdit.ParamByName('TovarNo').AsInteger:=QuIstocnick.FieldByName('TovarNo').AsInteger;
            QuEdit.ExecSQL;
           end
           else
           begin
            QuEdit.SQL.Text:='UPDATE PlanSale set '+
                             'SotrudNo = :NewSotrudNo '+
                             'where'+
                             ' Year(DatePlan) = :Year and'+
                             ' Month(DatePlan) = :Month and'+
                             ' SotrudNo = :SotrudNo and'+
                             ' PostNo = :PostNo and'+
                             ' AddressNo = :AddressNo and'+
                             ' TovarNo = :TovarNo';
            QuEdit.Prepare;
            QuEdit.ParamByName('Year').AsInteger:=Round(fmPlanSale.YEdit.value);
            QuEdit.ParamByName('Month').AsInteger:=fmPlanSale.MBox.ItemIndex+1;
            QuEdit.ParamByName('SotrudNo').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
            QuEdit.ParamByName('PostNo').AsInteger:=QuIstocnick.FieldByName('PostNo').AsInteger;
            QuEdit.ParamByName('AddressNo').AsInteger:=QuIstocnick.FieldByName('AddressNo').AsInteger;
            QuEdit.ParamByName('TovarNo').AsInteger:=QuIstocnick.FieldByName('TovarNo').AsInteger;
            QuEdit.ParamByName('NewSotrudNo').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
            QuEdit.ExecSQL;
           end;
           QuIstocnick.Next;
          end;    // while
         end;
    end;    // case
   end;
   Result:=1;
  end
 end;    // with
finally
 fmRakirovka.Free;
end;
end;

procedure TfmRakirovka.Agent1Change(Sender: TObject);
begin
 mdBrend1Go.Close;
 mdBrend1Go.Open;
 RxQuery1.Close;
 RxQuery1.ParamByName('SotrudNo').AsInteger:=Integer(Agent1.Items.Objects[Agent1.ItemIndex]);
 RxQuery1.Open;
end;

procedure TfmRakirovka.Agent2Change(Sender: TObject);
begin
 mdBrend2Go.Close;
 mdBrend2Go.Open;
 RxQuery2.Close;
 RxQuery2.ParamByName('SotrudNo').AsInteger:=Integer(Agent2.Items.Objects[Agent2.ItemIndex]);
 RxQuery2.Open;
end;

procedure TfmRakirovka.dbGrend1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
case key of    //
  VK_RETURN: if not(mdBrend1Go.Locate('CompanyNo',RxQuery1CompanyNo.AsInteger,[])) then
  Begin
   mdBrend1Go.Append;
   mdBrend1GoCompanyNo.AsInteger:=RxQuery1CompanyNo.AsInteger;
   mdBrend1GoCompanyName.AsString:=RxQuery1CompanyName.AsString;
   mdBrend1Go.Post;
  end;
end;
end;

procedure TfmRakirovka.dbBrend2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
case key of    //
  VK_RETURN:  if not(mdBrend2Go.Locate('CompanyNo',RxQuery2CompanyNo.AsInteger,[])) then
  Begin
   mdBrend2Go.Append;
   mdBrend2GoCompanyNo.AsInteger:=RxQuery2CompanyNo.AsInteger;
   mdBrend2GoCompanyName.AsString:=RxQuery2CompanyName.AsString;
   mdBrend2Go.Post;
  end;
end;    // case

end;

procedure TfmRakirovka.dbGrend1DblClick(Sender: TObject);
begin
if not(mdBrend1Go.Locate('CompanyNo',RxQuery1CompanyNo.AsInteger,[])) then
  Begin
   mdBrend1Go.Append;
   mdBrend1GoCompanyNo.AsInteger:=RxQuery1CompanyNo.AsInteger;
   mdBrend1GoCompanyName.AsString:=RxQuery1CompanyName.AsString;
   mdBrend1Go.Post;
  end;
end;

procedure TfmRakirovka.dbBrend2DblClick(Sender: TObject);
begin
if not(mdBrend2Go.Locate('CompanyNo',RxQuery2CompanyNo.AsInteger,[])) then
  Begin
   mdBrend2Go.Append;
   mdBrend2GoCompanyNo.AsInteger:=RxQuery2CompanyNo.AsInteger;
   mdBrend2GoCompanyName.AsString:=RxQuery2CompanyName.AsString;
   mdBrend2Go.Post;
  end;
end;

procedure TfmRakirovka.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
if (mdBrend1Go.IsEmpty) and (mdBrend2Go.IsEmpty) and (ModalResult=mrOk) then
Begin
 ShowMessage('И что мне прикажите делать с пустыми нижними таблицами???!!!');
 Action:=caNone;
end;
end;

end.
