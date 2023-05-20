unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TMainForm = class(TForm)
    MyFirstButton: TButton;
    Label1: TLabel;
    Label2: TLabel;
    EnableCheckBox: TCheckBox;
    procedure MyFirstButtonClick(Sender: TObject);
    procedure MyFirstButtonMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure EnableCheckBoxClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

procedure TMainForm.MyFirstButtonClick(Sender: TObject);
begin
close;
end;

procedure TMainForm.MyFirstButtonMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
  index: integer;
begin
  index:=random(4); // Генерируем случайное число от 0 до 3

  case index of     // В зависимости от получившегося числа перемещаем кнопку
    0: MyFirstButton.Left:=MyFirstButton.Left+MyFirstButton.Width;
    1: MyFirstButton.Left:=MyFirstButton.Left-MyFirstButton.Width;
    2: MyFirstButton.Top:=MyFirstButton.Top+MyFirstButton.Height;
    3: MyFirstButton.Top:=MyFirstButton.Top-MyFirstButton.Height;
  end;
     // Если кнопка выходит за пределы окна - исправляем ситуацию
  if MyFirstButton.Left<0 then MyFirstButton.Left:=0;

  if (MyFirstButton.Left+MyFirstButton.Width)>MainForm.Width then
    MyFirstButton.Left:=MainForm.Width-MyFirstButton.Width;

  if MyFirstButton.Top<0 then MyFirstButton.Top:=0;

  if (MyFirstButton.Top+MyFirstButton.Height)>MainForm.Height then
    MyFirstButton.Top:=MainForm.Height-MyFirstButton.Height;
end;

procedure TMainForm.EnableCheckBoxClick(Sender: TObject);
begin
  MyFirstButton.Enabled:=not EnableCheckBox.Checked;
end;

end.
