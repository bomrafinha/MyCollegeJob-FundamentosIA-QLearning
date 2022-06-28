program QLearning;

uses
  System.StartUpCopy,
  FMX.Forms,
  U_Main in '..\src\view\U_Main.pas' {MainView},
  U_States in '..\src\dto\U_States.pas',
  U_Actions in '..\src\dto\U_Actions.pas',
  U_Learning in '..\src\methods\U_Learning.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
