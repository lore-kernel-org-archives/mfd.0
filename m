Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889941;
	b=BBdy5ZK3zvqy2Droa2Cbq+yIc9W7X9K5/VwChV/Kn6ccjXUOlghzPZKd2v61uv2/8NlH
	 kYr+J5T2iVZBOBox8/ioyEpJTYPgw0dLnsv4Ci5QPgMajlVMtTvY2UQQ+MGm/NTqLeUSU
	 XNaQtXoPA2yvLspLGJ013HnVjIMtGHEPY7V/StI/kW95uwkMYXtPzKFKaLv9VgAIMlVhD
	 Sz7fSqSIvx3jlz+23qDZGgeowJgbU/MOg7S/26Kvt/PshykT8uvpfaVWx7GaYfDDHldNR
	 9ZPcg06XRlX5e4l4cXMzRE0x/OgDsa6pPO8tiWCQzGbL76mYXWXydLono+NFqlvcE3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
	b=UipBkjEFx0YFAqGiMc6QLumWVis+hi8EF9533Qo58v8kFSNWPp/Ab3WAFMoY/k5OJ3nK
	 3QmMjeDrAMJ+tQ5q1XkhoZs7TE/Ebzo9xv/VfpMsCjDuhvZnco2vRFP7jlBerAJBz6u0z
	 V1Oi1oE2PVYngcpNboUHOYPk/FEqfMUeix9AWeVoky/DSiaHOv13hDKWRyBt7Y7+4h1a0
	 Fhk8mlRfcRF/cQOIcVMnW936z0OLTYLdvAKSHPUlOU9qiKysSLlfbwVLDf3RqofGLsxEP
	 CgaIpQhK5wb0AqloytuEKN2JllCbQ3/IRzmlSq66azjjsRWFysr3JXp6KjzPBJvIq2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csZz4opL;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FAA606A330
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 21:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FAA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csZz4opL
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so221596c88.0
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889940; x=1798494740; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
        b=csZz4opL/Wb3oSmI4fsa+c4F8rc2I5b2xc1kxphazKs/XqoQtPvaAcgLzcR+EBUhz6
         Yh3zPUe3RNL9BU9mNL1HMRONoiOxlBz/7SSv7IFlkD944O61cF8tKoUVIIkK7Rt/B/+l
         CrfKZi4Mu2D4KHrIocEKcLYmL90VgcAF1yqQx+mMa3NE1Qw4r8nulUwywjz4kK4lakDk
         jFZraWROi9CSKEslyqquth3b3ZW8m7aMEVoyfo/siYlwu6CH38rXxSsGEKz6BPtwYNsW
         3LV5GsWUIoafQXmm222XtaAUln0GfUJJuaudNSNM0/hNoGBXEmhjFmecNnV719ludK8l
         0JBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889940; x=1798494740;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
        b=wXwnehnK/vAQ2kFlw/U3qUt27eklsXFBD9ieUsGdx3owTCPaWsA0OfoSWYnw6cHZ9V
         FpXvuJIYUmiN1huTFUbMx73Zz8SfdugbQxw2ST+TSdkM+X7geID5dxXy3TRVS1WEIdVc
         O8+NIW9tQsTGxYtaxHlb7R9PN8WvMbJ5e7NYNZlRo1vkLcLwNxT90gIfrTIYJJUvxcN+
         Z3USi3IClsFSpIHOVDTrg2PkNAk2DJ8brfMjddd/XXBjYZJonyfB5Fd019hM7cr0mTAz
         uQeEt88v0wbpizgEDzEJiGWkL2wC1dyiunjl//wMnTL1am2zaf3oqc+I7ZMxPecCUlzU
         4wNw==
X-Forwarded-Encrypted: i=1; AL+hErHeLO23rU0H5cL2TqP5D2TCRQPuSdMLRykqZogqrtOfCP0IWFRIEWlgyH07zRQb+X2G+Nw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHB14S81P7LCFn/bzaEAUNGM+bLKpI4vcBimNskzlhN7c4ItNl1
	eYCooYJaSMJDFXn127PDgGoxjfvqlueljCg1wX2R+20eHRLNqU8W9tJQ
