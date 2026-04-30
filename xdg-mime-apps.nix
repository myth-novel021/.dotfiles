{ pkgs, ...}:

{
  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "text/html" = ["brave-browser.desktop"];
      "x-scheme-handler/http" = ["brave-browser.desktop"];
      "x-scheme-handler/https" = ["brave-browser.desktop"];
      "x-scheme-handler/about" = ["brave-browser.desktop"];
      "x-scheme-handler/unknown" = ["brave-browser.desktop"];
      "x-scheme-handler/settings" = ["io.elementary.settings.desktop"];
      "inode/directory" = ["yazi.desktop"];
      "application/pdf" = ["brave-browser.desktop"];
      "image" = ["qimgv.desktop"];
    };
  };
}
