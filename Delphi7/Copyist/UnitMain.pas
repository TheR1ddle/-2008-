unit UnitMain;

{
  Программа предназначена для пересохранения локальных Web-страниц.
После пересохранения они должны распологаться следующим образом:
- главная страница в общем каталоге (там где и была до пересохранения)
- в каталоге с главной страницей подкаталог с её именем без разрешения
- в одноимённом каталоге должны распологаться все вызываемые страницы из
главной, а так же все рисунки нужные для отображения всех пересохранённых
страниц.

    Основной алгоритм работы:
1. Проверяем сохранён ли путь к одноимённому каталогу.
2.  Если не сохранён - определяем, сохраняем и создаём его.
3.  Преданное имя файла - имя главной страницы, её не копируем ни куда.
4.  Если сохранён - переданное имя файла - имя вызываемой из главной страницы.
5.  Перемещаем файл с полученным именем в одноимённый каталог.
6. Ищем в файле тэги имён подгружаемых файлов и вызываемых локальных страниц.
7. Если нашли нужный тэг - определяем это локальная или Web-ссылка.
8.  Если это Web-ссылка - то переходим на пункт 6.
9.  Если это локальная ссылка - действуем в зависимости от типа.
10. Если это рисунок - загружаем его в оперативную память.
11. Если есть другие рисунки в оперативной памяти, то сравниваем текущий с ними
и удаляем если такой жу уже существует, запоминаем имя рисунка.
12. Запоминаем в таблице имя файла рисунка, имя файла страницы, позицию в файле
страницы куда нужно вставить имя файла рисунка и старое имя файла рисунка.
13. Удаляем имя файла рисунка из файла теущей страницы.
14. Если это страница - вызываем сами себя передавая в параметр имя этой
страницы.
15.Если конец файла и мы обрабатывали вызываемую из главной страницу, то выход.
16.Если конец файла и мы обрабатывали главную страницу, то сохраняем все рисунки
из оперативной памяти в одноимённый каталог, удаляем оригиналы рисунков,
освобождаем оперативную память и выходим.

    Испоьзуемые глобальные переменные:
- таблица имён рисунков;
- таблица побитовых копий файлов рисунков;
- строка с именем одноимённого каталога;
}

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls;

type
  TForm1 = class(TForm)
    ListBox1: TListBox;
    Button1: TButton;
    Button2: TButton;
    Animate1: TAnimate;
    OpenDialog1: TOpenDialog;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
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

procedure TForm1.FormActivate(Sender: TObject);
var
  i:byte;
begin
  for i:=0 to 63 do
  begin
    Form1.AlphaBlendValue:=i*4+3;
    Application.ProcessMessages;
  end;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
var
  i:byte;
begin
  for i:=63 downto 0 do
  begin
    Form1.AlphaBlendValue:=i*4+3;
    Application.ProcessMessages;
  end;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  Form1.FormResize(Sender);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  ListBox1.Width:=Form1.Width-3;
  ListBox1.Height:=Form1.Height-3;
  Animate1.Left:=(Form1.Width-Animate1.Width) div 2;
  Button1.Left:=(Animate1.Left-Button1.Width) div 2;
  Button2.Left:=Form1.Width-Button1.Left-Button2.Width-6;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  if OpenDialog1.Execute then ListBox1.Items:=OpenDialog1.Files;
end;

end.
