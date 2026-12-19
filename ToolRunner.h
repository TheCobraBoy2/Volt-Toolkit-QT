#pragma once
#include <QObject>
#include <QtQml/qqmlregistration.h>

class ToolRunner : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON
public:
    explicit ToolRunner(QObject *parent = nullptr) : QObject(parent) {}

    Q_INVOKABLE void run(const QString &toolId);

signals:
    void finished(const QString &toolId, bool ok, const QString &message);
};