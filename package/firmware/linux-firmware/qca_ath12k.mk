Package/ath12k-firmware-wcn7850 = $(call Package/firmware-default,WCN7850 ath12k firmware)
define Package/ath12k-firmware-wcn7850/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/WCN7850/hw2.0
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/ath12k/WCN7850/hw2.0/*.bin $(1)/lib/firmware/ath12k/WCN7850/hw2.0/
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/ath12k/WCN7850/hw2.0/*.txt $(1)/lib/firmware/ath12k/WCN7850/hw2.0/
endef
$(eval $(call BuildPackage,ath12k-firmware-wcn7850))

Package/ath12k-firmware-qcn9274 = $(call Package/firmware-default,QCN9274 ath12k firmware)
define Package/ath12k-firmware-qcn9274/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN9274/hw2.0
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/ath12k/QCN9274/hw2.0/* $(1)/lib/firmware/ath12k/QCN9274/hw2.0/
endef
$(eval $(call BuildPackage,ath12k-firmware-qcn9274))

Package/ath12k-firmware-ipq5424 = $(call Package/firmware-default,IPQ5424 ath12k firmware)
define Package/ath12k-firmware-ipq5424/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5424/hw1.0
	$(INSTALL_DATA) \
		$(PKG_BUILD_DIR)/ath12k/IPQ5424/hw1.0/* $(1)/lib/firmware/ath12k/IPQ5424/hw1.0/
	# Keep the firmware names requested by the IPQ5424 device tree.
	$(LN) q6_fw0.mbn $(1)/lib/firmware/ath12k/IPQ5424/hw1.0/q6_fw0.mdt
	$(LN) q6_fw1.mbn $(1)/lib/firmware/ath12k/IPQ5424/hw1.0/q6_fw1.mdt
	$(LN) iu_fw.mbn $(1)/lib/firmware/ath12k/IPQ5424/hw1.0/iu_fw.mdt
endef
$(eval $(call BuildPackage,ath12k-firmware-ipq5424))
