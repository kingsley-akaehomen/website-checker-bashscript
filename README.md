# Website Availability Checker

A lightweight Bash script that checks whether a website is online by sending an HTTP request and displaying the returned status code.

By default, the script checks [Google](https://google.com) and reports whether it is reachable.

## Features

- Simple and fast HTTP availability check
- Uses `curl` with no additional dependencies
- Returns a clear online or warning status message
- Works on macOS, Linux, and other Unix-like systems

## Requirements

- Bash
- `curl`

Check that both are installed:

```bash
bash --version
curl --version
```

### Install curl

**macOS** (if not already installed):

```bash
brew install curl
```

**Ubuntu/Debian:**

```bash
sudo apt update
sudo apt install curl
```

**Fedora:**

```bash
sudo dnf install curl
```

## Project Structure

```text
.
├── website-check.sh
└── README.md
```

## Setup

Clone the repository and enter the project directory:

```bash
git clone <repository-url>
cd tsacademy
```

## Make the Script Executable

Before running the script directly, add execute permission:

```bash
chmod +x website-check.sh
```

Verify the permissions:

```bash
ls -l website-check.sh
```

## Usage

### Run with Bash

This method does not require execute permissions:

```bash
bash website-check.sh
```

### Run the executable script

After making it executable:

```bash
./website-check.sh
```

## Example Output

When the website is reachable:

```text
Website is ONLINE. Status: 200
```

When the website is unreachable or returns another status:

```text
WARNING: Website may be DOWN. Status: 000
```

## Customize the Website

Open `website-check.sh` and change the `URL` value:

```bash
URL="https://example.com"
```

Save the file, then run the script again.

## Exit Codes

- `0` — The script completed successfully. This does not guarantee that the website is online.
- HTTP status `200` — The website responded successfully.

## Troubleshooting

- **`curl: command not found`**: Install `curl` using the instructions above.
- **Permission denied**: Run `chmod +x website-check.sh` or execute with `bash website-check.sh`.
- **Status `000`**: The request could not reach the server. Check the URL and your network connection.

## License

This project is provided as-is for educational use.
