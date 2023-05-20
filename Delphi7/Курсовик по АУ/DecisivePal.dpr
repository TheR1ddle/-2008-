program DecisivePal;

uses
  Forms,
  MainWindow in 'MainWindow.pas' {Form1},
  FrameG in 'FrameG.pas' {Frame1: TFrame},
  RezWindow in 'RezWindow.pas' {Form2};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
