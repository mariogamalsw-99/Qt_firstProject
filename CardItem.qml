import QtQuick

Item {
    id: rootId   // Root item id so we can reference it inside the component

    // This property exposes the Text element's text
    // So when someone writes buttonText:"Hello" outside the component
    // it actually changes btnTxtId.text
    property alias cardTitle: cardTxtId.name
    property alias cardDesc: cardDesctextId.text
     property alias cardImgSrc: cardImage.source
     property alias cardPrice: cardTxtId.price
    // Custom signal that will be emitted when the button is clicked
    // signal btnClicked

    // implicitWidth / implicitHeight allow layouts (Column, Row, etc.)
    // to know the preferred size of this component
    implicitWidth: cardId.width
    implicitHeight: cardId.height

    Rectangle {
        id: cardId  // Rectangle that represents the button body

        // Button width depends on text width + padding
        width:200

        // Button height depends on text height + padding
        height: 300

        color: "white"   // Button background color
        // Border around the button
        border.color: "darkcyan"
        border.width: 5
        bottomLeftRadius:15
        topRightRadius:15
        Image {
            id: cardImage
            anchors.horizontalCenter:parent.horizontalCenter
            anchors.top:cardId.top
            anchors.topMargin:10
            width: 0.9 * cardId.width
            height:0.8 * cardId.height
            fillMode:Image.PreserveAspectFit
            source:"qrc:/new/prefix1/Minimal Neon M Face Logo.png"
        }
        Text {
            id:cardTxtId
            property string name: "carName"
            property string price:"$$$"
            // Default text (can be overridden using buttonText)
            text: name+" "+price+"$"

            // Center the text inside the button
            anchors.horizontalCenter : parent.horizontalCenter
            anchors.top:cardImage.bottom
        }
        Rectangle{
            id:cardDescId
            visible: cardHoverHandler.hovered
            // Center the text inside the button
            anchors.centerIn : cardId
            width: 0.7* cardId.width
            height:60
            color:"cyan"
            opacity:0.5
            border.color:"navy"
            radius:5
            Text {
                id:cardDesctextId
                color:"black"
                style:Text.Outline
                width:parent.width
                font.bold:true
                font.italic:true
                font.weight:20
                styleColor:"lightblue"
                // Default text (can be overridden using buttonText)
                text: "Description"
                wrapMode:Text.WordWrap
                maximumLineCount:3
                elide:Text.ElideLeft

                // Center the text inside the button
                anchors.centerIn : parent

            }
        }



        HoverHandler{
            id:cardHoverHandler
            cursorShape:Qt.WhatsThisCursor
            blocking:true

        }

    }
}