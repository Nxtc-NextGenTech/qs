# QS

A Flutter and Node.js project for rapid solution development.

## Features

- Cross-platform mobile app using Flutter
- Modular, maintainable codebase
- Node.js backend with RESTful API
- MongoDB integration for data storage

## Getting Started

### Frontend Setup

1. **Clone the repository:**

   ```bash
   git clone https://github.com/yourusername/qs.git
   cd qs/frontend
   ```

2. **Install dependencies:**

   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

### Backend Setup

1. **Navigate to backend directory:**

   ```bash
   cd ../backend
   ```

2. **Install dependencies:**

   ```bash
   npm install
   ```

3. **Configure environment variables:**

   - Create a `.env` file in the `backend` directory:
     ```
     MONGODB_URI=mongodb://localhost:27017/qs
     PORT=3000
     ```

4. **Start the backend server:**
   ```bash
   npm start
   ```

### MongoDB Connection Setup

- Ensure MongoDB is running locally or update `MONGODB_URI` in `.env` for remote access.
- The backend connects to MongoDB using the `MONGODB_URI` variable.

## Project Structure

```
qs/
├── frontend/         # Flutter mobile app
│   ├── lib/
│   │   ├── main.dart
│   │   └── ...
│   └── ...
└── backend/          # Node.js API server
    ├── src/
    │   ├── controllers/
    │   ├── models/
    │   ├── routes/
    │   └── app.js
    ├── .env
    └── ...
```

## API Documentation

The backend exposes a RESTful API. Example endpoints:

| Method | Endpoint    | Description            |
| ------ | ----------- | ---------------------- |
| POST   | /api/login  | Login for current user |
| POST   | /api/signin | Create a new user      |
| GET    | /api/users  | Get all users          |

- All endpoints use JSON.
- For authentication used jsonwebtoken.

## Requirements

- Flutter SDK (latest stable)
- Dart
- Node.js (LTS)
- MongoDB

## Contributing

Contributions are welcome! Please open issues or submit pull requests.

## License

MIT License.
