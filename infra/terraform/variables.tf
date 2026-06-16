variable "aws_region" {
  description = "Región de AWS para desplegar la infraestructura"
  type        = string
  default     = "us-east-1"
}

variable "db_name" {
  description = "Nombre de la base de datos principal"
  type        = string
  default     = "logistics_db"
}

variable "db_username" {
  description = "Usuario admin de la DB"
  type        = string
  default     = "dbadmin"
}

variable "db_password" {
  description = "Contraseña de la DB (Debería ser inyectada por Secrets Manager en producción)"
  type        = string
  sensitive   = true
}
