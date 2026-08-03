object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Desafio da Minhoca'
  ClientHeight = 172
  ClientWidth = 325
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 8
    Width = 64
    Height = 13
    Caption = 'Profundidade'
  end
  object Label2: TLabel
    Left = 24
    Top = 53
    Width = 24
    Height = 13
    Caption = 'Sobe'
  end
  object Label3: TLabel
    Left = 24
    Top = 99
    Width = 15
    Height = 13
    Caption = 'Cai'
  end
  object Shape1: TShape
    Left = 208
    Top = 24
    Width = 89
    Height = 117
    Shape = stSquare
  end
  object lblSubiu: TLabel
    Left = 216
    Top = 136
    Width = 78
    Height = 13
    Caption = 'Subiu: x vez(es)'
  end
  object edtProfundidade: TEdit
    Left = 24
    Top = 26
    Width = 121
    Height = 21
    TabOrder = 0
    Text = '20'
  end
  object edtSobe: TEdit
    Left = 24
    Top = 72
    Width = 121
    Height = 21
    TabOrder = 1
    Text = '5'
  end
  object Button1: TButton
    Left = 48
    Top = 147
    Width = 75
    Height = 25
    Caption = 'processa'
    TabOrder = 2
    OnClick = Button1Click
  end
  object edtCai: TEdit
    Left = 24
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 3
    Text = '3'
  end
end
