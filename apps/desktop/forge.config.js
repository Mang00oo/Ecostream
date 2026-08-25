const path = require('path');

module.exports = {
  packagerConfig: {
    asar: true, // Packages your app code into an archive for security and speed
    icon: path.join(__dirname, '..', '..', '/assets/icon'),
    extraResource: [
      path.join(__dirname, '..', '..', '/assets'),
      path.join(__dirname, '..', '..', '/client/build'),
    ]
  },
  rebuildConfig: {},
  makers: [
    {
      name: '@electron-forge/maker-dmg',
      config: {
        options: {
          icon: path.join(__dirname, '..', '..', '/assets/icon.icns')
        }
      }
    },
    {
      name: '@electron-forge/maker-squirrel',
      config: {
        name: 'Ecosteam',
        authors: 'Mang0o',
        description: 'Ecostream',
        iconUrl: 'https://github.com/Mang00oo/Ecostream/blob/raw/assets/icon.ico',
      }
    }
  ],
};