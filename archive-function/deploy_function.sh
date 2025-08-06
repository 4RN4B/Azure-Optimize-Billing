cd archive-function/function_code
zip -r ../function.zip .
az functionapp deployment source config-zip \
  --name billing-archiver \
  --resource-group billing-archive-rg \
  --src ../function.zip