unit AboutWin;
interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons;
type
  TAboutFrm = class(TForm)
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Panel2: TPanel;
    Label2: TLabel;
    Edit1: TEdit;
    Label6: TLabel;
    Edit2: TEdit;
    SpeedButton1: TSpeedButton;
    procedure FormClick(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
  public
  end;
var
  AboutFrm: TAboutFrm;
implementation
uses MainWin,ShellApi;
{$R *.DFM}
procedure TAboutFrm.FormClick(Sender: TObject);
begin
  Close;
end;
procedure TAboutFrm.FormPaint(Sender: TObject);
begin
  Canvas.Draw(5,5,MainFrm.OblozImg);
end;
procedure TAboutFrm.SpeedButton1Click(Sender: TObject);
begin
  ShellExecute(Application.Handle,'open',
               'http://www.sekator13.narod.ru',nil,nil,0);
end;
end.
