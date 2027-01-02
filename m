Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883628;
	b=pI3KvRlLXboe3z7xtPl1LAeheLPvMQTRhHbtirLt6thezGlQBALgaEfjV6gBQ73jHjz9
	 0xdTp4UL2YNqSlBX3rA4ga2QU428zi5FPsAk5n8ArYzH3/a4L5ioeuiVV3X9dkxP3y+nn
	 uPMmA+MUsqwoD555rvl88B3ynqt7NteVW201QNDMkMly576ttBGn0IMNOdmRnPE00GeWd
	 GRw4shMVIkTtQIshkQzshps96FyT3UKMWTZ+GAaVVg5GudQzHONQArjZwPsMRpbVVunMl
	 4TgErm9i3xuoQf6gYrhAf1G4HApRRnZr1u1j1eMPI+A0jMCSkJ+HEo/lKWdw/N8Nvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
	b=gLM7wlRlBxFH5+QMnpRfe8HmtBvrs1vXKqUbxa4UOGDlFo0qmBlSIrvhkK2EkizHmouJ
	 yAfAdWbqeLAziCZ3u+liS829Ma833eleK8HszkJ+S3n5VDRMYoglfIQRFL+qp01JNYZ+2
	 /ADT20DRQ3/NxuMqYH1N5m2EJSNljRD0cijatOs6I4TEWRR9FZbxg8KhXchd6evZ5vg3k
	 tBhVsT7D2mzHyAP2vain7lEsxNbu2bxdS2MLQq5zdCmKf8MAHvgfXe6tnf2UdCmLRv2a9
	 0OSRxQvDocHk+bYZqiibCNcUYKUJJd6JrZbxgniijTh/L+WUrzoOJDr5sCq6el3TIUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I039/CKu";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23943606A689
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23943606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I039/CKu
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so6518056f8f.2
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883626; x=1799488426; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=I039/CKuzpjF1LTTe/WGhGNWW6weP+8f/dy3WhxjmOqS1zSVJ35vWwXiBbosO7s+fR
         JVqndZXPfgsm7tdrqFJwnpucCCNdVWbMSfqYy9BPSr/OIqkPSiDPJD0FYD7NQDP2ot3a
         +c6YtTf2kPzjRdfzxm/53gMPiwBppCH8i4tCzVtHXr6aPvhOWi6tpc18wvGkMFSdWh+C
         pxrg1xV7i29EVluQqrj/O6Z5zSgLyli9iHIQvc9OduwV+q+hsjYE0AcD3kkFCYjL16mA
         oJzptZ2Bj19HhKYuct1wwC6Si8HHD5lrFzDSSwi+ehGCcw9tuIcFevO0Fhdnm6lQsw9H
         GPnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883626; x=1799488426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=Z/PrcQ2nDbWJuiDxZbDaAUcSc3dzMzz5mRgKGeA0jI6I6F+XXTI5aJAZaA8OyTEPj1
         q12ZtU5jI9lNN1vea8sZSavtspIpHE5kyFuIpp6Mmo7OztLAX3lDGVGaLTjqfFbZYvRM
         JNhNHcqGjUC9zfYRr84S4PfxTIzAZiFdzRtMsPYuzfBNhL+KFuP9VWO3KyNMYFVtdERk
         QY1NLFkgKUp7O8hPx4BHVRzJB84QgixAITCL5ulnyPXwhCPJYtIiopl+JwdlNiyS1Sbq
         kl/4tGSd9U/w6fMN4B0ySLLvoF5YiHqUOYQZYDpX8dLRan4AzWvXwvn1NsEc0aIHMmx1
         Jq6A==
X-Forwarded-Encrypted: i=1; AL+hErF4zpfIg8lgW1hgVQyTWkupo2+HyuXhcazufKv3D0rjwh+FGoSMJr6/MgudIxQFtep3eG8=@lists.linux.dev
X-Gm-Message-State: AB4q+uExqIU8/8r2rNlcvnBKU7YNQQDVcTkstfYiOZigWVuj3Z93OMwB
	ECA2vKROVtDn3odVux86RAQEY74xJE7GieWnH23TD/ZkvPpXtumTS8RD
