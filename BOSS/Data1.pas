unit Data1;

interface

uses
  SysUtils, Classes, DB, DBTables;

type        
  TdmBudget = class(TDataModule)
    dsBudget_Show_SaleVolume: TDataSource;
    spBudget_Show_SaleVolume: TStoredProc;
    spBudget_Show_SaleMarkUp: TStoredProc;
    dsBudget_Show_SaleMarkUp: TDataSource;
    spBudget_Show_SalePrimeCost: TStoredProc;
    dsBudget_Show_SalePrimeCost: TDataSource;
    spBudget_Show_SalePercentMarkUp: TStoredProc;
    dsBudget_Show_SalePercentMarkUp: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmBudget: TdmBudget;

implementation

{$R *.dfm}

end.
