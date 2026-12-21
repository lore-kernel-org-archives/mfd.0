Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845737;
	b=pOiOZM6qik0T4l+0i5hbC5xOxJE3m1b7G7AdKWXMat0ehCM4Qo1Wbo7S09p6v2srnWex
	 O3RfxNoAUyEv9vaW4sP5ibOzNwuFNrwo69UmYzEDhuFjR0sh9HoohGVZEmNe1Kb6ki30k
	 ZZiymrmmPrlDc08BMBaoOUVXDHvnOWxKnKDkeGI7+I4VULDCkbuV1erPJ5KfheKMWm4MS
	 Emz3VANk/e+7sIDn7F7O13D93Xc+lM01WNfzdHXewyfA/+V94REpBsgIhoJPouo+erdfC
	 bk9AW964f7mzzLgVc8GHkWtecyDaNYhmVohFv/H5MLpFV9Z5njMR/HyATV3frd9rSGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
	b=p79cvsrHe9H277WdHwEMjWgx0oC2sH0o96P6DiUtxy21q5JZ1GhuCrkWx32TL/lB/cPX
	 EQYlj3MIMm+32PMcrg/blDStQOYxomnodU1kGVzCPDQ+bhigT4O0U7PCImG1oueXfGBtN
	 BbszgBNDuZpeVYcE6PLE0U8MXNcADi8pAui3y1Megh+0QIzOtef7F5Q81DnmI3sVPvFMB
	 hafLIhWf1YA0Xzc8pJX/RX/14QdXTvtTzGRpgYhNojwgDwv2QKPmvVw1RzJnKWanYQqFm
	 FHCH+rDL5z7EwXH6ZLj/5n48vJx2edkBwDT2bgRQ0dtlvj/bCYPZbzi/cbYlrzX4ewg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMg3Fa1E;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E75606A6AA
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E75606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMg3Fa1E
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso39999761fa.3
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845735; x=1798450535; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=VMg3Fa1Enfrsk9zmgKD0X9zepiRyQQtEEkD2zI8kqEzcjXtvGiyJafn5RsmdLF5liJ
         IKv4u4tIBtV3ExwHKdzwm7mfjDa29i65DaoR/MZqjju2+MTh/sYU0HimEvBTnGEYOUvI
         HdVvVZ7r362KVelAgIFif3gGqvifGqQcFoRPHD4IdcqvDZg/VonMGJhBPMJjJ90c2aBx
         rqXK4kgiJ5HdUSYtBd5iqclupAqosF2FZFQPWYoatqX7cMB0hNX7OqSd77Py2e/WOHVB
         jZMbBrwtErfIUWYQnfT8aSIyasexgD/hdCjkhc7pcZaJBfH/EyfBOMZrIuOKsP5pM8H3
         S0Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845735; x=1798450535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=oD//ztAjvwlk2ksoqp/SbN94cBiByTSzj3WqV5+NV4zjf5wwgCMZ5tEVi3bFADLEjG
         C7uYFdl9Rn7Ypi54tIX6k9MSPtXXR3eLUSr5crLDf5MhJ8mzbmR0iNrrBruVeWncK6pd
         ex5WwcXV6uRmKq5KxxtDG6gQmc+vIo6yjDkWVZBhgnM64k8qxhqFFjVNaZkNFDQ402hz
         tHR6x6jxPsFUIzTUc8rIpL3oxvIM+EKXXmXyX/Saiyb+Kdno6Rp4Nln3d/mq8asRW+Wd
         T6SiazFX+FayMjhVQiBEp7kfD6RQQK0U6zqVWP6rlmI5AP8zlNm2RQOWqCXmOW4cIQU3
         WkDQ==
X-Forwarded-Encrypted: i=1; AL+hErGoXjA41Gjt3XpJBHnHAj5ajt/Iq9N1hNCl8tJXE2P/4ehoSvS5I7q2cHd7AKdxm9iYC5Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uEwpW5w+fyk0iyPyGarU35NAo19nL/nGsZlMf+fPdXzYLd4YDR7
	0SeLJW3bydZTblqmMSNBCc8t+CQQRTOQJPrNohSPorPGHTsmFyQSuhq1
