cd android/ || exit
./gradlew compileDevPlaystoreDebugSources --configuration-cache
./gradlew compileDevPlaystoreReleaseSources --configuration-cache
cd ..

dart run pigeon --input pigeons/native_calendar.dart
dart run pigeon --input pigeons/native_login.dart
dart run pigeon --input pigeons/native_session.dart
dart run pigeon --input pigeons/native_tasks.dart
