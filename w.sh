#!/bin/bash

# Simple Weather Script using wttr.in

# Default location (can be changed with command line argument)
LOCATION=""

# Help function
show_help() {
    echo "Usage: $(basename "$0") [location] [options]"
    echo
    echo "Examples:"
    echo "  $(basename "$0")                  # Show weather for default location"
    echo "  $(basename "$0") new+york         # Show weather for New York"
    echo "  $(basename "$0") london -f        # Show 3-day forecast for London"
    echo
    echo "Options:"
    echo "  -f, --forecast    Show 3-day forecast instead of current weather"
    echo "  -h, --help        Show this help message"
    echo
    echo "Note: Use + instead of spaces in location names (e.g., 'new+york')"
}

# Parse arguments
FORECAST=false
while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help)
            show_help
            exit 0
            ;;
        -f|--forecast)
            FORECAST=true
            shift
            ;;
        *)
            if [[ -z "$LOCATION" ]]; then
                LOCATION="$1"
            else
                echo "Error: Too many arguments"
                show_help
                exit 1
            fi
            shift
            ;;
    esac
done

# Set default location if none provided
if [[ -z "$LOCATION" ]]; then
    # Try to detect location based on IP
    LOCATION=$(curl -s https://ipinfo.io/city 2>/dev/null | tr ' ' '+')
    if [[ -z "$LOCATION" ]]; then
        LOCATION=""
    fi
fi

# Construct URL
if [[ "$FORECAST" == true ]]; then
    URL="https://wttr.in/${LOCATION}?1Fnq"
else
    URL="https://wttr.in/${LOCATION}?0q"
fi

# Get weather data
echo "Fetching weather data..."
echo

curl -s "$URL" | head -n -1

echo

