// Main.qml
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Window
import QtQuick.Controls.Material 2.15

Page {
    id: window
    /*
    width: 900
    height: 700
    visible: true
    title: qsTr("Spotify Clone")
*/

    property color primaryColor: "#1DB954"
    property color backgroundColor: "#121212"
    property color surfaceColor: "#181818"
    property color textColor: "#FFFFFF"
    property color secondaryTextColor: "#B3B3B3"

    //color: backgroundColor

    // Timer to update UI periodically
    Timer {
        id: updateTimer
        interval: 1000
        running: true
        repeat: true
        onTriggered: {
            // Force UI updates
            positionLabel.text = musicPlayer.formatTime(musicPlayer.position())
            durationLabel.text = musicPlayer.formatTime(musicPlayer.duration())
            progressSlider.value = musicPlayer.position()
            progressSlider.to = musicPlayer.duration()
            playPauseButton.text = musicPlayer.isPlaying() ? "⏸️" : "▶️"
            currentSongLabel.text = musicPlayer.currentSong() || "No song selected"
            statusLabel.text = musicPlayer.isPlaying() ? "Now Playing" : "Paused"
            volumeSlider.value = musicPlayer.volume()
            shuffleButton.background.color = musicPlayer.shuffle() ? primaryColor : "#404040"
            repeatButton.background.color = musicPlayer.repeat() ? primaryColor : "#404040"
        }
    }
    Rectangle{
        anchors.fill: parent
        color: backgroundColor
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        // Header
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            color: surfaceColor
            radius: 8

            RowLayout {
                anchors.fill: parent
                anchors.margins: 15

                Label {
                    text: "🎵 Spotify Clone"
                    font.pixelSize: 24
                    font.bold: true
                    color: textColor
                    Layout.fillWidth: true
                }

                Button {
                    text: "Add Songs"
                    onClicked: fileDialog.open()
                    background: Rectangle {
                        color: primaryColor
                        radius: 20
                    }
                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }

        // Main Content Area
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 20

            // Playlist Panel
            Rectangle {
                Layout.preferredWidth: 300
                Layout.fillHeight: true
                color: surfaceColor
                radius: 8

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 10

                    RowLayout {
                        Label {
                            text: "Playlist"
                            font.pixelSize: 18
                            font.bold: true
                            color: textColor
                            Layout.fillWidth: true
                        }

                        Button {
                            text: "Clear"
                            onClicked: musicPlayer.clearPlaylist()
                            background: Rectangle {
                                color: "#404040"
                                radius: 15
                            }
                            contentItem: Text {
                                text: parent.text
                                color: textColor
                                font.pixelSize: 12
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }

                    ScrollView {
                        Layout.fillWidth: true
                        Layout.fillHeight: true

                        ListView {
                            id: playlistView
                            model: musicPlayer.playlist()
                            spacing: 5

                            delegate: Rectangle {
                                width: playlistView.width
                                height: 50
                                color: index === musicPlayer.currentIndex() ? primaryColor : "transparent"
                                radius: 5

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.margins: 10

                                    Label {
                                        text: modelData
                                        color: textColor
                                        font.pixelSize: 14
                                        Layout.fillWidth: true
                                        elide: Text.ElideRight
                                    }

                                    Button {
                                        text: "×"
                                        onClicked: musicPlayer.removeFromPlaylist(index)
                                        background: Rectangle {
                                            color: "#FF4444"
                                            radius: 12
                                        }
                                        contentItem: Text {
                                            text: parent.text
                                            color: "white"
                                            font.bold: true
                                            horizontalAlignment: Text.AlignHCenter
                                            verticalAlignment: Text.AlignVCenter
                                        }
                                        Layout.preferredWidth: 24
                                        Layout.preferredHeight: 24
                                    }
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: musicPlayer.playFromPlaylist(index)
                                }
                            }
                        }
                    }
                }
            }

            // Now Playing Panel
            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: surfaceColor
                radius: 8

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 20

                    // Current Song Info
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 120
                        color: backgroundColor
                        radius: 8

                        ColumnLayout {
                            anchors.centerIn: parent
                            spacing: 10

                            Label {
                                id: currentSongLabel
                                text: musicPlayer.currentSong() || "No song selected"
                                font.pixelSize: 24
                                font.bold: true
                                color: textColor
                                Layout.alignment: Qt.AlignHCenter
                            }

                            Label {
                                id: statusLabel
                                text: musicPlayer.isPlaying() ? "Now Playing" : "Paused"
                                font.pixelSize: 14
                                color: secondaryTextColor
                                Layout.alignment: Qt.AlignHCenter
                            }
                        }
                    }

                    // Progress Bar
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        Slider {
                            id: progressSlider
                            Layout.fillWidth: true
                            from: 0
                            to: musicPlayer.duration()
                            value: musicPlayer.position()

                            onMoved: musicPlayer.seekTo(value)

                            background: Rectangle {
                                x: progressSlider.leftPadding
                                y: progressSlider.topPadding + progressSlider.availableHeight / 2 - height / 2
                                implicitWidth: 200
                                implicitHeight: 4
                                width: progressSlider.availableWidth
                                height: implicitHeight
                                radius: 2
                                color: "#404040"

                                Rectangle {
                                    width: progressSlider.visualPosition * parent.width
                                    height: parent.height
                                    color: primaryColor
                                    radius: 2
                                }
                            }

                            handle: Rectangle {
                                x: progressSlider.leftPadding + progressSlider.visualPosition * (progressSlider.availableWidth - width)
                                y: progressSlider.topPadding + progressSlider.availableHeight / 2 - height / 2
                                implicitWidth: 20
                                implicitHeight: 20
                                radius: 10
                                color: progressSlider.pressed ? "#0F7A3A" : primaryColor
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true

                            Label {
                                id: positionLabel
                                text: musicPlayer.formatTime(musicPlayer.position())
                                color: secondaryTextColor
                                font.pixelSize: 12
                            }

                            Item { Layout.fillWidth: true }

                            Label {
                                id: durationLabel
                                text: musicPlayer.formatTime(musicPlayer.duration())
                                color: secondaryTextColor
                                font.pixelSize: 12
                            }
                        }
                    }

                    // Control Buttons
                    RowLayout {
                        Layout.alignment: Qt.AlignHCenter
                        spacing: 20

                        Button {
                            id: shuffleButton
                            text: musicPlayer.shuffle() ? "🔀" : "➡️"
                            onClicked: musicPlayer.setShuffle(!musicPlayer.shuffle())
                            background: Rectangle {
                                color: musicPlayer.shuffle() ? primaryColor : "#404040"
                                radius: 25
                            }
                            contentItem: Text {
                                text: parent.text
                                color: textColor
                                font.pixelSize: 16
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            Layout.preferredWidth: 50
                            Layout.preferredHeight: 50
                        }

                        Button {
                            text: "⏮️"
                            onClicked: musicPlayer.previousSong()
                            background: Rectangle {
                                color: "#404040"
                                radius: 25
                            }
                            contentItem: Text {
                                text: parent.text
                                color: textColor
                                font.pixelSize: 20
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            Layout.preferredWidth: 50
                            Layout.preferredHeight: 50
                        }

                        Button {
                            id: playPauseButton
                            text: musicPlayer.isPlaying() ? "⏸️" : "▶️"
                            onClicked: musicPlayer.isPlaying() ? musicPlayer.pauseMusic() : musicPlayer.resumeMusic()
                            background: Rectangle {
                                color: primaryColor
                                radius: 35
                            }
                            contentItem: Text {
                                text: parent.text
                                color: textColor
                                font.pixelSize: 24
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            Layout.preferredWidth: 70
                            Layout.preferredHeight: 70
                        }

                        Button {
                            text: "⏭️"
                            onClicked: musicPlayer.nextSong()
                            background: Rectangle {
                                color: "#404040"
                                radius: 25
                            }
                            contentItem: Text {
                                text: parent.text
                                color: textColor
                                font.pixelSize: 20
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            Layout.preferredWidth: 50
                            Layout.preferredHeight: 50
                        }

                        Button {
                            id: repeatButton
                            text: musicPlayer.repeat() ? "🔁" : "↪️"
                            onClicked: musicPlayer.setRepeat(!musicPlayer.repeat())
                            background: Rectangle {
                                color: musicPlayer.repeat() ? primaryColor : "#404040"
                                radius: 25
                            }
                            contentItem: Text {
                                text: parent.text
                                color: textColor
                                font.pixelSize: 16
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            Layout.preferredWidth: 50
                            Layout.preferredHeight: 50
                        }
                    }

                    // Volume Control
                    RowLayout {
                        Layout.alignment: Qt.AlignHCenter
                        Layout.fillWidth: true
                        spacing: 10

                        Label {
                            text: "🔊"
                            color: textColor
                            font.pixelSize: 16
                        }

                        Slider {
                            id: volumeSlider
                            Layout.preferredWidth: 200
                            from: 0
                            to: 100
                            value: musicPlayer.volume()

                            onMoved: musicPlayer.setVolume(value)

                            background: Rectangle {
                                x: volumeSlider.leftPadding
                                y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                                implicitWidth: 200
                                implicitHeight: 4
                                width: volumeSlider.availableWidth
                                height: implicitHeight
                                radius: 2
                                color: "#404040"

                                Rectangle {
                                    width: volumeSlider.visualPosition * parent.width
                                    height: parent.height
                                    color: primaryColor
                                    radius: 2
                                }
                            }

                            handle: Rectangle {
                                x: volumeSlider.leftPadding + volumeSlider.visualPosition * (volumeSlider.availableWidth - width)
                                y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                                implicitWidth: 16
                                implicitHeight: 16
                                radius: 8
                                color: volumeSlider.pressed ? "#0F7A3A" : primaryColor
                            }
                        }

                        Label {
                            text: Math.round(musicPlayer.volume()) + "%"
                            color: secondaryTextColor
                            font.pixelSize: 12
                            Layout.preferredWidth: 40
                        }
                    }

                    Item { Layout.fillHeight: true }
                }
            }
        }
    }
    }

    // File Dialog
    FileDialog {
        id: fileDialog
        title: "Select Audio Files"
        nameFilters: ["Audio Files (*.mp3 *.wav *.ogg *.m4a *.flac)"]
        fileMode: FileDialog.OpenFiles
        onAccepted: {
            for (var i = 0; i < selectedFiles.length; i++) {
                musicPlayer.addToPlaylist(selectedFiles[i])
            }
        }
    }
}
