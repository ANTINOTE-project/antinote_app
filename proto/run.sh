cd proto/ || exit
protoc -I="." --dart_out="../lib/data/protos/" "account.proto" "session.proto" "tasks.proto"
cd ..

cd android/ || exit
# This is the config that's used by IntelliJ to find the protobufs...
./gradlew :app:generateDevIndependentDebugProto --configuration-cache || cd ..