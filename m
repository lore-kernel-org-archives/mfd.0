Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930883;
	b=O2C9t88Tfg626htg0UiZy4NhHJDFXnqOvqCMU+yOpv4tsHO/qgtJRIF5g17mYcS4Lgzq
	 YZzVZlhaPGCJvX+6hDv974p58uuN59I/3ZI8Q1Rl6vD5AH+t9K7cV10cRweq1zpsSwlxZ
	 /e1CKNQ55j/ikXOfrO+VkLytEVRrLni6dXrTUAKHNxJo3LqIXOjHsBtyRfk+kjKF/iJsq
	 Z0Ug00lzZRM7jTOJHqN1oScLvod5Db46R5YWP9gexM5GJbNd40QnvcHKAT1iCJ4wbhcXE
	 xPESAFbEu0FNDrADh6/fhw3ErXx/Pnn8AYTR25PIFDQK1GNZsNr86bbVPiRaGN5ZnhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=JqqxwRK7WkeSfsnFjHuIAxOeYtFHZqylZfOg33cIn0U=;
	b=Rf/3Fkt8ZVMT4s4MsWEuEcrAhM/G3aGU3lNlivU02eTBPtmvPqrl9dM6pCRQ9pRPjKKm
	 fZgXcUL7ObaUYTtHG5GGrh+B/fth9Z8R9OUbXAWkn8D2JPKUJdiHNt+p4a0Y5vvwzmKeR
	 t6km20fbaVpTMUeHakqZnCANAAsDlGAgADraM/BDDz2juTMOzWaVR2ABwJPV4+yjrqGY/
	 cB8i26F1sxrmMm5Q0aWEDv0hy0wsxsEZT1807lw/vY2UGcjFyVePk730KCnOyumsl2vtj
	 DjK48dJT+ynhUjaVnGtwsrNwss2FuBctFXDnrAooDT0c/lfTrBb/aRBIdbAW6eHQ7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oi3w1OiE;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA26606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 19:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oi3w1OiE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so721725e9.3
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 11:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930881; x=1797535681; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JqqxwRK7WkeSfsnFjHuIAxOeYtFHZqylZfOg33cIn0U=;
        b=oi3w1OiE4/ym51i4EiygYsrN5m5E9ejMBx7tPyyAXBfn1yuw/ePO7UYmsMsC/KNqiV
         agOuAngIs5Jjm1TVJkdR6PKyOhSAvOgLX7hf6JT/4Td3BwGD9T+JC45rvayZto+mRTyh
         yJ93zf0YqzewjQrqmQ+T8OPcQa+8Du8QsBegGgrdkhQtlG+P4PKdkzlVIX5GhSJgZXpz
         iThLuj0xE7f6rJ6PrEnIe2BHlOCeQKyJGTyvfBlMmDrB7k9GopOFluSgSe7BhIB4qoje
         Yx1thSOsx1rS1vtGifK1x5ICfkQYBw2em1CyOtN9B3Yw2mA3vRuH3p7Wf40b8J0pXkqY
         /JKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930881; x=1797535681;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqqxwRK7WkeSfsnFjHuIAxOeYtFHZqylZfOg33cIn0U=;
        b=jB6ijPZM+ehiO34EG0gN87Tj/2l/kW+BubxSGOq5NP1tB7KHJT8wOVn+V9P3xHJYuu
         4GmMlgHjfltwRZO1gIw7aODIMODAnfbQs+uZEgYVbOduIPTzAxSvt1T0wDHAdvwLgL7d
         abo7tDdg9UEGm13DBl7CHf6xL24wSGuk9ZTz9wgNZzbdhbdw5zTFWrEDbu5kOXh91Hc0
         GlGRpr0vTScjZ1FO5oOihSt1vJZ4QXK4C4TP8YU/4gEHQfPPFouFkedBEeNgWuUtYUNj
         9Rl1gbNmnQmyeGEzvAnJQpvof6UMIClWSODUlhDEJx1UpSP51c0XC1K7/1sakFK+lgQo
         X2uw==
X-Forwarded-Encrypted: i=1; AL+hErEiTW+fBkctc2tYAclVlhxXZrpafsLO+ScQWHO0c4JSsx1+FbgLWZLA4c1jZKv3/F8VoXU=@lists.linux.dev
X-Gm-Message-State: APuU4Z9khTD8fwVOFR1Xa0acvO3qFofbMWiA2uUAh50DbTSLuG/DfFpr
	/EJ33j24J4HN6xw9Hjk4DTK64ADLGxpOQrVP02JBCc9umU9NtaMIPwnq
