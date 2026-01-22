
#!/bin/bash

# OAS Package Generator
# Generates .NET, Angular, and Axios packages based on .env configuration

set -e  # Exit on any error

echo "🚀 OAS Package Generator Starting..."

# Load environment variables
if [ ! -f .env ]; then
    echo "❌ .env file not found!"
    exit 1
fi

export $(grep -v '^#' .env | xargs)

# Validate required variables
if [ -z "$APP_VERSION" ]; then
    echo "❌ APP_VERSION not set in .env"
    exit 1
fi

echo "📋 Configuration loaded:"
echo "  APP_VERSION: $APP_VERSION"
echo "  GENERATE_DOTNET_SERVER: $GENERATE_DOTNET_SERVER"
echo "  GENERATE_DOTNET_CLIENT: $GENERATE_DOTNET_CLIENT"
echo "  GENERATE_ANGULAR_CLIENT: $GENERATE_ANGULAR_CLIENT"
echo "  GENERATE_AXIOS_CLIENT: $GENERATE_AXIOS_CLIENT"
echo "  GENERATE_DART_HTTP_CLIENT: $GENERATE_DART_HTTP_CLIENT"
echo "  GENERATE_DART_DIO_CLIENT: $GENERATE_DART_DIO_CLIENT"
echo ""

# Create output directory
mkdir -p out

# Function to generate .NET Server package
generate_dotnet_server() {
    if [ "$GENERATE_DOTNET_SERVER" = "true" ]; then
        echo "🔨 Generating .NET Server package..."
        java -cp ./bin/yaver-generator-cli.jar:./bin/openapi-generator-cli.jar \
          org.openapitools.codegen.OpenAPIGenerator \
          generate \
          -g yaver-cs-fastendpoints \
          -i swagger.yaml \
          -o out/yaver-cs-fastendpoints \
          --additional-properties=packageName="${API_NAME}" \
          --additional-properties=targetFramework="${API_FRAMEWORK}" \
          --additional-properties=packageVersion="${APP_VERSION}"
        echo "✅ .NET Server package generated"
    else
        echo "⏭️  Skipping .NET Server package generation"
    fi
}

# Function to generate Angular Client package
generate_angular_client() {
    if [ "$GENERATE_ANGULAR_CLIENT" = "true" ]; then
        echo "🔨 Generating Angular Client package..."
        java -cp ./bin/yaver-generator-cli.jar:./bin/openapi-generator-cli.jar \
          org.openapitools.codegen.OpenAPIGenerator \
          generate \
          -g yaver-ts-angular \
          -i swagger.yaml \
          -o out/ts-angular \
          --additional-properties=npmName="${ANGULAR_NAME}" \
          --additional-properties=configurationPrefix="${ANGULAR_PREFIX}" \
          --additional-properties=npmVersion="${APP_VERSION}" \
          --additional-properties=useSingleRequestParameter=true \
          --additional-properties=ngVersion="${ANGULAR_VERSION}"
        echo "✅ Angular Client package generated"
    else
        echo "⏭️  Skipping Angular Client package generation"
    fi
}

# Function to generate Axios Client package
generate_axios_client() {
    if [ "$GENERATE_AXIOS_CLIENT" = "true" ]; then
        echo "🔨 Generating Axios Client package..."
        java -cp ./bin/openapi-generator-cli.jar \
          org.openapitools.codegen.OpenAPIGenerator \
          generate \
          -g typescript-axios \
          -i swagger.yaml \
          -o out/ts-axios \
          --additional-properties=npmName="${AXIOS_NAME}" \
          --additional-properties=npmVersion="${APP_VERSION}" \
          --additional-properties=useSingleRequestParameter=true \
          --additional-properties=withInterfaces=true \
          --additional-properties=typescriptThreePlus=true
        echo "✅ Axios Client package generated"
    else
        echo "⏭️  Skipping Axios Client package generation"
    fi
}