X-Gm-Gg: AZFdTZfPluvXRFOU4kmCbQ1n55H2r1fuig7EF0XE+0kUxh8lqFvk42BrjpVA3VgKB4+
	yZmb2IlVGSxh1Z0P20woGmwJX2ton+1cdPeN4eFxg8gs/pg/E1Dbv/zHCSa3qypmu1ougr/kamC
	wTMDwZ0AkilrgzIbMc1Q7ODn5WgVvsDbSZsy19jc5zgcfpIhU/maETnpZcSrKGECdTM0ntZdxBc
	y0TG48h9dWzg6medCcPrAhiaw2cJoDlHlCftdY5pIIOOOg2lqPwswngkhNBEMt3d97d++mpJc8I
	507bOg8PzH1PJQFBrjwQJSaSm+gfulOwZT30EeKim5TmVC83SyYZ87n1iOGx/F90AiXCfZskutr
	10ed69bCUX8SJUr5fCXKJwgtqui4fPeTNvq7ipWbycHOIs4GK/ZlbhSm1UUzLcCoZL6ksNk8kjw
	Db8eI8+evP6sk5k5k+6dylaXsrTQSD7iASwjXVVhIfaSlKjI6ARtYrlSw4NtmhMOVC2AxOuKeAx
	cxIPqEGSUF+0lEiPQ/Oe936+qmdgA5+SrSh6P0FANTHJzbW22ari8gsf7+kmtl5GkGgSLr1uBQ7
	3JG+arJlhX232FAnNTrANwDfB+95zY8ArLIYgaNul2/X6MVdTx9Z/Kciqrji
X-Received: by 2002:a5d:64c3:0:b0:4ed:8e9c:3788 with SMTP id ffacd0b85a97d-4f00def1e9dmr49530177f8f.53.1798883626520;
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:32 +0300
Subject: [PATCH v3 6/6] ARM: dts: zte: Declare the HSIC controller node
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
Message-Id: <20270102-zx29usb-v3-6-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2009;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=0u6DquQPYygrHCGzLJmEk0w/rf3s+ri4YoKfy8dAcP0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1sflDYJOHPyjifnlH2iAUALLJDZeMTIRVh
 jaM7GA9mSmJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiL4fg//fRRkd7sjInSoc1jLgCj6oEiKLqVzRUW
 i9p78t8ds7v/E0OdiaOWMRNHLgOhGM6/KBjxrSPtKSJca0iG8BNKQlEMeM6Lo1mXMZBpH9Ul3++
 EsI6hXMO/s2iWrItDCEVtgNLIVUzETOuXETysIH2jAcqYCHVcer2Wxvc9E0D+CSRjp0gHQh4h9o
 P3WGIgrEpycZlaoatAZ+qH8tFo+1Fy57QmvwG8lZLp0HHIIjOqHaQcjlUNU49qjwcfm1FVsN3hj
 LyR/UEsqfQAUuEgjDwFyCoZxp+lbs2Y9M/+IyHhmWAnRbXo5CbNBRiAF0UKL7sdolthJozM9nAg
 zoC1QEirOlALZNFLZO4BJkBZj4egdoSB1zdOIqs16JSV3IGjkwdK6Lo8uuDheKURgIEU5NBLQ7+
 9Fz0O6kIp2dFTEaOlhWmNQErgDPIW0ud7E++VpSjs+jtL8KVgcMbI7Zvbo6Zdq+vsSqccQHiY1q
 8c2wmgSvhVGXxqBbDx0ew/oumc+Oa4++d7sJ7IqDN9UgUElcGkRo0LBp4LbxLG7S632y4zthpvI
 cAl21pc++BIMLFr/MlJZlmqXpjEvLecSNm4Jmkh1TUUIxFEjpPt+ZoNYSnVbHGB/ucWw9piaIBp
 9/2OrJdKRcN7EFk4uotBSZMuHv2594CPfCwnjOFdhaUrSuAasYuk=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This is for documentation purposes. I have not seen any board yet that
actually connects anything to it. On newer boards it seems to be removed
entirely.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Version 3:
* Add a zte,zx297520v3-usb .compatible. I could make different
compatibles for USB and HSIC, but I have no reason to believe that the
controllers are any different.

* Update the comment explaining the possible role of HSIC based on
findings in ZTE's U-Boot dump. In U-Boot, the code is commented out, but
it roughly matches binary code in the Boot ROM.
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index 16c6e0dfb062..b7a3f978cee3 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -201,5 +201,28 @@ usb: usb@1500000 {
 
 			status = "disabled";
 		};
+
+		/* The HSIC controller exists primarily on older hardware. I haven't seen actual use
+		 * of it on any board. Commented out code in ZTE's U-Boot dump suggests that it is
+		 * used in peripheral mode like the regular USB controller. I.e. the zx297520v3
+		 * board is a daughter board of a larger device.
+		 *
+		 * Boards might also use this in host mode to talk to a peripheral connected to it.
+		 * So dr_mode isn't set here on purpose.
+		 */
+		hsic: usb@1600000 {
+			compatible = "zte,zx297520v3-usb", "snps,dwc2";
+			reg = <0x01600000 0x40000>;
+			interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_HSIC_WCLK>, <&topcrm ZX297520V3_HSIC_PCLK>;
+			clock-names = "otg", "utmi";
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

