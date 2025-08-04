#include "authclient.h"
#include <QNetworkRequest>
#include <QNetworkReply>
#include <QJsonDocument>
#include <QJsonObject>
#include <QDebug>
AuthClient::AuthClient(QObject *parent ) :QObject(parent){
    manager = new QNetworkAccessManager(this);
    connect(manager,&QNetworkAccessManager::finished,this,&AuthClient::onReplyFinished);


}


void AuthClient::login(const QString &username,const QString &password){
    currentRequest = RequestType::Login;
    QUrl url("http://localhost:8080/login");
    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::ContentTypeHeader,"application/json");

    QJsonObject json;
    json["username"] = username;
    json["password"] = password;

    QJsonDocument doc(json);
    QByteArray data = doc.toJson();
    manager->post(request,data);
}

void AuthClient::signup(const QString &username,const QString &password,const QString &email){
    currentRequest = RequestType::Signup;
    QUrl url("http://localhost:8080/signup");
    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::ContentTypeHeader,"application/json");

    QJsonObject json;
    json["username"] = username;
    json["password"] = password;
    json["email"] = email;
    QJsonDocument doc(json);
    QByteArray data = doc.toJson();
    manager->post(request,data);

}

void AuthClient::onReplyFinished(QNetworkReply *reply){
    QByteArray response_data = reply->readAll();
    QJsonDocument jsonDoc = QJsonDocument::fromJson(response_data);
    QJsonObject jsonObj = jsonDoc.object();

    if(reply->error() == QNetworkReply::NoError){
        if(currentRequest == RequestType::Login){
            QString token = jsonObj["token"].toString();
            emit loginSuccess(token);
        }else if(currentRequest == RequestType::Signup){
            emit signupSuccess();
        }
    }else{
        QString errorMessage = jsonObj.contains("error") ? jsonObj["error"].toString() : reply->errorString();
        if(currentRequest == RequestType::Login){
            emit loginFailed(errorMessage);
        }else if(currentRequest == RequestType::Signup){
            emit signupFailed(errorMessage);
        }
    }


    reply->deleteLater();








}
