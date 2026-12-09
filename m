Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807131;
	b=GfRif6NZe8NEA8y5JeandSlmMEnkB1SMqSmkW8/L9QP3sA+pZcYiQV4Q0YaTcGy9REBK
	 qCFAJ7UgM03+NogSsN7/U+Tj9gmxxlPerfBrwI2aspFZ009FN3XGgItgJzMtDj1l5+Dzm
	 4JQP+Iv3hOfh7wIrEgKfe6BljuCsiMysnKJQBgGxKpSSyUSIbVdltSYNDaPf1ZWr5E1WP
	 qjOtqMKEYT6xCXpuEOmA/hePF126Bz+FKGy1A8gAUgaEScWzy+FhpfwUzHsr/FGgBA7oq
	 16u3VYzzVxy9Jv4D1hbfTW4p8TVBsma6g3g2AUXhThb86QfDOWbaQRFWL+kq97atEiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=27Wva2yEs2f8Nb/40zYkzqmNYsZ/IPhN6h+gCfaoCMU=;
	b=F89N4Omedr1bI7puGQ+iSSuB9KZ7CRrhvtIn8+zPxDb4Yn4cAfuJupjRtCYb/275lT3i
	 zuFmC8/nwKBxu3e5nsVBR7hnE5UBB7lKjwQVBVtyoJ90473Wm/Pzsj39jiUf3DtAJOOLi
	 AWJ5fTRb+rTIWkyJsfU4csODEJtiEdfPkcezxmqM3poJF2QDJXaO8yHivPe4XXMngemhb
	 qDrte7Z0L1Mw/ZhNNe6oo0xWy/Q8UupQ5/gTqrB/HocTgsLI/MLjZxmZq0yoOFaHzXUNf
	 CDz8v1ldi84D3Rum2ZrX/oGvCMzOcAxmfB5p/0QLNis1yTDlxvOrZMsxMGO8yQEYFPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGGZWH3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13ECC606A31D;
	Wed,  9 Dec 2026 09:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGGZWH3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653601F0092B;
	Wed,  9 Dec 2026 09:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807130;
	bh=27Wva2yEs2f8Nb/40zYkzqmNYsZ/IPhN6h+gCfaoCMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YGGZWH3EDHV0Fzwkwjm/afoMl038cgXrYsabWfh3ET4TTDtdGjIXcT3dcwMik9YRh
	 A2DevwTCXtb5l8jNctfszkuWmnfXAuNfiqn78l3Q+tKuW1IO25khgOr7GmWGOQ6MV+
	 dX/DPI+6l5ATX3uG4UEdeIE09BEzKkAcYoC9IJlt9rE98eCOuEtmhtCvm5bBRpO+6/
	 CcT91r3TCx4s2d9qoOlQIPuFz9IISTc6Ah7W0Uoc7XhIRPAmWUweTHAyz0A7laDI17
	 qxFCJ3SGrw89WUYLc3kj5SB+32Wu84kJzUUI+D4asFDt0b2z0YN3MmuWvVGsU/sDyf
	 yksukqUDXocTQ==
Message-ID: <sashiko-outbox-258330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261209080629.24676-3-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
 <20261209080629.24676-3-wafgo01@gmail.com>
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
Date: Wed, 09 Dec 2026 09:05:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: bcm47622 watchdog reboot unsupported by bcm7038_wdt
--

commit e173c364136db443d027c4512dcfe67d88e4677c
Author: Wadim Mueller <wafgo01@gmail.com>

ARM: dts: broadcom: bcm47622: Add TWD and MDIO

This commit adds the timer/watchdog (TWD) MFD block with a watchdog child
node and the MDIO controller node to the BCM47622 device tree.

> diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts=
/broadcom/bcm47622.dtsi
> index 485863f9c4203..4da8466af3de6 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi

[ ... ]

> @@ -126,6 +134,19 @@ bus@ff800000 {
>  		#size-cells =3D <1>;
>  		ranges =3D <0 0xff800000 0x800000>;
> =20
> +		twd: timer-mfd@400 {
> +			compatible =3D "brcm,bcm47622-twd", "simple-mfd", "syscon";
> +			reg =3D <0x400 0x100>;
> +			ranges =3D <0x0 0x400 0x100>;
> +			#address-cells =3D <1>;
> +			#size-cells =3D <1>;
> +
> +			watchdog@80 {
> +				compatible =3D "brcm,bcm6345-wdt";
> +				reg =3D <0x80 0xc>;
> +			};
> +		};

[Severity: Medium]
Can watchdog@80 actually perform system reboot as stated in the commit
message?

The only driver matching brcm,bcm6345-wdt is
drivers/watchdog/bcm7038_wdt.c, where bcm7038_wdt_ops omits .restart and
bcm7038_wdt_probe() calls watchdog_stop_on_reboot().  Without .restart,
___watchdog_register_device() never registers a restart handler.

On boards that disable /psci, such as the ASUS RT-AX56U added in commit
"ARM: dts: broadcom: Add ASUS RT-AX56U", machine_restart() has no restart
handler and halts the system instead of rebooting.

Either bcm7038_wdt needs a .restart implementation, or twd needs a
syscon-reboot child node if the hardware provides a soft-reset register.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209080629.2467=
6-1-wafgo01@gmail.com?part=3D2
