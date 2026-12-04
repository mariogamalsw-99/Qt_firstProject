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
        interval: 1000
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
                interval=3000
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
                    font.weight:200
                    text: fullText.slice(0, charCount)
                    color: "white"
                    font.pixelSize: 32
                    anchors.centerIn: parent
                    onFullTextChanged: {
                            if (!typewriterAnim.running) {
                                typewriterAnim.stop()
                                charCount = 0
                                typewriterAnim.to = fullText.length
                                typewriterAnim.start()
                            }

                        }

                    NumberAnimation on charCount {
                        id:typewriterAnim
                        from: 0
                        to: myName.fullText.length
                        duration: 2000
                        running: mainItem.visible
                        loops: 1
                    }
                }

            }
            Button {
                x:3
                y:3
                text: Qt.uiLanguage === "ar_EG" ? "English" : "العربية"
                onClicked: {
                    Qt.uiLanguage = (Qt.uiLanguage === "ar_EG") ? "en_US" : "ar_EG"
                }
            }
            Row {
                anchors.top:headerId.bottom
                anchors.topMargin:20
                GridLayout {
                    width:window.width
                    height:window.height
                    columnSpacing:5
                    rowSpacing:5
                    columns:window.width / 200

                    // ==================== SPORTS CARS ====================
                    CardItem {
                        cardTitle: qsTr("Lamborghini Huracán")
                        cardPrice: "250K"
                        cardDesc: qsTr("Italian V10 supercar. Aggressive design, incredible sound and a top speed above 320 km/h.")
                        cardImgSrc:"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFRtlrlqexdmKr2bSJAYArd-C0NoPrkpzDeU60jzSB1A&s=10"
                    }

                    CardItem {
                        cardTitle: qsTr("Porsche 911 GT3 RS")
                        cardPrice: "250K"
                        cardDesc: qsTr("German performance icon. Naturally aspirated flat-six engine, track-focused aerodynamics.")
                        cardImgSrc: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQkULpCC-9fMvwIP9z7TbLJHDWvxhxPKXmbAug_YOXbcrYSb4Gt9r-1LLRX&s=10"
                    }

                    CardItem {
                        cardTitle: qsTr("Ferrari 488 GTB")
                        cardPrice: "280K"
                        cardDesc: qsTr("Italian twin-turbo V8 supercar. Combines racing technology with beautiful design.")
                        cardImgSrc: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSb7EhQf96S-VD3fWb_Al_A_pQicyJkuWmllf2Y7HyCsw&s=10"
                    }

                    // ==================== LUXURY CARS ====================


                    CardItem {
                        cardTitle: qsTr("Rolls-Royce Phantom")
                        cardPrice: "500K"
                        cardDesc: qsTr("British ultra-luxury limousine. Handcrafted interior and an exceptionally smooth ride.")
                        cardImgSrc: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQhC82Z4QuXOxeDRksF6FISn17kjqyoEjs8XXuYOe2iTw&s=10"
                    }

                    CardItem {
                        cardTitle: qsTr("Bentley Continental GT")
                        cardPrice: "220K"
                        cardDesc: qsTr("British grand tourer. Combines luxurious comfort with impressive performance.")
                        cardImgSrc: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSqLHvSPwyAl4fIz1qKez28WCq4WHycxfTeSCKznXJ6mQ&s"
                    }

                    // ==================== BUDGET CARS ====================

                    CardItem {
                        cardTitle: qsTr("Toyota Corolla")
                        cardPrice: "25K"
                        cardDesc: qsTr("Reliable Japanese family sedan. Economical, practical and easy to maintain.")
                        cardImgSrc: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5btUvtqFSADL1EeTKcjKErHODxdw--w_1tvP9WbVXUg&s=10"
                    }

                    // ==================== CLASSIC & VINTAGE ====================

                    CardItem {
                        cardTitle: qsTr("Peugeot 504 1988")
                        cardPrice: "150K"
                        cardDesc: qsTr("Iconic vintage Peugeot.")
                        cardImgSrc: "https://thumbs.dreamstime.com/b/peugeot-giza-egypt-january-old-estate-car-city-street-244627591.jpg"
                    }

                    CardItem {
                        cardTitle: qsTr("Volkswagen Beetle")
                        cardPrice: "15K"
                        cardDesc: qsTr("An iconic vintage German car. Famous rounded design and a legendary automotive history.")
                        cardImgSrc: "https://uploads.vw-mms.de/system/production/images/vwn/012/208/images/e413288922c14ecd78864424aa5f12ed969da62b/DB2007AU00446_web_1600.jpg?1649148574"
                    }

                    // ==================== FICTIONAL / CARTOON ====================
                    CardItem {
                        cardTitle: qsTr("Mario Kart 8 Deluxe")
                        cardPrice: "999K"
                        cardDesc: qsTr("Mario's iconic racing kart! Turbo boosts, crazy tracks, banana peels and shells. The ultimate kart racing experience!")
                        cardImgSrc: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOaixoBCbo9JWRLY43imf0-42Wd3HVaMOXkY62gqZBelVTfdjySLDFVmwz&s=10"
                    }

                    CardItem {
                        cardTitle: qsTr("Batmobile")
                        cardPrice: "999K"
                        cardDesc: qsTr("Batman's fictional high-tech vehicle. Designed for crime fighting with futuristic gadgets.")
                        cardImgSrc: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQUctE2drgE_HfwVaY0NL6KI-Z4Ucy7F8MrjUhfFJVdFfFFLo80X-hgN6f5&s=10"
                    }

                    // ==================== FORMULA 1 ====================

                    CardItem {
                        cardTitle: qsTr("Red Bull RB19")
                        cardPrice: "20M"
                        cardDesc: qsTr("Formula 1 championship-winning machine from 2023. Developed by Red Bull Racing.")
                        cardImgSrc: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_VXqLTWZJXiEmyi4ZI3MvSaLwB9_eRh9Ra_9lZWNTFskrHdtAY-hFD9I&s=10"
                    }


                }
            }
        }
    }
}