X-Gm-Gg: AZFdTZdyiADEQsk3uX0Mzz2bUOXoip48GOfjWoheQLPqmlF91tIYG4XIUIHMfDwfKMW
	60GLPYMaQy4uU0UkS6MfEjRajTRNa/9ONjzdtBPAAJ9HlAy55jHYgzQcB9+eQJHcNY6xewmc5No
	UU4ndk48vBvoN+kowt97diESC+3XauTQUUQSTJ9i8FSdjVYuyHziAy0i0VFM+K4ERdZqMboxToe
	ZbhfMuJdzFWiQupDEk9u9RKErH4ExN8V2hNaE4dKc85dmS8DChg40RQSQBjyCN+hZg4v2RyBMaO
	bAHMtblOWa1hDl3ahtAPE6gFpPcijUNm/gr6SNjI33qmI+19VUlpajC20QXsdQFb+BY3vq+KWvU
	fj4JVxDR7I6UxHbdGBqK1BzdkfkB2mv4Jk+wXFidZCIPvUL3njwPg2wFSEutLRAsMSsmiZjjoQ0
	S8d1V93mFg7FN1c+/t81s4TaW51nsvLTOb9uTwr+SiJ8DpvoZydyNJMji2MFFsjpMM7Rp1S/0LM
	FVAh/n4BeW/mj/l47pOuquiJ36vSDTTuGwbcJjFmCFFijclYlU4wqYZNAd7QgRjWqUrTenUFHas
	lAHpiJDlxO8t0Ihw5+I2QUZa1X6C17Vuuzy1U8UpXe73zU5bKpcyG7mRk0DyisFX+DYm1QpXQXD
	O+DCwC1PFtGeeTltISDOWD7QI9PlLBRZvvGtqa6vBp4KHeD7nFilEE70GYUcFNpK+GkFfHUilnG
	f42nVxylchE+Q/q286gF0MA9wJjgqYs1U01F7IvNGJI+NQoiBioIvtV+Vgj/bw120uzMbFXMa4A
	GHziJvTvv8KuzesvTdCgKhIND7EnaQJ2Vu5w6n2LFmQXljfN8E3xeey
X-Received: by 2002:a05:600c:e549:20b0:4bc:3ef:fddd with SMTP id 5b1f17b1804b1-4bc27a2e2d5mr4150605e9.21.1796930880820;
        Thu, 10 Dec 2026 11:28:00 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3d7a4sm4549415e9.2.2026.12.10.11.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:00 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Vinod Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
 Alastair D'Silva <alastair@d-silva.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject:
 Re: [PATCH v2 2/9] phy: allwinner: Add Allwinner A733 Cadence Combo PHY
 driver
Date: Thu, 10 Dec 2026 20:27:58 +0100
Message-ID: <OA4p68yPQAmPSl3Nd8Jg0Q@gmail.com>
In-Reply-To: <20261130052450.177136-3-alastair@d-silva.org>
References:
 <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-3-alastair@d-silva.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi Alastair,

Dne ponedeljek, 30. november 2026 ob 06:24:43 Srednjeevropski standardni =
=C4=8Das je Alastair D'Silva napisal(a):
> Add a generic PHY driver for the Allwinner A733 (sun60i) Cadence Combo
> PHY in PCIe Gen3 mode.

thanks for working on this. Before going into details, two architectural
points. They also apply to the combophy0 part of your USB3 series.

1) The PHY is a Cadence Torrent

This PHY is a Cadence Torrent (SD0801), which already has a mainline
driver, drivers/phy/cadence/phy-cadence-torrent.c. The A733 instance
uses a block and register offset shift of 1 (TI's uses 0/1, Cadence's
own 2/2). With that, the table maps onto Torrent registers:

> +	{ 0x00044, 0x001a },

CMN_SSM_BIAS_TMR

> +	{ 0x00120, 0x0180 }, { 0x00140, 0x0133 }, { 0x001a0, 0x0133 },

CMN_PLL0_INTDIV_M0, CMN_PLL0_INTDIV_M1, CMN_PLL1_INTDIV_M0

> +	{ 0x08246, 0x0a28 },

TX_RCVDET_ST_TMR (TX lane block at 0x8000)

> +	{ 0x10088, 0x001a }, { 0x1008a, 0x0082 },

RX_SDCAL0_INIT_TMR, RX_SDCAL0_ITER_TMR (RX lane block at 0x10000)

and so on. Every register the driver writes has a Torrent name except
four (CMN 0x54 and 0x6c, TX 0xc0 and 0xc2). The values look like
Torrent's PCIe settings with internal SSC, rescaled for the 26 MHz
crystal.

