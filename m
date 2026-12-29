Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798516012;
	b=nYywuGeGJu+a8ssLP2zUwYuoDnh23qv6sXnWXFSIESMw2NUe5wROQ0exsbpXcJ2P1f76
	 WDEa/7NnT7uWiimD8+5a3I/DV2gMS+7jZkTKioF+BtnzPlxu8uKwTIEUehe9jjFIVYYay
	 6pyn3NQe4fBnxzB7x/M86NTlhyAoThFx4DT4RmxPPtba1I2+Vbwkv+Jn4ugrOaCFbHYmd
	 A2FeoTJrQT6VTI3dnl/9K8dAgRih/tTP6TFZgaUdiyRFa89sHMYDpm3K3rkiDjVMP8UPC
	 AT6fe0MAGvmSgtQHtj3TNP+eEuln8+i89z6kOcJfbJYK2/6tP3ef5GUVP9Rg9fODD4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
	b=gmzVa1phC6xfVHUPNf5GCvmbLppryuN8MmHMSLHkG1DcOr94vU76nMyIy8o5rjOo3y5a
	 r8Mq6lempXY/iXlSbRjBQygf1Dr5IIdlEJz3Kh9+BBdBO2lYU5qDPmB2+iy1H0OJYEJ4O
	 UIHVnQclJNYMKCmTAOnGPGfqCMID93kbKjw84MgEUeMxStiLl+UsY4ya+QNiRQFBVg043
	 JbBC/KpQ9lSEdN1nwRqYvd3yeMzWdP2s83HCHbTonaviKKRAN9jkDYEu5FMm5O79FVypF
	 KEHF5rfl8iYxHVbwWkMbz3fcb+fqlgpN1GgN9qOG0VjN86+NNCvRt2Jz80UzJm1S7GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztj9YM+n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDBC606A682
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 03:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDBC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztj9YM+n
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-71e107c5b58so1903488eaf.0
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 19:46:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798516010; cv=none;
        d=google.com; s=arc-20260327;
        b=cWuBuom+F0ik/2X+UjdIC63usThOoyGyUN8c9tlncCxFBcOt2ZssxsSUghcM4ogi0D
         2KGyNbxzeAjxZzVBZpN4wLGjyq8u4tUkMtag7f1pqhBMkS7THVUNLMEKYkRWjI08rHAO
         teY1MnMvljnCdpFq22DkLUl4XwXeol+o9PxKturo6Z/HxGVi5R8ky89Klg5dML7W0m/k
         6ZqxOMYyIgEnInJ8AjtT7Vb7iaMyDxJfu25Ezp299m4ACZwroK6U0jg2tnOeM4GY0JIp
         G9w+daH+4+66zmfAXrCMG6CFeMZ1PccagjgXT4Y3IIkFlSsCSgLG8SO+TakIcETBNkPC
         44rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        fh=lknnUVSCfqhGoR6Cn/JZzWi4yUbKciAmJr/+P5pGwCQ=;
        b=dePvg0d6/C++WwLH1BZ7qDT0dFlJ27kit2YqHDF85um2XfrsV295QsvzoU4FzgNTS4
         KUIvwEO68KUUXZN4tfYO2f9T2aXQzVUw1MxWxyrQofv5pwrm6uTNdZFMWKrqbaMGbC4/
         lMvOHso3+npgqUlUEJpw6KovFfGTaCOzXONbAgaIORODIbYDNPqUC/Yuc9fd1IpVlW6Y
         BRWmtlW2V9Pf40DFEo/WRXqcGlKKHnsXF3eIaKZCdoeN64jGdburTTaaW1c2ZIv1ZBPF
         MZh38k9Zim9ECB9wUcP8+PgSbJ8CFORSLT0cSyTOhS1nTjavKixymO7qQbfsjJQ2fWNs
         vliA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516010; x=1799120810; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=ztj9YM+nVsJMA1ane7Z+og1/ITih0uKFIaKVwKzUEF81xqT26eah0Lary9+/T6K4gB
         ojuhmK7n0CP+K2zZDzYdLsvUSfxvL7A2B/RM6nK0d4KmYWSRyiNdRw1jajnuG7ROwXZ9
         MUKxH9wwV4k62ZO77xc3NW7aCqxIMS9umjFTOn6sfc8J8HHDHwaf4zv98EJtAydmcV/0
         WaWXBpoyVg89E5V/zBlAn59aBn4VtLxHXt1Pq/DylmqndtOrvk6qXScEZPljNIRh+0UX
         9a/F9RUgYp/WOR8e1B75GQZEEzODtRp4LJJ3LDVpqDbBTEa2iPmSTAp2FyYDDHvQirQy
         jggQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516010; x=1799120810;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=auM5PQTmA673Aset/rIQBJ8vYNlbtM+biaKaQdxEjLWminTDN9RcrWvhvy5/5fZfgF
         xGad7waWZtPlGACt3bCto3qSairBk7JuuJtTj9nYMSVA8jG9bls0HdVvhAKaDm5SzCOX
         /3qXjYSbzeiuIeFlqHl/gfbiw1F28WRJMdd/0J+gH7pJn674Q2IsPVnNU/lGocp2Z5gR
         JrQI0MPkxtc8v3rjb4pS/WrVbOn0InyjIXO6XQKD/mBEJyJ3pcaS1wCP/Pg9md1qoqA8
         vKIdRhU1bXe9ir7GqejxUb9eJPXrxYIJ6GTLa8FLMucbzNMJuh63N6cdtFg+95K6zoO3
         cBRA==
