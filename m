Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668346;
	b=5F/1isVHhG4iI+0pO4XcIVf6js74XFno4Nbvo3doj6D+vhAZr8xzBwoVxm+LnyYuD+nP
	 R3oBV/bwMWhXfCOIxCwMufVAGmd+9t/0Ja6YSbPAQ5RKL8z7vzsiJHh3GVOiXyIzi36B4
	 zgJXRXbiJtc+yqKXSlMkgfkj4b6bq7uSyLyhh6RshE/MpF1tDhdrSkpHNme5rbuoF64Y4
	 KWL14VJCXgf08lHhJJRBOCTAHbOVPkKRDVVmuD6QFmQBZYPanGgq5lasu8M7pYOKL3yBX
	 /4YrxTI4MMd81U1cIsaewgu7xfZ+pSkdLCpQlonsxayWfHQYDvVzQsGbq0Qz7E4sEEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
	b=qNFXw9NdsXZ4aOHefCmWOhfsGM5vHWElLrlrfGykIOP8gJsEYuzkyH52Hf8Jphrhj0Aq
	 +KmQm12pIj2Ha5GFPExhz4UDnJIxfXWlJY3G5Bld+jQ7ak9EqkyzeQwjLyAbb6sd7OCob
	 MtsIPlkKNVjOyFUDftZ9LMrtYTiGMkjbaYeXspQlFHEDi2gNuFzkPP6Wa57Cpwr+3jUJG
	 E5p8OP5K5hb9BQ45qIUN4HoJ3xZN2u7qGIXY5N3s+GkKurbt3h6kzT2ZmIFMpElgOufbw
	 W3mtG5JgBkhWTUebB2YFD4SDiR5ZzKRpplUh/QMGJSudMiLUFa1U1JTrjnE3hoH08vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdOg2MfC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0722C606A339
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 18:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0722C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdOg2MfC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2929991f8f.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 10:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668344; x=1797273144; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
        b=OdOg2MfCUhb9HvAyRC4ftHkJVCu07WAETo8D0ges/KMC+cjYnAvIsLFOpOFYhuvg+o
         BFx15t0B145OYG0xtsoUgpXH70fnNjmG8PrW4ECovC24HuRQYwRoQrdVnRDP0il8eSSu
         EUfVt/5Ga7bFV2fklLkZNUbghgiIAkfp4L4ueiuZuoGL1/rxguFzNbJxeoVFPjnKiJoE
         S5oZGiRqs8CP2Ly1KPk9px/xtQU/H9tt+92uQhcQ3m9QJ3LJ5UD/iblUeIxbYGFdb0hY
         h3sBGB/IIrRUlJVh7cwlgy+DQooThekala8y0eX0f+QPgYjLfIxq3489DSXqozO/vy2Y
         thmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668344; x=1797273144;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
        b=WrobFRL13s89jmQBkGaUPACgyyxdpHE4i/BjfghVbmGErrDIQjD8HFhaVOABxIKKWw
         bp9hhOF+jgrlf+Ch5GglvdN1YGQNcUS5jQdm+6mnvjuz7wuUpbDu5yDS2G6cH5lv1xds
         5G1IFsoJsjq97iqZ29MBucY5JCHunodPdk2krKfNCUBqWx/mc0qS+vnSbBKhVE9CcgAM
         zE2728eqje5PwiNX4FXzgix/VLl2hRZJyLdUfZCk1FXGWBsxsu/iTeqeNA62MDYMh1q6
         /yxBU6B0J0jj4bEofmvYRjJJt+O7ZfgiAWO9KIInALIi2fmf/mDLMS6S/60iSXg9yFqF
         YXQg==
X-Forwarded-Encrypted: i=1; AL+hErHLVH545gskoQ/m5fyTzhPm5LRxStVxPNhj/QyPiRBaPOwD5rz9VYhP3WEo0Fp3p6nOtF0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGw/XRRNpmob+pcpKBHBh/jD3WuSvwzfGApqINzYTIkibGQiGFB
	rm/UL2hhOHf6ZMzRrvrmCXa6Sbx3hinnZoYrGhKcLWVebcybCcQHPjVg
X-Gm-Gg: AZFdTZd24ssYcDYnaNkhjMLf6uaa8OVgIP8VPNcbnAr6BZYt412NExs2YlOwMGJ5Bab
	V1+ocp9jlHOefZQJE3wiSROuvMReSxokiChPzN5nEGv9/dk3QXqDYh4zxWh964vlCwXIj4WVxtz
	rw33evvrumVBZavnx+rex8SVe0UPsl0qXr63FQExTCokVkKVm2Z0SxJKB6fh7AnwLhJ9JnJytnl
	Cr+s5mPaGExhCOWhpyV8EL9P2GC0AzQfDAkIDna+Yk5TgGp6+vBQ9KliRDK019em8Bf7tqchcx4
	J+Ro2hR/p9ckRCotMl8VQ/sb5OryVNGyjrhkAPmb+cwAG0OAOrqNj6eNPzzdzfpgU13wWABvNwM
	jwZUG/AHwB+CnGuVYB+j3KV+QXz/ZiAbNtxc8iSe7etb7WeSx/N4SoYy4uSxTPdsQby+R3rrovJ
	cusYPjawU53Q+hvpv6ghblpANv3PtwIXH4i8kj6uQ2Tp/UFnjbzWWab0I+rvv+m3w2AgqigW7BB
	Fw6PrjqbtnvKunNTNvTlOeDcBJIpT98z4sr7mAuLROiGlYtnDlYTz3f1vNpt/SVAa2mkh2vyqbL
	xkBN8A7G0fNoF8X++9rkj0LcVcD3ghmo0TLmGyzsVeaH/X38MSVfCIJR2jA6H1Fq
