#!/bin/bash
docker compose run --rm sop_web_app npm run build
NODE_ENV=production docker compose up
