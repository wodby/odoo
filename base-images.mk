# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := odoo
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_18.0-20261124 := sha256:061cb1cfb8c43528992c5bc3c8376867637156da8fe76ff36cd63b51069d68ec
BASE_IMAGE_DIGEST_19.0-20261123 := sha256:3183c50b5b093d91920bc92bb5213f3cf2292ba3d7d37a53c591bc0f2ec2f260
BASE_IMAGE_DIGEST_20.0-20261123 := sha256:de237d2dcc399adff4ed49efedc85acd3e70aaac0c54ae12345ceb29b63632fe

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
