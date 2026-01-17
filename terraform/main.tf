resource "azurerm_resource_group" "rg" {
  name     = "rg-devops-lab01"
  location = var.location
}
