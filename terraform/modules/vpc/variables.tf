variable "project_name"{
    description = "nom du projete pour prefixer et tagger toutes les ressources"
    type = string
}

variable "vpc_cidr"{
    description ="Plage d'adresses IP globale du réseau privé"
    type = string
    default  ="10.0.0.0/16"
}

variable "azs" {
  description = "Liste des deux Availability Zones AWS pour la haute disponibilité"
  type        = list(string)
  default     = ["eu-west-3a", "eu-west-3b"]
}