That also explains the sequence after PLL lock:

> +#define COMBOPHY_ANALOG_TX_CTRL0	0x0098
> +#define COMBOPHY_ANALOG_TX_CTRL1	0x00a0
> +#define COMBOPHY_ANALOG_EXT_OFFSET	0x18000

These are CMN_CDIAG_REFCLK_OVRD, CMN_CDIAG_REFCLK_DRV0_CTRL and
PHY_PIPE_CMN_CTRL1. Nothing there enables TX. It enables the derived
reference clock and its output driver, i.e. the 100 MHz reference clock
going to the slot. Torrent already models it as a clock
(CDNS_TORRENT_DERIVED_REFCLK, CDNS_TORRENT_REFCLK_DRIVER), so the host
driver can simply enable it as its "ref" clock once the PHY is powered
on. That is also the order the BSP uses: it sets bit 28 of COMB1
LINK_CTRL1 only after pma_cmn_ready, while this driver already sets it
together with the reference selects, before the tables are written.

The Allwinner registers at 0x2000 are the Torrent configuration pins,
the same ones TI's WIZ wrapper drives in phy-j721e-wiz.c: LINK_CTRL0
bit 0 is phy_reset_n, LANE0_CTRL0 bit 0 the lane reset and bits 5:4 the
lane mode, LINK_CTRL1 bits 0, 20 and 24 select the internal reference
for the digital part and the PLLs, bit 28 is phy_en_refclk, and
LINK_STUS0 bit 0 is pma_cmn_ready.

So the A733 should be new init data in phy-cadence-torrent.c, with 26
MHz tables, and not another driver with BSP tables per mode and PHY.
Torrent then also covers USB3 on both PHYs and USB3 + DP on combophy0,
since it already does USB + DP multilink. For DP it needs two additions:
on the A733 the DP PHY signals (PLLCLK_EN, POWER_STATE_REQ/ACK,
PMA_CMN_READY) are in the COMB0 glue registers (0x100c, 0x1900) and not
in a separate dptx_phy block, and it needs 26 MHz DP PLL settings.

2) The SerDes block is one device, not a syscon

On the syscon, I agree with Rob, and I'd go further. What you split
into a syscon, a combophy0 and a combophy1 node is one glue block, the
SERDES_SUBSYS of the user manual (chapter 18.2). Its registers hold:

 - the bus clock gates of the PCIe and USB3 controllers (0x0004, 0x0008)
 - the USB3 PIPE clock mux and the reset of the USB3 controller's USB2
   PHY (0x0008)
 - the configuration pins and the resets of both PHYs (0x1000, 0x2000)
 - the reference clock output gate of COMB1 (0x2004 bit 28)
 - AUX/HPD for DP (0x1e00)
 - the lane routing (0x6004, 0x6100, 0x6104, 0x6c24, 0x6c44)

Part of what this driver does through the syscon doesn't belong to the
PHY at all:

> +#define SERDES_PCIE_BGR_DEASSERT	(BIT(18) | BIT(17) | BIT(16) | \
> +					 BIT(1) | BIT(0))

Bits 16-18 are the AHB, master AXI and slave AXI gates of the PCIe
controller, so they are clocks of the PCIe node, not something for
phy_init(). Bit 0 is reserved. Bit 1 is PCIE_PERSTN, a software
controlled PERST# output, which reaches a pad only when the pin is
muxed to its PCIE-PERSTN function (6 on PD22 and PE13). All your boards
use these pins as reset-gpios, like the BSP does, so the bit does
nothing there. If a board used the pin function instead, phy_init()
would release the endpoint from reset behind the host driver's back,
without the T_PVPERL delay. PERST# belongs to the host driver either
way, so please drop both bits here.

> +#define SERDES_AXI2TO1_TH_REG		0x0300

This isn't PHY related either.

> +#define SERDES_CTRL0_REG		0x0010
> +#define SERDES_PCIE_APP_SUB_CTRL_REG	0x0020
> +#define SERDES_CTRL1_PCIE_MODE		(BIT(29) | BIT(10))

Where do these come from? 0x0010 and 0x0020 aren't in the user manual,
and I can't find them, or bit 10 of 0x00f0, in the BSP combo PHY or
PCIe drivers. The BSP sets only bit 29 of 0x00f0, which it calls
COMBO1_PHY_REFCLK_AUTO_GATE_DIS.

The clock gates, the resets and the PHY pins also share registers. For
example, COMB1 LINK_CTRL1 holds both the reference clock output gate
and the PLL reference selects, and 0x0008 holds the USB3 gates, the
PIPE mux and a reset. So a sunxi-ng CCU next to a separate PHY glue
driver doesn't work well either: two drivers would read-modify-write
the same registers under two locks.

