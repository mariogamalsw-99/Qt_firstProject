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
    property int splash_stage:0
    property list<string> splashList :["qrc:/new/prefix1/Neon M-Face Logo Reveal.gif","qrc:/new/prefix1/Minimal Neon M Face Logo.png","qrc:/new/prefix1/Neon M Logo Reveal Animation.gif"]
    property string animation: splashList[splash_stage]


        Timer {
            interval: 3000; running: true; repeat: true
            onTriggered:
            {

                if(window.splash_stage == 2)
                        {
                    console.log(`here ${window.splash_stage}`)
                            running=false
                            gifM.visible=false;
                            mainItem.visible=true;
                        }
                else
                {
                    console.log(window.splashList[window.splash_stage])
                    window.splash_stage++
                }
            }
        }

        AnimatedImage {
            anchors.centerIn:parent
            id: gifM
            source: window.animation
             onStatusChanged: playing = (status == AnimatedImage.Ready)
        }

        Item {
            id: mainItem
            visible:false


        }



}
