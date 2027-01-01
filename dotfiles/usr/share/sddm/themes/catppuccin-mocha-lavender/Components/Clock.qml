import QtQuick 2.15
import SddmComponents 2.0

Clock {
  id: time
  color: "#CDD6F4"
  timeFont.family: "Maple Mono NF CN"
  dateFont.family: "Maple Mono NF CN"
  anchors {
    margins: 10
    top: parent.top
    right: parent.right
  }
}
