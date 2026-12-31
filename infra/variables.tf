variable "environment" {
  description = "Which copy of the service this is"
  type        = string
  validation {
    condition     = contains(["staging", "production"], var.environment)
    error_message = "Use staging or production."
  }
}

variable "network" {
  description = "The address range for this environment's network"
  type        = string
}

variable "confirmation_timeout" {
  description = "Seconds a worker has to send a confirmation before another worker tries"
  type        = number
}
