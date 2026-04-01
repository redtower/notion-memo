#!/bin/bash

# .env 読み込み
if [ -f .env ]; then
  set -a
  . ./.env
  set +a
fi
dbid="${NOTION_DBID}"

while getopts t:b: OPT
do
    case $OPT in
        "t" ) title="$OPTARG" ;;
        "b" ) body="$OPTARG" ;;
    esac
done

curl 'https://api.notion.com/v1/pages' \
  -H "Authorization: Bearer ${NOTION_TOKEN}" \
  -H "Content-Type: application/json; charset=utf-8" \
  -H "Notion-Version: 2022-06-28" \
  --data "{
    \"parent\": { \"database_id\": \"${dbid}\" },
    \"properties\": {
        \"title\":  { \"title\": [{ \"text\": { \"content\": \"${title}\" }}]}
    },
    \"children\": [
        {
            \"object\": \"block\",
            \"type\": \"paragraph\",
            \"paragraph\": {
                \"rich_text\": [{
                    \"type\": \"text\",
                    \"text\": { \"content\": \"${body}\" }
                }]
            }
        }
    ]
  }"

