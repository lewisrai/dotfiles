import Quickshell

import "./Common/"

StyledText {
    text: Qt.formatDateTime(clock.date, "ddd dd - HH:mm")

    SystemClock {
        id: clock

        precision: SystemClock.Minutes
    }
}
