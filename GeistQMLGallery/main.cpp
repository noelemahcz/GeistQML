#include <QtGui/QGuiApplication>
#include <QtQml/QQmlApplicationEngine>
#include <QtQml/QQmlExtensionPlugin>


Q_IMPORT_QML_PLUGIN(GeistQMLPlugin)


auto main(int argc, char* argv[]) -> int {
  QGuiApplication const app{argc, argv};

  QQmlApplicationEngine engine;

  QObject::connect(
      &engine, &QQmlApplicationEngine::objectCreationFailed, &app, []() { QCoreApplication::exit(-1); },
      Qt::QueuedConnection);

  engine.loadFromModule("GeistQMLGallery", "Main");

  return QGuiApplication::exec();
}
