import 'dart:io';
import 'dart:math' as math;
import 'package:image/image.dart' as img;

void main() {
  // Create a 1024x1024 image
  final image = img.Image(width: 1024, height: 1024);
  
  // Fill with gradient purple background
  for (int y = 0; y < 1024; y++) {
    for (int x = 0; x < 1024; x++) {
      // Create a radial gradient from center
      final centerX = 512.0;
      final centerY = 512.0;
      final distance = math.sqrt((x - centerX) * (x - centerX) + (y - centerY) * (y - centerY));
      final maxDistance = 512.0;
      final ratio = (distance / maxDistance).clamp(0.0, 1.0);
      
      // Gradient from purple to pink
      final r = (147 + (ratio * 100)).toInt().clamp(0, 255);
      final g = (39 + (ratio * 50)).toInt().clamp(0, 255);
      final b = (186 - (ratio * 50)).toInt().clamp(0, 255);
      
      image.setPixel(x, y, img.ColorRgb8(r, g, b));
    }
  }
  
  // Draw a white circle in the center (safe zone)
  final centerX = 512;
  final centerY = 512;
  final radius = 350;
  
  // Fill circle with white
  for (int y = centerY - radius; y < centerY + radius; y++) {
    for (int x = centerX - radius; x < centerX + radius; x++) {
      if (x >= 0 && x < 1024 && y >= 0 && y < 1024) {
        final dx = x - centerX;
        final dy = y - centerY;
        if (dx * dx + dy * dy <= radius * radius) {
          image.setPixel(x, y, img.ColorRgb8(255, 255, 255));
        }
      }
    }
  }
  
  // Draw game controller emoji-like shape (simplified)
  // Draw a rounded rectangle
  final controllerWidth = 400;
  final controllerHeight = 250;
  final controllerX = centerX - controllerWidth ~/ 2;
  final controllerY = centerY - controllerHeight ~/ 2;
  
  // Fill rounded rectangle with purple
  for (int y = controllerY; y < controllerY + controllerHeight; y++) {
    for (int x = controllerX; x < controllerX + controllerWidth; x++) {
      if (x >= 0 && x < 1024 && y >= 0 && y < 1024) {
        final cornerRadius = 50;
        final localX = x - controllerX;
        final localY = y - controllerY;
        
        // Check if inside rounded rectangle
        bool inside = false;
        if (localX >= cornerRadius && localX < controllerWidth - cornerRadius) {
          inside = true;
        } else if (localY >= cornerRadius && localY < controllerHeight - cornerRadius) {
          inside = true;
        } else {
          // Check corners
          final cornerDX = localX < cornerRadius 
              ? localX - cornerRadius 
              : localX - (controllerWidth - cornerRadius);
          final cornerDY = localY < cornerRadius 
              ? localY - cornerRadius 
              : localY - (controllerHeight - cornerRadius);
          if (cornerDX * cornerDX + cornerDY * cornerDY <= cornerRadius * cornerRadius) {
            inside = true;
          }
        }
        
        if (inside) {
          image.setPixel(x, y, img.ColorRgb8(147, 39, 186)); // Purple
        }
      }
    }
  }
  
  // Draw question mark in the center
  final questionMarkSize = 200;
  final qX = centerX;
  final qY = centerY + 50;
  
  // Draw a simple question mark using lines
  // This is a simplified version - you can make it more detailed
  drawThickLine(image, qX - 40, qY - 100, qX + 40, qY - 100, 30, img.ColorRgb8(255, 255, 255));
  drawThickLine(image, qX + 40, qY - 100, qX + 40, qY - 50, 30, img.ColorRgb8(255, 255, 255));
  drawThickLine(image, qX - 40, qY - 50, qX + 40, qY - 50, 30, img.ColorRgb8(255, 255, 255));
  drawThickLine(image, qX, qY - 50, qX, qY + 20, 30, img.ColorRgb8(255, 255, 255));
  drawThickLine(image, qX, qY + 50, qX, qY + 80, 30, img.ColorRgb8(255, 255, 255));
  
  // Save the image
  final pngBytes = img.encodePng(image);
  final file = File('assets/icon/icon.png');
  file.parent.createSync(recursive: true);
  file.writeAsBytesSync(pngBytes);
  
  print('Icon generated successfully at assets/icon/icon.png');
}

void drawThickLine(img.Image image, int x1, int y1, int x2, int y2, int thickness, img.Color color) {
  final thicknessHalf = thickness ~/ 2;
  for (int y = (y1 - thicknessHalf).clamp(0, image.height - 1); 
       y < (y1 + thicknessHalf).clamp(0, image.height - 1); y++) {
    for (int x = (x1 - thicknessHalf).clamp(0, image.width - 1); 
         x < (x2 + thicknessHalf).clamp(0, image.width - 1); x++) {
      image.setPixel(x, y, color);
    }
  }
  for (int x = (x1 - thicknessHalf).clamp(0, image.width - 1); 
       x < (x2 + thicknessHalf).clamp(0, image.width - 1); x++) {
    for (int y = (y1 - thicknessHalf).clamp(0, image.height - 1); 
         y < (y2 + thicknessHalf).clamp(0, image.height - 1); y++) {
      image.setPixel(x, y, color);
    }
  }
}

