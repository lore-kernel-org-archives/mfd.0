Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673832;
	b=GGT1ACIatsjzi8wJPH2dRwKjbkhz6hqwM3CB5J3HLaEcJbNyCY+aCdOvPwLmmtPZi7jx
	 jQypYMc8yeDdliqn+fv/E8KqJuINf+RMIqL92zx0S14AIMMHvmdnuXqpGxItEquSWJ86S
	 sNLgqHb5krabEv3ehEDPSLbz9FXw93OMAxY3qmRRr2rMCWrUp1wSexNxeFzRuWqf3IbEU
	 gfsiqM8+88IzTnSetnTpV6yJXZZGwzgfutgctt4gzvNQ32PcV+ntaNiRscVmSVrmuk0LL
	 PRWrLXBdWB9AdQWTSesA11D7TRPz2JCNzaptLCSAcymrjEfeZmpICDaH9TeaajLTB8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
	b=fl0vI2oG+z37Z2uDTn90Zn7+7kiecRgCSSv5Fgs+rFX+LeWeBl/tnzi2urQqCLPp77ED
	 u+WyyKKc32Z8z0FymJq5hEyt0RbumMOiCVIf+T/Qtz/gUtOFj5PYACl5Oe99yoPzZOmZG
	 GC4iNSkLeITyytFTCdcevjUFPtAt9CclIII/+8/UaYWcHkqKSd0uflg6XmIX5fMqmvNp5
	 Rw2ma0Yq4FJAMGwJ5siluZ9KpYOETaW1Ooy2oSgtFCtXRrsHx+mK8i7Jzve/XoC7PX6il
	 S7F72ZxnieXDlfi4+HBMiF0jyHkPZyN69WEDiqWkHfp96A+932Jy22jwIslo6nkyt/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYbKs1Ir;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175C8606A32F
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 09:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 175C8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYbKs1Ir
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so1852214e87.2
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 01:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797673829; x=1798278629; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=QYbKs1IrEgYLS4Nfj10uz+aZN5XBtCBCaBwiHgav3CwOCtUOhBwaL6mAL67jVosnbe
         d3vlStI3Rj+7tq1kd9Kos2gpmyAbA+T8QQfg9VzBJL9UrTBhH8jQQrt1UbY720CScCIR
         e7cubFkDVamaTm3Yjkc04Ln6LVK1KSjCtfIWI8Y0iK69DEBUvMoCcnp8LRm4unw+uLc+
         JaPKjOTSYAB4Y9MEbhz6lBXjDTUKqV4wGsrptph+EAPBSMY0Lcor3LAxVQ++cZev8vs2
         fIgxJQjFiQySGVH9KFpkvWUEEHcB9Lg7+NjhfeD3NxHeWNNxZOxBuSD/8s+JzHDpkXfM
         BZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673829; x=1798278629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=LMjKpF9or0wqqx6/YI77yo1a8pc3bTYhL4VFXbgouMVcw27+W5x70st90VLTBtI6EC
         FZRXVBmwIxS8Yim6unCE/nCvMOxrKzpAMAbqgxzPDLpd9nOhmoyMUebBvs18p3ct4PCp
         hOXdP6dtTQyGZGflW98L3REmt5LcMpqJIGN88J/1xlGEgPw7O5TJ/pp8xFc7B1GmEei8
         JempSvphU5jMqGWg6NzpJ8cgXA24UR8RSroV3a6YqroJLFtTw2WQUZptoeRWLBjf0alY
         IrMHmdDUUzFaJNswBr6Xl4YSj5lmI/+JlN2AFo77wbIpj7EaS1FJKTpnDKg83zVN52Nt
         BXCw==
X-Forwarded-Encrypted: i=1; AL+hErHBs9MIarVH8rviLrdmUoGfW5hVvP9qbdvgyRlj/5hrUvHo7J3dnvUTOtoQPhaCESuwva4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFIuQpPhQpMLO6f0KbLAnC7vYeePd7vVe70sKbO7rZzLNhZK9+Z
	EHCWeotcmCtuB6GtSmihrQPS7UVebvjNEdKRIZ0XBAOQ7QqM7CxM8EtMq9UkouovKoQ=
