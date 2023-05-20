program Duraki;
uses
  Forms,
  MainWin in 'MainWin.pas' {MainFrm},
  AboutWin in 'AboutWin.pas' {AboutFrm},
  SbrosWin in 'SbrosWin.pas' {SbrosFrm};

{$R *.RES}
begin
  Application.Initialize;
  Application.Title := 'Дураки ver.2';
  Application.CreateForm(TMainFrm, MainFrm);
  Application.Run;
end.
