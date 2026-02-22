variable "do_token" {
  description = "DigitalOcean API token"
  type        = string
  sensitive   = true
}

variable "droplet_name" {
  description = "Droplet name"
  type        = string
}

variable "droplet_region" {
  description = "Droplet region (e.g. lon1)"
  type        = string
  default     = "lon1"
}

variable "droplet_size" {
  description = "Droplet size slug (e.g. s-1vcpu-1gb)"
  type        = string
  default     = "s-1vcpu-1gb"
}

variable "droplet_image" {
  description = "Droplet image slug (e.g. ubuntu-22-04-x64)"
  type        = string
  default     = "ubuntu-22-04-x64"
}