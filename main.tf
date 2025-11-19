resource "azurerm_resource_group" "rg" {
  for_each = local.environments
  name     = "${local.name_rg}-${each.key}"
  location = each.value
  tags     = local.tags
}

resource "azurerm_storage_account" "storage" {
  for_each                 = local.environments
  name                     = "${local.name_storage}${each.key}"
  resource_group_name      = "${local.name_rg}-${each.key}"
  location                 = each.value
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
  tags                     = local.tags
  depends_on               = [azurerm_resource_group.rg]
}

resource "azurerm_application_insights" "appinsights" {
  for_each            = local.environments
  name                = "${local.name_appinsights}${each.key}"
  resource_group_name = "${local.name_rg}-${each.key}"
  location            = each.value
  tags                = local.tags
  application_type    = "web"
  depends_on          = [azurerm_resource_group.rg]
}

data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  for_each            = local.environments
  name                = "${local.name_kv}${each.key}"
  resource_group_name = "${local.name_rg}-${each.key}"
  location            = each.value
  sku_name            = "standard"
  tags                = local.tags
  tenant_id           = data.azurerm_client_config.current.tenant_id
  depends_on          = [azurerm_application_insights.appinsights]
}

resource "azurerm_machine_learning_workspace" "ml" {
  for_each            = local.environments
  name                = "${local.name_ml}${each.key}"
  resource_group_name = "${local.name_rg}-${each.key}"
  location            = each.value
  tags                = local.tags
  sku_name            = "Basic"

  storage_account_id      = azurerm_storage_account.storage[each.key].id
  key_vault_id            = azurerm_key_vault.kv[each.key].id
  application_insights_id = azurerm_application_insights.appinsights[each.key].id

  identity {
    type = "SystemAssigned"
  }
  depends_on          = [azurerm_key_vault.kv]
}