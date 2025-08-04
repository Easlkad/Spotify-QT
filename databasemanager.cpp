#include "databasemanager.h"
#include <QDebug>
#include <QSqlQuery>
#include <QStandardPaths>
#include <QDir>
DatabaseManager::DatabaseManager(QObject *parent) : QObject(parent){

    db = QSqlDatabase::addDatabase("QSQLITE");
    db.setDatabaseName("spotify.db");
    //if(!db.open()) qWarning() << "Database connection failed:" << db.lastError().text();

}

DatabaseManager::~DatabaseManager(){
    if(db.isOpen()) db.close();
}

bool DatabaseManager::initializeDatabase(){

    QString dataPath = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QString dbDir = dataPath + "/Spotify";
    QDir().mkpath(dbDir); // klasör varsa geçer

    QString dbPath = dbDir + "/spotify.db";
    db.setDatabaseName(dbPath);

    if (!db.open()) {
        qWarning() << "Error: Failed to open database:";
        return false;
    }

    return createTables();


}

QSqlDatabase& DatabaseManager::getDatabase(){
    return db;
}


bool DatabaseManager::createTables(){
    QSqlQuery query(db);
    bool success = query.exec(
        "CREATE TABLE IF NOT EXISTS users("
        "id INTEGER PRIMARY KEY AUTOINCREMENT, "
        "username TEXT UNIQUE NOT NULL,"
        "email TEXT NOT NULL,"
        "password TEXT NOT NULL)"
        );
    //if(!success)// qWarning() << "Failed to create users table:" << query.lastError().text();

    return success;
}

