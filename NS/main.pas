unit main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, ComCtrls, ExtCtrls, IniFiles, frxClass, Variants,data, SelNakl0, CopyTovar0,
  ADODB, DB;

type
  TRetSelTip = (rstToday, rstTomorrow, rstYesterday,
                rstCurrentMonth, rstPastMonth);
  TfmMain = class(TForm)
    StatusBar1: TStatusBar;
    mmMenu: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    Panel1: TPanel;
    N11: TMenuItem;
    N14: TMenuItem;
    N15: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N20: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N23: TMenuItem;
    N24: TMenuItem;
    N26: TMenuItem;
    N27: TMenuItem;
    NPrihManyBN1: TMenuItem;
    N30: TMenuItem;
    N31: TMenuItem;
    N32: TMenuItem;
    N36: TMenuItem;
    N37: TMenuItem;
    N38: TMenuItem;
    N44: TMenuItem;
    N45: TMenuItem;
    N46: TMenuItem;
    N53: TMenuItem;
    N210: TMenuItem;
    N58: TMenuItem;
    N59: TMenuItem;
    N34: TMenuItem;
    N35: TMenuItem;
    N60: TMenuItem;
    N61: TMenuItem;
    N63: TMenuItem;
    N64: TMenuItem;
    N65: TMenuItem;
    N66: TMenuItem;
    N67: TMenuItem;
    N68: TMenuItem;
    N70: TMenuItem;
    N71: TMenuItem;
    N72: TMenuItem;
    N73: TMenuItem;
    N75: TMenuItem;
    NRasTov1: TMenuItem;
    NRasTov2: TMenuItem;
    NRasTov3: TMenuItem;
    NPrihManyNal1: TMenuItem;
    NPrihManyNal2: TMenuItem;
    NPrihManyNal3: TMenuItem;
    NPrihManyBN2: TMenuItem;
    NPrihManyBN3: TMenuItem;
    N10: TMenuItem;
    N19: TMenuItem;
    N28: TMenuItem;
    N33: TMenuItem;
    N40: TMenuItem;
    N42: TMenuItem;
    N43: TMenuItem;
    N48: TMenuItem;
    N12: TMenuItem;
    N50: TMenuItem;
    N51: TMenuItem;
    N52: TMenuItem;
    N54: TMenuItem;
    N55: TMenuItem;
    N74: TMenuItem;
    N76: TMenuItem;
    N77: TMenuItem;
    N78: TMenuItem;
    N79: TMenuItem;
    N80: TMenuItem;
    N81: TMenuItem;
    N82: TMenuItem;
    N83: TMenuItem;
    N84: TMenuItem;
    N211: TMenuItem;
    N85: TMenuItem;
    N87: TMenuItem;
    N88: TMenuItem;
    N90: TMenuItem;
    N91: TMenuItem;
    N39: TMenuItem;
    N13: TMenuItem;
    NRasTov4: TMenuItem;
    NPrihManyNal4: TMenuItem;
    NPrihManyBN4: TMenuItem;
    N41: TMenuItem;
    N62: TMenuItem;
    N93: TMenuItem;
    N94: TMenuItem;
    N95: TMenuItem;
    N96: TMenuItem;
    N97: TMenuItem;
    N98: TMenuItem;
    N99: TMenuItem;
    N18: TMenuItem;
    N25: TMenuItem;
    N100: TMenuItem;
    N101: TMenuItem;
    N92: TMenuItem;
    N102: TMenuItem;
    N103: TMenuItem;
    N104: TMenuItem;
    N105: TMenuItem;
    N106: TMenuItem;
    N107: TMenuItem;
    N108: TMenuItem;
    NaklRCurr: TMenuItem;
    NaklRPrev: TMenuItem;
    N112: TMenuItem;
    N113: TMenuItem;
    N114: TMenuItem;
    N115: TMenuItem;
    Excel1: TMenuItem;
    N116: TMenuItem;
    N117: TMenuItem;
    N119: TMenuItem;
    NaklMCurrMonth1: TMenuItem;
    N120: TMenuItem;
    N121: TMenuItem;
    N122: TMenuItem;
    N130: TMenuItem;
    N127: TMenuItem;
    N124: TMenuItem;
    N49: TMenuItem;
    N125: TMenuItem;
    N126: TMenuItem;
    N128: TMenuItem;
    N129: TMenuItem;
    N131: TMenuItem;
    N132: TMenuItem;
    N133: TMenuItem;
    N134: TMenuItem;
    N135: TMenuItem;
    N56: TMenuItem;
    N137: TMenuItem;
    N138: TMenuItem;
    N139: TMenuItem;
    N140: TMenuItem;
    N141: TMenuItem;
    N142: TMenuItem;
    N111: TMenuItem;
    N118: TMenuItem;
    N143: TMenuItem;
    N144: TMenuItem;
    N145: TMenuItem;
    N146: TMenuItem;
    N147: TMenuItem;
    X1: TMenuItem;
    Z1: TMenuItem;
    N148: TMenuItem;
    N212: TMenuItem;
    N150: TMenuItem;
    N151: TMenuItem;
    N57: TMenuItem;
    NRasTov5: TMenuItem;
    N29: TMenuItem;
    N136: TMenuItem;
    N152: TMenuItem;
    N153: TMenuItem;
    NRasTov6: TMenuItem;
    N154: TMenuItem;
    N155: TMenuItem;
    N156: TMenuItem;
    N157: TMenuItem;
    N158: TMenuItem;
    N159: TMenuItem;
    N160: TMenuItem;
    N161: TMenuItem;
    N162: TMenuItem;
    N163: TMenuItem;
    N164: TMenuItem;
    N165: TMenuItem;
    N166: TMenuItem;
    N167: TMenuItem;
    NPrihManyBN5: TMenuItem;
    N168: TMenuItem;
    N169: TMenuItem;
    N170: TMenuItem;
    N171: TMenuItem;
    N172: TMenuItem;
    N173: TMenuItem;
    N174: TMenuItem;
    N175: TMenuItem;
    N176: TMenuItem;
    N177: TMenuItem;
    N178: TMenuItem;
    N179: TMenuItem;
    N180: TMenuItem;
    N181: TMenuItem;
    N182: TMenuItem;
    N183: TMenuItem;
    N184: TMenuItem;
    N185: TMenuItem;
    N186: TMenuItem;
    N187: TMenuItem;
    N188: TMenuItem;
    N189: TMenuItem;
    N190: TMenuItem;
    N192: TMenuItem;
    N193: TMenuItem;
    N194: TMenuItem;
    N195: TMenuItem;
    N196: TMenuItem;
    N197: TMenuItem;
    N198: TMenuItem;
    N199: TMenuItem;
    N200: TMenuItem;
    N1100: TMenuItem;
    N203: TMenuItem;
    N204: TMenuItem;
    N206: TMenuItem;
    N207: TMenuItem;
    N208: TMenuItem;
    N209: TMenuItem;
    N213: TMenuItem;
    N214: TMenuItem;
    N215: TMenuItem;
    N216: TMenuItem;
    N217: TMenuItem;
    N218: TMenuItem;
    N220: TMenuItem;
    N219: TMenuItem;
    N221: TMenuItem;
    N222: TMenuItem;
    N69: TMenuItem;
    N201: TMenuItem;
    N225: TMenuItem;
    N226: TMenuItem;
    N227: TMenuItem;
    N228: TMenuItem;
    N229: TMenuItem;
    N230: TMenuItem;
    N231: TMenuItem;
    N232: TMenuItem;
    N233: TMenuItem;
    N234: TMenuItem;
    N202: TMenuItem;
    N223: TMenuItem;
    N224: TMenuItem;
    N235: TMenuItem;
    N236: TMenuItem;
    N237: TMenuItem;
    N238: TMenuItem;
    N239: TMenuItem;
    N240: TMenuItem;
    N241: TMenuItem;
    N243: TMenuItem;
    N244: TMenuItem;
    N242: TMenuItem;
    N86: TMenuItem;
    N110: TMenuItem;
    N245: TMenuItem;
    N246: TMenuItem;
    N247: TMenuItem;
    N248: TMenuItem;
    N249: TMenuItem;
    N250: TMenuItem;
    N251: TMenuItem;
    N252: TMenuItem;
    N47: TMenuItem;
    N253: TMenuItem;
    N254: TMenuItem;
    N255: TMenuItem;
    N256: TMenuItem;
    Excel2: TMenuItem;
    N257: TMenuItem;
    N258: TMenuItem;
    N259: TMenuItem;
    N260: TMenuItem;
    Excel3: TMenuItem;
    N261: TMenuItem;
    Excel4: TMenuItem;
    N262: TMenuItem;
    N263: TMenuItem;
    N264: TMenuItem;
    N89: TMenuItem;
    N265: TMenuItem;
    N266: TMenuItem;
    N267: TMenuItem;
    N268: TMenuItem;
    N269: TMenuItem;
    N270: TMenuItem;
    N271: TMenuItem;
    N272: TMenuItem;
    N273: TMenuItem;
    N274: TMenuItem;
    N275: TMenuItem;
    N205: TMenuItem;
    N276: TMenuItem;
    N277: TMenuItem;
    N278: TMenuItem;
    N279: TMenuItem;
    N280: TMenuItem;
    N281: TMenuItem;
    N282: TMenuItem;
    N283: TMenuItem;
    N284: TMenuItem;
    N285: TMenuItem;
    N286: TMenuItem;
    N287: TMenuItem;
    N288: TMenuItem;
    PlatPCurr1: TMenuItem;
    PlatPPrev1: TMenuItem;
    N289: TMenuItem;
    N290: TMenuItem;
    PlatRCurr1: TMenuItem;
    PlatRPrev1: TMenuItem;
    N291: TMenuItem;
    N292: TMenuItem;
    N293: TMenuItem;
    N294: TMenuItem;
    N295: TMenuItem;
    N296: TMenuItem;
    PlatPCurr2: TMenuItem;
    PlatPPrev2: TMenuItem;
    N297: TMenuItem;
    N298: TMenuItem;
    N299: TMenuItem;
    PlatRCurr2: TMenuItem;
    PlatRPrev2: TMenuItem;
    N300: TMenuItem;
    N301: TMenuItem;
    N123: TMenuItem;
    N302: TMenuItem;
    N303: TMenuItem;
    N304: TMenuItem;
    N305: TMenuItem;
    N306: TMenuItem;
    N307: TMenuItem;
    N109: TMenuItem;
    N149: TMenuItem;
    N308: TMenuItem;
    N309: TMenuItem;
    N310: TMenuItem;
    N311: TMenuItem;
    N312: TMenuItem;
    N313: TMenuItem;
    N314: TMenuItem;
    N315: TMenuItem;
    NaklRRetCurr: TMenuItem;
    NaklRRetPrev: TMenuItem;
    N191: TMenuItem;
    N316: TMenuItem;
    N317: TMenuItem;
    N318: TMenuItem;
    N319: TMenuItem;
    N321: TMenuItem;
    N322: TMenuItem;
    N320: TMenuItem;
    N323: TMenuItem;
    N324: TMenuItem;
    N325: TMenuItem;
    N326: TMenuItem;
    N327: TMenuItem;
    N328: TMenuItem;
    N329: TMenuItem;
    N330: TMenuItem;
    N331: TMenuItem;
    N332: TMenuItem;
    N333: TMenuItem;
    N334: TMenuItem;
    N335: TMenuItem;
    N336: TMenuItem;
    N337: TMenuItem;
    N338: TMenuItem;
    N339: TMenuItem;
    N340: TMenuItem;
    N1101: TMenuItem;
    N341: TMenuItem;
    N342: TMenuItem;
    N343: TMenuItem;
    N344: TMenuItem;
    N345: TMenuItem;
    N346: TMenuItem;
    N347: TMenuItem;
    EDI1: TMenuItem;
    eXite1: TMenuItem;
    N348: TMenuItem;
    N349: TMenuItem;
    N1102: TMenuItem;
    N2100: TMenuItem;
    N350: TMenuItem;
    N351: TMenuItem;
    N352: TMenuItem;
    N353: TMenuItem;
    N354: TMenuItem;
    N355: TMenuItem;
    N356: TMenuItem;
    N357: TMenuItem;
    N358: TMenuItem;
    N359: TMenuItem;
    N360: TMenuItem;
    N361: TMenuItem;
    N362: TMenuItem;
    N363: TMenuItem;
    N364: TMenuItem;
    N365: TMenuItem;
    N366: TMenuItem;
    N367: TMenuItem;
    N368: TMenuItem;
    N369: TMenuItem;
    N370: TMenuItem;
    N371: TMenuItem;
    N372: TMenuItem;
    N373: TMenuItem;
    C1: TMenuItem;
    N374: TMenuItem;
    N375: TMenuItem;
    N376: TMenuItem;
    ADOCommand1: TADOCommand;
    EDI2: TMenuItem;
    N377: TMenuItem;
    N378: TMenuItem;
    N379: TMenuItem;
    N380: TMenuItem;
    N381: TMenuItem;
    N382: TMenuItem;
    N383: TMenuItem;
    quWork: TADOQuery;
    procedure N3Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N15Click(Sender: TObject);
    procedure N20Click(Sender: TObject);
    procedure N24Click(Sender: TObject);
    procedure N26Click(Sender: TObject);
    procedure NPrihManyBN1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N30Click(Sender: TObject);
    procedure N31Click(Sender: TObject);
    procedure N32Click(Sender: TObject);
    procedure N36Click(Sender: TObject);
    procedure N37Click(Sender: TObject);
    procedure N38Click(Sender: TObject);
    procedure N45Click(Sender: TObject);
    procedure N46Click(Sender: TObject);
    procedure N53Click(Sender: TObject);
    procedure N210Click(Sender: TObject);
    procedure N59Click(Sender: TObject);
    procedure N34Click(Sender: TObject);
    procedure N35Click(Sender: TObject);
    procedure N60Click(Sender: TObject);
    procedure N61Click(Sender: TObject);
    procedure N63Click(Sender: TObject);
    procedure N65Click(Sender: TObject);
    procedure N66Click(Sender: TObject);
    procedure N68Click(Sender: TObject);
    procedure N67Click(Sender: TObject);
    procedure N70Click(Sender: TObject);
    procedure N72Click(Sender: TObject);
    procedure N73Click(Sender: TObject);
    procedure N75Click(Sender: TObject);
    procedure NRasTov1Click(Sender: TObject);
    procedure NRasTov2Click(Sender: TObject);
    procedure NRasTov3Click(Sender: TObject);
    procedure NPrihManyNal1Click(Sender: TObject);
    procedure NPrihManyNal2Click(Sender: TObject);
    procedure NPrihManyNal3Click(Sender: TObject);
    procedure NPrihManyBN2Click(Sender: TObject);
    procedure NPrihManyBN3Click(Sender: TObject);
    procedure N19Click(Sender: TObject);
    procedure N28Click(Sender: TObject);
    procedure N33Click(Sender: TObject);
    procedure NRasTov4Click(Sender: TObject);
    procedure N42Click(Sender: TObject);
    procedure N43Click(Sender: TObject);
    procedure N48Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N50Click(Sender: TObject);
    procedure N51Click(Sender: TObject);
    procedure N52Click(Sender: TObject);
    procedure N54Click(Sender: TObject);
    procedure N55Click(Sender: TObject);
    procedure N74Click(Sender: TObject);
    procedure N76Click(Sender: TObject);
    procedure N77Click(Sender: TObject);
    procedure N78Click(Sender: TObject);
    procedure N79Click(Sender: TObject);
    procedure N80Click(Sender: TObject);
    procedure N81Click(Sender: TObject);
    procedure N82Click(Sender: TObject);
    procedure N83Click(Sender: TObject);
    procedure N84Click(Sender: TObject);
    procedure N211Click(Sender: TObject);
    procedure N85Click(Sender: TObject);
    procedure N87Click(Sender: TObject);
    procedure N88Click(Sender: TObject);
    procedure N90Click(Sender: TObject);
    procedure N91Click(Sender: TObject);
    procedure N39Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure NPrihManyBN4Click(Sender: TObject);
    procedure NPrihManyNal4Click(Sender: TObject);
    procedure N41Click(Sender: TObject);
    procedure N62Click(Sender: TObject);
    procedure N93Click(Sender: TObject);
    procedure N94Click(Sender: TObject);
    procedure N95Click(Sender: TObject);
    procedure N96Click(Sender: TObject);
    procedure N97Click(Sender: TObject);
    procedure N98Click(Sender: TObject);
    procedure N99Click(Sender: TObject);
    procedure N18Click(Sender: TObject);
    procedure N25Click(Sender: TObject);
    procedure N100Click(Sender: TObject);
    procedure N101Click(Sender: TObject);
    procedure N92Click(Sender: TObject);
    procedure N102Click(Sender: TObject);
    procedure N103Click(Sender: TObject);
    procedure N104Click(Sender: TObject);
    procedure N105Click(Sender: TObject);
    procedure N108Click(Sender: TObject);
    procedure AppMessage(var Msg: TMsg; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure N112Click(Sender: TObject);
    procedure NaklRCurrClick(Sender: TObject);
    procedure NaklRPrevClick(Sender: TObject);
    procedure N113Click(Sender: TObject);
    procedure N115Click(Sender: TObject);
    procedure Excel1Click(Sender: TObject);
    procedure N116Click(Sender: TObject);
    procedure N119Click(Sender: TObject);
    procedure N120Click(Sender: TObject);
    procedure NaklMCurrMonth1Click(Sender: TObject);
    procedure N121Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure N122Click(Sender: TObject);
    procedure N130Click(Sender: TObject);
    procedure N127Click(Sender: TObject);
    procedure N124Click(Sender: TObject);
    procedure N49Click(Sender: TObject);
    procedure N125Click(Sender: TObject);
    procedure N126Click(Sender: TObject);
    procedure N128Click(Sender: TObject);
    procedure N129Click(Sender: TObject);
    procedure N131Click(Sender: TObject);
    procedure N132Click(Sender: TObject);
    procedure N134Click(Sender: TObject);
    procedure N135Click(Sender: TObject);
    procedure N56Click(Sender: TObject);
    procedure N137Click(Sender: TObject);
    procedure N138Click(Sender: TObject);
    procedure N139Click(Sender: TObject);
    procedure N141Click(Sender: TObject);
    procedure N140Click(Sender: TObject);
    procedure N111Click(Sender: TObject);
    procedure N118Click(Sender: TObject);
    procedure N143Click(Sender: TObject);
    procedure N145Click(Sender: TObject);
    procedure N146Click(Sender: TObject);
    procedure N147Click(Sender: TObject);
    procedure X1Click(Sender: TObject);
    procedure Z1Click(Sender: TObject);
    procedure N148Click(Sender: TObject);
    procedure N212Click(Sender: TObject);
    procedure N150Click(Sender: TObject);
    procedure N151Click(Sender: TObject);
    procedure N57Click(Sender: TObject);
    procedure NRasTov5Click(Sender: TObject);
    procedure N29Click(Sender: TObject);
    procedure N136Click(Sender: TObject);
    procedure N152Click(Sender: TObject);
    procedure N153Click(Sender: TObject);
    procedure NRasTov6Click(Sender: TObject);
    procedure N155Click(Sender: TObject);
    procedure N156Click(Sender: TObject);
    procedure N157Click(Sender: TObject);
    procedure N158Click(Sender: TObject);
    procedure N159Click(Sender: TObject);
    procedure N160Click(Sender: TObject);
    procedure N161Click(Sender: TObject);
    procedure N162Click(Sender: TObject);
    procedure N163Click(Sender: TObject);
    procedure N164Click(Sender: TObject);
    procedure N165Click(Sender: TObject);
    procedure N166Click(Sender: TObject);
    procedure N167Click(Sender: TObject);
    procedure NPrihManyBN5Click(Sender: TObject);
    procedure N168Click(Sender: TObject);
    procedure N169Click(Sender: TObject);
    procedure N170Click(Sender: TObject);
    procedure N171Click(Sender: TObject);
    procedure N172Click(Sender: TObject);
    procedure N173Click(Sender: TObject);
    procedure N174Click(Sender: TObject);
    procedure N175Click(Sender: TObject);
    procedure N176Click(Sender: TObject);
    procedure N177Click(Sender: TObject);
    procedure N178Click(Sender: TObject);
    procedure N179Click(Sender: TObject);
    procedure N180Click(Sender: TObject);
    procedure N181Click(Sender: TObject);
    procedure N182Click(Sender: TObject);
    procedure N183Click(Sender: TObject);
    procedure N184Click(Sender: TObject);
    procedure N185Click(Sender: TObject);
    procedure N186Click(Sender: TObject);
    procedure N187Click(Sender: TObject);
    procedure N188Click(Sender: TObject);
    procedure N189Click(Sender: TObject);
    procedure N190Click(Sender: TObject);
    procedure N192Click(Sender: TObject);
    procedure N193Click(Sender: TObject);
    procedure N195Click(Sender: TObject);
    procedure N196Click(Sender: TObject);
    procedure N197Click(Sender: TObject);
    procedure N199Click(Sender: TObject);
    procedure N200Click(Sender: TObject);
    procedure N1100Click(Sender: TObject);
    procedure N203Click(Sender: TObject);
    procedure N204Click(Sender: TObject);
    procedure N206Click(Sender: TObject);
    procedure N207Click(Sender: TObject);
    procedure N209Click(Sender: TObject);
    procedure N213Click(Sender: TObject);
    procedure N215Click(Sender: TObject);
    procedure N216Click(Sender: TObject);
    procedure N217Click(Sender: TObject);
    procedure N218Click(Sender: TObject);
    procedure N220Click(Sender: TObject);
    procedure N219Click(Sender: TObject);
    procedure N221Click(Sender: TObject);
    procedure N222Click(Sender: TObject);
    procedure N69Click(Sender: TObject);
    procedure N226Click(Sender: TObject);
    procedure N227Click(Sender: TObject);
    procedure N228Click(Sender: TObject);
    procedure N229Click(Sender: TObject);
    procedure N230Click(Sender: TObject);
    procedure N231Click(Sender: TObject);
    procedure N232Click(Sender: TObject);
    procedure N233Click(Sender: TObject);
    procedure N201Click(Sender: TObject);
    procedure N223Click(Sender: TObject);
    procedure N224Click(Sender: TObject);
    procedure N235Click(Sender: TObject);
    procedure N236Click(Sender: TObject);
    procedure N237Click(Sender: TObject);
    procedure N238Click(Sender: TObject);
    procedure N239Click(Sender: TObject);
    procedure N240Click(Sender: TObject);
    procedure N241Click(Sender: TObject);
    procedure N242Click(Sender: TObject);
    procedure N243Click(Sender: TObject);
    procedure N244Click(Sender: TObject);
    procedure N86Click(Sender: TObject);
    procedure N247Click(Sender: TObject);
    procedure N248Click(Sender: TObject);
    procedure N249Click(Sender: TObject);
    procedure N250Click(Sender: TObject);
    procedure N251Click(Sender: TObject);
    procedure N252Click(Sender: TObject);
    procedure N47Click(Sender: TObject);
    procedure N253Click(Sender: TObject);
    procedure N254Click(Sender: TObject);
    procedure N255Click(Sender: TObject);
    procedure N256Click(Sender: TObject);
    procedure Excel2Click(Sender: TObject);
    procedure N260Click(Sender: TObject);
    procedure N262Click(Sender: TObject);
    procedure Excel3Click(Sender: TObject);
    procedure N261Click(Sender: TObject);
    procedure Excel4Click(Sender: TObject);
    procedure N263Click(Sender: TObject);
    procedure N264Click(Sender: TObject);
    procedure N89Click(Sender: TObject);
    procedure N265Click(Sender: TObject);
    procedure N267Click(Sender: TObject);
    procedure N268Click(Sender: TObject);
    procedure N269Click(Sender: TObject);
    procedure N270Click(Sender: TObject);
    procedure N205Click(Sender: TObject);
    procedure N272Click(Sender: TObject);
    procedure N273Click(Sender: TObject);
    procedure N274Click(Sender: TObject);
    procedure N277Click(Sender: TObject);
    procedure N278Click(Sender: TObject);
    procedure N279Click(Sender: TObject);
    procedure N280Click(Sender: TObject);
    procedure N284Click(Sender: TObject);
    procedure N285Click(Sender: TObject);
    procedure N288Click(Sender: TObject);
    procedure PlatPCurr1Click(Sender: TObject);
    procedure PlatPPrev1Click(Sender: TObject);
    procedure N291Click(Sender: TObject);
    procedure N289Click(Sender: TObject);
    procedure N290Click(Sender: TObject);
    procedure PlatRCurr1Click(Sender: TObject);
    procedure PlatRPrev1Click(Sender: TObject);
    procedure N292Click(Sender: TObject);
    procedure N293Click(Sender: TObject);
    procedure N296Click(Sender: TObject);
    procedure PlatPCurr2Click(Sender: TObject);
    procedure PlatPPrev2Click(Sender: TObject);
    procedure N297Click(Sender: TObject);
    procedure N299Click(Sender: TObject);
    procedure N298Click(Sender: TObject);
    procedure PlatRCurr2Click(Sender: TObject);
    procedure PlatRPrev2Click(Sender: TObject);
    procedure N300Click(Sender: TObject);
    procedure N301Click(Sender: TObject);
    procedure N123Click(Sender: TObject);
    procedure N302Click(Sender: TObject);
    procedure N303Click(Sender: TObject);
    procedure N304Click(Sender: TObject);
    procedure N305Click(Sender: TObject);
    procedure N307Click(Sender: TObject);
    procedure N109Click(Sender: TObject);
    procedure N149Click(Sender: TObject);
    procedure N308Click(Sender: TObject);
    procedure N309Click(Sender: TObject);
    procedure N310Click(Sender: TObject);
    procedure N312Click(Sender: TObject);
    procedure N313Click(Sender: TObject);
    procedure N314Click(Sender: TObject);
    procedure N315Click(Sender: TObject);
    procedure NaklRRetCurrClick(Sender: TObject);
    procedure NaklRRetPrevClick(Sender: TObject);
    procedure N191Click(Sender: TObject);
    procedure N316Click(Sender: TObject);
    procedure N317Click(Sender: TObject);
    procedure N318Click(Sender: TObject);
    procedure N321Click(Sender: TObject);
    procedure N322Click(Sender: TObject);
    procedure N320Click(Sender: TObject);
    procedure N323Click(Sender: TObject);
    procedure N324Click(Sender: TObject);
    procedure N325Click(Sender: TObject);
    procedure N326Click(Sender: TObject);
    procedure N327Click(Sender: TObject);
    procedure N328Click(Sender: TObject);
    procedure N329Click(Sender: TObject);
    procedure N330Click(Sender: TObject);
    procedure N332Click(Sender: TObject);
    procedure N333Click(Sender: TObject);
    procedure N334Click(Sender: TObject);
    procedure N335Click(Sender: TObject);
    procedure N336Click(Sender: TObject);
    procedure N337Click(Sender: TObject);
    procedure N338Click(Sender: TObject);
    procedure N339Click(Sender: TObject);
    procedure N340Click(Sender: TObject);
    procedure N1101Click(Sender: TObject);
    procedure N341Click(Sender: TObject);
    procedure N342Click(Sender: TObject);
    procedure N344Click(Sender: TObject);
    procedure N345Click(Sender: TObject);
    procedure N346Click(Sender: TObject);
    procedure N347Click(Sender: TObject);
    procedure eXite1Click(Sender: TObject);
    procedure N348Click(Sender: TObject);
    procedure N349Click(Sender: TObject);
    procedure N1102Click(Sender: TObject);
    procedure N2100Click(Sender: TObject);
    procedure N350Click(Sender: TObject);
    procedure N351Click(Sender: TObject);
    procedure N352Click(Sender: TObject);
    procedure N353Click(Sender: TObject);
    procedure N354Click(Sender: TObject);
    procedure N355Click(Sender: TObject);
    procedure N356Click(Sender: TObject);
    procedure N357Click(Sender: TObject);
    procedure N358Click(Sender: TObject);
    procedure N359Click(Sender: TObject);
    procedure N360Click(Sender: TObject);
    procedure N362Click(Sender: TObject);
    procedure N363Click(Sender: TObject);
    procedure N364Click(Sender: TObject);
    procedure N365Click(Sender: TObject);
    procedure N366Click(Sender: TObject);
    procedure N367Click(Sender: TObject);
    procedure N368Click(Sender: TObject);
    procedure N369Click(Sender: TObject);
    procedure N370Click(Sender: TObject);
    procedure N372Click(Sender: TObject);
    procedure N373Click(Sender: TObject);
    procedure C1Click(Sender: TObject);
    procedure N375Click(Sender: TObject);
    procedure N376Click(Sender: TObject);
    procedure EDI2Click(Sender: TObject);
    procedure N377Click(Sender: TObject);
    procedure N378Click(Sender: TObject);
    procedure N379Click(Sender: TObject);
    procedure N380Click(Sender: TObject);
    procedure N381Click(Sender: TObject);
    procedure N382Click(Sender: TObject);
    procedure N383Click(Sender: TObject);
  private
    { Private declarations }
    procedure ReadMenuForUser(MI:TMenuItem);
    procedure SaveAllMenu(MI:TMenuItem);
  public
    F:TextFile;
    Level : integer;
    function GetRetSel(RetSelTip : TRetSelTip):TRetSelNakl;
//    procedure CreateAndShow(AViewClass: TFormClass);
    { Public declarations }
  end;

var
  fmMain: TfmMain;

implementation

uses post, Tovar0, Ostatok, Ostatok2, About, DolgNam,
  RashodTov, PrihodTov, DolgNash, InPlatTov, Sotrud,
  VidTov, qrOtchet4,  HotKey, RasPlatTov, InputPlatR, Kart,
  PasswArhiv, DolgMany, qrOtchet5, Kart2,
  Setup0, qrSotrudPlat0, ReturnPodo0, DolgPodo0, ClosePodo0,
  Users, SetupMenu0,  qrNaklSvor0, 
  DolgNamService0, NaklR0, InputPereuchet1, Tara0,
  ReturnTaraNam0, NaklP0, qrOborotService0,
  ZakupkaTara0, NaklZakTara0, qrSotrudTara0, ViewPere0,
  ClosePredopl0, ClosePredoplD0, InputPlatPred, InputPlatRPred,
  TovarForKart0, DolgSaldo0, qrTaraPost0,
  qrKonechTovar0, qrTaraPostSaldo0, InputSaleCash0, NaklRasTara0, DolgTara0,
  qrKonechTovar1, Pereocenka0, 
  PrintPereocenka0, Ostatok3, Skidki0, Oborot0, SelPlat0, OrdersPrih0,
  OrdersRash0, CrossSotrud0, Company0, NewPrice0, SaleCashVid0,
  OtchetKassa0, OstatokTara0, InputPereuchet2, NaklMTara0,
  OtchetTovar0, OtchetsPodo0, OrderM0, Otchets0, Utils,
  SaleCompany0,  Cennik0, NaklM0, SelNaklM0,
  OstatokTaller0, TestSurPrice0, OtherDocs0, InPlatTara0, DiscountCards0,
  SelectSuperCustomer0, ItogDiscountCard0, qrBlankMonopolTobaco1,
  CloseReturn0, InPlatTovNal0, ReCloseKred0, Otchets2,
  qrSalarySotrudPercent1, Mari0, InputPlanSotrud0, OstatokAndSaleMagazin0,
  LimitDolgTara0, Password, OtchetTara0, Otchets3, AnalizForRudas0,
  OtchetVodkaAndPodarok0, InputPlanCompany0, CompanyGroup0, SelectSotrud0,
  SelectCustomer0, SvedOrder0, Otchets4, Contracts0,
  PlanPereocenki0, StoreChek0,DiscountCardsGroup, ReestrNalogNakl0,ItogDiscountCardEx0,
  BlankMonopol0, CompareTwoMonths0, CorrectPost,
  qrSotrudGroupPlat0, BookProd0, otchets5, Demand0, otchets6, Days0,
  ActTovarM0, ReturnPlatP0, Banks0, ImportKBNew0, otchets7, KartTara0,
  NaklI0, SelNaklI0, otchets8, CloseReturn1, SelAct0, GroupSotrud0,
  Otchets9, PlanSale0, OborotTovar0, ChartAgent0, 
  OstatkiPoKlientu2, Expeditors0, NevipolnZakUnit, TovarOnPostAddress0,
  PlanSaleReport0, PrintSaldoPostSaleTara0, BudgetSalePercentPayment0,
  PrihodCompanyPeriod0, InputPlanCompany1, PlatP0, PlatR0, SelMoves0,
  Post0, InputPlanArticles0, OborotPostAllAddress0, InputPlanCompany2,
  DelayGroup0, avans0, DolgPostKassa0, DolgPostKassa1, AnalyzSale0,
  MasterNaklRet0, NaklRRet0, PlanSaleReport1, CloseNaklRRet0 , DolgSotrud0,
  VozvratuPokyp0, USpecifikacijaNavukov, UMatrix, UMatrixAgents,
  UMatrixEdit, UReportMatrix, UProsmotrPereuchetaTaru, UGroupTovar,
  FinCentre0, UMatrixNavukovTP2, USelectGroup, UExportNalogNaklToExel,
  CompanyPercentSalary0, ReportsMerchNew0, otchets11, HistoryInfo0, NalogNakl0, Pril2NalogNakl0, NaklNDS2011,
  CopyColnPrice0,EDI0,PlaceDislocation0,Units0,CopyAddressPostToSotrud0,TPMatrix,TPReCulcKoef,TPPlan,KlassEdIzm0,
  FirmList0,PrintDoc0, PlanTradeRepresentativesReport, PlanTradeRepresentativesReportDetails,
  KolAddressPostOnGroupCompany0, StoreChekList0, StoreCheckReport0,StoreCheckReport1,SetPrice0,GroupPost0,SaleKEG0,
  SaldoTaraAllPost0,DefectEquipment0,EdiHost0,CorrParty0,EquipmentList0,SaleTovarTradePoint0;

{$R *.DFM}
{$I+}
procedure TFmMain.SaveAllMenu(MI:TMenuItem);
var
 i:integer;
 s: string;
begin
 Level := Level+1;
 s:='';
 for i := 1 to Level do s:=s+' ';
 for i:=0 to MI.Count-1 do
  begin
   Writeln(F,s+ MI[i].Name+';'+MI[i].Caption);
   SaveAllMenu(MI[i]);
  end;
  Level := Level-1;
end;
procedure TFmMain.ReadMenuForUser(MI:TMenuItem);
var
 i:integer;
begin
 dmDataModule.quMenu.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quMenu.Open;
 for i:=0 to MI.Count-1 do
  begin
   if dmDataModule.quMenu.Locate('UserNo;ItemName',VarArrayOf([Data.UserNo,Trim(MI[i].Name)]),[]) and
      dmDataModule.quMenuEnabled.AsBoolean then
    begin
     MI[i].Enabled:=True;
     MI[i].Visible:=True;
    end
   else
    begin
     MI[i].Enabled:=False;
     MI[i].Visible:=False;
    end;
   ReadMenuForUser(MI[i]);
  end;
end;


procedure TfmMain.N3Click(Sender: TObject);
begin
 EditPost(False,True); // справочники->партнеры
end;

procedure TfmMain.N8Click(Sender: TObject);
begin
 fmMain.Close;
end;

procedure TfmMain.N4Click(Sender: TObject);
begin
 Tovar(False); // справочники-> товар
end;

procedure TfmMain.N9Click(Sender: TObject);
begin
 ShowOstatki;  // товар -> остаток
end;

procedure TfmMain.N7Click(Sender: TObject);
begin
  with TAboutBox.Create(Application) do
   try
    ShowModal;
   finally
    Free;
   end;
end;

procedure TfmMain.N5Click(Sender: TObject);
begin
 PrihodTovar(False); // товар -> приход 
end;

procedure TfmMain.N15Click(Sender: TObject);
begin
 ShowDolgNash; // Долги -> Кредиторы
end;

procedure TfmMain.N20Click(Sender: TObject);
begin
 EditSotrud(False);   // справочники->сотрудники
end;

procedure TfmMain.N24Click(Sender: TObject);
begin
 SelectVidTov; // справочники-> виды товара
end;

procedure TfmMain.N26Click(Sender: TObject);
begin
 OtchetKassa(1);
end;

procedure TfmMain.N38Click(Sender: TObject);
begin
 OtchetKassa(2);
end;

procedure TfmMain.NPrihManyBN1Click(Sender: TObject);
begin
 PrihodManyTov(2,1);
end;

procedure TfmMain.FormShow(Sender: TObject);
var
 Ini:TIniFile;
 Year,Month,Day:word;
 ver : string;
 i:integer;
begin
 for i:=0 to mmMenu.Items.Count-1 do
  begin
   mmMenu.Items[i].Enabled:=False;
  end;

 StatusBar1.Panels[0].Text:='Пользователь '+GetDBUserName(data.UserNo);
 StatusBar1.Panels[1].Text:=ExtractFileName(ParamStr(0));

 if ANSIUPPERCASE(ExtractFileName(ParamStr(0))) = 'NS.EXE' then StatusBar1.Panels[1].Text:='Основной';
 if ANSIUPPERCASE(ExtractFileName(ParamStr(0))) = 'NS2.EXE' then StatusBar1.Panels[1].Text:='Запасной';
 if ANSIUPPERCASE(ExtractFileName(ParamStr(0))) = 'NSUP.EXE' then StatusBar1.Panels[1].Text:='Руководство';
 if ANSIUPPERCASE(ExtractFileName(ParamStr(0))) = 'NSBUH.EXE' then StatusBar1.Panels[1].Text:='Бухгалтерия';

 Application.Title := Application.Title +' '+ StatusBar1.Panels[1].Text;
 ver := ' Версия: '+data.Ver;
 //if data.CodeAccess = 1 then
   StatusBar1.Panels[3].Text:=ver +' от '+DateTimeToStr(FileDateToDateTime(FileAge(ExtractFileName(ParamStr(0)))));
 //else
 // StatusBar1.Panels[3].Text:=ver;

 dmDataModule.ADOConnection.Open;
 quWork.Close;
 quWork.Parameters.Clear;
 quWork.SQL.Clear;
 quWork.SQL.Add('select ServiceName from Service where ServiceNo=:ServiceNo');
 quWork.Parameters.FindParam('ServiceNo').Value:=1;
 quWork.Open;
 NRasTov1.Caption:=format('Расход (%s)',[quWork.FieldValues['ServiceName']]);
 NPrihManyNal1.Caption:=format('Приходный ордер (%s)',[quWork.FieldValues['ServiceName']]);
 NPrihManyBN1.Caption:=format('Приходный ордер БН (%s)',[quWork.FieldValues['ServiceName']]);
 quWork.Close;



quWork.Parameters.FindParam('ServiceNo').Value:=2;
 quWork.Open;
quWork.ExecSQL;
 NRasTov2.Caption:=format('Расход (%s)',[quWork.FieldValues['ServiceName']]);
 NPrihManyNal2.Caption:=format('Приходный ордер (%s)',[quWork.FieldValues['ServiceName']]);
 NPrihManyBN2.Caption:=format('Приходный ордер БН (%s)',[quWork.FieldValues['ServiceName']]);
 quWork.Close;

 quWork.Parameters.FindParam('ServiceNo').Value:=3;
 quWork.Open;
 quWork.ExecSQL;
 NRasTov3.Caption:=format('Расход (%s)',[quWork.FieldValues['ServiceName']]);
 NPrihManyNal3.Caption:=format('Приходный ордер (%s)',[quWork.FieldValues['ServiceName']]);
 NPrihManyBN3.Caption:=format('Приходный ордер БН (%s)',[quWork.FieldValues['ServiceName']]);
 quWork.Close;

 quWork.Parameters.FindParam('ServiceNo').Value:=4;
 quWork.Open;
 quWork.ExecSQL;
 NRasTov4.Caption:=format('Расход (%s)',[quWork.FieldValues['ServiceName']]);
 NPrihManyNal4.Caption:=format('Приходный ордер (%s)',[quWork.FieldValues['ServiceName']]);
 NPrihManyBN4.Caption:=format('Приходный ордер БН (%s)',[quWork.FieldValues['ServiceName']]);
 quWork.Close;

 quWork.Parameters.FindParam('ServiceNo').Value:=5;
 quWork.Open;
 quWork.ExecSQL;
 NRasTov5.Caption:=format('Расход (%s)',[quWork.FieldValues['ServiceName']]);
 NPrihManyBN5.Caption:=format('Приходный ордер БН(%s)',[quWork.FieldValues['ServiceName']]);
 quWork.Close;

 quWork.Parameters.FindParam('ServiceNo').Value:=6;
 quWork.Open;
 quWork.ExecSQL;
 NRasTov6.Caption:=format('Расход (%s)',[quWork.FieldValues['ServiceName']]);
 quWork.Close;
 dmDataModule.ADOConnection.Close;
// текущий месяц
 DecodeDate(Date(),Year,Month,Day);
 NaklRCurr.Caption:='За '+MonthToString(Month,False);
 NaklMCurrMonth1.Caption:='За '+MonthToString(Month,False);
 PlatPCurr1.Caption := 'За '+MonthToString(Month,False);;
 PlatPCurr2.Caption := 'За '+MonthToString(Month,False);;
 PlatRCurr1.Caption := 'За '+MonthToString(Month,False);;
 PlatRCurr2.Caption := 'За '+MonthToString(Month,False);;
 NaklRRetCurr.Caption := 'За '+MonthToString(Month,False);;
// прошлый месяц
 if Month=1 then Month:=12 else Month:=Month-1;

 PlatPPrev1.Caption := 'За '+MonthToString(Month,False);;
 PlatPPrev2.Caption := 'За '+MonthToString(Month,False);;
 PlatRPrev1.Caption := 'За '+MonthToString(Month,False);;
 PlatRPrev2.Caption := 'За '+MonthToString(Month,False);;
 NaklRPrev.Caption  :='За '+MonthToString(Month,False);
 NaklRRetPrev.Caption:='За '+MonthToString(Month,False);

 //Позиция и размер
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 StatusBar1.Panels[2].Text:=Ini.ReadString('Options','AliasName','NS')+' ('+Ini.ReadString('Options','Server','XEON')+')';

 if Ini.ReadInteger('User'+IntToStr(Data.UserNo),'MainHeight',0)>0 then
  fmMain.Height:=Ini.ReadInteger('User'+IntToStr(Data.UserNo),'MainHeight',0);
 if Ini.ReadInteger('User'+IntToStr(Data.UserNo),'MainWidth',0)>0 then
  fmMain.Width:=Ini.ReadInteger('User'+IntToStr(Data.UserNo),'MainWidth',0);

 if Ini.ReadInteger('User'+IntToStr(Data.UserNo),'MainTop',-1)>0 then
  fmMain.Top:=Ini.ReadInteger('User'+IntToStr(Data.UserNo),'MainTop',-1)
 else
  fmMain.Top:=(Screen.Height-fmMain.Height) div 2;

 if Ini.ReadInteger('User'+IntToStr(Data.UserNo),'MainLeft',-1)>0 then
  fmMain.Left:=Ini.ReadInteger('User'+IntToStr(Data.UserNo),'MainLeft',-1)
 else
  fmMain.Left:=(Screen.Width-fmMain.Width) div 2;
 //***********Читаю функ-е клавиши************
 ReadHotKeys(fmMain.mmMenu.Items);
 //********Считать меню***********************
 ReadMenuForUser(mmMenu.Items);

 dmDataModule.quGetUsers.ParamByName('UserNo').AsInteger:=Data.UserNo;
 dmDataModule.quGetUsers.Open;
 dmDataModule.FinCentreNo:=dmDataModule.quGetUsers.FieldByName('FinCentreNo').AsInteger;
 if dmDataModule.quGetUsers.FieldByName('FinCentreNo').IsNull then
  dmDataModule.FinCentreNo:=-1;
 dmDataModule.quGetUsers.Close;

end;

procedure TfmMain.N30Click(Sender: TObject);
begin
 HotKeys(mmMenu.Items);
end;

procedure TfmMain.N31Click(Sender: TObject);
begin
 // Деньги -> Расходный ордер
 RashodManyTov(False);
end;

procedure TfmMain.N32Click(Sender: TObject);
begin
 // Деньги -> Расходный ордер БН
 RashodManyTov(True);
end;

procedure TfmMain.N36Click(Sender: TObject);
begin
 // Деньги -> Расход издержки 
 RashodMany(4);
end;

procedure TfmMain.N37Click(Sender: TObject);
begin
 KartTovar(0);
end;


procedure TfmMain.N45Click(Sender: TObject);
begin
 ShowDolgMany(1); // Деньги -> Долги -> Кредиторы
end;

procedure TfmMain.N46Click(Sender: TObject);
begin
 ShowDolgMany(2); // Деньги -> Долги -> Дебеторы
end;

procedure TfmMain.N53Click(Sender: TObject);
begin
 //OtchetPost;
 OtchetPostNew;  
end;

procedure TfmMain.N210Click(Sender: TObject);
begin
 KartTovar2(0,0);   // товар -> карточка с остатком
end;

procedure TfmMain.N59Click(Sender: TObject);
begin
 Setup(1);
end;

procedure TfmMain.N34Click(Sender: TObject);
begin
 OtchetSotrud;
end;

procedure TfmMain.N35Click(Sender: TObject);
begin
 SotrudPlat;
end;

procedure TfmMain.N60Click(Sender: TObject);
begin
 //Otchets3.DolgSotrud;
 DolgSotrud(-1,-1,'','');
end;

procedure TfmMain.N61Click(Sender: TObject);
begin
 TestCash;
end;

procedure TfmMain.N63Click(Sender: TObject);
begin
 OtchetBreak;
end;

procedure TfmMain.N65Click(Sender: TObject);
begin
 RashodMany(2);
end;

procedure TfmMain.N66Click(Sender: TObject);
begin
 ReturnPodo;
end;

procedure TfmMain.N68Click(Sender: TObject);
begin
 DolgPodo;
end;

procedure TfmMain.N67Click(Sender: TObject);
begin
 ClosePodo;
end;

procedure TfmMain.N70Click(Sender: TObject);
begin
 if GetPassword().CodeAccess=1 then
  ShowUsers;
end;

procedure TfmMain.N72Click(Sender: TObject);
begin
 SetModeCash(1);
end;

procedure TfmMain.N73Click(Sender: TObject);
begin
 SetModeCash(8);
end;

procedure TfmMain.N75Click(Sender: TObject);
begin
 NaklRSvor;
end;

procedure TfmMain.NRasTov1Click(Sender: TObject);
begin
 SaleTovar(1,False); // товар -> расход(служба=1) внешняя
end;

procedure TfmMain.NRasTov2Click(Sender: TObject);
begin
 SaleTovar(2,False); // товар -> расход(служба=2) магазин
end;

procedure TfmMain.NRasTov3Click(Sender: TObject);
begin
 SaleTovar(3,False);// товар -> расход(служба=3) оптовая
end;

procedure TfmMain.NRasTov4Click(Sender: TObject);
begin
 SaleTovar(4,False); // товар -> расход(служба=4) эванс
end;

procedure TfmMain.NRasTov5Click(Sender: TObject);
begin
 SaleTovar(5,False); // товар -> расход(служба=5)  магазины НС
end;

procedure TfmMain.N138Click(Sender: TObject);
begin
 SaleTovar(3,True); // товар -> расход(служба=3) VIP
end;


procedure TfmMain.NPrihManyNal1Click(Sender: TObject);
begin
 // Деньги -> Приходный ордер (служба 1)
 PrihodManyTov(1,1);
end;

procedure TfmMain.NPrihManyNal2Click(Sender: TObject);
begin
// Деньги -> Приходный ордер (служба 2)
 PrihodManyTov(1,2);
end;

procedure TfmMain.NPrihManyNal3Click(Sender: TObject);
begin
// Деньги -> Приходный ордер (служба 3)
 PrihodManyTov(1,3);
end;

procedure TfmMain.NPrihManyBN2Click(Sender: TObject);
begin
 // Деньги -> Приходный ордер БН (Служба 2)
// if (Application.MessageBox('Вы уверены, что хотите закрыть безнальную накладную наличными ?','Приход денег',MB_YESNO)=IDYES) then
  begin
   PrihodManyTov(2,2);
  end;
end;

procedure TfmMain.NPrihManyBN3Click(Sender: TObject);
begin
 // Деньги -> Приходный ордер БН (Служба 3)
// if (Application.MessageBox('Вы уверены, что хотите закрыть безнальную накладную наличными ?','Приход денег',MB_YESNO)=IDYES) then
  begin
   PrihodManyTov(2,3);
  end;
end;

procedure TfmMain.N19Click(Sender: TObject);
begin
 DolgNamService;   // Службы -> Долги
end;

procedure TfmMain.N28Click(Sender: TObject);
begin
 InputPereuchet;  // Товар -> Переучет
end;

procedure TfmMain.N33Click(Sender: TObject);
begin
 Tara(False);  // справочники->тара
end;


procedure TfmMain.N42Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl.Tara:=False; // товар -> сегодняшний расход
 RetSelNakl.DateBegin:=Date();
 RetSelNakl.DateEnd:=Date()+10;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 RetSelNakl.PostNo:=0;
 NaklR(RetSelNakl);
end;

procedure TfmMain.N43Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;   // товар -> приходные накладные
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;

 if RetSelNakl.PostNo<>-1 then
  Naklp0.NaklP(RetSelNakl);
end;

procedure TfmMain.N48Click(Sender: TObject);
begin
 OborotService; // Службы -> Оборот по службам 
end;

procedure TfmMain.N12Click(Sender: TObject);
begin
 ZakupkaTara; // Тара -> Закупка тары
end;

procedure TfmMain.N50Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl; // Тара -> Накладные закупки
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;

 if RetSelNakl.PostNo<>-1 then
  NaklZakTara(RetSelNakl);
end;

procedure TfmMain.N51Click(Sender: TObject);
begin
// Тара -> Отчет по закупкам
 SotrudTara;
end;

procedure TfmMain.N52Click(Sender: TObject);
begin
 ViewPere;    // товар ->  просмотр переучета
end;

procedure TfmMain.N54Click(Sender: TObject);
begin
 ClosePredopl;  // Деньги -> Закрыть преоплату
end;

procedure TfmMain.N55Click(Sender: TObject);
begin
 CloseNashPred;  // Деньги -> Закрыть нашу предоплату
end;

procedure TfmMain.N74Click(Sender: TObject);
begin
 PrihodPredopl;  // Деньги -> Приход предоплата
end;

procedure TfmMain.N76Click(Sender: TObject);
begin
 RashodManyPred;   // Деньги -> Расход предоплата
end;

procedure TfmMain.N77Click(Sender: TObject);
begin
 TovarForKart;   // товар -> карточка переучета
end;

procedure TfmMain.N78Click(Sender: TObject);
begin
 BlankMonopolSpirt;
end;

procedure TfmMain.N79Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 // Тара -> Накладные приходные
 RetSelNakl:=SelectNakl;
 RetSelNakl.Tara:=True;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  Naklp0.NaklP(RetSelNakl);
end;

procedure TfmMain.N80Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
// Тара -> Накладные расходные
 RetSelNakl:=SelectNakl;
 RetSelNakl.Tara:=True;
 RetSelNakl.TipQueryNo := 0;
 RetSelNakl.TipTaraNo := 0;
 if RetSelNakl.PostNo<>-1 then
    NaklR(RetSelNakl);
end;

procedure TfmMain.N81Click(Sender: TObject);
begin
 // Тара -> Карточка
 KartTaraNew(-1,-1,0,0)
end;

procedure TfmMain.N82Click(Sender: TObject);
begin
 DolgSaldo; // Долги -> Долги по сальдо 
end;

procedure TfmMain.N83Click(Sender: TObject);
begin
// Тара -> Отчет по партнерам
 TaraPost(0,0,0);
end;

procedure TfmMain.N84Click(Sender: TObject);
begin
 KonechTovar;
end;

procedure TfmMain.N211Click(Sender: TObject);
begin
// Тара -> Отчет по партнерам 2
 TaraPostSaldo;
end;

procedure TfmMain.N85Click(Sender: TObject);
begin
 InSaleCash;
end;

procedure TfmMain.N87Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  NaklRasTara(RetSelNakl);
end;

procedure TfmMain.N88Click(Sender: TObject);
begin
 DolgTara;
end;

procedure TfmMain.N90Click(Sender: TObject);
begin
 KonechTovar2;
end;

procedure TfmMain.N91Click(Sender: TObject);
begin
 Pereocenka; // товар -> переоценка
end;

procedure TfmMain.N39Click(Sender: TObject);
begin
 RashodVid;
end;

procedure TfmMain.N16Click(Sender: TObject);
begin
 ShowDolgNam; // Долги -> Дебеторы
end;

procedure TfmMain.N13Click(Sender: TObject);
begin
// PrintPereocenka;  // товар -> просмотр переоценки
end;

procedure TfmMain.NPrihManyBN4Click(Sender: TObject);
begin
 // Деньги -> Приходный ордер БН (Служба 4)
 PrihodManyTov(2,4);
end;

procedure TfmMain.NPrihManyNal4Click(Sender: TObject);
begin
 // Деньги -> Приходный ордер(служба 4)
 PrihodManyTov(1,4);
end;

procedure TfmMain.N41Click(Sender: TObject);
begin
 OstatokZerro(1);   // товар -> К закупке(Дистрибьюция)
end;

procedure TfmMain.N57Click(Sender: TObject);
begin
 OstatokZerro(2);  // товар -> К закупке (Прочие)
end;

procedure TfmMain.N62Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;

 if RetSelNakl.PostNo<>-1 then
  Skidki(RetSelNakl);
end;

procedure TfmMain.N93Click(Sender: TObject);
var
 RetSelPlat:TRetSelPlat;
begin
 RetSelPlat:=SelectPlat; // Деньги -> Приходные ордера
 if RetSelPlat.PostNo<>-1 then
  OrdersPrih(RetSelPlat);
end;

procedure TfmMain.N94Click(Sender: TObject);
var
 RetSelPlat:TRetSelPlat;
begin
 RetSelPlat:=SelectPlat;  // Деньги -> Расходные ордера
 if RetSelPlat.PostNo<>-1 then
  OrdersRash(RetSelPlat);
end;

procedure TfmMain.N95Click(Sender: TObject);
begin
 CrossSotrud; //по видам
end;

procedure TfmMain.N96Click(Sender: TObject);
begin
 Company(False); // справочники->производители
end;

procedure TfmMain.N97Click(Sender: TObject);
begin
 NewPrice;
end;

procedure TfmMain.N98Click(Sender: TObject);
begin
 SummarySotrud;  //по фирмам
end;

procedure TfmMain.N99Click(Sender: TObject);
begin
 SaleCashVid;
end;

procedure TfmMain.N18Click(Sender: TObject);
begin
 SotrudSaleCompany;
end;

procedure TfmMain.N25Click(Sender: TObject);
begin
 OstatokTara;
end;

procedure TfmMain.N100Click(Sender: TObject);
begin
 MoveTara;
end;

procedure TfmMain.N101Click(Sender: TObject);
begin
// Тара -> Новый переучет
 InputPereuchetTara;
end;

procedure TfmMain.N92Click(Sender: TObject);
var
 RetSelNaklM:TRetSelNaklM;
begin
 RetSelNaklM:=SelectNaklM(True);
 if RetSelNaklM.PostNoIn<>-1 then
  NaklMTara(RetSelNaklM);
end;

procedure TfmMain.N102Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  OtchetsPodo(RetSelNakl);
end;

procedure TfmMain.N103Click(Sender: TObject);
begin
 PodarokVodka(2);
end;

procedure TfmMain.N104Click(Sender: TObject);
begin
 PodarokVodka(3);
end;

procedure TfmMain.N105Click(Sender: TObject);
begin
 SelNaklForOleg;
end;

procedure TfmMain.N108Click(Sender: TObject);
begin
 Asks;
end;

procedure TfmMain.AppMessage(var Msg: TMsg; var Handled: Boolean);
var
 StartupInfo:TStartupInfo;
 lpProcessInformation:TProcessInformation;
 hCalc:HWND;
begin
 if Msg.message = WM_KEYDOWN then
  begin
   if (Msg.wParam=VK_F11)      and
      (GetKeyState(VK_CONTROL)<0)then
    begin
     hCalc:=FindWindow('SciCalc','Калькулятор') ;
     if hCalc<>0 then
      begin
       SetForegroundWindow(hCalc);
      end
     else
      begin
       FillChar(StartupInfo, SizeOf(TStartupInfo), 0);
       with StartupInfo do
        begin
         cb := SizeOf(TStartupInfo);
         dwFlags := STARTF_USESHOWWINDOW or STARTF_FORCEONFEEDBACK;
         wShowWindow :=SW_SHOWNORMAL;
        end;
       CreateProcess(nil,// pointer to name of executable module
                     'calc.exe',        // pointer to command line string
                     nil,           // pointer to process security attributes
                     nil,           // pointer to thread security attributes
                     False,         // handle inheritance flag
                     NORMAL_PRIORITY_CLASS,// creation flags
                     nil,           // pointer to new environment block
                     nil,           // pointer to current directory name
                     StartupInfo, // pointer to STARTUPINFO
                     lpProcessInformation);// pointer to PROCESS_INFORMATION

      end;
     end;
  end;
end;


procedure TfmMain.FormClose(Sender: TObject; var Action: TCloseAction);
var
 Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Ini.WriteInteger('User'+IntToStr(Data.UserNo),'MainHeight',fmMain.Height);
 Ini.WriteInteger('User'+IntToStr(Data.UserNo),'MainWidth',fmMain.Width);
 Ini.WriteInteger('User'+IntToStr(Data.UserNo),'MainLeft',fmMain.Left);
 Ini.WriteInteger('User'+IntToStr(Data.UserNo),'MainTop',fmMain.Top);
 Ini.Free;
end;

procedure TfmMain.N112Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  NaklR(RetSelNakl);
end;

procedure TfmMain.NaklRCurrClick(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day); // товар -> расходные накладные -> за текущий месяц

 RetSelNakl.DateBegin:=EncodeDate(Year,Month,01);
 if Month=12 then
  RetSelNakl.DateEnd:=EncodeDate(Year+1,01,01)-1
 else
  RetSelNakl.DateEnd:=EncodeDate(Year,Month+1,01)-1;
 RetSelNakl.PostNo:=0;
 RetSelNakl.Tara:=False;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 NaklR(RetSelNakl);
end;

procedure TfmMain.NaklRPrevClick(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day); // товар -> расходные накладные -> за предыдущий месяц
 if Month=1 then
  begin
   Year:=Year-1;
   Month:=12;
  end
 else
  Month:=Month-1;

 RetSelNakl.DateBegin:=EncodeDate(Year,Month,01);
 if Month=12 then
  RetSelNakl.DateEnd:=EncodeDate(Year+1,01,01)-1
 else
  RetSelNakl.DateEnd:=EncodeDate(Year,Month+1,01)-1;
 RetSelNakl.PostNo:=0;
 RetSelNakl.Tara:=False;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 NaklR(RetSelNakl);

end;

procedure TfmMain.N113Click(Sender: TObject);
begin
 SaleCompany;
end;

procedure TfmMain.N115Click(Sender: TObject);
begin
 SaleCompany10;
end;

procedure TfmMain.Excel1Click(Sender: TObject);
begin
 PriceXLS;
end;

procedure TfmMain.N116Click(Sender: TObject);
begin
 PrintCennik2023;   // товар -> Ценники
end;

procedure TfmMain.N119Click(Sender: TObject);
var
 RetSelNaklM:TRetSelNaklM;
begin
 // товар -> Межскладские накладные -> За сегодня
 RetSelNaklM.DateBegin:=Date();
 RetSelNaklM.DateEnd:=Date();
 RetSelNaklM.PostNoIn:=0;
 RetSelNaklM.PostNoOut:=0;
 NaklM(RetSelNaklM);
end;

procedure TfmMain.N120Click(Sender: TObject);
var
 RetSelNaklM:TRetSelNaklM;
begin
 // товар -> Межскладские накладные -> По выбору
 RetSelNaklM:=SelectNaklM(False);
 if RetSelNaklM.PostNoIn<>-1 then
  NaklM(RetSelNaklM);
end;

procedure TfmMain.NaklMCurrMonth1Click(Sender: TObject);
var
 RetSelNaklM:TRetSelNaklM;
 Year,Month,Day:word;
begin
 // товар -> Межскладские накладные -> За текущий месяц
 DecodeDate(Date(),Year,Month,Day);
 RetSelNaklM.DateBegin:=EncodeDate(Year,Month,1);
 if Month=12 then
  RetSelNaklM.DateEnd:=EncodeDate(Year+1,1,1)-1
 else
  RetSelNaklM.DateEnd:=EncodeDate(Year,Month+1,1)-1;
 RetSelNaklM.PostNoIn:=0;
 RetSelNaklM.PostNoOut:=0;
 NaklM(RetSelNaklM);
end;

procedure TfmMain.N121Click(Sender: TObject);
begin
 // товар -> Остатки магазинов
 OstatokTaller;
end;

procedure TfmMain.FormCreate(Sender: TObject);
var
  Ini:TIniFile;
begin
 Ini:=TIniFile.Create(ExtractFilePath(ParamStr(0))+'setup.ini');
 Application.Title:=Ini.ReadString('Options','AppTitle','Учет товара');
 Caption :=Ini.ReadString('Options','AppTitle','Учет товара');
 Ini.Free;
 Application.OnMessage:=AppMessage;
end;

procedure TfmMain.N122Click(Sender: TObject);
begin
 // товар -> Товар не выданый на витрину
 NotInVitrina;
end;

procedure TfmMain.N130Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  TestSurPrice(RetSelNakl);
end;

procedure TfmMain.N127Click(Sender: TObject);
begin
 PrihodTovar(True); // Тара -> Приход тары
end;

procedure TfmMain.N124Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 // Долги -> Прочие документы
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  OtherDoc(RetselNakl);
end;

procedure TfmMain.N49Click(Sender: TObject);
begin
 SotrudKolPost;
end;

procedure TfmMain.N125Click(Sender: TObject);
begin
// Деньги -> Приход за тару 
 InPlatTara;
end;

procedure TfmMain.N126Click(Sender: TObject);
begin
 SaleCompany20;
end;

procedure TfmMain.N128Click(Sender: TObject);
begin
 DiscountCards; // справочники-> дисконтные карточки
end;

procedure TfmMain.N129Click(Sender: TObject);
begin
 ItogDiscountCardEx;
end;

procedure TfmMain.N131Click(Sender: TObject);
begin
 SelectSuperCustomer;
end;

procedure TfmMain.N132Click(Sender: TObject);
begin
 DolgTaraSotrud;
end;

procedure TfmMain.N134Click(Sender: TObject);
begin
 OtchetMonopolTobaco;
end;

procedure TfmMain.N135Click(Sender: TObject);
begin
// Долги -> Закрытие возвратов, взаимозачет
 CloseReturn;
end;

procedure TfmMain.N56Click(Sender: TObject);
begin
 NotLockNaklR;  // товар ->  незаблокированные накладные
end;

procedure TfmMain.N137Click(Sender: TObject);
begin
 InputPlanCompany_2;
end;


procedure TfmMain.N139Click(Sender: TObject);
begin
 ReCloseKred;
end;

procedure TfmMain.N141Click(Sender: TObject);
begin
 PrihodTovarCompany;
end;

procedure TfmMain.N140Click(Sender: TObject);
begin
 SaleCompanyTovar;
end;

procedure TfmMain.N111Click(Sender: TObject);
begin
 SalarySotrudPercentNew;
end;

procedure TfmMain.N118Click(Sender: TObject);
begin
 OstatokOnDay(False);
end;

procedure TfmMain.N143Click(Sender: TObject);
begin
 OtchetObolon;
end;

procedure TfmMain.N145Click(Sender: TObject);
begin
 InCash; 
end;

procedure TfmMain.N146Click(Sender: TObject);
begin
 OutCash;
end;

procedure TfmMain.N147Click(Sender: TObject);
begin
 NullCheck;
end;

procedure TfmMain.X1Click(Sender: TObject);
begin
 XReport;
end;


procedure TfmMain.Z1Click(Sender: TObject);
begin
 ZReport;
end;

procedure TfmMain.N148Click(Sender: TObject);
begin
 GetPrinterConfig;
end;

procedure TfmMain.N212Click(Sender: TObject);
begin
 InputPlanSotrud;
end;

procedure TfmMain.N150Click(Sender: TObject);
begin
// товар -> Резерв магазина
 OstatokAndSaleMagazin;
end;
                    
procedure TfmMain.N151Click(Sender: TObject);
begin
// Тара -> Лимит долга по таре 
 LimitDolgTara;
end;

procedure TfmMain.N29Click(Sender: TObject);
begin
 OtchetNaklP;
end;

procedure TfmMain.N136Click(Sender: TObject);
begin
 OtchetNaklR;
end;

procedure TfmMain.N152Click(Sender: TObject);
begin
// Тара -> Отчет по тарным накладаным
 OtchetNaklPNaklRTara;
end;

procedure TfmMain.N153Click(Sender: TObject);
begin
 OtchetTaraVozvratNaMeste;
end;

procedure TfmMain.NRasTov6Click(Sender: TObject);
begin
 SaleTovar(6,False); // товар -> расход(служба=6) Подарки
end;

procedure TfmMain.N155Click(Sender: TObject);
begin
 KartTovarRashod;
end;

procedure TfmMain.N156Click(Sender: TObject);
begin
 MariaSetTime;
end;

procedure TfmMain.N157Click(Sender: TObject);
begin
 AnalizForRudas;  // товар -> К Закупке по корпорации
end;

procedure TfmMain.N158Click(Sender: TObject);
begin
 OtchetVodkaAndPodarok;
end;

procedure TfmMain.N159Click(Sender: TObject);
begin
 SuperOtchetSotrudCompany;
end;

procedure TfmMain.N160Click(Sender: TObject);
begin
 InputPlanCompany;   // товар -> План
end;

procedure TfmMain.N161Click(Sender: TObject);
begin
// OtchetBreak;
end;

procedure TfmMain.N162Click(Sender: TObject);
begin
 CompanyGroup; // справочники-> группы производителей
end;

procedure TfmMain.N163Click(Sender: TObject);
begin
 MoveTovar;  // товар -> Межскладские накладные -> Новая
end;

procedure TfmMain.N164Click(Sender: TObject);
begin
 OtchetPrihodRashod(1);
end;

procedure TfmMain.N165Click(Sender: TObject);
begin
 OtchetPrihodRashod(2);
end;

procedure TfmMain.N166Click(Sender: TObject);
begin
 OtchetSklad;
end;

procedure TfmMain.N167Click(Sender: TObject);
begin
 BreakExpeditors;
end;

procedure TfmMain.NPrihManyBN5Click(Sender: TObject);
begin
// Деньги -> Приходный ордер БН (Служба 5)
 PrihodManyTov(2,5);
end;

procedure TfmMain.N168Click(Sender: TObject);
begin
 DolgGroupSotrud;
end;

procedure TfmMain.N169Click(Sender: TObject);
begin
 OtchetPlan;
end;

procedure TfmMain.N170Click(Sender: TObject);
var
 S:string;
begin
 S:=SelectSotrud;
 if S='' then exit;
 SotrudFirm(S);
end;

procedure TfmMain.N171Click(Sender: TObject);
begin
 UsersKolNakl;
end;

procedure TfmMain.N172Click(Sender: TObject);
begin
 UsersNaklRCompany;
end;

procedure TfmMain.N173Click(Sender: TObject);
begin
 SelectCustomer;
end;

procedure TfmMain.N174Click(Sender: TObject);
begin
 ChartAgentNew;
end;

procedure TfmMain.N175Click(Sender: TObject);
begin
  OtchetObolonKeg;
end;

procedure TfmMain.N176Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl.PostNo:=0;     // товар -> Заказы  ->  За сегодня
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 RetSelNakl.DateBegin:=Date();
 RetSelNakl.DateEnd:=Date();
 OrderM(RetSelNakl);
end;

procedure TfmMain.N181Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl.PostNo:=0;     // товар -> Заказы  ->  За завтра
 RetSelNakl.DateBegin:=Date()+1;
 RetSelNakl.DateEnd:=Date()+1;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 OrderM(RetSelNakl);
end;

procedure TfmMain.N177Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;  // товар -> Заказы  ->  По выбору
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  OrderM(RetSelNakl);
end;

procedure TfmMain.N178Click(Sender: TObject);
begin
 NewOrder;    // товар -> Заказы  ->  Новый заказ 
end;

procedure TfmMain.N179Click(Sender: TObject);
begin
 SvedOrder;  // товар -> Заказы  ->  Сведение заказов
end;

procedure TfmMain.N180Click(Sender: TObject);
begin
 OrderAndRashod;  // товар -> Заказы  ->  Отчет по заказам отгрузкам
end;


procedure TfmMain.N182Click(Sender: TObject);
begin
// товар -> Заказы  ->  Невыполнимые заказы 
 //NotCompleteOrder;
 NevipolnZak;

end;

procedure TfmMain.N183Click(Sender: TObject);
begin
 Contracts; // справочники-> договора
end;

procedure TfmMain.N184Click(Sender: TObject);
begin
 VedKOplatNal;
end;

procedure TfmMain.N185Click(Sender: TObject);
begin
 PlanPereocenki;  // товар -> план переоценки
end;

procedure TfmMain.N186Click(Sender: TObject);
begin
 StoreCheck;
end;

procedure TfmMain.N187Click(Sender: TObject);
begin
 DiscountGroup;  // справочники-> скидки по группам
end;

procedure TfmMain.N188Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  ReestrNalogNakl(RetSelNakl);
end;

procedure TfmMain.N189Click(Sender: TObject);
begin
 RashodPost;
end;

procedure TfmMain.N190Click(Sender: TObject);
begin
 RashodPostCross;
end;

procedure TfmMain.N192Click(Sender: TObject);
begin
 OtchetStoreCheckForCompany;
end;

procedure TfmMain.N193Click(Sender: TObject);
begin
 OtchetStoreCheckForGroup;
end;

procedure TfmMain.N195Click(Sender: TObject);
begin
OtchetStoreCheckVedomost;
end;

procedure TfmMain.N196Click(Sender: TObject);
begin
OtchetStoreCheckVedomostSmall;
end;

procedure TfmMain.N197Click(Sender: TObject);
begin
  AktStoreCheckForSotrud;
end;

procedure TfmMain.N199Click(Sender: TObject);
begin
 CompareTwoMonth1;
end;

procedure TfmMain.N200Click(Sender: TObject);
begin
 PrihodPost;
end;

procedure TfmMain.N1100Click(Sender: TObject);
begin
OtchetStoreCheckForSelectCompany;
end;

procedure TfmMain.N203Click(Sender: TObject);
begin
 SotrudGroupPlat;
end;

procedure TfmMain.N204Click(Sender: TObject);
begin
 InputPlanCompanyShop;    // товар -> План магазина
end;

procedure TfmMain.N206Click(Sender: TObject);
begin
// товар -> Заказы  ->  Отчет по заказам отгрузкам в Excel
 OrderAndRashodExcel;
end;

procedure TfmMain.N207Click(Sender: TObject);
begin
 OtchetObolonFull;
end;

procedure TfmMain.N209Click(Sender: TObject);
begin
 BookProdNew;
end;

procedure TfmMain.N213Click(Sender: TObject);
begin
  NaklROnColnPrice;
end;

procedure TfmMain.N215Click(Sender: TObject);
begin
  ProfitOnNaklROnColnPrice;
end;

procedure TfmMain.N216Click(Sender: TObject);
begin
  ProfitOnPostROnColnPrice;
end;

procedure TfmMain.N217Click(Sender: TObject);
begin
  ProfitOnGroupSotruds;
end;

procedure TfmMain.N218Click(Sender: TObject);
begin
ProfitOnTovarAndSotrud;
end;

procedure TfmMain.N220Click(Sender: TObject);
begin
 SaleCompanyTovarGroupByPost;
end;

procedure TfmMain.N219Click(Sender: TObject);
begin
  UsersKolNakl(True);
end;

procedure TfmMain.N221Click(Sender: TObject);
begin
ChangePassword(Data.UserNo);
end;

procedure TfmMain.N222Click(Sender: TObject);
begin
 SaleCompanyTovarGroupByPostAddress;
end;

procedure TfmMain.N69Click(Sender: TObject);
begin
 OtchetNaklTT;
end;

procedure TfmMain.N226Click(Sender: TObject);
begin
Demands(2); // товар -> закупки -> новая
end;

procedure TfmMain.N227Click(Sender: TObject);
begin
 Demands(3);  // товар -> закупки -> за сегодня
end;

procedure TfmMain.N228Click(Sender: TObject);
begin
 Demands(4); // товар -> закупки -> за завтра
end;

procedure TfmMain.N229Click(Sender: TObject);
begin
 Demands(5); // товар -> закупки -> по выбору
end;

procedure TfmMain.N230Click(Sender: TObject);
begin
  OtchetDemand; // товар -> закупки -> отчет о поставках
end;

procedure TfmMain.N231Click(Sender: TObject);
begin
 Demands(6); // товар -> приход из закупки
end;

procedure TfmMain.N232Click(Sender: TObject);
begin
  TovarWithOutBarCode;
end;

procedure TfmMain.N233Click(Sender: TObject);
begin
 TovarWithOutSertificat;
end;

procedure TfmMain.N201Click(Sender: TObject);
begin
  ControlDays;
end;

procedure TfmMain.N223Click(Sender: TObject);
var
 RetSelAct:TRetSelAct;
begin
 RetSelAct:=SelectAct;
 if RetSelAct.OtdelNo<>-1 then
 ActTovar(2,RetSelAct); // товар -> акты -> списания
end;

procedure TfmMain.N224Click(Sender: TObject);
var
 RetSelAct:TRetSelAct;
begin
 RetSelAct:=SelectAct;
 if RetSelAct.OtdelNo<>-1 then
 ActTovar(1, RetSelAct);  // товар -> акты -> оприходования излишков
end;

procedure TfmMain.N235Click(Sender: TObject);
begin
 PeriodicalFiscalReportDate;
end;

procedure TfmMain.N236Click(Sender: TObject);
begin
  NaklRMoreOneSotrud;
end;

procedure TfmMain.N237Click(Sender: TObject);
begin
  NaklRMoreOneSotrudSelectSotrud;
end;

procedure TfmMain.N238Click(Sender: TObject);
begin
//   HistoryInfo;
   HistoryInfoNew;
end;

procedure TfmMain.N239Click(Sender: TObject);
begin
 ReturnPlatP; // Деньги -> Возрат платежа покупателям
end;

procedure TfmMain.N240Click(Sender: TObject);
begin
 SpisNaklR; // Товар -> Акты -> Ведомость автосписания
end;

procedure TfmMain.N241Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 // Тара -> Накладные расходные
 RetSelNakl:=SelectNakl;
 RetSelNakl.Tara:=True;
 RetSelNakl.TipQueryNo := 0;
 RetSelNakl.TipTaraNo := 2;
 if RetSelNakl.PostNo<>-1 then
    NaklR(RetSelNakl);
end;

procedure TfmMain.N242Click(Sender: TObject);
begin
//
 RashodKEG;
end;

procedure TfmMain.N243Click(Sender: TObject);
begin
 SelectBank(false);
end;

procedure TfmMain.N244Click(Sender: TObject);
begin
 ImportKBNew;
end;

procedure TfmMain.N86Click(Sender: TObject);
begin
 RashodKEGPost;
end;

procedure TfmMain.N247Click(Sender: TObject);
var
 SelNakl:TSelNaklI;
begin
 SelNakl.Tip:=1;
 SelNakl.DateBegin:=0;
 SelNakl.DateEnd:=0;
 NaklI(SelNakl);
end;

procedure TfmMain.N248Click(Sender: TObject);
var
 SelNakl:TSelNaklI;
begin
 SelNakl.Tip:=2;
 SelNakl.DateBegin:=0;
 SelNakl.DateEnd:=0;
 NaklI(SelNakl);
end;

procedure TfmMain.N249Click(Sender: TObject);
begin
  OtchetNaklRFull;
end;

procedure TfmMain.N250Click(Sender: TObject);
begin
 OtchetNaklPFull;
end;

procedure TfmMain.N251Click(Sender: TObject);
begin
 OtchetNaklRCorrect;
end;

procedure TfmMain.N252Click(Sender: TObject);
begin
  TaraOnHodka;
end;

procedure TfmMain.N47Click(Sender: TObject);
begin
  NaklPNotDemand;
end;

procedure TfmMain.N253Click(Sender: TObject);
begin
 SuperOtchetSotrudTovars;
end;

procedure TfmMain.N254Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 if RetSelNakl.PostNo<>-1 then
  NaklPToNaklR(RetSelNakl);
end;

procedure TfmMain.N255Click(Sender: TObject);
begin
 PrintReestNalogNakl;
end;

procedure TfmMain.N256Click(Sender: TObject);
begin
 OtchetDemandTovar;
end;

procedure TfmMain.Excel2Click(Sender: TObject);
begin
  PrihodPostToExcel;
end;

procedure TfmMain.N260Click(Sender: TObject);
begin
 //Отчеты - Дистрибьюция - Партнеры с колонками цен - Отчет
 ColnPricePostOnCompany;
end;

procedure TfmMain.N262Click(Sender: TObject);
begin
 GroupSotrud;
end;

procedure TfmMain.Excel3Click(Sender: TObject);
begin
  //Отчеты - Дистрибьюция - Партнеры с колонками цен - сброс в Excel
  ColnPricePostOnCompanyToExcel;
end;

procedure TfmMain.N261Click(Sender: TObject);
begin
  //Отчеты - Дистрибьюция - Продажи по партнерам - Отчет
  SalePostOnCompany;
end;

procedure TfmMain.Excel4Click(Sender: TObject);
begin
 //Отчеты - Дистрибьюция - Продажи по партнерам - Сброс в Excel
 SalePostOnCompanyToExcel;
end;

procedure TfmMain.N263Click(Sender: TObject);
begin
PlanSale;
end;

procedure TfmMain.N264Click(Sender: TObject);
begin
 ReturnTaraNam;
end;

procedure TfmMain.N89Click(Sender: TObject);
begin
OborotTovar;
end;

procedure TfmMain.N265Click(Sender: TObject);
begin
//ЮЮЮЮЮЮЮ
 OstPoKlientu2;
end;

procedure TfmMain.N267Click(Sender: TObject);
var
 FileName : string;
begin
  FileName := ExtractFilePath(ParamStr(0))+'AllMenu.txt';
  AssignFile(F,FileName);
  Level := 0;
  ReWrite(F);
  SaveAllMenu(mmMenu.Items);
  CloseFile(F);
end;

procedure TfmMain.N268Click(Sender: TObject);
begin
//Бух.ост.
end;

procedure TfmMain.N269Click(Sender: TObject);
begin
 TovarOnPostAddress;
end;

procedure TfmMain.N270Click(Sender: TObject);
begin
 //PlanSaleRepot1;
 PlanSaleReport;
end;

procedure TfmMain.N205Click(Sender: TObject);
begin
   OstatokOnDay(True);
end;

procedure TfmMain.N272Click(Sender: TObject);
begin
  PrintSaldoPostSaleTara(1);
end;

procedure TfmMain.N273Click(Sender: TObject);
begin
  PrintSaldoPostSaleTara(2);
end;

procedure TfmMain.N274Click(Sender: TObject);
begin
  DolgSaleTaraCrossOnDate;
end;

procedure TfmMain.N277Click(Sender: TObject);
begin
  BudgetSalePercentPayment;
end;

procedure TfmMain.N278Click(Sender: TObject);
begin
//Приходы по производителям
 PrihodCompanyPeriod;
end;

procedure TfmMain.N279Click(Sender: TObject);
begin
//Зарплата по всем
SalaryAll;
end;

procedure TfmMain.N280Click(Sender: TObject);
begin
  Budget_InputPlanCompany;
end;

procedure TfmMain.N284Click(Sender: TObject);
begin
   InputPlatPKassa(1);
end;

procedure TfmMain.N285Click(Sender: TObject);
begin
  InputPlatRKassa(1);
end;

procedure TfmMain.N288Click(Sender: TObject);
begin
 PlatP(GetRetSel(rstToday),1);
end;

procedure TfmMain.PlatPCurr1Click(Sender: TObject);
begin
 PlatP(GetRetSel(rstCurrentMonth),1);
end;

procedure TfmMain.PlatPPrev1Click(Sender: TObject);
begin
 PlatP(GetRetSel(rstPastMonth),1);
end;

procedure TfmMain.N291Click(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
begin
 RetSelPlat:=SelMoves;
 if RetSelPlat.PostNo<>-1 then
  PlatR(RetSelPlat,1);
end;

procedure TfmMain.N289Click(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
begin
 RetSelPlat:=SelMoves;
 if RetSelPlat.PostNo<>-1 then
  PlatP(RetSelPlat,1);
end;

procedure TfmMain.N290Click(Sender: TObject);
begin
 PlatR(GetRetSel(rstToday),1);
end;

procedure TfmMain.PlatRCurr1Click(Sender: TObject);
begin
 PlatR(GetRetSel(rstCurrentMonth),1);
end;

procedure TfmMain.PlatRPrev1Click(Sender: TObject);
begin
 PlatR(GetRetSel(rstPastMonth),1);
end;

function TfmMain.GetRetSel(RetSelTip: TRetSelTip): TRetSelNakl;
var
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);
 case RetSelTip of
   rstToday        : begin
                       Result.DateBegin  :=Date();
                       Result.DateEnd    :=Date();
                       Result.PostNo     :=0;
                     end;
   rstTomorrow     : begin
                       Result.DateBegin := Date()-1;
                       Result.DateEnd   := Date()-1;
                       Result.PostNo    := 0;
                     end;
   rstYesterday    : begin
                       Result.DateBegin := Date()+1;
                       Result.DateEnd   := Date()+1;
                       Result.PostNo    := 0;
                     end;
   rstCurrentMonth : begin
                       Result.DateBegin:=EncodeDate(Year,Month,1);
                       if Month=12 then
                          Result.DateEnd:= EncodeDate(Year+1,1,1)-1
                       else
                          Result.DateEnd:= EncodeDate(Year,Month+1,1)-1;
                       Result.PostNo:=0;
                     end;
   rstPastMonth    : begin
                       if Month=1 then
                        begin
                         Year:=Year-1;
                         Month:=12;
                        end
                       else
                        Month:=Month-1;
                        Result.DateBegin:=EncodeDate(Year,Month,1);
                       if Month=12 then
                        Result.DateEnd:= EncodeDate(Year+1,1,1)-1
                       else
                        Result.DateEnd:= EncodeDate(Year,Month+1,1)-1;
                        Result.PostNo:=0;
                     end;
 end;
end;

procedure TfmMain.N292Click(Sender: TObject);
begin
  InputPlatPKassa(2);
end;

procedure TfmMain.N293Click(Sender: TObject);
begin
  InputPlatRKassa(2);
end;

procedure TfmMain.N296Click(Sender: TObject);
begin
   PlatP(GetRetSel(rstToday),2);
end;

procedure TfmMain.PlatPCurr2Click(Sender: TObject);
begin
   PlatP(GetRetSel(rstCurrentMonth),2);
end;

procedure TfmMain.PlatPPrev2Click(Sender: TObject);
begin
  PlatP(GetRetSel(rstPastMonth),2);
end;

procedure TfmMain.N297Click(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
begin
 RetSelPlat:=SelMoves;
 if RetSelPlat.PostNo<>-1 then
  PlatP(RetSelPlat,2);
end;

procedure TfmMain.N299Click(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
begin
 RetSelPlat:=SelMoves;
 if RetSelPlat.PostNo<>-1 then
  PlatR(RetSelPlat,2);
end;

procedure TfmMain.N298Click(Sender: TObject);
begin
  PlatR(GetRetSel(rstToday),2);
end;

procedure TfmMain.PlatRCurr2Click(Sender: TObject);
begin
  PlatR(GetRetSel(rstCurrentMonth),2);
end;

procedure TfmMain.PlatRPrev2Click(Sender: TObject);
begin
  PlatR(GetRetSel(rstPastMonth),2);
end;

procedure TfmMain.N300Click(Sender: TObject);
begin
  Post0.Post(False);
end;

procedure TfmMain.N301Click(Sender: TObject);
begin
  InputPlanArticles;
end;

procedure TfmMain.N123Click(Sender: TObject);
begin
// По торговой точке
ActSverkiAddressPost;
end;

procedure TfmMain.N302Click(Sender: TObject);
begin
//По всем торговым точкам
  OborotPostAllAddress;
end;

procedure TfmMain.N303Click(Sender: TObject);
begin
  ProfitOnPost;
end;

procedure TfmMain.N304Click(Sender: TObject);
begin
 DelayGroup;
end;

procedure TfmMain.N305Click(Sender: TObject);
begin
  MovingTaraOnTip;
end;

procedure TfmMain.N307Click(Sender: TObject);
begin
  ActSverki(-1);
end;

procedure TfmMain.N109Click(Sender: TObject);
begin
  DolgPostKassa;
end;

procedure TfmMain.N149Click(Sender: TObject);
var
 RetSelPlat:TRetSelNakl;
 AvansIn : TAvans;
begin
 RetSelPlat:=SelMoves;
 if RetSelPlat.PostNo<>-1 then
   begin
     AvansIn.PostNo    := RetSelPlat.PostNo;
     AvansIn.DateBegin  := RetSelPlat.DateBegin;
     AvansIn.DateEnd  := RetSelPlat.DateEnd;
     AvansIn.Buh := 0;
     Avans(AvansIn);
   end;
end;
procedure TfmMain.N308Click(Sender: TObject);
begin
  DolgPostKassaForPeriod;
end;

procedure TfmMain.N309Click(Sender: TObject);
begin
 SaleCompanyPeriod;
end;

procedure TfmMain.N310Click(Sender: TObject);
begin
 AnalyzSale;
end;

procedure TfmMain.N312Click(Sender: TObject);
begin
 MasterNaklRet;
end;

procedure TfmMain.N313Click(Sender: TObject);
begin
   DolgSotrudSelect;
end;

procedure TfmMain.N314Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  NaklRRet(RetSelNakl);
end;

procedure TfmMain.N315Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl.PostNo:=0;
 RetSelNakl.DateBegin:=Date();
 RetSelNakl.DateEnd:=Date();
 NaklRRet(RetSelNakl);
end;

procedure TfmMain.NaklRRetCurrClick(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);

 RetSelNakl.DateBegin:=EncodeDate(Year,Month,01);
 if Month=12 then
  RetSelNakl.DateEnd:=EncodeDate(Year+1,01,01)-1
 else
  RetSelNakl.DateEnd:=EncodeDate(Year,Month+1,01)-1;
 RetSelNakl.PostNo:=0;
 NaklRRet(RetSelNakl);

end;

procedure TfmMain.NaklRRetPrevClick(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
 Year,Month,Day:word;
begin
 DecodeDate(Date(),Year,Month,Day);
 if Month=1 then
  begin
   Year:=Year-1;
   Month:=12;
  end
 else
  Month:=Month-1;

 RetSelNakl.DateBegin:=EncodeDate(Year,Month,01);
 if Month=12 then
  RetSelNakl.DateEnd:=EncodeDate(Year+1,01,01)-1
 else
  RetSelNakl.DateEnd:=EncodeDate(Year,Month+1,01)-1;
 RetSelNakl.PostNo:=0;
 NaklRRet(RetSelNakl);
end;

procedure TfmMain.N191Click(Sender: TObject);
begin
 CloseNaklRet;
end;

procedure TfmMain.N316Click(Sender: TObject);
begin
 ReestrNaklRet(0);
end;

procedure TfmMain.N317Click(Sender: TObject);
begin
 fmVozvratuOtPokypatelei.Vozvratu();
end;

procedure TfmMain.N318Click(Sender: TObject);
begin
 OstatokTovara() ;
end;

procedure TfmMain.N321Click(Sender: TObject);
begin
 fmMatrix:=TfmMatrix.Create(Application);
 fmMatrix.ShowModal;
end;

procedure TfmMain.N322Click(Sender: TObject);
begin
  fmSpecifikacijanavukov:=TfmSpecifikacijanavukov.Create(Application);
  fmSpecifikacijanavukov.ShowModal;
end;

procedure TfmMain.N320Click(Sender: TObject);
begin
{All Report on matrix}
 fmReportMatrix:=TfmReportMatrix.Create(Application);
 fmReportMatrix.ShowModal;
end;

procedure TfmMain.N323Click(Sender: TObject);
begin
 fmEditMatrix:=TfmEditMatrix.Create(Application);
 fmEditMatrix.ShowModal;
end;

procedure TfmMain.N324Click(Sender: TObject);
begin
{Prosmotr pereycheta}
 Load_Data_Form();
end;

procedure TfmMain.N325Click(Sender: TObject);
begin
{Gryppu tovara}
 GroupTovar();
end;

procedure TfmMain.N326Click(Sender: TObject);
begin
 FinCentre;
end;

procedure TfmMain.N327Click(Sender: TObject);
begin
 fmMatrixNavukTP2.MatrixNavuk2();
end;

procedure TfmMain.N328Click(Sender: TObject);
begin
   fmSelectGroup.SelectGroup();
end;

procedure TfmMain.N329Click(Sender: TObject);
begin
  fmExportNakogNaklToExel.ExportExel_NalogNakl;
end;

procedure TfmMain.N330Click(Sender: TObject);
begin
 CompanyPercentSalary;
end;

procedure TfmMain.N332Click(Sender: TObject);
begin
 PlatPByPostCompany;
end;

procedure TfmMain.N333Click(Sender: TObject);
begin
 PlatPByPostCompanyDetail;
end;

procedure TfmMain.N334Click(Sender: TObject);
begin
 PlatPByCompanyPost;
end;

procedure TfmMain.N335Click(Sender: TObject);
begin
 DebtOutOnPost;
end;

procedure TfmMain.N336Click(Sender: TObject);
begin
  OtchetBreak; // по недовозу старый формат
end;

procedure TfmMain.N337Click(Sender: TObject);
begin
  OtchetSubNaklList; // по недовозу список накладных
end;

procedure TfmMain.N338Click(Sender: TObject);
begin
  OtchetSubNaklSotrudList; // по недовозу список накладных по сотрудникам
end;

procedure TfmMain.N339Click(Sender: TObject);
begin
  OtchetSubNaklSotrud; // по недовозу по сотрудникам
end;

procedure TfmMain.N340Click(Sender: TObject);
begin
 TurnoverKEG; // отчеты - менеджеры - оборачиваемость КЕГ
end;

procedure TfmMain.N1101Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  NalogNakl(RetSelNakl);
end;

procedure TfmMain.N341Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  Pril2NalogNakl(RetSelNakl);
end;

procedure TfmMain.N342Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  PrintReestrNalogNakl(RetSelNakl) ;
end;

procedure TfmMain.N344Click(Sender: TObject);
begin
// SaleTovarGroup;
end;

procedure TfmMain.N345Click(Sender: TObject);
begin
 CopyTovar;
end;

procedure TfmMain.N346Click(Sender: TObject);
begin
 PrintPereocenka;  // товар -> просмотр переоценки
end;

procedure TfmMain.N347Click(Sender: TObject);
begin
 PrintPereocenkaNew;  // товар -> просмотр переоценки -> новый вариант
end;

procedure TfmMain.eXite1Click(Sender: TObject);
begin
  ExiteOrders;; // товар -> EDI -> eXite прием заказов
end;

procedure TfmMain.N348Click(Sender: TObject);
begin
 PlaceDislocation;// товар -> места хранения товара
end;

procedure TfmMain.N349Click(Sender: TObject);
begin
 Units; // классификатор единиц измерения
end;

procedure TfmMain.N1102Click(Sender: TObject);
begin
 SaleTovarGroup;
end;

procedure TfmMain.N2100Click(Sender: TObject);
begin
 SaleTovarGroup2;
end;

procedure TfmMain.N350Click(Sender: TObject);
begin
 CopyColnPrice;     // копирование колонок цен в нового производителя из старого
end;

procedure TfmMain.N351Click(Sender: TObject);
begin
 CopyAddressPostToSotrud;// Копирование привязки торговых точек с одного агента на другого
end;

procedure TfmMain.N352Click(Sender: TObject);
begin
 EnterTPMatrix(False); // матрица плана
end;

procedure TfmMain.N353Click(Sender: TObject);
begin
 EnterTPReCulcKoef(False); // коэффициенты пересчета плана
end;

procedure TfmMain.N354Click(Sender: TObject);
begin
 EnterTPPlan(False); // планы продаж по матрице планов
end;

procedure TfmMain.N355Click(Sender: TObject);
begin
 KlassEdIzm; // классификатор единиц измерения
end;

procedure TfmMain.N356Click(Sender: TObject);
begin
 ReestrNaklRet(1);
end;

procedure TfmMain.N357Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  PrintReestrDemand(RetSelNakl) ;
end;

procedure TfmMain.N358Click(Sender: TObject);
begin
 FirmList; //Список торговых точек в БТТ по менеджерам.
end;

{procedure TfmMain.CreateAndShow(AViewClass: TFormClass);
var
  fm: Tform;
begin
  fm := AViewClass.Create(Application);
  try
    fm.ShowModal;
  finally
    fm.Free;
  end;
end;}

procedure TfmMain.N359Click(Sender: TObject);
begin
  PlanTradePointSotrud;
end;

procedure TfmMain.N360Click(Sender: TObject);
begin
 KolParamOnGroupSotrud; // По группам производителей
end;

procedure TfmMain.N362Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  StoreCheckList(RetSelNakl);      // Сторчек список
end;


procedure TfmMain.N363Click(Sender: TObject);
begin
 StoreCheckReportAddressPost; // сторчек отчет по точке
end;

procedure TfmMain.N367Click(Sender: TObject);
begin
 StoreCheckReportPeriod; // сторчек отчет за период
end;

procedure TfmMain.N364Click(Sender: TObject);
var
 RetSelNakl:TRetSelNakl;
begin
 RetSelNakl:=SelectNakl;
 RetSelNakl.TipTaraNo := 0;
 RetSelNakl.TipQueryNo := 0;
 if RetSelNakl.PostNo<>-1 then
  SetPriceList(RetSelNakl);            // установки цен
end;

procedure TfmMain.N365Click(Sender: TObject);
begin
 GroupPost; // группы партнеров
end;

procedure TfmMain.N366Click(Sender: TObject);
begin
 ProfitOnGroupPost; // расчет прибыли по группам партнеров
end;


procedure TfmMain.N368Click(Sender: TObject);  // Долги по группам клиентов
begin
 DolgPostGroup;
end;

procedure TfmMain.N369Click(Sender: TObject);
begin
 SaleKEG; // Отчет "Продажи КЕГ"
end;

procedure TfmMain.N370Click(Sender: TObject);
begin
  RashodAddressPost;
end;

procedure TfmMain.N372Click(Sender: TObject);
begin
 VisitsPlanFact(1); //отчет по посещениям свернуто
end;

procedure TfmMain.N373Click(Sender: TObject);
begin
 VisitsPlanFact(2); //отчет по посещениям детально
end;

procedure TfmMain.N375Click(Sender: TObject);
begin
 VisitsPlanFact(3);   // отчет по посещениям план/факт по фотографиям на точках
end;

procedure TfmMain.C1Click(Sender: TObject);
begin
 SaldoTaraAllPost; // сальдо по таре по всем партнерам
end;

procedure TfmMain.N376Click(Sender: TObject);
begin
 SaleCompanyTovarGroupByPostAddressKEG; //отчеты- по товару по производителю - по адресам покупателей КЕГ
end;

procedure TfmMain.EDI2Click(Sender: TObject);
begin
 EdiHost; // настройки подключения EDI
end;

procedure TfmMain.N377Click(Sender: TObject);
begin
 CorrParty; // корректировка партий
end;

procedure TfmMain.N378Click(Sender: TObject);
begin
 DefectEquipment; // неисправное оборудование
end;

procedure TfmMain.N379Click(Sender: TObject);
begin
 EquipmentList; //список оборудования на точках
end;

procedure TfmMain.N380Click(Sender: TObject);
begin
 SaleTovarTradePoint;
end;

procedure TfmMain.N381Click(Sender: TObject);
begin
  OpenBusinessDay;
end;

procedure TfmMain.N382Click(Sender: TObject);
begin
 MariaGetPrinterConfigXML;
end;

procedure TfmMain.N383Click(Sender: TObject);
begin
 MariaGetTaxesInfoXML;
end;

end.

