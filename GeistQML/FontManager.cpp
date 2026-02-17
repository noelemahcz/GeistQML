#include "FontManager.h"

#include <QDebug>
#include <QDirListing>
#include <QFontDatabase>
#include <QGuiApplication>
#include <QString>
#include <QStringList>


static auto loadFont(QString const& family) -> QString {
  using F = QDirListing::IteratorFlag;

  // Retrieve system font as fallback, `static` ensures this is only fetched once.
  static QString const kFallback = QGuiApplication::font().family();

  // Assumption: Fonts are stored in subdirectories matching their family names.
  // e.g., "qrc:/.../fonts/Inter/" contains "Inter-Bold.ttf", "Inter-Regular.ttf", etc.
  QString const searchPath = ":/qt/qml/GeistQML/fonts/" + family;

  bool hasFiles = false;

  for (auto const& entry : QDirListing{searchPath, {"*.ttf", "*.otf"}, F::Recursive | F::FilesOnly}) {
    hasFiles = true;

    QString const filePath = entry.filePath();
    QString const fileName = entry.fileName();

    int const fontId = QFontDatabase::addApplicationFont(filePath);
    if (fontId == -1) {
      qWarning().noquote() << "[FontManager] Failed to load font file:" << filePath;
      continue;
    }

    QStringList const families = QFontDatabase::applicationFontFamilies(fontId);
    qDebug().noquote() << "[FontManager] Loaded:" << fileName.leftJustified(30)
                       << "-> Detected Family:" << families.join(", ");
  }

  if (!hasFiles) {
    qWarning().noquote() << "[FontManager] No font files found in:" << searchPath;
  }

  // Check if the `family` (e.g., "Inter") is now available in the database.
  // NOTE: This requires the folder name to strictly match the font's internal metadata family name.
  if (QFontDatabase::hasFamily(family)) {
    qDebug().noquote() << "[FontManager] Family" << family << "successfully registered.";
    return family;
  }

  qWarning().noquote() << "[FontManager] Family" << family
                       << "verification failed. Falling back to system font:" << kFallback;
  return kFallback;
}


FontManager::FontManager(QObject* parent) : QObject(parent) {
  qDebug() << "\n[FontManager] Starting font initialization...";

  inter_ = loadFont("Inter");
  geist_ = loadFont("Geist");

  qDebug() << "[FontManager] Font initialization completed.\n";
}
