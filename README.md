# NBC Tools Homebrew Tap

Custom Homebrew tap for NBC tools and utilities.

## Installation

To install tools from this tap:

```bash
# Add the tap
brew tap nbctools/tap

# Install oci-store
brew install oci-store
```

## Available Formulas

### oci-store

Multi-backend Docker image storage CLI tool. Store and retrieve Docker images using cloud storage backends like AWS S3, Google Cloud Storage, and Azure Blob Storage.

**Features:**
- Push/pull Docker images to/from S3, GCS, and Azure Blob Storage
- OCI-compliant image format
- Cross-platform support (Linux, macOS, Windows)

**Usage:**
```bash
# Install
brew install oci-store

# Verify installation
oci-store --help

# Examples
oci-store s3 push -r us-east-1 my-bucket/app:v1.0 -i myapp:latest
oci-store gcs push -p my-project my-bucket/app:v1.0 -i myapp:latest
oci-store azure push -a myaccount my-container/app:v1.0 -i myapp:latest
```

## Repository

Source code and documentation: https://github.com/nbctools/oci-store

## Contributing

To update formulas in this tap, please submit a pull request or open an issue in the respective project repository.

## License

Individual formulas may have their own licenses. See each formula for details.
