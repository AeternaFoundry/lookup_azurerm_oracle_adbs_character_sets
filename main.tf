data "azurerm_oracle_adbs_character_sets" "oracle_adbs_character_sets_lookup" {
  for_each = var.oracle_adbs_character_sets_lookup

  location = each.value.location

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

