import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Window 2.15

ApplicationWindow {
    id: window
    width: 1120
    height: 740
    minimumWidth: 820
    minimumHeight: 600
    visible: true
    title: "Shrine Welcome"
    color: "#0c0406"

    property int currentPage: 0
    property string crimson: "#c41020"
    property string gold: "#d4a84a"
    property string surface: "#160508"
    property string muted: "#b7a5a8"

    FontLoader {
        id: headingFont
        source: ""
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#170609" }
            GradientStop { position: 0.58; color: "#0c0406" }
            GradientStop { position: 1.0; color: "#080204" }
        }
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.preferredWidth: 270
            Layout.fillHeight: true
            color: "#100407"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 28
                spacing: 22

                RowLayout {
                    spacing: 12
                    Rectangle {
                        width: 42; height: 42; radius: 13
                        color: crimson
                        Text {
                            anchors.centerIn: parent
                            text: "領"
                            color: "white"
                            font.pixelSize: 24
                            font.bold: true
                        }
                    }
                    ColumnLayout {
                        spacing: 1
                        Text { text: "SUKUNAOS"; color: "#f7eeee"; font.pixelSize: 16; font.bold: true }
                        Text { text: "MALEVOLENT DOMAIN"; color: gold; font.pixelSize: 9; font.letterSpacing: 1.5 }
                    }
                }

                Rectangle { Layout.fillWidth: true; height: 1; color: "#382027" }

                Text {
                    text: "FIRST BOOT"
                    color: muted
                    font.pixelSize: 10
                    font.bold: true
                    font.letterSpacing: 2
                }

                Repeater {
                    model: [
                        { label: "Welcome", glyph: "✦" },
                        { label: "System overview", glyph: "◈" },
                        { label: "Next steps", glyph: "➜" }
                    ]
                    delegate: Rectangle {
                        Layout.fillWidth: true
                        height: 48
                        radius: 12
                        color: currentPage === index ? "#3a0d17" : "transparent"
                        border.color: currentPage === index ? "#762033" : "transparent"

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 14
                            spacing: 12
                            Text { text: modelData.glyph; color: currentPage === index ? gold : muted; font.pixelSize: 17 }
                            Text { text: modelData.label; color: currentPage === index ? "#fff4f2" : muted; font.pixelSize: 13 }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: currentPage = index
                        }
                    }
                }

                Item { Layout.fillHeight: true }

                Rectangle { Layout.fillWidth: true; height: 1; color: "#382027" }
                Text { text: "SHRINE DESKTOP"; color: "#e9dfe0"; font.pixelSize: 11; font.bold: true }
                Text { text: "A system shaped around your work."; color: muted; font.pixelSize: 10; wrapMode: Text.WordWrap; Layout.fillWidth: true }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: 46
            spacing: 24

            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: currentPage === 0 ? "Welcome to your domain." :
                          currentPage === 1 ? "Your system, at a glance." : "Make it yours."
                    color: "#fff5f4"
                    font.pixelSize: 30
                    font.weight: Font.DemiBold
                    Layout.fillWidth: true
                }
                Rectangle {
                    radius: 16
                    color: "#261017"
                    border.color: "#5a2633"
                    implicitWidth: 112
                    implicitHeight: 34
                    Text {
                        anchors.centerIn: parent
                        text: "DEVELOPMENT"
                        color: gold
                        font.pixelSize: 9
                        font.bold: true
                        font.letterSpacing: 1
                    }
                }
            }

            Text {
                Layout.fillWidth: true
                color: muted
                font.pixelSize: 14
                wrapMode: Text.WordWrap
                text: currentPage === 0
                      ? "A fresh beginning. Shrine Desktop brings your tools, workspace, and system controls into one coherent experience."
                      : currentPage === 1
                        ? "This preview shows the areas that will be surfaced by Shrine Control Center after hardware and service integration."
                        : "Choose a look, configure your tools, and decide how your system should behave."
            }

            StackLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                currentIndex: currentPage

                ColumnLayout {
                    spacing: 18
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: 24
                        color: "#1a070c"
                        border.color: "#4d1825"
                        clip: true

                        Rectangle {
                            width: 360; height: 360; radius: 180
                            x: parent.width - 270; y: -150
                            color: "#3a0d17"; opacity: 0.5
                        }
                        Rectangle {
                            width: 220; height: 220; radius: 110
                            x: parent.width - 190; y: -80
                            color: "#8e1429"; opacity: 0.15
                        }

                        ColumnLayout {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.margins: 42
                            spacing: 16

                            Text { text: "領域展開"; color: gold; font.pixelSize: 14; font.letterSpacing: 3 }
                            Text {
                                text: "MALEVOLENT\nSHRINE"
                                color: "#fff5f4"
                                font.pixelSize: 48
                                font.bold: true
                                lineHeight: 0.9
                            }
                            Text {
                                text: "Your workstation. Your rules."
                                color: "#d9c7ca"
                                font.pixelSize: 17
                            }
                            Rectangle { width: 54; height: 3; radius: 2; color: crimson }
                        }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12
                        InfoTile { Layout.fillWidth: true; title: "DESKTOP"; value: "Shrine / Plasma" }
                        InfoTile { Layout.fillWidth: true; title: "DISPLAY"; value: "Wayland" }
                        InfoTile { Layout.fillWidth: true; title: "BASE"; value: "LFS 13.1" }
                    }
                }

                ColumnLayout {
                    spacing: 14
                    Repeater {
                        model: [
                            { name: "Desktop", detail: "KDE Plasma 6 · KWin · Wayland", state: "Planned" },
                            { name: "Network", detail: "NetworkManager · Wi-Fi · VPN", state: "Planned" },
                            { name: "Audio", detail: "PipeWire · Bluetooth audio", state: "Planned" },
                            { name: "Security", detail: "Firewall · encryption · app sandbox", state: "Planned" },
                            { name: "Recovery", detail: "Btrfs snapshots · rollback", state: "Planned" }
                        ]
                        delegate: Rectangle {
                            Layout.fillWidth: true
                            height: 76
                            radius: 14
                            color: surface
                            border.color: "#382027"
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 18
                                ColumnLayout {
                                    Layout.fillWidth: true
                                    spacing: 4
                                    Text { text: modelData.name; color: "#f5e9eb"; font.pixelSize: 14; font.bold: true }
                                    Text { text: modelData.detail; color: muted; font.pixelSize: 11 }
                                }
                                Text { text: modelData.state; color: gold; font.pixelSize: 10; font.bold: true }
                            }
                        }
                    }
                }

                ColumnLayout {
                    spacing: 14
                    Repeater {
                        model: [
                            { name: "Personalize your desktop", detail: "Theme, accent, wallpaper, panel, and accessibility." },
                            { name: "Set up your workspace", detail: "Browser, terminal, editor, and developer tools." },
                            { name: "Protect your system", detail: "Encryption, firewall, updates, and recovery." }
                        ]
                        delegate: Rectangle {
                            Layout.fillWidth: true
                            height: 92
                            radius: 14
                            color: surface
                            border.color: "#382027"
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 18
                                spacing: 5
                                Text { text: modelData.name; color: "#f5e9eb"; font.pixelSize: 14; font.bold: true }
                                Text { text: modelData.detail; color: muted; font.pixelSize: 11; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                            }
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Item { Layout.fillWidth: true }
                Button {
                    text: currentPage === 2 ? "Finish preview" : "Continue"
                    onClicked: currentPage = (currentPage + 1) % 3
                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        font.pixelSize: 13
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle { radius: 12; color: crimson }
                    implicitWidth: 150
                    implicitHeight: 46
                }
            }
        }
    }

    component InfoTile: Rectangle {
        property string title: ""
        property string value: ""
        implicitHeight: 72
        radius: 13
        color: "#160508"
        border.color: "#382027"
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 14
            spacing: 4
            Text { text: parent.parent.title; color: muted; font.pixelSize: 9; font.bold: true; font.letterSpacing: 1 }
            Text { text: parent.parent.value; color: "#f5e9eb"; font.pixelSize: 12; font.bold: true }
        }
    }
}
