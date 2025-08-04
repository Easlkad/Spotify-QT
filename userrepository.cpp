#include "userrepository.h"



UserRepository::UserRepository(QObject *parent) :  QObject(parent){

}


void UserRepository::setDatabase(const QSqlDatabase &database){
    db = database;
}

bool UserRepository::addUser(const QString &username,const QString &email, const QString &password){


    QSqlQuery query(db);
    query.prepare("INSERT INTO users(username,email,password ) VALUES(?,?,?)");
    query.addBindValue(username);
    query.addBindValue(email);
    query.addBindValue(password);

    if(!query.exec()){
      //  qWarning() << "addUser failed:" << query.lastError().text();
        return false;
    }
    return true;

}

QVariantMap UserRepository::getUserByUsername(const QString &username){
    QVariantMap user;
    if(!db.open()){
        return user;
    }
    QSqlQuery query(db);
    query.prepare("SELECT * FROM users WHERE username = ?");
    query.addBindValue(username);

    if (query.exec() && query.next()) {
        user["id"] = query.value("id");
        user["username"] = query.value("username");
        user["password"] = query.value("password");
    }
    return user;
}
QList<QVariantMap> UserRepository::getAllUsers()
{
    QList<QVariantMap> users;

    if (!db.isOpen()) {
        qWarning() << "Database is not open!";
        return users;
    }

    QSqlQuery query(db);
    if (query.exec("SELECT * FROM users")) {
        while (query.next()) {
            QVariantMap user;
            user["id"] = query.value("id");
            user["username"] = query.value("username");
            user["password"] = query.value("password");
            users.append(user);
        }
    }
    return users;
}
