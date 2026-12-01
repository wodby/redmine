# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := redmine
BASE_IMAGE_VERSION_SUFFIX := -trixie

BASE_IMAGE_DIGEST_6.1.6-trixie := sha256:bc29e3f219be1de00c5e34920c35c190341c845dfbc523a8d31f403c65694467
BASE_IMAGE_DIGEST_7.0.3-trixie := sha256:b804b9afbca37d908899b0cec3b1f40fac04779fe4e7ae8983044ba0eeee1feb

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