X-Received: by 2002:a05:6000:4383:b0:4a6:ed6f:7a6d with SMTP id ffacd0b85a97d-4d1ea1d5cf7mr25445188f8f.28.1796668344211;
        Mon, 07 Dec 2026 10:32:24 -0800 (PST)
Received: from localhost ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm26237361f8f.11.2026.12.07.10.32.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:32:23 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:32:19 +0300
Message-Id: <DNEPRSWHLCWU.2ZNRSNEG5D8R4@gmail.com>
To: <sashiko-reviews@lists.linux.dev>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
Cc: <linux-clk@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>,
 <lee@kernel.org>
Subject: Re: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
 <sashiko-outbox-254715@kernel.org>
In-Reply-To: <sashiko-outbox-254715@kernel.org>

On Mon Dec 7, 2026 at 9:21 PM MSK, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: mediatek: missing mux->reparent update in
>   mtk_clk_mux_hwv_enable()
> --
>
> commit f9cd3297ea865f8079caf6d9ed2844922a5c4bd5
> Author: Alexander Letuchiy <asalde.le1@gmail.com>
>
> clk: mediatek: clk-mux: Add ops for HWV muxes without FENC
>
> This commit adds mtk_mux_gate_hwv_clr_set_upd_ops and helper macros for
> hardware-voted muxes without FENC status bits, polling the mux register's
> pdn bit after the hardware voter status bit on enable.
>
>> diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-m=
ux.c
>> index 5f4b07e7c757b..5e322af4c000e 100644
>> --- a/drivers/clk/mediatek/clk-mux.c
>> +++ b/drivers/clk/mediatek/clk-mux.c
>
> [ ... ]
>
>> @@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_h=
w *hw)
>>  	return ret;
>>  }
>> =20
>> +static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
>> +{
>> +	struct mtk_clk_mux *mux =3D to_mtk_clk_mux(hw);
>> +	u32 val;
>> +	int ret;
>> +
>> +	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
>> +		     BIT(mux->data->gate_shift));
>> +
>> +	ret =3D regmap_read_poll_timeout_atomic(mux->regmap_hwv,
>> +					      mux->data->hwv_sta_ofs, val,
>> +					      val & BIT(mux->data->gate_shift),
>> +					      0, MTK_WAIT_HWV_DONE_US);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return regmap_read_poll_timeout_atomic(mux->regmap,
>> +					       mux->data->mux_ofs, val,
>> +					       !(val & BIT(mux->data->gate_shift)),
>> +					       1, MTK_WAIT_PDN_DONE_US);
>> +}
>
> [Severity: Medium]
> Should mtk_clk_mux_hwv_enable() check mux->reparent and write the update =
bit
> to mux->data->upd_ofs after the pdn bit clears?
>
> mtk_mux_gate_hwv_clr_set_upd_ops uses mtk_clk_mux_set_parent_setclr_lock(=
),
> which sets mux->reparent =3D true when mux->data->upd_shift >=3D 0.  As n=
oted in
> 31a42c2f3b5d ("clk: mediatek: mux: Update parent at enable time"), a pare=
nt
> change made while the mux is gated may not take effect until enabled.
>
> If clk_set_parent() runs while disabled, the mux can stay on its old pare=
nt
> after enable while the clock framework reports the new one, and mux->repa=
rent
> remains true.  Checking mux->reparent and pulsing mux->data->upd_ofs unde=
r
> mux->lock after polling, as in mtk_clk_mux_enable_setclr(), would fix thi=
s.

The UPD write in mtk_clk_mux_set_parent_setclr_lock() already takes
effect while the mux is gated on MT6895. Tested on hardware: with
mdp1_sel gated, parent switched univpll_d4 -> mainpll_d4_d2, then
enabled through the HW voter; the frequency meter reads 273 MHz, i.e.
the new parent. Same result when switching from mainpll_d5_d2.

This matches the existing FENC and HWV+FENC mux ops
(mtk_clk_mux_fenc_enable_setclr(), mtk_clk_mux_hwv_fenc_enable()),
which don't re-pulse UPD on enable either. mux->reparent is only
consumed by mtk_clk_mux_enable_setclr(), which these ops don't use.
