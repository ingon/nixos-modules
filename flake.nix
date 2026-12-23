{
  description = "Reusable NixOS and Home Manager modules";

  outputs = { self }: {
    homeModules.default = ./home;
  };
}
