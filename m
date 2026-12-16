Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453876;
	b=g4BvqyRpfkZ0pX+ouEdcShiUrmGuktb1ryurHPfgz4oL+CzS8MzybuiwQVXLlM1FCha7
	 BFJ2M3cr0sxBszAegBP/jKp5hjDYtm31iTM1SubESC9Bxc4SkVFSvQK0J+qEn8G2aoiLy
	 lLnlOzG3DBKoc0Ic6Sygc2IXX+xUH+Jag5HylpSPYK9BqO7N4/sHERp92TyjbTu91Yv96
	 tYO26u0LlmzOeIrpiVk/p7c2D8Z1vhQFMDqLVpbVfTN4LCqNJyx6sDRi5XVKb2tDMPscB
	 KIRjiadeb222EoseiPwIEJsPDTff6WkliKW/t8aNZNvM7B9nWJ/Zi+Y92jeCvamhq5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L0IeVnpF7S3aOxL8+NC9WscksQ+UzAbkxKCOPPSxrno=;
	b=dhJltiXRnZaaBQS/k9KXlyFHerOzknQw93cISsbLfoYtZ3TNcOuQ2KpzRiTyC/nyHCaH
	 4++OmumNb/EgPSQOzwds9qoioYXsfWCQdnNNqpZsN6UOPZZsO1N1Xzg7osiMKzhHarp6a
	 CzfVZEY7WVfR79miVKI4+VihgPjohDr5ambEsygiEZ5YrLUGOybOYH/HP2RzyWxg6zHLH
	 j+e4AAAFK10mPTcvbk0A+u93DxmbsFO+Dg7NtzdO0w/iLhO/znU5BZv3vKaszBpU+Q6nk
	 Amx7e0bFhlECDvfQXhQ06MeaHrB1tK2vL+RIRB3TTsbwhLnqOTubMonGrx4kfKtaKhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8C309k6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C380E606A32D;
	Wed, 16 Dec 2026 20:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8C309k6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 103F71F01562;
	Wed, 16 Dec 2026 20:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453876;
	bh=L0IeVnpF7S3aOxL8+NC9WscksQ+UzAbkxKCOPPSxrno=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y8C309k6nBDzqh96Aj2zJhBtFviy4GABbfktKlEznDWE4ljUP2xCkgfyQaPbfdf2G
	 54giagCr4K8MQ3hZC9l6ACVQHMisXc3NZi0I8LFWRTsDDWrFaGJ2goc5hfSCLq8tn3
	 83PSdL+FcVv4ayIkijMJsk5ZZsqLB0cpEj5lx/LZ/7H3+qiRKiJSyJl1nbW/AGGuce
	 aUNwM/ceWMBeZ+ZsLyOKayHWEANIUkKBkymfUWMbgEynN3OcioEWdscVN79ZkzkXF7
	 Y3MXcTsBn/0EoMERA7vHWdKf7EkOq3DCYN1p0b4pkGrlECAZewBKAjS/q2aJ30oQzD
	 xMFr2ADvNtBOg==
Message-ID: <sashiko-outbox-273850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] pmdomain: mediatek: add mt6768 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roman Vivchar" <rva333@protonmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:44:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pmdomain: mediatek: mt6768 MD1 omits MTK_SCPD_MODEM_PWRSEQ
  and polls 0x184
--

commit fa2b6f9f3b6fc58d6d15fda545a14628e49dd779
Author: Roman Vivchar <rva333@protonmail.com>

pmdomain: mediatek: add mt6768 support

This commit adds MT6768 SoC power domain definitions and registers the
mediatek,mt6768-power-controller compatible string in the MediaTek SCPSYS
power domain driver.

> diff --git a/drivers/pmdomain/mediatek/mt6768-pm-domains.h b/drivers/pmdo=
main/mediatek/mt6768-pm-domains.h
> new file mode 100644
> index 0000000000000..f147fc33d418f
> --- /dev/null
> +++ b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
> @@ -0,0 +1,265 @@

[ ... ]

> +static const struct scpsys_domain_data scpsys_domain_data_mt6768[] =3D {
> +	[MT6768_POWER_DOMAIN_MD1] =3D {
> +		.name =3D "md1",
> +		.sta_mask =3D PWR_STATUS_MD1,
> +		.ctl_offs =3D 0x320,
> +		.ext_buck_iso_offs =3D 0x398,
> +		.ext_buck_iso_mask =3D BIT(0),
> +		.pwr_sta_offs =3D 0x180,
> +		.pwr_sta2nd_offs =3D 0x184,
> +		.sram_pdn_bits =3D 0,
> +		.sram_pdn_ack_bits =3D 0,

[ ... ]

> +		.caps =3D MTK_SCPD_KEEP_DEFAULT_OFF | MTK_SCPD_EXT_BUCK_ISO,
> +	},

[Severity: Medium]
Should MT6768_POWER_DOMAIN_MD1 set MTK_SCPD_MODEM_PWRSEQ in .caps and map
.pwr_sta2nd_offs to 0x180?

Without MTK_SCPD_MODEM_PWRSEQ, scpsys_power_on() runs scpsys_ctl_pwrseq_on()
instead of scpsys_modem_pwrseq_on().  The generic sequence drives
PWR_ON_2ND_BIT, PWR_CLK_DIS_BIT, and PWR_ISO_BIT and asserts PWR_RST_B_BIT
after PWR_ON_BIT instead of before it.

Because MTK_SCPD_KEEP_DEFAULT_OFF skips initial power-on during probe, this
is masked at boot until a consumer enables MD1, when the wrong sequence can
break modem reset or time out.

With .pwr_sta2nd_offs set to 0x184, scpsys_domain_is_on() also requires both
0x180 and 0x184 to assert PWR_STATUS_MD1.  On external-buck-isolated MediaT=
ek
modem domains without a second-stage switch (as in mt6858-pm-domains.h),
PWR_ACK_2ND is unused, so polling 0x184 fails with -ETIMEDOUT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-6768-pd-v1=
-0-290fc3556bfb@protonmail.com?part=3D3
