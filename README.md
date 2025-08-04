# Spotify-QT 🎵

A modern desktop music player application built with Qt 6 and QML, inspired by Spotify's design and functionality.

## 📋 Table of Contents

- [Features](#features)
- [Screenshots](#screenshots)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Building from Source](#building-from-source)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [Technologies Used](#technologies-used)
- [Contributing](#contributing)
- [License](#license)

## ✨ Features

- **🎵 Music Playback**: Play, pause, stop, and control your music
- **📱 Modern UI**: Spotify-inspired interface with gradient backgrounds
- **👥 User Authentication**: Login and registration system
- **🗃️ Database Integration**: SQLite database for user management
- **🎛️ Audio Controls**: Volume control, shuffle, and repeat modes
- **📝 Playlist Management**: Create and manage playlists
- **⏯️ Media Controls**: Previous/next track navigation
- **🎯 Seek Functionality**: Jump to any position in a track
- **📊 Real-time Updates**: Live position and duration tracking

## 🖼️ Screenshots

*Add screenshots of your application here*

## 🔧 Prerequisites

Before building and running Spotify-QT, ensure you have the following installed:

- **Qt 6.5 or later** with the following modules:
  - Qt Quick
  - Qt QML
  - Qt Multimedia
  - Qt SQL
  - Qt Network
- **CMake 3.16 or later**
- **C++17 compatible compiler** (GCC, Clang, or MSVC)

### Platform-specific requirements:

#### Windows
- Visual Studio 2019 or later (or MinGW)
- Windows 10 or later

#### macOS
- Xcode 12 or later
- macOS 10.15 or later

#### Linux
- GCC 9 or later / Clang 10 or later
- Development packages for Qt and multimedia libraries

## 📦 Installation

### Option 1: Download Pre-built Binaries (Coming Soon)
Pre-built binaries will be available in the [Releases](https://github.com/Easlkad/Spotify-QT/releases) section.

### Option 2: Build from Source
See the [Building from Source](#building-from-source) section below.

## 🔨 Building from Source

1. **Clone the repository**
   ```bash
   git clone https://github.com/Easlkad/Spotify-QT.git
   cd Spotify-QT
   ```

2. **Create a build directory**
   ```bash
   mkdir build
   cd build
   ```

3. **Configure with CMake**
   ```bash
   cmake ..
   ```

4. **Build the project**
   ```bash
   cmake --build .
   ```

5. **Run the application**
   ```bash
   # On Windows
   ./Debug/appSpotify.exe
   
   # On macOS/Linux
   ./appSpotify
   ```

### Build Configuration Options

You can customize the build with these CMake options:

```bash
# Release build (optimized)
cmake -DCMAKE_BUILD_TYPE=Release ..

# Debug build (with debug symbols)
cmake -DCMAKE_BUILD_TYPE=Debug ..
```

## 🚀 Usage

### First Launch
1. Start the application
2. Create a new account using the registration form
3. Login with your credentials

### Playing Music
1. After logging in, you'll see the main player interface
2. Use the file browser to add music files to your playlist
3. Control playback using the media buttons
4. Adjust volume, toggle shuffle/repeat as needed

### Default Credentials (Development)
For testing purposes, you can use:
- **Username**: `admin`
- **Password**: `password`

## 📁 Project Structure

```
Spotify-QT/
├── CMakeLists.txt          # Build configuration
├── README.md              # This file
├── main.cpp               # Application entry point
├── resources.qrc          # Qt resource file
│
├── QML Files/
│   ├── App.qml            # Main application window
│   ├── Login.qml          # Login page
│   ├── Register.qml       # Registration page
│   └── Main.qml           # Main player interface
│
├── C++ Headers/
│   ├── musicplayer.h      # Music player functionality
│   ├── databasemanager.h  # Database operations
│   ├── userrepository.h   # User management
│   └── authclient.h       # Authentication client
│
└── C++ Sources/
    ├── musicplayer.cpp
    ├── databasemanager.cpp
    ├── userrepository.cpp
    └── authclient.cpp
```

## 🛠️ Technologies Used

- **Frontend**: Qt 6 QML/Quick
- **Backend**: C++17
- **Database**: SQLite (via Qt SQL)
- **Audio**: Qt Multimedia
- **Build System**: CMake
- **UI Framework**: Qt Quick Controls 2

## 🎨 Design

The application features a modern, dark-themed interface with:
- Spotify-inspired gradient backgrounds
- Smooth animations and transitions
- Responsive layout design
- Material Design elements

## 🔧 Development

### Adding New Features
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style
- Follow Qt coding conventions
- Use meaningful variable and function names
- Comment complex logic
- Maintain consistent indentation

### Testing
- Test on multiple platforms when possible
- Verify UI responsiveness at different screen sizes
- Test audio playback with various file formats

## 🐛 Known Issues

- Authentication is currently using hardcoded credentials for demo purposes
- Limited audio format support (depends on system codecs)
- Playlist persistence needs improvement

## 🚧 Future Enhancements

- [ ] Spotify API integration
- [ ] Online streaming capabilities
- [ ] Advanced playlist features
- [ ] Equalizer implementation
- [ ] Lyrics display
- [ ] Last.fm scrobbling
- [ ] Cross-platform media key support
- [ ] Album artwork display
- [ ] Search functionality

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

### Areas where help is needed:
- UI/UX improvements
- Additional audio format support
- Performance optimizations
- Cross-platform testing
- Documentation improvements

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Qt Framework for providing excellent cross-platform development tools
- Spotify for design inspiration
- Contributors and testers

## 📞 Contact

- **Author**: Easlkad
- **Repository**: [https://github.com/Easlkad/Spotify-QT](https://github.com/Easlkad/Spotify-QT)
- **Issues**: [GitHub Issues](https://github.com/Easlkad/Spotify-QT/issues)

---

⭐ If you find this project useful, please consider giving it a star on GitHub!