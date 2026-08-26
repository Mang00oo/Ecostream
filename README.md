
# ![App Icon](assets/icon_small.png) Ecostream

> A self-hosted Spotify alternative with all the cool features like cross-device control and smart shuffle in one fresh, clean interface.

![Desktop App](assets/DesktopApp.png)
![Mobile App](assets/MobileApp.jpg)

### Features
- Cross-platform: desktop, Android, and web apps
- Music downloads: search a song. add it to your playlist. done.
- Smart Shuffle: automatically add reccomended songs to your queue. add them to your playlist in one click.
- Offline downloads: listen to music when your server is unreachable or you just don't have access to the internet
- Cross-device control: control playback on every device, from every device. You can even play from multiple devices at once!

> Want to try (some of) the app before you commit to installing? Check out the [demo](https://mang00oo.github.io/ecostream-demo/)!

### App Install
Download your respective app executable from [releases](https://github.com/Mang00oo/Ecostream/releases) and install it like you would any other app! (On MacOS, make sure to pick the correct architecture based on your device; -x64 for Intel macs and -arm64 for Apple Silicon macs.)

### Server Install

1. Clone the repo
    ```bash
    git clone https://github.com/Mang00oo/Ecostream
    ```
2. cd into the server directory
    ```bash
    cd server
    ```
3. Install dependencies
    ```bash
    npm install
    ```
4. Enter your credentials
- Rename the credentials.env.example file to credentials.env
- Enter your master password and mongodb URI in PASSWORD and MONGOOSE_URI, respectively
5. Start the server
    ```bash
    node index.js
    ```

### Want to run the web app?
1. Clone the repo if you haven't already (check Server Install section)
2. cd into the client directory
    ```bash
    cd client
    ```
3. Build the web app
    ```bash
    npm run build
    ```
4. Serve the web app
    ```bash
    npx serve -s build
    ```