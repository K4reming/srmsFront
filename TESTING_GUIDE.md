# SRMS Testing Instructions

## Fixed Issues

### 1. Android NDK Version

✅ **FIXED**: Updated `android/app/build.gradle.kts` to use NDK version `27.0.12077973`

### 2. Network Configuration

✅ **FIXED**: Updated network configuration to handle Android emulator

## Current Network Setup

The app is configured to connect to your server at:

- **Android Emulator**: `http://10.0.2.2:9090/api`
- **Fallback**: `http://localhost:9090/api`

## Server Requirements

For the app to connect to your Spring Boot server, ensure:

1. **Server is running** on `localhost:9090`
2. **API endpoint** `/api/menu/items` is available
3. **CORS is configured** to allow requests from the mobile app

### Sample API Response Expected

```json
[
  {
    "id": "1",
    "name": "Menu Item Name",
    "description": "Item description",
    "price": 12.99,
    "category": "Main Course",
    "image": "image_url_optional",
    "isAvailable": true,
    "preparationTime": "PT15M",
    "allergens": ["Gluten", "Dairy"],
    "nutritionalInfo": {
      "calories": 450,
      "protein": "25g"
    },
    "createdAt": "2025-01-01T00:00:00Z",
    "updatedAt": "2025-01-01T00:00:00Z"
  }
]
```

## Fallback Mode

If your server is not running, the app will automatically:

- ✅ Show mock data with 6 sample menu items
- ✅ Display "Using offline data" message
- ✅ Continue working normally

## Testing Steps

### 1. With Mock Data (Server Down)

```bash
cd C:\Users\m7md\srms
flutter run
```

- App will show mock data
- No server needed

### 2. With Real Server

1. Start your Spring Boot server on port 9090
2. Ensure `/api/menu/items` endpoint works
3. Run the app:

```bash
flutter run
```

### 3. Hot Reload Testing

While app is running:

- Press `r` for hot reload
- Press `R` for hot restart
- Press `q` to quit

## Server Configuration Example (Spring Boot)

```java
@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*") // Allow mobile app access
public class MenuController {

    @GetMapping("/menu/items")
    public List<MenuItem> getMenuItems() {
        // Return your menu items
    }
}
```

## Troubleshooting

### Connection Issues

- ✅ Check server is running on `localhost:9090`
- ✅ Verify CORS configuration
- ✅ Check firewall settings
- ✅ Try accessing `http://localhost:9090/api/menu/items` in browser

### Build Issues

- ✅ NDK version is now correctly set
- ✅ Run `flutter clean && flutter pub get`
- ✅ Restart Android Studio/VS Code

## Next Steps

1. **Start your Spring Boot server**
2. **Run the Flutter app**
3. **Test the menu functionality**
4. **Implement authentication endpoints**
5. **Add CRUD operations**

The app architecture is complete and ready for your API integration!
