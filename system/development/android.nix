{ username, pkgs, ... }:
let
  sdk =
    (pkgs.androidenv.composeAndroidPackages {
      platformVersions = [ "37.2" ];
      includeEmulator = true;
      includeSystemImages = true;
      systemImageTypes = [ "google_apis_ps16k" ];
      abiVersions = [ "x86_64" ];
    }).androidsdk;
in
{
  nixpkgs.config.android_sdk.accept_license = true;

  users.users.${username}.extraGroups = [ "kvm" ];

  environment.systemPackages = [ sdk ];

  environment.sessionVariables = {
    ANDROID_HOME = "${sdk}/libexec/android-sdk";
    ANDROID_AVD_HOME = "/home/${username}/.android/avd";
  };
}
