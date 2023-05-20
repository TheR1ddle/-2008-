unit MainWindow;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ExtCtrls;


type
  TForm1 = class(TForm)
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    Bevel1: TBevel;
    Button1: TButton;
    Panel1: TPanel;
    StaticText4: TStaticText;
    StaticText5: TStaticText;
    Label1: TLabel;
    StaticText6: TStaticText;
    Label2: TLabel;
    StaticText7: TStaticText;
    StaticText8: TStaticText;
    StaticText9: TStaticText;
    Label3: TLabel;
    StaticText10: TStaticText;
    Label4: TLabel;
    Bevel2: TBevel;
    StaticText11: TStaticText;
    StaticText12: TStaticText;
    StaticText13: TStaticText;
    Label5: TLabel;
    Label6: TLabel;
    Bevel3: TBevel;
    StaticText14: TStaticText;
    StaticText15: TStaticText;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    StaticText16: TStaticText;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    procedure Button1Click(Sender: TObject);

    
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}




procedure TForm1.Button1Click(Sender: TObject);

var
  StPK,{стоимость покупаемой квартиры}
  Ar{Сумма получаемая ежемесячно от аренды имеющихся квартир},
  Proc{Годовой процент ипотечного крдита}: Variant;

  MesBesProc{Время выплаты кредита ьез учёта процентов (месяцы)},
  GodBesProc{Время выплаты кредита ьез учёта процентов (годы)},
  VipProcDen{Выплачиваемые проценты (деньги)},
  MesChisProc{Время выплаты чистых процентов кредита (месяцы)},
  GodChisProc{Время выплаты чистых процентов кредита (годы)},
  MesObVip{Общее время выплаты кредита с учётом процентов (месяцы)},
  GodObVip{Общее время выплаты кредита с учётом процентов (годы)},
  ObSum{Общая сумма выплаты с учётом процентов},
  RazVipPric{Размер выплачиваемого процента в %},
  Constanta: Variant;

begin

  Constanta := 12;

//Ввод данных
  StPK := StrToInt(Edit1.Text);
  Ar := StrToInt(Edit2.Text);
  Proc := StrToInt(Edit3.Text);

//Время выплаты кредита ьез учёта процентов (месяцы)
  MesBesProc := ((StPK) / (Ar));

//Время выплаты кредита ьез учёта процентов (годы)
  GodBesProc := ((MesBesProc) / (Constanta));

//Выплачиваемые проценты (деньги)
  VipProcDen := (((StPK) / (100)) * (Proc));

//Время выплаты чистых процентов кредита (месяцы)
  MesChisProc := (VipProcDen) / (Ar);

//Время выплаты чистых процентов кредита (годы)
  GodChisProc := (MesChisProc) / (Constanta);

//Общее время выплаты кредита с учётом процентов (месяцы)
  MesObVip := (MesBesProc) + (MesChisProc);

//Общее время выплаты кредита с учётом процентов (годы)
  GodObVip := (GodBesProc) + (GodChisProc);

//Общая сумма выплаты с учётом процентов
  ObSum := (VipProcDen) + (StPK);

//Размер выплачиваемого процента в %
  RazVipPric := (StPK / 100) * (ObSum - StPK);


//Вывод результатов

//Время выплаты кредита ьез учёта процентов (месяцы)
  Label2.Caption := IntToStr(MesBesProc);

//Время выплаты кредита ьез учёта процентов (годы)
  Label1.Caption := IntToStr(GodBesProc);

//Выплачиваемые проценты (деньги)
  Label7.Caption := IntToStr(VipProcDen);

//Время выплаты чистых процентов кредита (месяцы)
  Label4.Caption := IntToStr(MesChisProc);

//Время выплаты чистых процентов кредита (годы)
  Label3.Caption := IntToStr(GodChisProc);

//Общее время выплаты кредита с учётом процентов (месяцы)
  Label6.Caption := IntToStr(MesObVip);

//Общее время выплаты кредита с учётом процентов (годы)
  Label5.Caption := IntToStr(GodObVip);

//Общая сумма выплаты с учётом процентов
  Label8.Caption := IntToStr(ObSum);

//Размер выплачиваемого процента в %
  Label9.Caption := IntToStr(RazVipPric);


end;



end.