X-Gm-Gg: AZFdTZcpkibfkZzBi5kItHlOJ6n4Hmbzdg5JqVmU8+quwd5uA1ulXoszzcCImkyuUSw
	WRZrtSC65B2s4Cb0Q6GFcRsOaKJCMW9pTlNMU9hv8ZGhEfCW5SgbupjpwlRLEMbg8KF951t+4X7
	PUoDuq+MearmwYBKfnEMd3SdrOERJZlfAmAoioRtTATVDd4huTQp1DRn3SHcPoN5hA5a8eWd6Be
	8GCrPJRWfZzDqGPNpINUNeo7vxQ6l1EaUaeVpzekutfRODRUg2DZ/DQPSAkZfNwh9p3sR1UB9Ef
	m+U67JsausYV8ljQYG0Myk9dkyQZWAdbWK+JUf6MVkYYobKar4l6P+SjZTdmHQiena9dIMOOHvJ
	MfyBxKwblgz3ehgX4axneGbWkCnE6EyM6fE3tfaq6NTF5tJtEAtIjFacP4QKnLirhKYOdLeUFOt
	dWtmPMdnuQCeplIOKi6CdDuNJUQd3/54CS0EwoNCgmboEsyY5AJyzSSuPGkywcS29Kc/RHcvAeX
	+lysfAOWRtOyGy7mKDXoMJJjO/Bd/jWY7dE0XGeVpM1j62DeL22hpHC0SdMlOmZlJG/Z7WKdR8H
	W6b9NxrcpRFUk89P+aC/cKUam6klxeRhJJL7lrp2uk2PahzfdLY9yu2TEyg=
X-Received: by 2002:a05:7022:b158:20b0:1b5:e38d:302b with SMTP id a92af1059eb24-1c150c80830mr7630777c88.27.1797889940172;
        Mon, 21 Dec 2026 13:52:20 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:52:19 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:06 +0300
Subject: [PATCH v2 6/6] ARM: dts: zte: Declare the HSIC controller node
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-6-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1349;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=ShJdMtJccnJuS9VlQL1+Bdgxlkv6uh6Giop1oqviKs0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8d09fezunJkCY0MCvfB81HgXp1iNB6stqGJ
 e82vcGKjEKJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLxYw//fAiZzWBRQvT9MbGMBmNsbPBr4WnbdOQ
 iLtn8wO/Yog1tKfMri0K1oDSyFc4PJj/lIGzf3A5bG2gIzqt3Zp+WAQqQ7DUErM7PZuYfPZnPIT
 KINoc1U0gSm8unHVEWekAsfTYYvdDO/RdJ2ISdjuRGVXvxpotN4DNJYuC3uD7uIFChW5NcoDJCX
 XIY7cEQAG6/qIriJnb/bVY1jHiI4/4bYesA+AQXLiPzLDS/1+qfIUTgcyjkOokIOYBfiJYyAtpT
 Erl3/goJOy3+Y7DKSCq3U4Ol/4SojKqZWFI2iq9Hf6XlEte/GmqCWPUurOkyU5xxDii2Vk3iIly
 UENxnP+t/kJR+7an1bNJs036zMxwbVX9jSYiLd8M8haxaXaRKiq5DfKxgSeh/L6wvOKe7f5fXwF
 kpSU7q9DWeEDgq4yeAa0QMmdjCok503bMiZ+zmhoPuw9Af37UqmmoQ1EALDPvdbFEGCi1AI2DeV
 hBgr3YOhK8MDQDGdnc+edFrAteH4lD3TWpe/IKpaJoWYwDlAeNm+PYK9oEI/efOPLc7nTNXgv6N
 jDOfKQzSbjR4O5N7yGE30MXKCXnVQoT7iRMnKti3NGRJGiHYm4mysCaQ05vvLAEjw3kSHcGPxSQ
 grBqa1iXLnNiEoF8R3bVP0ooa/d9cBk5FNsGxfyyHpDBPj3RA60s=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This is for documentation purposes. I have not seen any board yet that
actually connects anything to it. On newer boards it seems to be removed
entirely.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index 2fc888b10006..56d6b46a8ed1 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -199,5 +199,24 @@ usb@1500000 {
 			phys = <&topcrm ZX297520V3_USB_PHY>;
 			phy-names = "usb2-phy";
 		};
+
+		/* The HSIC controller exists primarily on older hardware, but I haven't seen any
+		 * device that is actually connected to it on any board.
+		 */
+		usb@1600000 {
+			compatible = "snps,dwc2";
+			reg = <0x01600000 0x40000>;
+			interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_HSIC_WCLK>, <&topcrm ZX297520V3_HSIC_PCLK>;
+			clock-names = "otg", "utmi";
+			dr_mode = "host";
+			resets = <&topcrm ZX297520V3_HSIC_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_HSIC_PHY>;
+			phy-names = "usb2-phy";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1

