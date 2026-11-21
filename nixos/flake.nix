{
  inputs = {
    bcl.url = "github:becloudless/becloudless?dir=nixos&ref=develop";
  };

  outputs = inputs: inputs.bcl.mkFlake {
    inherit inputs;
    src = ./.;
  };
}
