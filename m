Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955809;
	b=lStlp13Z/HBBpdGtKadTxAImodrPYaTqzbWbIow5+IF3QHp3RD1cyXIU2PWmiXmBn12T
	 hMxUXDaCqa6OHR2cKnKfW60bNzIFFZOWB+4Gbrb5pOTGiFN9vEvoyesC8CUbE8adNq9g2
	 PhoLfO/fh0k0hYEymyYFVZmPp2wENPYaqzUerD2HfXxiCN44Pchi8+BaQ9qgbKKSXas4N
	 IRBXNjxESd49RBZkNlRLlnXdeYeumNphlA66CxGypdZ3dUrR27XLqeauP1HOpDBRAFCXv
	 HUnsDTfK9R5QgC0onAUu+A5dcupKJLg2Gj/ehZwmCdTwkJecKSaUZR9dNQn7lomWtEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
	b=z+kcpWwrhXlRGPS+lyv05u9ar5NuxUMRjC2xNbqhd7/MpNX5MXFPS6ggCCpXaxrIJwim
	 oT2yi00oR3cWMDiHySZEIYATkGlC5ACzVPUbFXevoEcMYZfrsuEmnLI7zcr6gmQaMpBxx
	 cDi3wC3j/WXhDKeWKDInlct1er8yLUsp/28+KGxb3730oiqCogHgpxyohIKkg2Ig8+XqJ
	 0tGP8gHVkazbfhKd6Rb8bkzMZ64+mxn6Uk6WmiV8x06g1akGHPerbipPiUBWhcSG0NLs4
	 h2Bc7+xTYB0Gyvvi/f+rU0B9LsMrSEI2QUVp+Lqqj1ZbA2S6wH5Ci8MR7N3LT+89eCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYIw1IiU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52719606E175
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 16:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52719606E175
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYIw1IiU
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-4ad654ea104so262244fac.1
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 08:10:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955808; cv=none;
        d=google.com; s=arc-20260327;
        b=SWtbtrYNpgoR6/N5oQQp1PyKK6pVGEEAY53E7TPif1yBKGRUpVv+5yW49PsM/EqkPS
         NuN4zT0aICU4reZ953hziKVcelhhSD1f4pKX5aXQXoHKIkOBtmWGcpczT+ahwDAtZH1O
         03dklst9THWrLMufqDR2ZaGiSmp56SFhfiHlOO+2kboNq8KXjwDHNs/Xs2VxD6mUBJwQ
         vmEghDeaRHI9PIevo8jXDTKYxCyeTrfEeqW2JS9tW+9Wdc8WpQx1zHeKAlEbOI15ZIVG
         R+ncORUJVj7w26jHkTwfs3eAOz1C6+gUW29xs7xpybLCf1ssA6Q1t7+0ytziGMzVRJue
         ISVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        fh=MiFpDIpIYA1HQWA0oJ7trvTlatYJHCTyXdEiH5Fhwgg=;
        b=lW5eApwESeaEWFe78ycyxYim101UVw5pT6XCCgBdleHf4O8Y3XcoAjTn4kGO8pix7F
         /S9vhKdUFZEcEMT+IY1dJSl3jcq1C/DEEdut1PXf5MQli8zfX0gVpufrsVm7SEwyo6+C
         FI1F2yqU+Wx6A1OEmZrBH283Dh+semV2vl3F18crG9XZKGn261ntBYgemY4TFS7RVnM3
         /TMDJJ1a8R+TX4a46EVAL7oblodKd8o+I/sGg+4IrpmbjHVfz9uVnlTRC6QjrpnrgNZM
         pGX/12QXGLWrJqHQFY6lvcVdNUw/aIxdUeEdrfR39bYRvEk9luseTIuLbJAgVK1wjWie
         b+4g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955808; x=1798560608; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=bYIw1IiUFGiWxhrAQA/U/IT4dkaPO9G4gJnPOiJ+jGRRtW3xz/p1qhOXgxwTlIZy9f
         zeS97B1Jkj+UNdbJFS059MrcxB7QwXg1EvQl7OJ25ZqrSJ1eI+LER+QIcIJhZBdOqe/G
         Ga4fipIthU9uZy4tZ/rMimUZ/kQ+ShObvT38uhYnNlrpj82Jad4zRyGM4GPLNFhxlbpy
         2oL7DmsAp/YQH00+XvnEwnI/u830i0DowbVy2MMt1d+piw6jsVAIy6DCSF9QJ5+YhoLa
         DJiEUwKEteyO90XTSG3cbKXIxuBrwilhTVz/KU45LpHLRwH+/GE7o57+XzAatQ5jTCGT
         gZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955808; x=1798560608;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=ctuCoHAHNVeppsYi1GF9kYn0xa1t48c/4ZTJ9uz/awX1lMQM7bsWlxJmtVZgoXV45k
         Jzb9wH3qD1fhHL9+G5JLmdJVlGWmJ8HVRMuu3FVVP0hVltePa0dbo47huGja0msxe2ii
         +bDEHRtrLJjbNUjVtXvtYMKkmckMSgd6bXLk8uMPwlcOuNUe7YxtmAXaEr8GT9tALSFc
         oyq5qHsOXpW7SyxquhlkR6ESuUP56TOaKIJUbiYwegjHvVod2/gJL/2yBVJV4y0YeTcH
         Mu++ZDjeD6ZaaXpOJq23VhX8Wd+26kU+qH2VDPJL6V/8xRbvzHAGuiqaVgBjWbljs7PZ
         2xag==
