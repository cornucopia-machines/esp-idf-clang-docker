# ESP-IDF Docker image with Clang

Espressif's [ESP-IDF image](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-guides/tools/idf-docker-image.html), built for a single chip target, with the following added:

- [esp-clang](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-guides/tools/idf-tools.html#esp-clang)
- [IDF SBOM](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-guides/tools/idf-sbom.html)
- [spdx-tools](https://github.com/spdx/tools)
- [ctcache](https://github.com/matus-chochlik/ctcache)

Use the [GitHub Actions workflow](https://github.com/cornucopia-machines/esp-idf-clang-docker/actions/workflows/build.yml) to build the images for the desired versions of ESP-IDF and publish them to the GitHub Container Registry.
Find available tags among [ESP-IDF releases](https://github.com/espressif/esp-idf/releases).

The workflow builds one image per chip target, tagged with the ESP-IDF version and the target, such as
`ghcr.io/cornucopia-machines/esp-idf-clang:v6.1.1-esp32s3` and
`ghcr.io/cornucopia-machines/esp-idf-clang:v6.1.1-esp32c6`. Each has only its own
target's toolchains, and a shallow clone of ESP-IDF, unlike `espressif/idf`, which carries every
chip's toolchains and ESP-IDF's full history and is over 4 GB to download.

The same ESP-IDF image without the additions above is published as well, for jobs that don't need
Clang, such as building and testing: `ghcr.io/cornucopia-machines/esp-idf:v6.1.1-esp32s3` and
`ghcr.io/cornucopia-machines/esp-idf:v6.1.1-esp32c6`. esp-clang alone is 2.5 GB unpacked.

Images up to ESP-IDF v6.1.1, built from `espressif/idf` for all targets, are on Docker Hub as
`lptr/esp-idf-clang`.
