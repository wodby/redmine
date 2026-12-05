# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := redmine
BASE_IMAGE_VERSION_SUFFIX := -trixie

BASE_IMAGE_DIGEST_6.1.7-trixie := sha256:539e5c1a5d02e84f9336d73eb892a1ddd24f9f1902ab3a4711edc35ca65487f7
BASE_IMAGE_DIGEST_7.0.4-trixie := sha256:73ea085954a52f69f202b246b83919826e033a7746dd38db501b6a9753dfec2c

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
