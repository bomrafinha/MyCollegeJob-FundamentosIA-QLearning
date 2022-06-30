unit U_Main;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.Layouts, FMX.Effects, U_Learning, FMX.Controls.Presentation, FMX.StdCtrls,
  System.Rtti, FMX.Grid.Style, FMX.Grid, FMX.ScrollBox, System.ImageList,
  FMX.ImgList;

type
  TMainView = class(TForm)
    lHearder: TLayout;
    R69: TRectangle;
    R80: TRectangle;
    R67: TRectangle;
    R54: TRectangle;
    R41: TRectangle;
    R28: TRectangle;
    R18: TRectangle;
    R19: TRectangle;
    R20: TRectangle;
    R70: TRectangle;
    R71: TRectangle;
    R72: TRectangle;
    R73: TRectangle;
    R74: TRectangle;
    R75: TRectangle;
    R76: TRectangle;
    R77: TRectangle;
    R78: TRectangle;
    R79: TRectangle;
    R57: TRectangle;
    R58: TRectangle;
    R59: TRectangle;
    R60: TRectangle;
    R61: TRectangle;
    R62: TRectangle;
    R63: TRectangle;
    R64: TRectangle;
    R65: TRectangle;
    R66: TRectangle;
    R68: TRectangle;
    R45: TRectangle;
    R46: TRectangle;
    R47: TRectangle;
    R48: TRectangle;
    R49: TRectangle;
    R50: TRectangle;
    R51: TRectangle;
    R52: TRectangle;
    R53: TRectangle;
    R55: TRectangle;
    R56: TRectangle;
    R33: TRectangle;
    R34: TRectangle;
    R35: TRectangle;
    R36: TRectangle;
    R37: TRectangle;
    R38: TRectangle;
    R39: TRectangle;
    R40: TRectangle;
    R42: TRectangle;
    R43: TRectangle;
    R44: TRectangle;
    R21: TRectangle;
    R22: TRectangle;
    R23: TRectangle;
    R24: TRectangle;
    R25: TRectangle;
    R26: TRectangle;
    R27: TRectangle;
    R29: TRectangle;
    R30: TRectangle;
    R31: TRectangle;
    R32: TRectangle;
    R17: TRectangle;
    flBoard: TFlowLayout;
    R13: TRectangle;
    R14: TRectangle;
    R15: TRectangle;
    R16: TRectangle;
    R09: TRectangle;
    R10: TRectangle;
    R11: TRectangle;
    R12: TRectangle;
    R05: TRectangle;
    R06: TRectangle;
    R07: TRectangle;
    R08: TRectangle;
    R01: TRectangle;
    R02: TRectangle;
    R03: TRectangle;
    R04: TRectangle;
    ShadowEffect1: TShadowEffect;
    sStepByStep: TSwitch;
    tbSpeed: TTrackBar;
    lTableActions: TLayout;
    sgTableActions: TStringGrid;
    scColumnState: TStringColumn;
    scColumnLeft: TStringColumn;
    scColumnRigth: TStringColumn;
    scColumnDown: TStringColumn;
    scColumnUp: TStringColumn;
    ShadowEffect4: TShadowEffect;
    lInformations: TLayout;
    rInformations: TRectangle;
    ShadowEffect5: TShadowEffect;
    tEpisodes: TText;
    tRandomMoves: TText;
    tNonRandomMoves: TText;
    tMoves: TText;
    sStartStop: TSwitch;
    Text1: TText;
    Text2: TText;
    Text3: TText;
    ShadowEffect2: TShadowEffect;
    tEnd: TText;
    ShadowEffect3: TShadowEffect;
    procedure FormShow(Sender: TObject);
  private
    var
      fLearning : TLearning;

  public
    { Public declarations }
  end;

var
  MainView: TMainView;

implementation

{$R *.fmx}

procedure TMainView.FormShow(Sender: TObject);
begin
  fLearning := TLearning.Create(Self);

end;

end.
