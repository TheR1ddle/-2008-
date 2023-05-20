unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs;

type
  TForm1 = class(TForm)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
var
  ellips:HRGN; // область элиипса
  rect:HRGN; // область прямоугольника
  formrgn:HRGN; // текущая область отсечения
  r:integer;
  dc:HDC;
begin
  dc:=GetDC(Form1.GetTopParentHandle);
  GetClipRgn(dc,formrgn);
  // Создание круглой области отсечения
  if Form1.ClientWidth > Form1.ClientHeight then r:=Form1.ClientHeight
  else r:=Form1.ClientWidth;
  ellips:=CreateEllipticRgn(0,0,r,r);
  // Создание области отсечения с размерами окна
  rect:=CreateRectRgn(0,0,Form1.Width,Form1.Height);
  // Создание результирующей области отсечения
  CombineRgn(formrgn,rect,ellips,RGN_XOR);
  // Делаем получившуюся область текущей
  SelectClipRgn(dc,formrgn);
end;

end.
