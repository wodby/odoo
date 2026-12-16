# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := odoo
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_18.0-20261215 := sha256:b57d218723e2ad163b115dc2903ed9ffff1a3c7f00d76ed8f4fcbc319ab92a84
BASE_IMAGE_DIGEST_19.0-20261215 := sha256:a1c9aa32ce78bd747ec936d4ba00fdbaca0529065ab33b67320cf9b12209ed79
BASE_IMAGE_DIGEST_20.0-20261215 := sha256:8109e617439aa929910f10eca84a6e79de20c08f731989bee5f9820b76bb03d1

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
