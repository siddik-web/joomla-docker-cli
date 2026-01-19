#!/bin/bash
# ----------------------------------------------------------------------------
#  Joomla Docker CLI - Remove Site Script
#  Author: Md Siddiqur Rahman
#  Description: safely removes a site, its containers, and volumes.
# ----------------------------------------------------------------------------

set -e 

SITE_NAME=$1


# check if passed site name
if [[ -z "$SITE_NAME" ]]; then
    echo "Site Name is Required"
    exit 1;
fi

if [ -d ./sites/$SITE_NAME ]; then
    echo "Removing site: $SITE_NAME..."
    cd ./sites/$SITE_NAME
    
    # Check if compose file exists before trying to down
    if [ -f compose.yml ]; then
        # Stop containers and remove volumes (-v)
        docker compose down -v
    fi
    
    cd ..
    rm -rf "$SITE_NAME"
    echo "Site $SITE_NAME removed successfully."
else
    echo "Site directory ./sites/$SITE_NAME does not exist."
fi
