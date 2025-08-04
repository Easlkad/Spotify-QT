#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "musicplayer.h"
#include "databasemanager.h"
#include "userrepository.h"
int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    MusicPlayer musicPlayer;
    DatabaseManager dbManager;
    dbManager.initializeDatabase();
    engine.rootContext()->setContextProperty("musicPlayer", &musicPlayer);
    engine.rootContext()->setContextProperty("databaseManager", &dbManager);
    UserRepository userRepository;
    engine.rootContext()->setContextProperty("userRepository", &userRepository);

    const QUrl url(QStringLiteral("qrc:/App.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
                         if (!obj && url == objUrl)
                             QCoreApplication::exit(-1);
                     }, Qt::QueuedConnection);

    engine.load(url);

    return app.exec();
}
