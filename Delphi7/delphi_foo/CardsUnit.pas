unit CardsUnit;
interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls;
var
  CardH,CardW,CardR:integer;
  AllCardBm:TBitmap;
  CardBm:TBitmap;
const
  CardCount=9;
type
  TCardImg = class(TButton)
  private
    IsFocused:boolean;
    Canvas:TCanvas;
    procedure CNDrawItem(var Msg:TWMDrawItem);message cn_DrawItem;
    procedure WMLButtonDblClk(var Message:TWMLButtonDblClk);message wm_LButtonDblClk;
  protected
    procedure CreateWnd;override;
    procedure CreateParams(var Params:TCreateParams);override;
    procedure SetButtonStyle(ADefault:boolean);override;
  public
    Nomer:byte;
    constructor Create(AOwner:TComponent);override;
    destructor Destroy;override;
    procedure RefreshRgn;
  end;
procedure DrawCard(x,y:integer;CardNo:byte;Canvas:TCanvas);
implementation
procedure DrawCard(x,y:integer;CardNo:byte;Canvas:TCanvas);
var
  i,j:byte;
begin
  i:=CardNo mod 4; j:=(CardNo-1) div 4;
  CardBm.Canvas.CopyRect(Rect(0,0,CardW,CardH),AllCardBm.Canvas,
                         Rect(j*CardW,i*CardH,(j+1)*CardW,(i+1)*CardH));
  Canvas.Draw(x,y,CardBm);
end;
procedure TCardImg.CNDrawItem(var Msg: TWMDrawItem);
begin
  Canvas.Handle:=Msg.DrawItemStruct^.hDC;
  DrawCard(0,0,Nomer,Canvas);
  if Focused then Canvas.DrawFocusRect(Rect(3,3,CardW-3,CardH-3));
end;
constructor TCardImg.Create(AOwner: TComponent);
begin
  inherited;
  Canvas:=TCanvas.Create;
end;
procedure TCardImg.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do Style:=Style or BS_OWNERDRAW;
end;
procedure TCardImg.CreateWnd;
begin
  inherited;
  RefreshRgn;
end;
destructor TCardImg.Destroy;
begin
  inherited;
  Canvas.Free;
end;
procedure TCardImg.RefreshRgn;
var
  CardRgn:THandle;
begin
  SetBounds(Left,Top,CardW,CardH);
  CardRgn:=CreateRoundRectRgn(0,-1,CardW+1,CardH+1,CardR,CardR);
  SetWindowRgn(Handle,CardRgn,true);
end;
procedure TCardImg.SetButtonStyle(ADefault: boolean);
begin
  if ADefault<>IsFocused then
  begin
    IsFocused:=ADefault;
    Invalidate;
  end;
end;
procedure TCardImg.WMLButtonDblClk(var Message: TWMLButtonDblClk);
begin
  Perform(WM_LBUTTONDOWN,Message.Keys,LongInt(Message.Pos));
end;
end.
