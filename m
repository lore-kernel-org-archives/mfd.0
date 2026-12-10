Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931412;
	b=S/sjCFOT3DT41GL59Hs/Yf6FEvWjp5bYXoKhTMgC9zZEd9KIe6TxZ5WSqqp5psDRyqaQ
	 PxgchEN4lMf/Uy3Y4+bkkFafOlR6VlA7/PC0TncXRhMyFkK2iiXFlbd+8TuwCeOJ1leoU
	 NKD8012RLUCR+JUTV281D1pVWX/v3XoJwM4NkoECx5ELVWjDqUZ4D/05vUNAzwqOnfd+Z
	 BA6TrdUvEq+iZopqU+9yIwpKhb2dMJqc9xq5d82SV8Mb3WmvQBuk/tOOxmnxiR4JTVH5H
	 rJw/18dnHPpbVAlYeYgXWmE1Ntpgd5WGcx6kmFLwMF9HVE1e+3b1IWO+fGkg5D2hhIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
	b=Z9+W2aYXRfG8eG1xDS6aMMVfkYk0YtOtNIdCK+9I4oh7WiDPpLqb4kGfaEQxJOR+Rro4
	 3U5MSjwk4dtJYTyNQCNqLALAQShmB9lc+pXI1uz48/LwGXxrgIzFR2+QmXYbDCVwH2S7d
	 l6AOAW2LkSIitetef9cx3rOufYeZE5Z02A1W1HZeqQzZQ12N6k6YhdHb0QLyS9JfPm/Pn
	 NGwIUjRejzgvi52lYP6pdNaIPAFfgDfqJ6ZWL+me/g4PfwVQ8BTl9FtgzuKY90OhWJaze
	 Z4kJGtNkesi367S+V2emphgh0wvY6PYJnUaO/25LDXmlvCaFEvyW+qXTdEacJJEiKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEfqQbA+;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A55606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 19:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEfqQbA+
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so1191415e9.1
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931410; x=1797536210; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=IEfqQbA+eBLblAM/jMm7/jVXixmWKc+QMPL+kbnMC7JKiNTHWvFeb2OICMY6Xwh1lY
         eqebIXVvYK6Ea2h6KFRECkjZDAnPTxujyFWMaUUzw7vcr3VSF6Hjlkxu9nTKgAa8OCTK
         pv0TaUb4hhmo0/43DDbCV3PKRhB6jopR0B2ASdfeZTg9wCd17Wu45VQeFBG1WYur4SOL
         4mXOPCoTkSxQQ3q+tHpXp0dX9c0h/tOdUWtLA0KLq0z1UYP3pIE9dtx3GzDMmh8agQkb
         dSRRcdQ3MiZZ8rTQPweZ9tPUDJyyVuilNGmOgnvGxWZnuwkk4rtlthziN/JRQz0W9rIa
         njkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931410; x=1797536210;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=YQWtt3L3t/wCsxgiV/eERkBBKzE9MzPi4nY+enuCMB5maITToypV6KWWTMoOIG2WJJ
         PdJm/3pciAsmrlYG3zaXYb7DAWJw5vfwO9ORvRFn1iygZubPrCe6Pus7sa+IkddKT+8o
         tQZlXEDPTxbgCnSm7F2Dc/JDDCawH1AgmsrDbWp5L51H6cFJ9X5ZL7LTuuP9Y30TzXgd
         uMAAFK6zy7hJZzpFPmBRxS6IpAOWQUBXxfAFO0cwO1BQU339uPclAzowFA0T3OrlhVtA
         PI1go7IUJRcaG0q3uykFC5xim34jQ+EBPV8K3Ne0Lt/giEUUW/m9wTUfuP87mapCIXTU
         8ydA==
X-Forwarded-Encrypted: i=1; AL+hErGipcEJWDsW4EASXP+9ZWOJLKthK1mspbTMkFkone14y9DfnBhXfqgyOb39xeo4hq9sTY8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8LD/aFbRi23UpWtfQ0nu6FweGg94pSgA7JWAC8EGLM+kNjXyQG
	NOlhBlgEn+pCxoh3le1ZCkPR5esJa3VzQBkifJlcK+Ko4NgCfYz8B3UT
X-Gm-Gg: AZFdTZeMKlc7vOaQ0PmydIr15mNN4OdgW70dKlmtqfJYSSCBu5s9+/lJs5rK9GehlO1
	dyKTVSQUw6gKQZ/GBwU/M1bRlBGKSvowHWxkWRRKW1U+tNSCwvgBhmZNSckXarWa1EwYG7B6hKc
	Y2N4o2B65ASD5kr/QYcL4au0mulzVj+93Vfs3Cwk9Boh4sePrij175qWWsn0W4Sn0Urdi1B3Vnv
	ekq+jSNt5pBTGfZTBXf5kVNcVvALXHyUEIAih6igIsMNhiv2GcXZAoutA2lAhIv7ZN1dk0WGhEj
	nrVSp8RKTF/yekwDyWPHnT0TCqIOjiEoTlfmKTnG9YN+ClsrhwjrD5SbTF84qg2Qo3o3iex4L+E
	a0LmGyzdTNpNKS1mO37AuEus2ikyiDjL8jT/Vqegz2Xb+o9pN722CnFWN0zAqQrkUn8kFQNaGtz
	iaTZTuAcXPyHCcKAIVh4cK2adHEPrmy+P7dejNT0zFQofuEjkENd8VZnSLuiQRJJ5KxwcgXfkP3
	zoLdbtKq/0UlHkZpZy4JwrD5tpyheINu8t7+TIRApo6J9hcy+m+n2a/GtaQCgfsGQQ1WMMfaRcQ
	P1oHUT0jfFaX3gZwmf4gkjQ7QmGH5CqAnBECbgh+Pr7jjmYULHVXWHug8rrMxfFjebp7WJlWBFG
	d8prZu2afoctqbMoxo+mvo3yFTIMyWgqWQN5JvwqvEtKjh+EK5LzW1eBNEM8oVjSJPRarTUcx9N
	g55VIbWBq/UtSH0IffagkPxSHiHREiJ9V6xksWcgy81LBHoCyNh5OMo8Dwu+j9pmTH0PZqcVPRB
	yDOp5nKFUFpfr9CR8uEe0JpYyGjlUNqNdOTf/PQUFilgggpBdDusVP5OkOsTVQJRA==
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc27a152f5mr7136875e9.16.1796931409916;
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f2b355sm5177855e9.9.2026.12.10.11.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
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
 Re: [PATCH v2 4/9] PCI: sunxi: Add Allwinner A733 DesignWare PCIe host
 controller driver
