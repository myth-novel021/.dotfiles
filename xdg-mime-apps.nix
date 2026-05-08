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

      "image/apng" = ["qimgv.desktop"];
      "image/avif" = ["qimgv.desktop"];
      "image/bmp" = ["qimgv.desktop"];
      "image/emf" = ["qimgv.desktop"];
      "image/gif" = ["qimgv.desktop"];
      "image/heif" = ["qimgv.desktop"];
      "image/jp2" = ["qimgv.desktop"];
      "image/jpeg" = ["qimgv.desktop"];
      "image/jpm" = ["qimgv.desktop"];
      "image/jpx" = ["qimgv.desktop"];
      "image/png" = ["qimgv.desktop"];
      "image/qoi" = ["qimgv.desktop"];
      "image/svg+xml" = ["qimgv.desktop"];
      "image/svg+xml-compressed" = ["qimgv.desktop"];
      "image/tiff" = ["qimgv.desktop"];
      "image/webp" = ["qimgv.desktop"];
      "image/wmf" = ["qimgv.desktop"];

      "video/3gpp" = ["org.kde.haruna.desktop"];
      "video/3gpp2" = ["org.kde.haruna.desktop"];
      "video/mp2t" = ["org.kde.haruna.desktop"];
      "video/mp4" = ["org.kde.haruna.desktop"];
      "video/ogg" = ["org.kde.haruna.desktop"];
      "video/vnd.avi" = ["org.kde.haruna.desktop"];
      "video/mpeg" = ["org.kde.haruna.desktop"];
      "video/vnd.youtube.yt" = ["org.kde.haruna.desktop"];
      "video/webm" = ["org.kde.haruna.desktop"];
      "video/x-mjpeg" = ["org.kde.haruna.desktop"];
    };
  };
}