X-Forwarded-Encrypted: i=1; AL+hErEozSbLovwVq/Iatwl0Iv4aWlL2XLrSGZ8MNarSBnuHRTaqEohkE3os894Ku94gwtFqr2w=@lists.linux.dev
X-Gm-Message-State: AB4q+uFlSlVXwU1SX3EzJoIoVceSV5OVgrqLeq8KLo7VhfRjWuj5cwWC
	s8RS3dd+Wvla605QhQy4/ISFaaEnhXJFg2TS6J6luMOfKsZE5nbuBPQgTTAVYm1yEo/yvxTCEaH
	+TbGHRZoaPRNhcxK9KWeZUDEJM8HNU6E=
X-Gm-Gg: AZFdTZe56pG0oTunieWaZAi1KM5GTgc38o9myiPQylbjckdZjlvL/YBe2nz0fi9WMHb
	QESNKtENqeKJl0y648h2cj6V6mZ4u7UpTvBkGmRtwumi2gew+QxnUL5X0869/ZLgygbuuxF1tC8
	GQvGc1J1kSp+NVE0ne4teKWoM+03GSawsEpyjeYgu2EVEcB6decgnoJy0iFv1WQpzMAhF3q7rZg
	egE4mZHinJIw82wSG7csoYod7UWdtiwJEkzMHGT8H6lFnzWapVdGirzWCMx78ZnxvOXvxkrEVGb
	VxDG+hy4qRcO56kEukkp55zci0WFdSEADpuie0sIaj1FbWcIXKkyErs0/25fDjPB3tr5GCNfMmJ
	BW3uGrBjFEygbB3bzthqn6Ujvg8BZiOX7FcNrBotUMKiFG1Cb7NB4opOX
X-Received: by 2002:a05:6820:5711:10b0:715:21d1:b81 with SMTP id
 006d021491bc7-73ac85476c4mr11736938eaf.80.1798516010464; Mon, 28 Dec 2026
 19:46:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 22:46:47 -0500
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
 <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
 <20261228-deft-neon-cuscus-84ef8c@quoll> <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Mon, 28 Dec 2026 22:46:47 -0500
X-Gm-Features: Aa3M54pyi9Q_50Gf2upS_IHq7WU9EAKoXHWSIvWXOl_AtxVaxSvtcyvee9YrL6Y
Message-ID: <CANiBRxc_UueC=EJP=eQG9c34b_+93MeO8+PVKJJoAhVvjZDvfA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
To: krzk@kernel.org
Cc: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

Sorry about the confusing wording in my previous replies. I didn't
review some of the AI-assisted text carefully enough before sending
it.

I've gone back to the stock G9209 kernel and DTBs. You're right that
the missing gate in the downstream clock driver doesn't tell us
whether SFR0 has its own clock.

I could identify the DMAC and SRAMC gates, but not the SFR0 clock. I
also found that the downstream driver enables DMAC before all three
resets (MEM, I2S and DMA), not just the DMA reset as described in v2.

Does anyone have an Exynos7420 TRM or a CMU_AUD/LPASS clock diagram
they can share? In particular, I'd like to find out which clock feeds
SFR0 and whether the LPASS reset logic itself needs the DMAC clock or
only the PL330 does.

I'll hold off on v3 until I can clarify these points.

Thanks,
Jiang Tianyou

On Mon, 28 Dec 2026 08:40:35 +0100, Krzysztof Kozlowski <krzk@kernel.org> wrote:
> On 28/12/2026 08:36, Krzysztof Kozlowski wrote:
> > On Sat, Dec 26, 2026 at 11:49:52AM +0000, Jiang Tianyou wrote:
> >> Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
> >> Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
> >> Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
> >> without reading a version register) retains both the LPASS TOP
> >> (0x11400000) and LPASS-s (0x11500000) register ranges, matching
> >> exynos7420.dtsi and sound/soc/samsung/lpass.c.
> >>
> >> Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.
> >
> > I do not see how you kept sfr0_ctrl untouched. Or what is this even
> > about. Your new device does not have sfr0_ctrl, so are you speaking
> > about existing device? But how could you even touch existing binding?
> >
> > Sorry, this does not go to the right direction and LLM gives you all the
> > time wrong hints.
> >
> >> Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
> >> register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
> >> 3320-3332 declares the enum entry without a gate). For Exynos7420,
> >
> > Drivers are irrelevant. You describe here hardware.
> >
> >> describe the sramc clock and the reset-only dmac clock (briefly
> >> enabled around the DMA software reset pulse so ADMA can clock-gate
> >> independently afterward) and provide a full example with power-domains
> >> and child nodes. The example uses literal clock IDs corresponding to
> >> ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
> >> PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
> >> validates standalone.
> >
> > I understand nothing from entire commit msg.
>
> And to be clear: whatever you claim here that Exynos7420 does not have
> SFR0 is not true. It has. Its address space is almost the same as
> Exynos5433, so SFR exists and it has the same or almost the same
> register layout as Exynos5433. Exynos7420 comes additionally with two
> watchdogs, sysreg and VIC.
>
> Best regards,
> Krzysztof
