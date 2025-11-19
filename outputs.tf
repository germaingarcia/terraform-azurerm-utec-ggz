#output "id_storage_account" {
#  value = azurerm_storage_account.storage.id
#}

output "id_storage_account" {
  value = {
    for clave, recurso in azurerm_storage_account.storage :
    clave => recurso.id
  }
}

output "name_storage_account" {
  value = {
    for clave, recurso in azurerm_storage_account.storage :
    clave => recurso.name
  }
}

output "id_machine_learning_workspace" {
  value = {
    for clave, recurso in azurerm_machine_learning_workspace.ml :
    clave => recurso.id
  }
}

output "name_machine_learning_workspace" {
  value = {
    for clave, recurso in azurerm_machine_learning_workspace.ml :
    clave => recurso.workspace_id
  }
}
  