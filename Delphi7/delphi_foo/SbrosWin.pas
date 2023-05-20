unit SbrosWin;
interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs;
type
  TSbrosFrm = class(TForm)
    procedure FormCreate(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClick(Sender: TObject);
  private
  public
    SbrosImg:TBitmap;
  end;
var
  SbrosFrm: TSbrosFrm;
implementation
{$R *.DFM}
procedure TSbrosFrm.FormCreate(Sender: TObject);
begin
  SbrosImg:=TBitmap.Create;
end;
procedure TSbrosFrm.FormPaint(Sender: TObject);
begin
  Canvas.Draw(0,0,SbrosImg);
end;
procedure TSbrosFrm.FormDestroy(Sender: TObject);
begin
  SbrosImg.Free;
end;
procedure TSbrosFrm.FormClick(Sender: TObject);
begin
  Close;
end;
end.
