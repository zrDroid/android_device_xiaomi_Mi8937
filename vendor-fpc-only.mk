# Keep the generated upstream vendor makefile unchanged. Import it in this
# product node, then filter its lists before inherit-product resolves them.
# Only fingerprint-specific packages are excluded; keep land FPC, its TAC
# helper and all unrelated vendor packages (including touchscreen firmware).
include vendor/xiaomi/Mi8937/Mi8937-vendor.mk

PRODUCT_PACKAGES := $(filter-out \
    land_fingerprint.land_goodix \
    land_gxfingerprint.land \
    land_libfp_client \
    land_libfpnav \
    land_libfpservice \
    prada_fingerprint.prada_goodix \
    prada_gxfingerprint.prada \
    prada_libfp_client \
    prada_libfpnav \
    prada_libfpservice \
    santoni_fingerprint.santoni_goodix \
    santoni_gxfingerprint.santoni \
    santoni_libfp_client \
    santoni_libfpservice \
    fingerprint.prada_fpc \
    fingerprint.santoni_fpc \
    fingerprint.ugg_fpc \
    gf_fingerprint.ugg \
    libgf_algo \
    libgf_ca \
    libgf_hal \
    libvendor.goodix.hardware.fingerprint@1.0-service \
    libvendor.goodix.hardware.fingerprint@1.0 \
    land_gx_fpcmd \
    land_gx_fpd \
    prada_gx_fpd \
    santoni_gx_fpcmd \
    santoni_gx_fpd \
    ,$(PRODUCT_PACKAGES))

# The ugg Goodix fingerprint trustlet is not needed on land.
PRODUCT_COPY_FILES := $(filter-out \
    vendor/xiaomi/Mi8937/proprietary/odm/firmware/ugg/goodixfp.% \
    ,$(PRODUCT_COPY_FILES))
