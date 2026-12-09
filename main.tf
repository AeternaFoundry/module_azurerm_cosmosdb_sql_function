resource "azurerm_cosmosdb_sql_function" "cosmosdb_sql_functions" {
  for_each = var.cosmosdb_sql_functions

  body         = each.value.body
  container_id = each.value.container_id
  name         = each.value.name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

