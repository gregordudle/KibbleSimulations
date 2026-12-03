model triangular_pos "triangular_pos"
  Modelica.Mechanics.Translational.Interfaces.Flange_a x_a annotation(
    Placement(transformation(origin = {68, 0}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {68, 0}, extent = {{-10, -10}, {10, 10}})));

  parameter Real period    = 25    "Period of the triangular wave";
  parameter Real amplitude = 0.004 "Half peak-to-peak amplitude";
  parameter Real offset    = 0.0  "Offset w.r.t. coil centre height";

  // Noise parameters
  parameter Real sigma_pos = 0.00005    "RMS position noise [m] (0 = ideal)";
  parameter Real T_sample  = 1e-3 "Sample period of noise generator [s]";
  parameter Real f_cut     = 0.1  "Low-pass cutoff of noise [Hz]";
  parameter Integer seed   = 1    "Local seed (vary for Monte Carlo)";

  final parameter Real velocity = 4*amplitude/period;

  Modelica.Blocks.Noise.NormalNoise posNoise(
    samplePeriod = T_sample, mu = 0, sigma = sigma_pos,
    useAutomaticLocalSeed = false, fixedLocalSeed = seed,
    enableNoise = sigma_pos > 0);

  Modelica.Blocks.Continuous.FirstOrder lowPass(
    T = 1/(2*Modelica.Constants.pi*f_cut),
    initType = Modelica.Blocks.Types.Init.SteadyState);

protected
  Real phase;
  Real s_ideal;
equation
  phase = mod(time, period);
  if phase < period/2 then
    s_ideal = velocity*phase - amplitude + offset;
  else
    s_ideal = -velocity*(phase - period/2) + amplitude + offset;
  end if;

  connect(posNoise.y, lowPass.u);
  x_a.s = s_ideal + lowPass.y;



  annotation(
    uses(Modelica(version = "4.0.0")),
    Diagram(graphics = {Rectangle(extent = {{-68, 60}, {68, -60}}), Line(origin = {0, 9.6465}, points = {{-60, -9.64645}, {-60, -9.64645}, {-40, 10.3536}, {-20, -9.64645}, {0, 10.3536}, {20, -9.64645}, {40, 10.3536}, {60, -9.64645}, {60, -9.64645}}), Text(origin = {4, 78}, extent = {{-46, 12}, {46, -12}}, textString = "%name")}),
    Icon(graphics = {Rectangle(extent = {{-68, 60}, {68, -60}}), Line(origin = {0, 9.64645}, points = {{-60, -9.64645}, {-60, -9.64645}, {-40, 10.3536}, {-20, -9.64645}, {0, 10.3536}, {20, -9.64645}, {40, 10.3536}, {60, -9.64645}, {60, -9.64645}}), Text(origin = {0, 82}, textColor = {0, 0, 255}, extent = {{-54, 12}, {54, -12}}, textString = "%name")}),
  Documentation(info = "<html><head></head><body></body></html>"));
end triangular_pos;




