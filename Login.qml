import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Page {
    id: loginPage

    // Signals for navigation
    signal loginSuccessful(string username)
    signal navigateToRegister()

    property color primaryColor: "#1DB954"
    property color backgroundColor: "#121212"
    property color surfaceColor: "#181818"
    property color textColor: "#FFFFFF"
    property color secondaryTextColor: "#B3B3B3"
    Rectangle {
        anchors.fill: parent
        color: "#764ba2"
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#667eea" }
            GradientStop { position: 1.0; color: "#764ba2" }
        }

        // Main content container
        Rectangle {
            id: loginContainer
            width: 400
            height: 500
            anchors.centerIn: parent
            color: surfaceColor
            radius: 20


            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 40
                spacing: 20

                // Logo/Title
                Text {
                    text: "Welcome Back"
                    font.pixelSize: 32
                    font.bold: true
                    color: primaryColor
                    Layout.alignment: Qt.AlignHCenter
                }

                Text {
                    text: "Please sign in to your account"
                    font.pixelSize: 16
                    color: "#666666"
                    Layout.alignment: Qt.AlignHCenter
                }

                Item { height: 20 } // Spacer

                // Username field
                ColumnLayout {
                    spacing: 8
                    Layout.fillWidth: true

                    Text {
                        text: "Username"
                        font.pixelSize: 14
                        font.bold: true
                        color: primaryColor
                    }

                    TextField {
                        id: usernameField
                        Layout.fillWidth: true
                        placeholderText: "Enter your username"
                        font.pixelSize: 14
                        padding: 12

                        background: Rectangle {
                            //color: "#f8f9fa"
                            color: secondaryTextColor
                            border.color: usernameField.activeFocus ? "#667eea" : "#e9ecef"
                            border.width: 2
                            radius: 8
                        }

                        Keys.onReturnPressed: passwordField.forceActiveFocus()
                    }
                }

                // Password field
                ColumnLayout {
                    spacing: 8
                    Layout.fillWidth: true

                    Text {
                        text: "Password"
                        font.pixelSize: 14
                        font.bold: true
                        color: primaryColor
                    }

                    TextField {
                        id: passwordField
                        Layout.fillWidth: true
                        placeholderText: "Enter your password"
                        echoMode: TextInput.Password
                        font.pixelSize: 14
                        padding: 12

                        background: Rectangle {
                            color: secondaryTextColor
                            border.color: passwordField.activeFocus ? "#667eea" : "#e9ecef"
                            border.width: 2
                            radius: 8
                        }

                        Keys.onReturnPressed: loginButton.clicked()
                    }
                }

                // Error message
                Text {
                    id: errorMessage
                    text: ""
                    color: "#dc3545"
                    font.pixelSize: 12
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                    visible: text !== ""
                }

                Item { height: 10 } // Spacer

                // Login button
                Button {
                    id: loginButton
                    text: "Sign In"
                    Layout.fillWidth: true
                    Layout.preferredHeight: 48
                    font.pixelSize: 16
                    font.bold: true

                    background: Rectangle {
                        color: loginButton.pressed ? "#5a6fd8" : (loginButton.hovered ? "#7c8ee6" : "#667eea")
                        radius: 8

                        Behavior on color {
                            ColorAnimation { duration: 150 }
                        }
                    }

                    contentItem: Text {
                        text: loginButton.text
                        font: loginButton.font
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        performLogin()
                    }
                }

                Item { Layout.fillHeight: true } // Flexible spacer

                // Register link
                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#e9ecef"
                }

                RowLayout {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 5

                    Text {
                        text: "Don't have an account?"
                        font.pixelSize: 14
                        color: "#666666"
                    }

                    Text {
                        text: "Sign up"
                        font.pixelSize: 14
                        font.bold: true
                        color: "#667eea"

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor

                            onEntered: parent.color = "#5a6fd8"
                            onExited: parent.color = "#667eea"
                            onClicked: navigateToRegister()
                        }
                    }
                }
            }
        }
    }

    function performLogin() {
        errorMessage.text = ""

        // Basic validation
        if (usernameField.text.trim() === "") {
            errorMessage.text = "Please enter your username"
            usernameField.forceActiveFocus()
            return
        }

        if (passwordField.text === "") {
            errorMessage.text = "Please enter your password"
            passwordField.forceActiveFocus()
            return
        }

        // Simple authentication (replace with real authentication)
        if (usernameField.text === "admin" && passwordField.text === "password") {
            loginSuccessful(usernameField.text)
        } else {
            errorMessage.text = "Invalid username or password"
            passwordField.text = ""
            passwordField.forceActiveFocus()
        }
    }

    // Focus on username field when page loads
    Component.onCompleted: {
        usernameField.forceActiveFocus()
    }
}
