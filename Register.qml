import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Page {
    id: registerPage

    // Signals for navigation
    signal registrationSuccessful(string username)
    signal navigateToLogin()
    property color primaryColor: "#1DB954"
    property color backgroundColor: "#121212"
    property color surfaceColor: "#181818"
    property color textColor: "#FFFFFF"
    property color secondaryTextColor: "#B3B3B3"
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#764ba2" }
            GradientStop { position: 1.0; color: "#667eea" }
        }

        // Main content container
        Rectangle {
            id: registerContainer
            width: 400
            height: 600
            anchors.centerIn: parent
            color: surfaceColor
            radius: 20



            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 40
                spacing: 15

                // Logo/Title
                Text {
                    text: "Create Account"
                    font.pixelSize: 32
                    font.bold: true
                    color: primaryColor
                    Layout.alignment: Qt.AlignHCenter
                }

                Text {
                    text: "Join us today!"
                    font.pixelSize: 16
                    color: "#666666"
                    Layout.alignment: Qt.AlignHCenter
                }

                Item { height: 15 } // Spacer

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
                        placeholderText: "Choose a username"
                        font.pixelSize: 14
                        padding: 12

                        background: Rectangle {
                            color: secondaryTextColor
                            border.color: usernameField.activeFocus ? "#667eea" : "#e9ecef"
                            border.width: 2
                            radius: 8
                        }

                        Keys.onReturnPressed: emailField.forceActiveFocus()
                    }
                }

                // Email field
                ColumnLayout {
                    spacing: 8
                    Layout.fillWidth: true

                    Text {
                        text: "Email"
                        font.pixelSize: 14
                        font.bold: true
                        color: primaryColor
                    }

                    TextField {
                        id: emailField
                        Layout.fillWidth: true
                        placeholderText: "Enter your email"
                        font.pixelSize: 14
                        padding: 12

                        background: Rectangle {
                            color: secondaryTextColor
                            border.color: emailField.activeFocus ? "#667eea" : "#e9ecef"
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
                        placeholderText: "Create a password"
                        echoMode: TextInput.Password
                        font.pixelSize: 14
                        padding: 12

                        background: Rectangle {
                            color: secondaryTextColor
                            border.color: passwordField.activeFocus ? "#667eea" : "#e9ecef"
                            border.width: 2
                            radius: 8
                        }

                        Keys.onReturnPressed: confirmPasswordField.forceActiveFocus()
                    }
                }

                // Confirm Password field
                ColumnLayout {
                    spacing: 8
                    Layout.fillWidth: true

                    Text {
                        text: "Confirm Password"
                        font.pixelSize: 14
                        font.bold: true
                        color: primaryColor
                    }

                    TextField {
                        id: confirmPasswordField
                        Layout.fillWidth: true
                        placeholderText: "Confirm your password"
                        echoMode: TextInput.Password
                        font.pixelSize: 14
                        padding: 12

                        background: Rectangle {
                            color: secondaryTextColor
                            border.color: confirmPasswordField.activeFocus ? "#667eea" : "#e9ecef"
                            border.width: 2
                            radius: 8
                        }

                        Keys.onReturnPressed: registerButton.clicked()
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

                // Register button
                Button {
                    id: registerButton
                    text: "Create Account"
                    Layout.fillWidth: true
                    Layout.preferredHeight: 48
                    font.pixelSize: 16
                    font.bold: true

                    background: Rectangle {
                        color: registerButton.pressed ? "#6c4f9b" : (registerButton.hovered ? "#8a5cb3" : "#764ba2")
                        radius: 8

                        Behavior on color {
                            ColorAnimation { duration: 150 }
                        }
                    }

                    contentItem: Text {
                        text: registerButton.text
                        font: registerButton.font
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        performRegistration()
                    }
                }

                Item { Layout.fillHeight: true } // Flexible spacer

                // Back to login link
                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: "#e9ecef"
                }

                RowLayout {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 5

                    Text {
                        text: "Already have an account?"
                        font.pixelSize: 14
                        color: "#666666"
                    }

                    Text {
                        text: "Sign in"
                        font.pixelSize: 14
                        font.bold: true
                        color: "#764ba2"

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor

                            onEntered: parent.color = "#6c4f9b"
                            onExited: parent.color = "#764ba2"
                            onClicked: navigateToLogin()
                        }
                    }
                }
            }
        }
    }

    function performRegistration() {
        errorMessage.text = ""

        // Basic validation
        if (usernameField.text.trim() === "") {
            errorMessage.text = "Please enter a username"
            usernameField.forceActiveFocus()
            return
        }

        if (usernameField.text.length < 3) {
            errorMessage.text = "Username must be at least 3 characters long"
            usernameField.forceActiveFocus()
            return
        }

        if (emailField.text.trim() === "") {
            errorMessage.text = "Please enter your email"
            emailField.forceActiveFocus()
            return
        }

        if (!isValidEmail(emailField.text)) {
            errorMessage.text = "Please enter a valid email address"
            emailField.forceActiveFocus()
            return
        }

        if (passwordField.text === "") {
            errorMessage.text = "Please enter a password"
            passwordField.forceActiveFocus()
            return
        }

        if (passwordField.text.length < 6) {
            errorMessage.text = "Password must be at least 6 characters long"
            passwordField.forceActiveFocus()
            return
        }

        if (passwordField.text !== confirmPasswordField.text) {
            errorMessage.text = "Passwords do not match"
            confirmPasswordField.text = ""
            confirmPasswordField.forceActiveFocus()
            return
        }

        // Registration successful (replace with real registration logic)
        const success = userRepository.addUser(usernameField.text, emailField.text, passwordField.text)

        if (success) {
                    registrationSuccessful(usernameField.text)  // Bu sinyali main.qml dinliyor
                } else {
                    console.log("Kayıt başarısız")
                    // Kullanıcıya mesaj göster
                }
    }

    function isValidEmail(email) {
        var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
        return emailRegex.test(email)
    }

    // Focus on username field when page loads
    Component.onCompleted: {
        usernameField.forceActiveFocus()
    }
}
