unit MainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Math, ExtCtrls, Buttons, Grids, DirOutln, Tabs, Menus,
  Unit2;

type
  TForm1 = class(TForm)
    StaticText1: TStaticText;
    OpenDialog1: TOpenDialog;
    GroupBox1: TGroupBox;
    FileButton: TButton;
    GroupBox2: TGroupBox;
    CatalogButton: TButton;
    StartButton: TButton;
    ExitButton: TButton;
    FileEdit: TEdit;
    CatalogEdit: TEdit;
    procedure FormPaint(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure StaticText1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure StaticText1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ExitButtonClick(Sender: TObject);
    procedure GroupBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupBox1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupBox2MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FileButtonClick(Sender: TObject);
    procedure CatalogButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  // Координаты где была нажата кнопка мыши
  mX, mY: Integer;
  // Признак нажатия левой кнопки мыши (идёт процесс перетаскивания)
  P: boolean = false;
  // Признак успешности запуска диолога "Save"
  OnInclude: boolean = false;

implementation

{$R *.dfm}

procedure TForm1.MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    mX := X;
    mY := Y;
    P := true;
  end;
end;

procedure TForm1.MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
begin
  if (Button = mbLeft)and P then
  begin
    P := false;
    if mX < X then Form1.Left := Form1.Left + (X - mX) else
    if X < mX then Form1.Left := Form1.Left - (mX - X);
    if mY < Y then Form1.Top := Form1.Top + (Y - mY) else
    if Y < mY then Form1.Top := Form1.Top - (mY - Y);
    end;
end;

procedure TForm1.FormPaint(Sender: TObject);
begin
  Form1.Canvas.Ellipse(0,0,Form1.ClientWidth,Form1.ClientHeight);
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  Form1.Close;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  Form1.Canvas.Brush.Color := clBtnFace;
  Application.Title := 'Тра-Ля-Ля';
end;

procedure TForm1.FormMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  MouseDown(Sender,Button,Shift,X,Y);
end;

procedure TForm1.FormMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  MouseUp(Sender,Button,Shift,X,Y);
end;

procedure TForm1.StaticText1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  MouseDown(Sender,Button,Shift,X,Y);
end;

procedure TForm1.StaticText1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  MouseUp(Sender,Button,Shift,X,Y);
end;

procedure TForm1.ExitButtonClick(Sender: TObject);
begin
  Form1.Close;
end;

procedure TForm1.GroupBox1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  MouseDown(Sender,Button,Shift,X,Y);
end;

procedure TForm1.GroupBox1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  MouseUp(Sender,Button,Shift,X,Y);
end;

procedure TForm1.GroupBox2MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  MouseDown(Sender,Button,Shift,X,Y);
end;

procedure TForm1.GroupBox2MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  MouseUp(Sender,Button,Shift,X,Y);
end;

procedure TForm1.FileButtonClick(Sender: TObject);
begin
  if OpenDialog1.Execute then
  FileEdit.Text := OpenDialog1.FileName;
end;

procedure TForm1.CatalogButtonClick(Sender: TObject);
begin
  Application.CreateForm(TForm2, Form2);
  Form2.Parent := Form1;
end;

end.
