variable "project_name" {
  description = "Base name for the corporate RAG platform"
  type        = string
  default     = "corp-rag"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "southcentralus"
}

variable "storage_containers" {
  description = "Blob containers for source manuals and query analytics"
  type        = set(string)
  default     = ["manuals", "query-logs"]
}
