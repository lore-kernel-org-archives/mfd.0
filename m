Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176205;
	b=hmggyNyAkSqzfzrxiUz6qBASLsBkulVMODWs4UsnYGZ61SG5uyCVapeKnueg8p2K9Vy6
	 8GbR+usltxEHJ8NkcVjbqgohKfmR5XvtON7xNZhYwMijghNb/f1eN42glKlJMqcHzQ2K4
	 d+JN9Skf1WsT5dMf8M4cqNA3+E6zFbtdz7WtxuBX41xJcSTVLFyczaBVVD7z8LQGSshuN
	 tEMoF03k8yuotuo66Pd+0TcE+y1094EA/mLyQ35mtvX6kapwzUv/rDgBtA9fOsb5Km/0R
	 /eekDb0rro0LgvVme+hQ79recjf4AAXoSYR4d98tdVSl60gB5Sq2gR4Kgp5tF2u8Pcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hZKjmHQLTz0fXQOyGviNKnYMeghOoaeiT+sFMSynqZg=;
	b=nooJn4clyx7uwWTtO8sq8b6fKOXd4IAUvkNe4fsw6kYnbcfErdoPgdsHZQBuAh0uv24I
	 QPwtwXs7EySgeba7HCM3SdTm6uUIjZyakCw2CVpmmLaX35ffXLj9ofAjq2pB2eJmGo4oL
	 lERICBEZVBu25A4rnc0guIl/lFzo2CYMaKQ50h65brALaVF8aRA8rjKwFelNQ4PG/y5tg
	 7Eo2EkUzfsMYLlTWOX3Pp5OFBYpJ2eFb794nBVPBv99AFDkAihnLyypjU74Wb/sYA6QXZ
	 slNGEBTJ65vrW7HESMU+8llulOF4vDMrxNRdu+KGNu4omKwkbgMU7FapJ8QspGw5wYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e1Gpnv/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6217B606A31D;
	Sun, 13 Dec 2026 15:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1Gpnv/p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45731F01562;
	Sun, 13 Dec 2026 15:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176205;
	bh=hZKjmHQLTz0fXQOyGviNKnYMeghOoaeiT+sFMSynqZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e1Gpnv/pYzwDAxVTs97P1EIXRGbVTmTMmaJGU09V7ZNZsE86z9QXl3s2QRcwH7gXy
	 F2uQr5TYnIwaac7QJ5dtas9EYGiTwgSz+Nzru6mLi66SO1PsPodj6cDqGZWrboLsLr
	 jvhvil0sv53U5JhB4XRPdLDBIl9INjimekYvMSLJ+6UetN8Brl0GzNgf+JvsYzDaMQ
	 T+YkeFODhRy9dNHGB3WBFCse9tAcQV5IZ3m6ep6cRrhT6ss5ze51xMqW+gcPd5a2y8
	 Th57evRChJDwo3ZWJ+clrMdrtGMrCBSd0TSoxVkga/QJQVqHq3P/37dAdw4C3cAhWG
	 zIla2NXvnfyIg==
Message-ID: <sashiko-outbox-266894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] pmdomain: mediatek: Add support for MT6797
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Grisdale" <bengris32@protonmail.ch>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-mt6797-power-domains-v1-4-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
 <20261213-mt6797-power-domains-v1-4-2bb5854f6ed2@protonmail.ch>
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
Date: Sun, 13 Dec 2026 15:36:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: mediatek: MT6797 MFG omits MTK_SCPD_DOMAIN_SUPPLY
- [Medium] pmdomain: mediatek: MT6797 MFG domain omits INFRACFG TOPAXI
  bus protection
--

commit 12404741666c986477b4c2e4f19d89b4964c0f78
Author: Ben Grisdale <bengris32@protonmail.ch>

pmdomain: mediatek: Add support for MT6797

This commit defines the MediaTek MT6797 power domains and registers them in
the mtk-pm-domains driver.

> diff --git a/drivers/pmdomain/mediatek/mt6797-pm-domains.h b/drivers/pmdo=
main/mediatek/mt6797-pm-domains.h
> new file mode 100644
> index 0000000000000..8062a444d77a5
> --- /dev/null
> +++ b/drivers/pmdomain/mediatek/mt6797-pm-domains.h
> @@ -0,0 +1,170 @@

[ ... ]

> +	[MT6797_POWER_DOMAIN_MFG_ASYNC] =3D {
> +		.name =3D "mfg_async",
> +		.sta_mask =3D BIT(13),
> +		.ctl_offs =3D MT6797_SPM_MFG_ASYNC_PWR_CON,
> +		.pwr_sta_offs =3D MT6797_SPM_PWR_STATUS,
> +		.pwr_sta2nd_offs =3D MT6797_SPM_PWR_STATUS_2ND,
> +		.sram_pdn_bits =3D 0,
> +		.sram_pdn_ack_bits =3D 0,
> +		.caps =3D MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},

[Severity: Medium]
Will omitting MTK_SCPD_DOMAIN_SUPPLY from MT6797_POWER_DOMAIN_MFG_ASYNC and
MT6797_POWER_DOMAIN_MFG break DT backwards compatibility when the flag is
added later?

In scpsys_add_one_domain(), MTK_SCPD_DOMAIN_SUPPLY calls
devm_of_regulator_get_optional(), which returns -ENODEV if domain-supply is
absent and fails scpsys_probe() for the whole controller.  Any DTB with
enabled MFG nodes lacking domain-supply will break once the flag is added.

Until then, the driver also ignores domain-supply on boards that provide it
and lets scpsys_power_on() run without enabling the GPU rails if a consumer
attaches.

Because scpsys_probe() skips disabled or omitted child nodes,
MTK_SCPD_DOMAIN_SUPPLY can be set now while keeping the MFG_ASYNC DT node
disabled or omitted until the GPU regulators exist.

> +	[MT6797_POWER_DOMAIN_MFG] =3D {
> +		.name =3D "mfg",
> +		.sta_mask =3D BIT(12),
> +		.ctl_offs =3D MT6797_SPM_MFG_PWR_CON,
> +		.pwr_sta_offs =3D MT6797_SPM_PWR_STATUS,
> +		.pwr_sta2nd_offs =3D MT6797_SPM_PWR_STATUS_2ND,
> +		.sram_pdn_bits =3D GENMASK(1, 0),
> +		.sram_pdn_ack_bits =3D GENMASK(17, 16),
> +		.sram_pdn_offs =3D MT6797_SPM_MFG_SRAM_CON,
> +		.sram_pdn_ack_offs =3D MT6797_SPM_MFG_SRAM_CON,
> +		.caps =3D MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},

[Severity: Medium]
Is MT6797_POWER_DOMAIN_MFG missing its INFRACFG TOPAXI bus protection in
bp_cfg?

MT6797_POWER_DOMAIN_MM uses BUS_PROT_INFRA_UPDATE_TOPAXI(), and every other
MediaTek SoC with SPM-controlled MFG domains (such as MT6795 and MT8173)
configures TOPAXI protection on its MFG domain.  With bp_cfg empty,
scpsys_bus_protect_enable() and scpsys_bus_protect_disable() are no-ops.

That leaves the MFG AXI bus unisolated before power-down, risking a bus han=
g,
and prevents clearing any boot-time protection bits on power-on.  Unless
MT6797 uniquely needs no MFG bus protection, bp_cfg should be populated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-mt6797-pow=
er-domains-v1-0-2bb5854f6ed2@protonmail.ch?part=3D4