# Function to generate Dart HTTP Client package
generate_dart_http_client() {
    if [ "$GENERATE_DART_HTTP_CLIENT" = "true" ]; then
        echo "🔨 Generating Dart HTTP Client package..."
        java -cp ./bin/openapi-generator-cli.jar \
          org.openapitools.codegen.OpenAPIGenerator \
          generate \
          -g dart \
          -i swagger.yaml \
          -o out/dart-http \
          --additional-properties=pubName="${DART_HTTP_NAME}" \
          --additional-properties=pubVersion="${APP_VERSION}" \
          --additional-properties=useSingleRequestParameter=true \
          --additional-properties=withInterfaces=true \
          --additional-properties=typescriptThreePlus=true
        echo "✅ Dart HTTP Client package generated"
    else
        echo "⏭️  Skipping Dart HTTP Client package generation"
    fi
}

# Function to generate Dart Dio Client package
generate_dart_dio_client() {
    if [ "$GENERATE_DART_DIO_CLIENT" = "true" ]; then
        echo "🔨 Generating Dart Dio Client package..."
        java -cp ./bin/openapi-generator-cli.jar \
          org.openapitools.codegen.OpenAPIGenerator \
          generate \
          -g dart-dio \
          -i swagger.yaml \
          -o out/dart-dio \
          --additional-properties=pubName="${DART_DIO_NAME}" \
          --additional-properties=pubVersion="${APP_VERSION}" \
          --additional-properties=useSingleRequestParameter=true \
          --additional-properties=withInterfaces=true \
          --additional-properties=typescriptThreePlus=true
        echo "✅ Dart Dio Client package generated"
    else
        echo "⏭️  Skipping Dart Dio Client package generation"
    fi
}

# Function to generate .NET Client package
generate_dotnet_client() {
    if [ "$GENERATE_DOTNET_CLIENT" = "true" ]; then
        echo "🔨 Generating .NET Client package..."
        mkdir -p out
        java -jar bin/openapi-generator-cli.jar generate \
          -g csharp \
          -i swagger.yaml \
          -o out/yaver-cs-client \
          --additional-properties=packageName="${DOTNET_CLIENT_NAME}" \
          --additional-properties=targetFramework="${DOTNET_CLIENT_FRAMEWORK}" \
          --additional-properties=packageVersion="${APP_VERSION}"
        echo "✅ .NET Client package generated"
    else
        echo "⏭️  Skipping .NET Client package generation"
    fi
}

# Generate packages based on configuration
echo "🏭 Starting package generation..."
echo ""

generate_dotnet_server
echo ""

generate_dotnet_client
echo ""

generate_angular_client
echo ""

generate_axios_client
echo ""

generate_dart_http_client
echo ""

generate_dart_dio_client
echo ""

echo "🎉 Package generation completed!"

# Show summary
echo ""
echo "📦 Generated packages summary:"
if [ "$GENERATE_DOTNET_SERVER" = "true" ]; then
    echo "  ✅ .NET Server: out/yaver-cs-fastendpoints/"
fi
if [ "$GENERATE_DOTNET_CLIENT" = "true" ]; then
    echo "  ✅ .NET Client: out/yaver-cs-client/"
fi
if [ "$GENERATE_ANGULAR_CLIENT" = "true" ]; then
    echo "  ✅ Angular Client: out/ts-angular/"
fi
if [ "$GENERATE_AXIOS_CLIENT" = "true" ]; then
    echo "  ✅ Axios Client: out/ts-axios/"
fi
if [ "$GENERATE_DART_CLIENT" = "true" ]; then
    echo "  ✅ Dart Client: out/dart/"
fi
if [ "$GENERATE_DIO_CLIENT" = "true" ]; then
    echo "  ✅ Dart Dio Client: out/dart-dio/"
fi

echo ""
echo "🚀 Ready for building and publishing!"
