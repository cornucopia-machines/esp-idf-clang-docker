# The base image is Espressif's ESP-IDF image built for a single chip target; the GitHub workflow
# builds it from Espressif's own Dockerfile first, and sets BASE_IMAGE to it.
ARG BASE_IMAGE=latest
FROM ${BASE_IMAGE}

LABEL org.opencontainers.image.source=https://github.com/cornucopia-machines/esp-idf-clang-docker

# Removes the downloaded archives afterwards, as Espressif's Dockerfile does: esp-clang's is 355 MB
RUN $IDF_PATH/tools/idf_tools.py install esp-clang && \
    $IDF_PATH/tools/idf_tools.py install-python-env && \
    rm -rf $IDF_TOOLS_PATH/dist

RUN $IDF_TOOLS_PATH/python_env/*/bin/pip install \
    esp-idf-sbom \
    spdx-tools \
    git+https://github.com/matus-chochlik/ctcache.git
