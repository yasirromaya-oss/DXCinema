# Mock Data Service

This service provides demo data for the DXCinema app when the backend is unavailable.

## Features

- **Demo Images**: Uses placeholder image services (Picsum Photos) for posters, covers, and actor images
- **Demo Videos**: Uses sample video URLs from Google Cloud Storage
- **Complete Data Models**: Provides mock data for all API endpoints including:
  - Slider/Home content
  - Collections
  - Movie Details
  - Series Details
  - Seasons & Episodes
  - Search Results
  - Categories/Genres/Countries
  - Notifications
  - Posts
  - Feedback

## Usage

The `NetworkLayer` automatically uses mock data when `useMockData` is set to `true` (default).

To switch between mock and real API:
```swift
NetworkLayer.shared.useMockData = true  // Use mock data
NetworkLayer.shared.useMockData = false // Use real API (will fallback to mock on failure)
```

## Demo Content

The mock data includes popular movies and TV shows like:
- The Dark Knight
- Inception
- Interstellar
- Breaking Bad
- Game of Thrones
- And more...

All images and videos use placeholder services that provide random content, making the app functional for testing and demonstration purposes.
