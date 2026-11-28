# PulsePilot

A Garmin Connect IQ watch app for the Forerunner 165. Check Body Battery, run a focus session, or read the current time from one app.

![Illustrated preview of PulsePilot’s Body Battery, Pomodoro, and Clock screens](docs/preview.png)

*Illustrated preview with example readings.*

## On the watch

- **Body Battery** shows the latest available reading out of 100.
- **Pomodoro** alternates 25-minute focus sessions and 5-minute breaks. Press START to start, pause, resume, or advance after a session ends.
- **Todoist** lists up to 10 open tasks. Select one to label a focus session. PulsePilot never modifies your tasks.
- **Clock** shows the watch’s local time, including seconds, using its 12- or 24-hour setting.

Hold **UP** on the Body Battery screen to open the menu. Keep PulsePilot open during a focus session.

## Build and install

PulsePilot targets the **Forerunner 165** and requires Connect IQ API **5.0.0** or later. Open the project in VS Code with the Garmin Monkey C extension, choose **Monkey C: Build for Device**, and select **Forerunner 165**. Copy the resulting `PulsePilot.prg` to the watch’s `GARMIN/APPS` directory over USB. [Garmin sideloading guide](https://developer.garmin.com/connect-iq/connect-iq-basics/your-first-app/#side-loading-an-app)

To use Todoist, add your personal API token in PulsePilot’s Connect IQ settings and keep the watch connected to Garmin Connect on your phone. If the settings are unavailable for a sideloaded copy, Body Battery, Pomodoro, and Clock still work without the token. Keep the token out of source control. [Todoist API documentation](https://developer.todoist.com/api/v1/)

The sage, clay, and warm neutral palette is inspired by Steepwise.