Date: Thu, 10 Dec 2026 20:36:48 +0100
Message-ID: <nXbeYcJ3QgSiJr27JuaJKg@gmail.com>
In-Reply-To: <20261130052450.177136-5-alastair@d-silva.org>
References:
 <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-5-alastair@d-silva.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi Alastair,

On Mon, Nov 30, 2026 at 04:24:45PM +1100, Alastair D'Silva wrote:
> Add a DesignWare PCIe Root Complex glue driver for Allwinner A733
> (sun60i) SoCs using dw_pcie_host_init().

a few comments on top of what Bjorn and Rob already said. With the
SerDes node from my reply to 2/9, the syscon goes away from this driver
too.

> +config PCIE_SUNXI
> +	tristate "Allwinner A733 (sun60i) PCIe host controller"

The driver provides an INTx irqchip, which can't be safely removed.
Other DWC drivers with one (pcie-dw-rockchip, pcie-uniphier) are bool
and use builtin_platform_driver() without .remove.

> +#define SERDES_PCIE_ITS_TAGT_DEFAULT	0x00000345

This is the reset value, and MSIs work without writing it, so it can
go.

> +#define PCIE_APP_CLK_CTRL		0x0800

The BSP never writes this register. Where do these bits come from?

> +#define PCIE_DEVICE_TYPE_RC		BIT(6)

I'd write the whole register in the init callback, with the device
type set to Root Port and LTSSM disabled, so the link can't start
training before the host is set up.

> +enum sunxi_pcie_clk_id {
> +	CLK_ID_AUX,
> +	CLK_ID_SLV,
> +	CLK_ID_MSTR,

These are the ITS clock and reset. They are needed: without the clock,
every read an endpoint does times out. The DWC binding doesn't allow
"its" as a name, so I used "pcie_inbound_axi" for the clock (like
i.MX6SX) and "mstr" for the reset.

> +static void sunxi_pcie_app_irq_handler(struct irq_desc *desc)

The INTx bits in SII_INT_STAS0 latch the Assert_INTx and Deassert_INTx
messages, they don't show whether the INTx is still asserted. If it
stays asserted, no new message comes and the interrupt is lost. The
driver has to track the level from both messages and retrigger the
interrupt on unmask while the INTx is still asserted.

The Root Port's own events (AER, PME, link bandwidth) come on the same
interrupt. The Root Port has no MSI capability with the DWC MSI
controller, so the port services use INTA, and these events need to be
handled as INTA too.

> +	irq_set_chained_handler_and_data(irq, sunxi_pcie_app_irq_handler,
> +					 sunxi);

Please install the handler in .init and remove it in .deinit.

The BSP DT also lists the eDMA interrupts (SPI 136-143). Without them
dw_pcie_host_init() prints "Invalid eDMA IRQs found", so please add them
to the binding as "dma0" to "dma7".

> +	/* Enable AXI completion timeout response and clear coherency regs */

The BSP doesn't do this. If it's needed, please explain why in the
commit message.

The Root Port also has a VPD capability with nothing behind it, so
"lspci -vv" makes the kernel print "VPD access failed". Calling
dw_pcie_remove_capability(pci, PCI_CAP_ID_VPD) in .init fixes that.

> +static bool sunxi_pcie_link_up(struct dw_pcie *pci)

The manual marks these bits as write 1 to clear, so they probably stay
set after the link goes down. The default dw_pcie_link_up() is fine,
please drop this.

> +static int sunxi_pcie_start_link(struct dw_pcie *pci)
[...]
> +		gpiod_set_value_cansleep(sunxi->rst_gpio, 0);
> +		msleep(PCIE_RESET_CONFIG_WAIT_MS);

PERST# doesn't belong in .start_link(), and dw_pcie_wait_for_link()
already waits PCIE_RESET_CONFIG_WAIT_MS.

As Rob said, PERST#, the PHY and the slot supply belong in the Root
Port node. I'd move the whole power up sequence (supply, clocks,
resets, PHY, PERST#) into .init and the power down into .deinit. Then
the core handles the error paths, and suspend/resume only needs
dw_pcie_suspend_noirq() and dw_pcie_resume_noirq(). Note that the PHY
needs the power-up reset deasserted and the aux clock on before
phy_power_on().

> +	dma-ranges = <0x03000000 0x0 0x40000000 0x0 0x40000000 0x3 0xc0000000>;

(from 5/9) The BSP has no dma-ranges here. Where does this come from?
My version runs fine without it.

Best regards,
Jernej



