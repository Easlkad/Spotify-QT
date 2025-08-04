#ifndef USERREPOSITORY_H
#define USERREPOSITORY_H

#include <QObject>
#include <QSqlDatabase>
#include <QSqlQuery>
class UserRepository : public QObject{
    Q_OBJECT
public:
    explicit UserRepository(QObject *parent = nullptr);

    void setDatabase(const QSqlDatabase &database);
    Q_INVOKABLE bool addUser(const QString& username, const QString &password, const QString &email);
    QVariantMap getUserByUsername(const QString &username);
    QList<QVariantMap> getAllUsers();

private:
    QSqlDatabase db;
};

#endif // USERREPOSITORY_H