I'd describe the whole block as one node, which is a clock and reset
provider, with the two Torrent macros as child nodes:

	serdes: serdes@6c00000 {
		compatible =3D "allwinner,sun60i-a733-serdes";
		reg =3D <0x06c00000 0x80000>;
		clocks =3D <&ccu CLK_AHB_SERDES>,
			 <&ccu CLK_MBUS_SERDES>,
			 <&ccu CLK_SERDES_PHY>,
			 <&ccu CLK_PCIE_AXI_SLV>,
			 <&ccu CLK_USB2_U2_PIPE>;
		clock-names =3D "ahb", "mbus", "cfg", "pcie-slv", "u2-pipe";
		resets =3D <&ccu RST_BUS_SERDES>;
		#address-cells =3D <1>;
		#size-cells =3D <1>;
		ranges;
		#clock-cells =3D <1>;
		#reset-cells =3D <1>;

		comb1: phy@6ca0000 {
			compatible =3D "allwinner,sun60i-a733-torrent-phy";
			reg =3D <0x06ca0000 0x20000>;
			reg-names =3D "torrent_phy";
			clocks =3D <&rtc CLK_HOSC_SERDES1>,
				 <&serdes CLK_SERDES_COMB1_REFCLK_OUT>;
			clock-names =3D "refclk", "phy_en_refclk";
			resets =3D <&serdes RST_SERDES_COMB1_PHY>;
			reset-names =3D "torrent_reset";
			power-domains =3D <&pck600 PD_PCIE>;
			#address-cells =3D <1>;
			#size-cells =3D <0>;
			#clock-cells =3D <1>;

			comb1_pcie: phy@0 {
				reg =3D <0>;
				resets =3D <&serdes RST_SERDES_COMB1_LANE0>;
				cdns,num-lanes =3D <1>;
				cdns,phy-type =3D <PHY_TYPE_PCIE>;
				cdns,ssc-mode =3D <CDNS_SERDES_INTERNAL_SSC>;
				#phy-cells =3D <0>;
			};
		};
	};

The PCIe node then takes its "dbi", "mstr" and "slv" clocks from the
SerDes node and the reference clock from the PHY, while the ITS clock
and reset stay with the CCU (more in 4/9). Its Root Port node gets
phys =3D <&comb1_pcie>. The DWC3 node takes its bus and PIPE
clocks from the SerDes node. The binding describes both PHYs from the
start, even while the driver supports only PCIe on COMB1.

The mbus clock is the CCU's MBUS gate for the SerDes block. The PCIe
and USB3 masters share one MBUS port, and the PCIe initialization
sequence in the manual (18.3.6.1) turns that gate on, so the driver
makes it the parent of both master gates.

The driver of that node, in drivers/phy/allwinner, owns all the
registers under a single lock. The reference selects in LINK_CTRL1 and
bit 29 of 0x00f0 have to be in place before Torrent writes its tables,
otherwise pma_cmn_ready never comes, so your driver has that order
right. Mine sets them at probe, like WIZ sets its reference clock
muxes. Also like WIZ, it takes the lane mode from cdns,phy-type of the
Torrent link node and sets it right before the PHY and lane resets are
released. Everything PHY specific stays in Torrent.

I've put together a reference implementation of this, with the Torrent
part, the SerDes driver and a PCIe host driver, here:

  https://github.com/jernejsk/linux-1/commits/a733-serdes

On a Cubie A7A with an NVMe SSD the link comes up at Gen3 x1 and the
SSD reads at about 640 MB/s, with MSI-X and with legacy INTx. The rest
is less tested, so treat it as a sketch of the structure, and feel free
to take whatever is useful from it.

A few things I couldn't settle and you may know from your testing:

 - Which power domain do the SerDes glue and the PHY macros sit in? The
   BSP puts none on its SerDes node and only gives PD_PCIE to the PCIe
   controller. I put PD_PCIE on the COMB1 node, like you did.

 - COMB0 needs the USB3 PIPE routing at 0x6100/0x6104, which selects
   which PHY feeds the USB3 controller. As far as I can tell that state
   is shared between both PHYs, which is one more reason to keep them
   in one node.

P.S. Cadence Torrent driver is going through substantial changes, so it's
probably good to wait a bit to see how it pans out:
https://lore.kernel.org/linux-phy/20261210-phy-cadence-torrent-ng-v3-0-2ccd=
d4be45dd@bootlin.com/T/#t

Best regards,
Jernej


