unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, System.UITypes;

type
  TForm1 = class(TForm)
    edtProfundidade: TEdit;
    edtSobe: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Shape1: TShape;
    lblSubiu: TLabel;
    Button1: TButton;
    edtCai: TEdit;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    var profundidade, profundidadeOriginal, subiu, sobe, cai: integer; timer:TTimer;
    procedure pSobe;
    procedure pCai;
    procedure pSetColor;
    procedure habilitadesabilita;
    procedure timertimer(sender: tobject);
    function condicoes():boolean;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  timer := TTimer.Create(self);
  timer.Interval := 1000;
  timer.OnTimer := timertimer;

  trystrtoint(edtSobe.Text, sobe);
  trystrtoint(edtCai.Text, cai);
  trystrtoint(edtProfundidade.Text, profundidade);
  profundidadeOriginal := profundidade;

  if condicoes() then
  begin
    habilitadesabilita();
    subiu := 0;
    lblSubiu.Caption := 'Subiu: x vez(es)';
    pSetColor();
    timer.Enabled := true;
  end;
end;

function TForm1.condicoes(): boolean;
begin
  Result := true;
  if cai > profundidadeOriginal then
  begin
    Result := false;
    messagedlg('Não é possível cair mais que a profundidade', mtwarning,[mbok],0);
    exit;
  end;

  if cai > sobe then
  begin
    Result := false;
    messagedlg('Não é possível cair mais que se sobe', mtwarning,[mbok],0);
    exit;
  end;
end;

procedure TForm1.habilitadesabilita;
begin
  button1.Enabled := not button1.Enabled;
  edtProfundidade.Enabled := not edtProfundidade.Enabled;
  edtSobe.Enabled := not edtSobe.Enabled;
  edtCai.Enabled := not edtCai.Enabled;
end;

procedure TForm1.pCai();
begin
  profundidade := profundidade + cai;
  pSetColor();
end;

procedure TForm1.pSetColor;
begin
  if subiu = 0 then
    shape1.Brush.Color := clWhite
  else if profundidade <= 0 then
    shape1.Brush.Color := clGreen
  else if profundidade < (profundidadeOriginal/2) then
    shape1.Brush.Color := clYellow;
  shape1.Repaint;
end;

procedure TForm1.pSobe();
begin
  profundidade := profundidade - sobe;
  subiu := subiu + 1;
  lblSubiu.Caption := 'Subiu: '+inttostr(subiu)+' vez(es)';
  pSetColor();
end;

procedure TForm1.timertimer(sender: tobject);
begin
  if profundidade > 0 then
  begin
    pSobe();
    if profundidade > 0 then
      pCai();
  end else begin
    timer.Enabled := false;
    habilitadesabilita();
  end;
end;

end.
