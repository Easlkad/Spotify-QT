import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Window
import QtQuick.Controls.Material 2.15
ApplicationWindow {
    id:window
    visible: true
    width: 800
    height: 600
    title: qstr("Spotify Clone")

    property bool isLoggedIn: false
    property string currentUser: ""

    //StackView for navigation
    StackView{
        id: stackView
        anchors.fill: parent

        //starts with login Page
        initialItem: loginPage

        pushEnter: Transition{
            PropertyAnimation{
                property: "x"
                from: stackView.width
                to: 0
                duration: 300
                easing.type: Easing.OutCubic

            }
        }

        pushExit: Transition{
            PropertyAnimation{
                property: "x"
                from: 0
                to: -stackView.width
                duration: 300
                easing.type: Easing.OutCubic
            }
        }

        popEnter: Transition {
                    PropertyAnimation {
                        property: "x"
                        from: -stackView.width
                        to: 0
                        duration: 300
                        easing.type: Easing.OutCubic
                    }
                }

        popExit: Transition {
             PropertyAnimation {
                property: "x"
                from: 0
                to: stackView.width
                duration: 300
                easing.type: Easing.OutCubic
            }
        }
        Component {
                    id: loginPage
                    Login {
                        onLoginSuccessful: {
                            currentUser = username
                            isLoggedIn = true
                            stackView.push(mainPage)
                        }
                        onNavigateToRegister: {
                            stackView.push(registerPage)
                        }
                    }
                }
        Component {
                id: registerPage
                Register {
                    onRegistrationSuccessful: function(username) {
                        window.isLoggedIn = true
                        window.currentUser = username
                        stackView.push(loginPage)
                    }

                    onNavigateToLogin: {
                        stackView.push(loginPage)
                    }
                }
            }

        Component{
            id: mainPage
            Main{

            }
        }

}
}
