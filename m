Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920509;
	b=XJBjg9jR94ilv1rk11BIoOMBzqtApM9yt4U0vWuz+maVjpbBOQ3O0O4bw3s1dJvW1qn5
	 yaTE/pEvbKmdpBZMQNgBZYmlYKizMy9pCpV0EcUQA1xUdXkhWIHMTkhMpZi4/wiaF4OqC
	 Mj4HNEKbmYOI7wIwUi9MzbO87JXbroYcKO2Lw7FNAt7CPiEtm8NpENoC5JzPx546q53nQ
	 wu3OP+p3PUj9Dpd6sqIHQm8BRwpxcDsbyJsGkR6GsFhc675Lvz4X8hwx5siJfY0Fl4fuD
	 8P9EoCwIn6MnALjJP+4HSoiCiSLQVIg9lNkdzClopjk5wHoRGtCKyu/xmMUkqcYOXlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
	b=2LY29dI2Y50DNSJM3IAV/bGyT91qsnHrw7VLcxz0hl4upv0hVzMiL7AGTgqLBKqoS5fW
	 UpMb1LZiTwtKfISrikTlfXyzvibhDVjB129M1EdBCm+CBZ+aqLbuNWLmGzdCEAsbTTB++
	 1UsuwXLUy1eQx1M+aeIun66fRfEw9MbtuyGq3QvPbH7XeE0uhNCK0Uxs67RuNUSIwPJ4z
	 Sy9TMheYf599W4k0Ol6M5ZZtJOvX9dX7Ct48xflULUMAM9Vw+Ld97bPzjHMipA+whYKiT
	 IFAIgn/Az2byCk54jetui/V76jUMj00Igi7uxUGLWa9UEFpd1FEANObqZ2OXuPSaBmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNfHjnIN;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2719606A327
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 16:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2719606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNfHjnIN
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so3398693eec.0
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 08:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920508; x=1797525308; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
        b=nNfHjnINU9GaO7kPc8ylfzoiN4oR2j19CEGxa9vWx/zSQ+VMsqmU18rE54OisBNaGj
         2cGlhdCSmpJaOx5gbUKRxL5/cP+kNbGJaXYnoWPTGs8nQ0kXW4k3S+HjipAX/c0XF7dg
         yjbZuhUQCRkeM/Yd6nyZZFdi0fK8Kxymj41mjn28DzEYz72KiKhQnJryPqI/OxW6QvlV
         XM+Be1L9WC0ShZqwCbv6/urndGqjQddbtZzYlI6FIzODCdTyaQdAH+n9EzhwSlBqhvdp
         Vn2CspNK1ecIML0WMz9PGOEiUYFByTxNDIR/WBkgdOtNWgPg8jx7rChNOIKqbXTCnhwR
         wcbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920508; x=1797525308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
        b=PK1pGOWz9oZ6bCPT/wcx14OJxnHNhNUWXQ2XMucP2hatd6RicvIv/F+rpl/Fijpjjo
         YYP33GMRtEj1ND7Z8YRIEjrsRJCVVkpjpE1hcj7Yk1ew+2uWTARG6Psqlv9TdCC0HzDk
         yRz2CIY20PqTP5n3C6N3ljHI0VsutUN94i0hfWXactKFy12U/ZGCHUEcp9DdXWyY5iBg
         /mClk1ygWqUPJH6ANFZaXcRsUZc4/gvFB8Gv6BnJwKgLhumT7EHrM37G7UAoYs2U/apN
         TJH1DinFBEb2Ec+W/wip5spFK0Wb7ZL52F6KdGWsvuisvDT+RhxjqSL8KLcQ9A71HnJ3
         eJZQ==
X-Forwarded-Encrypted: i=1; AL+hErFY5xQiT+AVbRXGjT/KkaZQ8JoaZCK20V/zYWdKLWKFsj81iBk0CLpgfa4caHFMVpj4Px4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHJRDmm1n+Seqylcw9MovS2vgbZpxI/DaPo35GVbOufMDxiF6Pe
	NI8VC2z1f7GzeVm7jtp1G9z4qqF5zTxX+YBW71DVIoQ2kptODTOBrNIT
X-Gm-Gg: AZFdTZeqNUiB7WWfn56bSlrU1b1eAfpQ6WffE03FkjCQQxP4/rx+lBNQ/jDI7Z1nU7h
	RIEkeA8qd6j6T5wfSzuFoJLAwJO30W9BECDPWAyJjBRBOmriiQBpMh/5JNZeaZTJfDviv6glewz
	M5b+PWJS4rMR0xKagZG/CatDGKboeuLG7iQOiALZdmhvfopqquDURTzhs7jSeJNSvl792IUvu7q
	EBKLf+gO2DrP28KWNyxMkmgrxkzO26+4K9bQaVFoPZn4b/yMuuuHLKtuHR2mLF/DWvQVOE8G0eG
	Lrk1hoR1KCxopvsJdDA1wKAU8YjU1+8AZI9gXQ4/YNRTqryCe093tmr5A4UELEUv13WMfNLRja1
	bnjydsON8Evc71NXqIBcDWDwADH7EnSKPrZyyMCPuaapPLKWKh27ailbX5SW1zamUBJJkZTyUrN
	s+fM+cphi8dGfRCIPlChAuIZJ2dbEJvufBizRDC2Escx8kIrfp0wsiYLEB9lvUNEP4dI5u1Cro6
	m/neEkJYGwMG8x5ayb8Ol2/9IwxBHIL3qjhfEg/92dyhFvGw2qsGPDJL2FAPZqNvptiNrCtL4/y
	40kqTlOswr0ziAzCsFEpb5X1HLOvsEJpYLofUVnFQVysUStgUw3NKrY9BmLcVRpXQIl0COL/B+E
	=
X-Received: by 2002:a05:7300:8cac:b0:383:600a:4577 with SMTP id 5a478bee46e88-389bc3749b3mr8377410eec.23.1796920507693;
        Thu, 10 Dec 2026 08:35:07 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm22636391eec.15.2026.12.10.08.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:35:07 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Thu, 10 Dec 2026 16:34:47 +0000
Message-ID: <20261210163450.1573095-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210150003.853955-7-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-7-jerrysteve1101@gmail.com>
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

Hi Jun,

On Thursday, 10 December 2026, Jun Yan wrote:
> +	if (manufact_id != SC8886S_MANUFACT_ID)
> +		return dev_err_probe(dev, -ENODEV,
> +				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
> +				     manufact_id, SC8886S_MANUFACT_ID);

A data point from a related part: the YourLand CodeBook, an RK3588
laptop, has a charger at 0x6b that its vendor kernel describes as a
Southchip SC8886 ("southchip,sc8886", "ti,bq25703"). Registers 0x2e and
0x2f read 0x01 and 0x66: the SC8886S's device ID, but manufacturer ID
0x01, not 0x03.

With your series on 7.4-rc6 (this patch's id-table lines added by hand,
as our base still has the older table style) and the node switched to
"southchip,sc8886s", the probe stops here:

  bq257xx 2-006b: error -ENODEV: Unexpected manufacturer ID 0x01 (expected 0x03)

We have been driving it as "ti,bq25703a": it charges, and its charge
voltage register reads 0x21f0 (8688 mV), which decodes the same at
16 mV or at 8 mV per step. I don't have an SC8886 datasheet, so I can't
tell whether it has the SC8886S's 12-bit charge voltage DAC and OTG
range. Do you know whether the two differ beyond the ID? If they don't,
a "southchip,sc8886" compatible (with "southchip,sc8886s" as its
fallback) would cover this laptop; I can test it.

Thanks,
Weihong
