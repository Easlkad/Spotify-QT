#ifndef AUTHCLIENT_H
#define AUTHCLIENT_H

#include <QObject>
#include <QNetworkAccessManager>
class AuthClient : public QObject {
    Q_OBJECT
public:
    explicit AuthClient(QObject *parent = nullptr);

    void login(const QString &username, const QString &password);
    void signup(const QString &username, const QString &password, const QString &email);

signals:
    void loginSuccess(const QString &token);
    void loginFailed(const QString &error);
    void signupSuccess();
    void signupFailed(const QString &error);
private slots:
    void onReplyFinished(QNetworkReply *reply);

private:
    QNetworkAccessManager *manager;
    enum class RequestType{
        Login, Signup
    };
    RequestType currentRequest;
};

#endif // AUTHCLIENT_H
