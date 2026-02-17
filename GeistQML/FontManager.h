#pragma once


#include <QObject>

#include <QQmlEngine>


class FontManager : public QObject {
  Q_OBJECT
  QML_SINGLETON
  QML_ELEMENT

  Q_PROPERTY(QString inter READ inter CONSTANT)
  Q_PROPERTY(QString geist READ geist CONSTANT)

public:
  explicit FontManager(QObject* parent = nullptr);

  [[nodiscard]] auto inter() const -> QString { return inter_; }
  [[nodiscard]] auto geist() const -> QString { return geist_; }

private:
  QString inter_;
  QString geist_;
};
