import QtQuick 6.8
import QtQuick.Controls

ApplicationWindow {
    width: 600
    height: 600
    visible: true
    title: "Speed Gauge Demo"

    property int speed: 0
    property color gaugeColor: "#1F2833"
    property color needleColor: "white"

    Rectangle {
        anchors.fill: parent
        color: "#101820"
        focus: true
        Keys.enabled: true

        // 🔹 نصف دائرة (border فقط)
        Rectangle {
            id: gaugeCircle
            width: 440
            height: 300  // نصف ارتفاع
            radius: 220
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            color: "#101820"
            border.width: 15
            border.color: gaugeColor
        }

        // 🔢 الأرقام حول نصف الدائرة
        Repeater {
            model: 13
            Text {
                font.bold: true
                font.pixelSize: 28
                color: "white"
                text: (index * 20).toString()   // 0 → 200

                // زاوية كل رقم من -90° إلى +90° (بالراديان)
                property real angle: (-200 + index * 18) * Math.PI / 180

                // موقع كل رقم
                x: parent.width/2 + Math.cos(angle) * 180 - width/2
                y: parent.height/2 + Math.sin(angle) * 180 - height/2
            }
        }

        // 🧭 المؤشر
        Rectangle {
            id: needle
            width: 8
            height: 130
            radius: 3
            color: needleColor
            anchors.centerIn: parent

            transform: Rotation {
                id: needleRotation
                origin.x: needle.width/2
                origin.y: needle.height
                angle: -90 + (speed/240)*180   // نصف دائرة

                Behavior on angle {
                    NumberAnimation { duration: 400; easing.type: Easing.InOutQuad }
                }
            }
        }

        // 💬 السرعة الرقمية أسفل العدّاد
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 50
            text: speed + " km/h"
            font.bold: true
            font.pixelSize: 36
            color: "white"
        }

        // ⚙️ أيقونات لتغيير لون الدائرة فقط
        Column {
            spacing: 20
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.rightMargin: 40

            Rectangle { width: 50; height: 50; color: "red"; radius: 8
                MouseArea { anchors.fill: parent; onClicked: { gaugeColor="red"; } }
            }
            Rectangle { width: 50; height: 50; color: "yellow"; radius: 8
                MouseArea { anchors.fill: parent; onClicked: { gaugeColor="yellow"; } }
            }
            Rectangle { width: 50; height: 50; color: "black"; radius: 8
                MouseArea { anchors.fill: parent; onClicked: { gaugeColor="black"; } }
            }
        }

        // ⌨️ التحكم بالسرعة
        Keys.onPressed: (event) => {
            if(event.key === Qt.Key_Up) speed = Math.min(speed+10,240)
            else if(event.key === Qt.Key_Down) speed = Math.max(speed-10,0)
        }

        Text {
            text: "⚠️  داااااااااااااارت يا صيع ⚠️"
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: 10
            color: "#FF5555"
            font.bold: true
            font.pixelSize: 16
        }
    }
}
