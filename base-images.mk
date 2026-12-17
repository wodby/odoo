# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := odoo
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_18.0-20261215 := sha256:e8a19805ceb349f5b0755516a49adb367b95e40be1f479dd49a5c431c632a2aa
BASE_IMAGE_DIGEST_19.0-20261215 := sha256:0b0bac1f55c6d36fbad228601eba490ba7ac819d8e08eb8c25221675ebc10de7
BASE_IMAGE_DIGEST_20.0-20261215 := sha256:6db78f0b6876775dca62bd693b847e589b0c6b9c49ff5dea3a805c0f614d0655

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
