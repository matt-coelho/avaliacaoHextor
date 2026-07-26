unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    edtProfundidade: TEdit;
    edtSobe: TEdit;
    edtCai: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Shape1: TShape;
    lblSubiu: TLabel;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    var profundidade, subiu: integer;
    procedure pSobe(sobe:integer);
    procedure pCai(cai: integer);
    procedure pSetColor;
    procedure pr(sobe, cai:integer);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var sobe, cai: integer;
begin
  subiu := 0;
  sobe := strtoint(edtSobe.Text);
  cai := strtoint(edtCai.Text);
  profundidade := strtoint(edtProfundidade.Text);

  button1.Enabled := false;

  pr(sobe, cai);
end;

procedure TForm1.pCai(cai: integer);
begin
  profundidade := profundidade + cai;
  Sleep(1000);
end;

procedure TForm1.pr(sobe, cai: integer);
begin
  pSetColor();
  if profundidade > 0 then
  begin
    pSobe(sobe);
    pCai(cai);
    pr(sobe, cai);
  end;
  button1.Enabled := true;
end;

procedure TForm1.pSetColor;
begin
  if subiu = 0 then
    shape1.Brush.Color := clWhite
  else if profundidade <= 0 then
    shape1.Brush.Color := clGreen
  else if profundidade < (StrToInt(edtProfundidade.Text)/2) then
    shape1.Brush.Color := clYellow;
  Application.ProcessMessages;
end;

procedure TForm1.pSobe(sobe: integer);
begin
  profundidade := profundidade - sobe;
  subiu := subiu + 1;
  lblSubiu.Caption := 'Subiu: '+inttostr(subiu)+' vezes';
end;

end.
