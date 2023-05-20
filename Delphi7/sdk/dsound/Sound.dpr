program Sound;

uses
  Forms,
  main in 'main.pas' {Form1},
  lowfunc in 'lowfunc.pas',
  wavread in 'wavread.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
