#!/bin/bash

# azure_open_release.sh
#
#
# This script checks if the Azure CLI (az) is installed, retrieves the first pipeline run ID
# for a specific branch and opens the run in your default browser.
#
# Usage:
#   ./azure_open_release.sh <pipeline_id> <branch_name>
#
# Prerequisites:
#   - Azure CLI must be installed and configured on the system.
# Usage:
#   ./azure_open_release.sh
#
# Prerequisites:
#   - Azure CLI must be installed and configured on the system.
#
# Description:
#   The script executes the command `az pipelines runs list --pipeline-ids 28 -o table` to list
#   the pipeline runs for the specified pipeline ID (28). It filters the output to find the first
#   occurrence of a run associated with the release version 'release/2025.1'. If a matching run is
#   found, it constructs a URL using the run ID and opens it in the default web browser.
#
# Author: [Your Name]
# Date: [Current Date]
# Version: 1.0

PIPELINE_ID=$1
BASE_URL="https://dev.azure.com/acribis/AKDMS%20Website/_build/results"
BRANCH_NAME=$1

if ! command -v az &> /dev/null; then
    echo "Error: Azure CLI (az) is not installed. Cannot open release pipeline run."
    exit 1
fi

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <pipeline_id> <branch_name>"
    exit 1
fi

RUN_ID=$(az pipelines runs list --pipeline-ids "$PIPELINE_ID" -o table | grep "$BRANCH_NAME" -m 1 | awk '{print $1}')

if [ -z "$RUN_ID" ]; then
    echo "Error: No matching pipeline run found."
    exit 1
fi

BASE_URL="https://your_base_url.com/run"
URL="${BASE_URL}?buildId=${RUN_ID}"

xdg-open "$URL" 2>/dev/null || open "$URL" 2>/dev/null