X-Gm-Gg: AZFdTZelHnnLiGyuwVrORIpMuJzSOLUCY/n1A/8DOQ2pSzxRGCAfWorrsvx90QhYiyb
	LzUIFKw3j2Es9lNfyQAm8chFaZR7n0EkRPxw6dteutRj+chdG25DdX9VLxv4wEtwdV7FbqPuphp
	fiNWCSyHEi88N+ggLlYQbviVakro7oTozNAjSAn6HA9R8QfjgkSjQQy98qEQKNyfVCli19Ma96m
	uCcXWPqLx6KOBuZ1WCEziHnBXQLIUbz4LVkj3Oy88JZLArw6HFD+I3AFwXeD2LWG840OxwtG36N
	5dUfa0tHNXPLeDqjMEOOu5Wwh/1U74UKZiCefreX51fg6H+5tdVB43oKBfwLWwLZnHl5ZJGgFuH
	eRLjW8GV7NuwSl/5fm4FUqC3N0blTB1Fys7xmNcue1sIn00/IxKP9fmQNtRFWVHCyQZtTyXVxsc
	GxCl2I7cCNdYRMVEiT1beXk2g1MMbqcZcBdQPjxhEF/vND5tN6wyjGDsdX66zwAg1+hHhGABqcG
	65HK41hDWLdjsy2FsZlF+BnpYzb20Rlm9NJRSH/xSvCQlP54iGlXzWYcdUExOYRcHbUE4L4xh5+
	yg/JHoTAdb81YINoYayrkrT4RBupA4aaN3oYRu3biEIoaihQQ4c5MQb0uS5Y9p+foFENydlvCZi
	NRkyzvXis5JjydXGRbEmbVL3RCHZzIZQfEDfNdtQA+/fvEOrk3ItEuR1X7SfX94N9yTu/zgz7Fu
	5/H5bKekIs7QF0zBT734h36D5qIzQPqUSo5ZsoofMddsnt+5hCZrjz
X-Received: by 2002:a05:6512:3b11:b0:5c5:84d1:4b3f with SMTP id 2adb3069b0e04-5c584d14d75mr93736e87.37.1797673829011;
        Sat, 19 Dec 2026 01:50:29 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm3766551fa.34.2026.12.19.01.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:50:28 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH RFC 06/12] usb: typec: qcom: Add gen1 Type-C port support
Date: Sat, 19 Dec 2026 11:50:17 +0200
Message-ID: <20261219095017.2252365-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz> <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Sep 26, 2026 at 02:40PM +0200, David Heidelberg via B4 Relay wrote:
> +	/* Disable first so the state machine restarts toggling. */
> +	ret = gen1_typec_set_power_role(port, TYPEC_DISABLE_CMD);
> +	if (ret)
> +		goto out;
> +
> +	ret = gen1_typec_set_power_role(port, role);

On the Mi 9 SE (PM660) this restart raises no interrupt when a partner
stays attached across it, and TCPM can then wait in TOGGLING for good.

I hit it when reloading qcom_pmic_tcpm with a USB cable plugged in, on
both reloads. qcom_smbx takes the port as its supplier, so it probes
again right after the port registers, and its init rewrites the power
role bits (the overlap from my earlier mail). CC comes back 100 ms into
PORT_RESET_WAIT_OFF, where TCPM ignores it, and nothing follows the
start of toggling:

  CC1: 0 -> 0, CC2: 0 -> 3 [state PORT_RESET_WAIT_OFF, polarity 0, connected]
  state change PORT_RESET_WAIT_OFF -> SNK_UNATTACHED [delayed 920 ms]
  Start toggling
  state change SNK_UNATTACHED -> TOGGLING [rev1 NONE_AMS]

There is no partner until the cable is replugged. It can happen at boot
too: in one boot with the cable plugged in there was still no partner
45 s in. In the boot I described before, CC came back the same way but
TCPM recovered, so it depends on timing.

Reading TYPEC_STATUS_4 after the role write and calling tcpm_cc_change()
when CC_ATTACHED is set fixes it here: TCPM reads CC right after "Start
toggling", attaches and reaches SNK_READY with a partner registered.

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index b4e3e49664f9..84059abe44a0 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -399,6 +399,7 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	unsigned int role;
 	unsigned int try_src = 0;
 	unsigned int try_snk = 0;
+	unsigned int status4 = 0;
 	int ret;
 
 	switch (port_type) {
@@ -440,9 +441,23 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		goto out;
 
 	ret = gen1_typec_set_power_role(port, role);
+	if (ret)
+		goto out;
+
+	ret = regmap_read(port->regmap, port->base + TYPEC_STATUS_4_REG,
+			  &status4);
 
 out:
 	mutex_unlock(&port->lock);
+
+	/*
+	 * A partner that stays attached across the disable, such as a cable
+	 * plugged in before TCPM's port reset, raises no interrupt: tell TCPM
+	 * to read the CC state.
+	 */
+	if (!ret && (status4 & CC_ATTACHED) && port->tcpm_port)
+		tcpm_cc_change(port->tcpm_port);
+
 	return ret;
 }
 
