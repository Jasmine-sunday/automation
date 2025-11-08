variable "aws_access_key_id" {
  type    = string
  default = "ASIA4UI4BU5WLMOF6XDP"
}

variable "aws_secret_access_key" {
  type    = string
  default = "vIYze2UhaNCSiPjXBzacEu+IQiRPYIz5Y+9wLDYh"
}

variable "aws_session_token" {
  type    = string
  default = "IQoJb3JpZ2luX2VjEAoaCXVzLXdlc3QtMiJHMEUCIQCZwiVE1St91DIMNjg81Ph2OOIVJLL+zaYfL3VW1PrCpAIgTQd6lNjaEX6NeBPNfFKPZhhFBPE2weW3KTrt+pqXhn0qwAII0///////////ARABGgw4NjgxNzkwOTMzNTYiDBguEGNKgStG6iz7HyqUAlKhqM7s3zx8h2SRnQyLzhRl1uHvdkudu0K6+cmtbceY4x1SeJFKxm9B4H0g8yBuzXEHsDiPvpVrGrOK86ag81TFQC73V9XsK4vbZhGKHtH7njcLNZUwCHPkQdksUoJImrlwFHC4+b398KXIpaImygbSyrnDNW17u7nKjZUr8JJ3CzIDlyMCL9myzlAJRr9wb/L5euo8EZNnZqOhaVlQsqBhR88A8l8oRatD/ZIM4QdtB8mzvcXbM+6xne1/3K9SZJrCb70vMj+spcRFwSNqewRYOX5xnlqivDspKguDdREIEyzkSaOhZO4cL8fJLGl+sC0mBD6OUw/iG1K9F5jS1bKqlv6lftvBXCGwCH8OA2rDsQL7XTCppLzIBjqdAVHUnyjbZJ0cvdWlztnGoej0wT/+Z3tGE5gHv0b7tu+1wFqKunEaAvb/UIiRoaHxHE9jULbGqR01GfFIE5TArpmGYAhMBRYnslO5oxwt9OSz/+IkWgfIt14PsgsCD+FsbJVMwWFhvIIp8utBEp7CH9QBSt+Ie/w4HkA+UBeIs+9VfrMEjunjf102JcvBhJmjEvQwM5WFVK9HOrqhWN4="
}

variable "source_ip_block" {
  default = "0.0.0.0/0"
  type    = string
  validation {
    condition     = can(cidrnetmask(var.source_ip_block))
    error_message = "Must be a valid IPv4 CIDR block address."
  }
}

variable "group" {
  default     = "jenkins"
  description = "the name of the group we will be using for Ansible purposes"
}

variable "name" {
  default     = "jenkins"
  description = "the name of the instance we will be using for Ansible purposes"
}
