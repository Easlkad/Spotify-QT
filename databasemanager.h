#ifndef DATABASEMANAGER_H
#define DATABASEMANAGER_H
#include <QObject>

#include <QObject>
#include <QSqlDatabase>

class DatabaseManager : public QObject {
    Q_OBJECT
public:
    explicit DatabaseManager(QObject *parent = nullptr);
    ~DatabaseManager();

    bool initializeDatabase();
    bool createTables();
    QSqlDatabase& getDatabase();

private:
    QSqlDatabase db;
};

#endif // DATABASEMANAGER_H