X-Gm-Gg: AZFdTZcLoaj2mP0Nl0C5WUvSGpc0ISU8AoY5snzGst0V4MJ+syYKozoDd7xzdNV3jaN
	xsrJh3b3lT3p9OhpLaPfP+KTF8f9XV0oTomScNZCCnYEWBjwYZvjiy8gsyu5Nx9OtEBO3wgk5/2
	0fk/rd46Fg+YreQTMfsPtperC/10OmDnHUiZCSWlgiDHrtiNjPFgzwNJkdJUYj2xEwodmFeVSiS
	MBGDOprsKF3P5jLhBDWBWHEpU6QKG0AkU8ImL3nbuRgvDyZmcPRz/QCMsNxqQy564TfJe1i5KdN
	Z28Qsdol0PKf90Z6i8S536m5iTKmL0EqdWuQEmMZIVeJ6c6J8ClgldFzBq8djS42FxpeT5t/pdT
	yI+4va5hb9XEFbk301uFWwa5AP8TnWYL3MHD+fFvsh2J+wG+RB+kw3tQ/Qp4t2sPqHRFfoMTVBq
	72dJOdn7j5uQEfT6pnBFhQR3l3MOrAK2fKkUFAAHBy7ha/30gGHF+ENIQPEMbuc5hhNDW5yVkcj
	Locp5rYB8lBd67LaUYYOsMVWIe6rv3ENw2K7Qkxn9IkHuY2/VDhptGnA6Y3sNrPCRsGO3Pfn048
	4hV0uzHJx1/bFt+lToksb72R8Zp3OqaeAnPF8Pri4o5rFZlgGRlY16UgQzVusOgU2SCFKtw9nhP
	YB8GWznJXgv/IFTXymiLBzT6dXWinW9dXI7LNMXejU7W8CjmMZSE1fuyRj7Yz/bmN2X98hyw9uM
	7Sp4WX9lsDLyaCt7FGJwphDT0jCV3Rtoe3aAXX5w0qJdkmVxWm9yyz
X-Received: by 2002:a05:651c:a336:b0:3ae:7d51:5e5a with SMTP id 38308e7fff4ca-3be7e60ce34mr15145491fa.26.1797845734401;
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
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
Subject: [PATCH 3/3] usb: typec: qcom: gen1: Use the 20 ms hardware tCCDebounce
Date: Mon, 21 Dec 2026 11:35:20 +0200
Message-ID: <20261221093520.3310571-3-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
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

The gen1 Type-C block reports an attach after 120 ms of stable CC by
default. In TryWait.SRC TCPM waits only tDRPTry (100 ms) for Rd, so a
sink is reported too late and TCPM goes back to toggling instead of
attaching.

TCPM debounces CC itself. Select the 20 ms hardware debounce, which
the downstream driver uses during power role swaps.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Tested on top of RFC 06/12 on the Xiaomi Mi 9 SE (PM660), connector
with power-role "dual" and try-power-role "sink", with a bus-powered
USB-C hub (Rd only). Attach report to VBUS on:

  06/12 + 1/3          1.0 s   TryWait.SRC times out, second toggle
  + 3/3 only           0.95 s  PMIC leaves DFP mode in TryWait.SRC
  + 2/3 only           0.63 s  attach reported after tDRPTry
  + 2/3 and 3/3        0.54 s  hub reported 41 ms into TryWait.SRC

Charger hand-over behind the hub and a PC port (sink) work as before.
Not tested with a dual-role partner.

 .../usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 9f473175b100..8c722ae9a406 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -76,6 +76,9 @@
 #define TM_IO_DTEST4_SEL				0xe9
 #define PBS_CRUDE_SENSOR_ENABLE				0xa5
 
+#define MISC_CFG_REG					0x52
+#define  TCC_DEBOUNCE_20MS				BIT(5)
+
 /* Interrupt numbers */
 #define PMIC_TYPEC_CHANGE_IRQ				0x0
 
@@ -515,6 +518,16 @@ static int gen1_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		return ret;
 
+	/*
+	 * TCPM debounces CC itself. With the default 120 ms hardware
+	 * tCCDebounce, an attach in TryWait.SRC is reported after tDRPTry.
+	 */
+	ret = regmap_update_bits(port->regmap, port->base +
+				 MISC_BASE_OFFSET + MISC_CFG_REG,
+				 TCC_DEBOUNCE_20MS, TCC_DEBOUNCE_20MS);
+	if (ret)
+		return ret;
+
 	/*
 	 * GEN1 exposes a single aggregate type-c-change interrupt, the
 	 * handler re-reads TYPEC_STATUS_4 to find out what changed.
-- 
2.53.0

