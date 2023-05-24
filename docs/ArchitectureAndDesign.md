## Architecture and Design

### Logical architecture
- Movies and Moods UI - Refers to the user interface (their interaction with the app)
- Movies and Moods display logic - Refers to the logic of how the information is displayed to the user
- Firestore - Refers to the provider of our databases (movies, comments and users)
- Firebase Authentication - Refers to the provider of our authentication services
- TMDB API - Refers to the TMDB interface in order to display movie data in the app
- Gravatar - Refers to the API that manages and provides users' profile pictures

<p align="center" justify="center">
  <img width="469" alt="image" src="https://github.com/FEUP-LEIC-ES-2022-23/2LEIC13T2/assets/114681434/15ee2aae-458e-4e56-8715-3ce3b86387ab">
</p>

### Physical architecture

#### Technologies used

- Flutter - Framework for mobile applications, used to create the app
- Dart - Programming language, used by flutter
- API - Communication between two or more computers, necessary to use information from TMDB

#### Short description

- Moodie Application - Refers to the application running on each users' device
- TMDB API Server - Refers to the API server, which stores movie information from TMDB
- Firestore Server - Refers to the firestore server used to store profile information, movies and comments
- Firebase Authentication Server - Refers to the firebase authentication server, used to store users and their authentication state

<p align="center" justify="center">
  <img width="397" alt="image" src="https://github.com/FEUP-LEIC-ES-2022-23/2LEIC13T2/assets/114681434/763c80f0-a417-4ade-8026-13958a902e29">
</p>

### Vertical prototype

We chose to implement the main menu and the login page and it is possible to switch from one to another.

![ezgif com-optimize](https://user-images.githubusercontent.com/114681434/225151633-9c71de2a-d543-4cea-b002-00646b6dddf3.gif)
