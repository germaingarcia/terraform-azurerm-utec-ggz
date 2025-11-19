locals {
  central          = "Central US"
  name_rg          = "rg${var.name_rg}curso"
  name_storage     = "stac${var.name_stac}curso"
  name_kv          = "akv${var.name_kv}curso"
  name_appinsights = "appinsights${var.name_appinsights}curso"
  name_ml          = "mlw${var.name_ml}curso"

  tags = {
    organizacion = "utec"
    tipo         = "curso"
  }

  environments = {
    utec = local.central
  }
}