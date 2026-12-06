# En device.mk del box:  $(call inherit-product, vendor/degnanf/aibox/aibox.mk)
PRODUCT_PACKAGES += \
    AiBox \
    privapp-permissions-com.degnanf.aibox
# Quitar el launcher de stock para que AI Box sea el unico HOME
# (en el .mk del producto: elimina Launcher3/Launcher3QuickStep de PRODUCT_PACKAGES).
