# Online Course Website

## Prerequisites
- JDK 17
- Windows (PowerShell/CMD)
- Gradle Wrapper is included (`gradlew.bat`)

## Run the website
1. Open a terminal in the project root directory:
   - `c:\Users\Administrator\Desktop\Online Course Website`
2. Start the server (default port: `8080`):
   ```bat
   .\gradlew.bat bootRun
   ```

## Access the app
- Home: `http://localhost:8080/`
- Login: `http://localhost:8080/login`

## Test accounts (seeded on startup)
- Teacher: `teacher / teacher123`
- Student: `student / student123`

## Stop the server
- Press `Ctrl + C` in the terminal running `bootRun`.

