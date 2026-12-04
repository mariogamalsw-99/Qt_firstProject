import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Mario -_-")
    property int splash_stage: 1
    property list<string> splashList: ["qrc:/new/prefix1/Neon M-Face Logo Reveal.gif", "qrc:/new/prefix1/Minimal Neon M Face Logo.png", "qrc:/new/prefix1/Neon M Logo Reveal Animation.gif"]
    property string animation: splashList[splash_stage]

    Timer {
        interval: 500
        running: true
        repeat: true
        onTriggered: {
            if (window.splash_stage == 2) {
                console.log(`here ${window.splash_stage}`);
                running = false;
                gifM.visible = false;
                mainItem.visible = true;
            } else {
                console.log(window.splashList[window.splash_stage]);
                window.splash_stage++;
            }
        }
    }

    AnimatedImage {
        id: gifM
        anchors.centerIn: parent
        source: window.animation
        onStatusChanged: playing = (status == AnimatedImage.Ready)
    }

    Item {
        id: mainItem
        visible: false
        anchors.fill: parent
        Rectangle {
            visible: true
            anchors.fill: mainItem
            // width:100;
            // height:300;
            gradient: Gradient {

                GradientStop {
                    position: 0.0
                    color: "blue"
                }
                GradientStop {
                    position: 0.3
                    color: "darkblue"
                }
                GradientStop {
                    position: 0.9
                    color: "black"
                }
            }

            Row {
                id:headerId
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 25

                Text {
                    id: myName
                    property string fullText: qsTr("Mario -_- OO Car Shop")

                    property int charCount: 0
                    font.bold:true
                    font.italic:true
                    font.weight:40
                    text: fullText.slice(0, charCount)
                    color: "white"
                    font.pixelSize: 32
                    anchors.centerIn: parent

                    NumberAnimation on charCount {
                        from: 0
                        to: myName.fullText.length
                        duration: 1500
                        running: mainItem.visible
                        loops: 1
                    }
                }
            }
            Row {
                anchors.top:headerId.bottom
                anchors.topMargin:20
                GridLayout {
                    width:window.width
                    height:window.height
                    columnSpacing:5
                    rowSpacing:3
                    columns:window.width / 200
                    CardItem {
                        cardTitle: qsTr("Lamborgini")
                        cardPrice: "9999M"
                        cardDesc: qsTr("Italian Sport exautec Car 150CC only 1 passenger so bad choice .")
                        cardImgSrc:"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFRtlrlqexdmKr2bSJAYArd-C0NoPrkpzDeU60jzSB1A&s=10"
                    }
                    CardItem {
                        cardTitle: qsTr("Lamborghini Aventador")
                        cardPrice: "500K"
                        cardDesc: qsTr("Italian supercar with a powerful V12 engine, aggressive design, and incredible speed.")
                        cardImgSrc: "https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=800"
                    }

                    CardItem {
                        cardTitle: qsTr("Ferrari 488 GTB")
                        cardPrice: "350K"
                        cardDesc: qsTr("Italian luxury sports car featuring a twin-turbo V8 engine and outstanding performance.")
                        cardImgSrc: "https://images.unsplash.com/photo-1592198084033-aade902d1aae?w=800"
                    }

                    CardItem {
                        cardTitle: qsTr("Porsche 911 Carrera")
                        cardPrice: "180K"
                        cardDesc: qsTr("German sports car known for its iconic design, excellent handling, and powerful engine.")
                        cardImgSrc: "https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=800"
                    }

                    CardItem {
                        cardTitle: qsTr("Mercedes-Benz AMG GT")
                        cardPrice: "220K"
                        cardDesc: qsTr("Luxury German sports car combining elegant styling with impressive driving performance.")
                        cardImgSrc: "https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800"
                    }

                    CardItem {
                        cardTitle: qsTr("BMW M4 Competition")
                        cardPrice: "120K"
                        cardDesc: qsTr("High-performance German coupe with a powerful twin-turbo engine and sporty interior.")
                        cardImgSrc: "https://images.unsplash.com/photo-1555215695-3004980ad54e?w=800"
                    }

                    CardItem {
                        cardTitle: qsTr("Audi R8 V10")
                        cardPrice: "250K"
                        cardDesc: qsTr("German supercar powered by a naturally aspirated V10 engine with stunning acceleration.")
                        cardImgSrc: "https://images.unsplash.com/photo-1603584173870-7f23fdae1b7a?w=800"
                    }

                    CardItem {
                        cardTitle: qsTr("Nissan GT-R")
                        cardPrice: "110K"
                        cardDesc: qsTr("Japanese performance car famous for its advanced all-wheel drive and powerful twin-turbo V6.")
                        cardImgSrc: "https://images.unsplash.com/photo-1511919884226-fd3cad34687c?w=800"
                    }

                    CardItem {
                        cardTitle: qsTr("Ford Mustang GT")
                        cardPrice: "75K"
                        cardDesc: qsTr("American muscle car featuring a powerful V8 engine and an iconic sporty appearance.")
                        cardImgSrc: "https://images.unsplash.com/photo-1584345604476-8ec5e12e42dd?w=800"
                    }

                    CardItem {
                        cardTitle: qsTr("Chevrolet Corvette C8")
                        cardPrice: "100K"
                        cardDesc: qsTr("American mid-engine sports car offering exceptional performance and modern styling.")
                        cardImgSrc: "https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=800"
                    }

                    CardItem {
                        cardTitle: qsTr("Toyota Supra")
                        cardPrice: "65K"
                        cardDesc: qsTr("Japanese sports coupe with a turbocharged engine, rear-wheel drive, and legendary heritage.")
                        cardImgSrc: "https://images.unsplash.com/photo-1621993202323-f438eec934ff?w=800"
                    }
                }
            }
        }
    }
}
