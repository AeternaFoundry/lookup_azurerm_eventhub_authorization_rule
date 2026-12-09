data "azurerm_eventhub_authorization_rule" "eventhub_authorization_rule_lookup" {
  for_each = var.eventhub_authorization_rule_lookup

  eventhub_name       = each.value.eventhub_name
  name                = each.value.name
  namespace_name      = each.value.namespace_name
  resource_group_name = each.value.resource_group_name
  listen              = each.value.listen
  manage              = each.value.manage
  send                = each.value.send

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

