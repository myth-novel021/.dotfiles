{ pkgs, ...}:

{
  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "text/html" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/http" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/https" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/about" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/unknown" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/settings" = ["io.elementary.settings.desktop"];
      "inode/directory" = ["yazi.desktop"];
      "application/pdf" = ["vivaldi-stable.desktop"];
    };
  };
}
