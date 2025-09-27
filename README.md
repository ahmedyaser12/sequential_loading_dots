# Sequential Loading Dots 🔵🔵🔵

A beautiful Flutter loading animation featuring sequential dots that scale and fade in an elastic, eye-catching pattern. Perfect for enhancing user experience during loading states in your Flutter applications.

## ✨ Demo

![ScreenRecording2025-09-19at9 59 54AM-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/19be0d98-cdb7-4c8a-af59-cc7af38d482e)

## 🚀 Features

- **Smooth Sequential Animation**: Dots animate one after another with customizable timing
- **Elastic Motion**: Uses `Curves.elasticOut` for a bouncy, dynamic feel
- **Highly Customizable**: Adjust color, size, duration, and spacing
- **Lightweight**: Minimal dependencies, pure Flutter implementation
- **Reusable Widget**: Easy to integrate into any Flutter project

## 🛠️ Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/ahmedyaser12/sequential_loading_dots.git
   cd sequential_loading_dots
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## 🎨 Animation Details

The animation consists of three key phases for each dot:

1. **Scale Animation**: Dots scale from 0.7x to 2x using elastic curves
2. **Opacity Animation**: Dots fade from 0.3 to 1.0 opacity
3. **Sequential Timing**: Each dot starts 0.2 seconds after the previous one

### Animation Timeline

```
Dot 1: |████████████████████|
Dot 2:     |████████████████████|
Dot 3:         |████████████████████|
       0.0   0.2   0.4   0.6   0.8   1.0
```

## 🔧 Technical Implementation

- **Animation Controller**: Single controller managing all dot animations
- **Interval Animations**: Each dot uses specific time intervals
- **State Management**: Efficiently tracks active dot states
- **Performance**: Optimized with `AnimatedBuilder` for smooth 60fps animations

## 📋 Requirements

- **Flutter**: SDK >=2.17.0 <4.0.0
- **Dart**: >=2.17.0 <4.0.0
- **Platform Support**: iOS, Android, Web, Desktop

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

Made with ❤️ by [AHMED YASER]
