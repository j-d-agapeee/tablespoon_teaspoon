import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material
// import QtQuick.Controls.Basic

ApplicationWindow {
    width: 640
    height: 480
    visible: true
    Material.theme: Material.Dark

    property real coef: 0
    property int  currentIndex: 0
    property real currentValue: 0

    FontLoader{
        id: jpFont
        source: "https://j-d-agapeee.github.io/ph_work_schedule/HiraMaruProN-W4-AlphaNum-01.otf"
    }
    font: jpFont.font

    ColumnLayout{
        anchors.centerIn: parent
        width: parent.width * 0.98
        // height: parent.height * 0.98

        ComboBox{
            Layout.fillWidth: true
            model: ["水・酒・酢", "塩・しょうゆ・みりん・味噌", "砂糖・小麦粉", "油・マヨネーズ"]
            onCurrentIndexChanged: {
                if(currentIndex === 0) coef = 15
                if(currentIndex === 1) coef = 18
                if(currentIndex === 2) coef = 9
                if(currentIndex === 3) coef = 12
            }
        }

        RowLayout{
            Layout.fillWidth: true
            Repeater{
                id: inputRep
                model: ["グラム", "大さじ", "小さじ"]
                ColumnLayout{
                    Layout.fillWidth: true
                    Label{
                        Layout.fillWidth: true
                        horizontalAlignment: "AlignHCenter"
                        text: modelData
                    }

                    TextField{
                        Layout.fillWidth: true
                        placeholderText: "数値を入力..."
                        onTextEdited: {
                            currentIndex = index
                            currentValue = Number(text)
                        }
                    }
                }
            }
        }

        Button{
            Layout.alignment: Qt.AlignHCenter
            text: "計算"
            onClicked: {
                if(currentIndex === 0){
                    inputRep.itemAt(1).children[1].text = (currentValue/coef).toFixed(3)
                    inputRep.itemAt(2).children[1].text = (currentValue/coef*3).toFixed(3)
                }
                if(currentIndex === 1){
                    inputRep.itemAt(0).children[1].text = (currentValue*coef).toFixed(3)
                    inputRep.itemAt(2).children[1].text = (currentValue*3).toFixed(3)
                }
                if(currentIndex === 2){
                    inputRep.itemAt(0).children[1].text = (currentValue*coef/3).toFixed(3)
                    inputRep.itemAt(1).children[1].text = (currentValue/3).toFixed(3)
                }
            }
        }

        RowLayout{
            SpinBox{
                id: denom
                from: 1
                to:  100
            }
            Label{
                text: "分の"
            }
            SpinBox{
                id: numer
                from: 1
                to: 100
            }
            Label{
                text: " = " + (numer.value/denom.value).toFixed(3)
            }
        }
    }
}