X-Forwarded-Encrypted: i=1; AL+hErG6UxL3x44XdTUHloZAGtZUZpQbyxIainSaH69uWmO54N9S2P+TDytavuWRol+vX5VLm6M=@lists.linux.dev
X-Gm-Message-State: AB4q+uGspejrfOiZFkXUuU6W7ttIsV71l09Nbq5UDiXVZyfUCJPae6Lv
	BuLh6I2bpV6W2OoW9ANgq9zsGUbE6OYixqsA/Owg3blwUH45X1yzHs9DIzuAssJo2aIHaZ/6Wi6
	yhyJW13niMzZrfCmGr6l66i9krdrizyw=
X-Gm-Gg: AZFdTZe9y99LZ9Rqa5Z57ksuP/dG5/wLN84ArTBCNQMnDbyPlZMkX+n636o93I5fKZW
	mj8XJTupShHdTUyXB3vKh7rTjoPbQivhWUukjnCKwH9aU2iez4QT+ZwI1kRFqC4324By//cAgvl
	lysNMJHjBIyf/RjDDWWU3r5POCvjVfROgKr1T2hqAFh2qvTFgyaSbljBpBJvduL5fKp4odTGsxT
	wf8DufKf3Abf+NzdetpSBsBodLcqs+FefweoCP2Sqd0cXPJf+XuY5M7GmHnSVQFfj33pjA/oGzE
	g7gQM5MNxs1JDit1T1AWyCj5RPauwQkNG9eZmla0NEd2/AiUAMN9/dvJ5qMmff/ZRHUJDmv20mR
	dv4q4NmAguxfy3opw7zonO31uBGNrwRkNSWn7DfzjaJeLD3zOsyg6hHbt
X-Received: by 2002:a05:6870:678d:b0:465:8554:94b7 with SMTP id
 586e51a60fabf-51a77afe564mr2766141fac.12.1797955808325; Tue, 22 Dec 2026
 08:10:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:07 -0800
In-Reply-To: <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
 <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com> <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:07 -0800
X-Gm-Features: Aa3M54pqT2MYQu71AUrZSOzUYgEr6UxOFuHjea5L7AhQdeKuuIEp4B_5kMdZrvA
Message-ID: <CANiBRxfdok190dkt0ZrmMsUr8zNdOyij2x=znUvT6w8+pJrxFQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: mfd: samsung,exynos5433-lpass: Describe Exynos7420
To: krzk@kernel.org
Cc: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
	krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
	alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You miss PCLK (sfr0_ctrl)

The downstream Exynos7420 clock enum lists pclk_sfr0 (411) and
pclk_sfr1 (412) [1], while the downstream gate table only registers
ENABLE_PCLK_AUD bits 25 through 28 (uart, pcm, i2s and timer) and
omits both pclk_sfr0 and pclk_sfr1 [2]. I need to verify the
hardware gate bit for pclk_sfr0 before exposing it in clk-exynos7.c
and referencing sfr0_ctrl here.

> And DMAC looks like you merged DMA controller here.

Downstream exynos7420.dtsi [4] and lpass.c [3] list aclk_dmac and
aclk_sramc on the LPASS node and toggle them around the MEM, I2S and
DMA resets before disabling clk_dmac. In contrast, mainline
samsung,exynos5433-lpass.yaml puts CLK_ACLK_DMAC on the
dma-controller@11420000 child node as apb_pclk. I agree that putting
dmac on the LPASS parent node looks like merging the DMA controller
into it. I'll check whether dmac belongs solely on the
dma-controller child node and how the Exynos7420 reset path behaves
without it on the parent.

> Quite incomplete.

Agreed. I'll expand the Exynos7420 example with power-domains and
its child nodes (dma-controller, i2s and serial, matching
Exynos5433) before sending a v2.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L80
[2] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L3320-L3332
[3] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/sound/soc/samsung/lpass.c#L634-L641
[4] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L525-L550

Best regards,
Jiang Tianyou
