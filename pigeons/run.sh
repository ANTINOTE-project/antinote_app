cd android/ || exit
./gradlew compileDevPlaystoreDebugSources
./gradlew compileDevPlaystoreReleaseSources
cd ..

dart run pigeon --input pigeons/native_background.dart
dart run pigeon --input pigeons/native_calendar.dart
dart run pigeon --input pigeons/native_login.dart
dart run pigeon --input pigeons/native_session.dart
