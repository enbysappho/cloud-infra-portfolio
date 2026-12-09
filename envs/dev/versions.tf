terraform {
  required_version = ">= 1.3"

  required_providers {
    huaweicloud = {
      source  = "huaweicloud/huaweicloud"
      version = "~> 1.60"
    }
  }
}

# Credentials come from environment variables, never from files in this repo:
#   HW_ACCESS_KEY, HW_SECRET_KEY, HW_REGION_NAME (e.g. cn-east-3)
provider "huaweicloud" {}
