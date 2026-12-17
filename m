Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519556;
	b=dbC2LFg3H8JUpM3C8R+Ehl9UEMDOGrYB6O4xzOruMzYeU4+QsjyULlsipoSB4L2seAjm
	 8iu/u8EFVMIeBLu/fPWp1VQ+h9fNUlEfcMr7vyT70l+m1HBsX217X6uWFnUy2ft24SP9M
	 UG+rMGA6wrWW1tuT2TdSKB5DMQn1uXXODwHPcTVfUbJnt2FjQaU1eqUNThAIariIFLezg
	 zfuo+mcefbazd9Bq7zb2g/i30VTo1kSx5Gfi89n8F2mBzYv9SwjqPPC5dqXz2pM7ycTTF
	 HhZqiB2ccPCm7J1sjAZNxugRGlWQhSvgt6SECAmz4KTRj9XpLjPHO8+X7Z4ZspXZZww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
	b=JddJLbqOaz9ABgD/lu1mQVFcqXD2d73M+Z5pi/cH+tuehhgIADOoJdK1fMRMb61WGDOY
	 z5kZ5SZGHnTwxprvCg6Kj11F79WdJ5V0iaJ521F+iy3uzp0nNjcaHJj2uG5xzL6QphF2U
	 yiaq4uap7T6PE/b27ZmWQQnBNAu6r9LEZ2RM70mLSaSG8bDekcGgBbmLHLfmHfAlKsCfF
	 Ivp8Cf69MZC1D96HQ0Pw9kPURtvx+y7uirr0ppjkhYeaXtnqpGuSN1/ENnpFlvpdVHPSq
	 htBDIx/BJtighkKu+iqYwjoXNdtH+CqiZNm4MEC1IP3akWpM0ZA9aTjXjlwoGIzC2sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DL47ho7Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C57606A323
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C57606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DL47ho7Q
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so661236e87.2
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 06:59:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519555; cv=none;
        d=google.com; s=arc-20260327;
        b=LubYAis448o/nO7y3Dfv0MszPiBdeGkurTXSNq7zeKKwlHKNHTqYHlphxOy16Ca560
         n9sHeAj7ASNdpFfXH1NG2Tet7x6LUmDsj6d2uyEHGLTkU4S0tVEan+s15poi/Cf6scyW
         a/ogjiibcW0rA8XY7OjGnMkn7qQuLWD8J9KR0bZpKx/A8A6sRoSfIw/krKo54YO8KZxs
         NAV5qb8XihGeuG7pTjwLIBx5X8lDfRyPCE9LUoW0N9khTmVM9JrUTxdb9GI8QPz8czD0
         aHEdqoePdM11k1zvMqagHte+WkjxZ6ng2tgMW71vG5GxUx7Ml8L9+WfrIidatEm2peR0
         SEvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        fh=FJ/mdVkH2McsROFjWNppIVuHFMeJDiYuxeUsnQ3MeEQ=;
        b=od+BwzVkM8Qlmb7iE6u7CqcnTCX9iiin0OZaqowaS+mlgyKaRCdHEA6HqYGfTigtUb
         G8bwyHSsYJYMmdmnQqDsbIUACBS8PHmWNS04WWPRKhaRyoLFxNgocYCRUMVLPkBocKAF
         RWUkyRSan3LKz5lBx3zRMQj9c7PF9ZR+4287gRtP99WSew9HvFPANzaY1Wv3i3QhwDHQ
         io5hjtn8YTkXCVs5/vAF3XADRiwxbhjykXAkwY5stg1lV3afQ16RIQWuD3jB9sN4drti
         m2WmkekU5AF10s6rPn3IK+IA2WyDeiA2GhZsUW/nBighCg0mZ48VgyoJtCW96SBx/CA+
         xslw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519555; x=1798124355; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        b=DL47ho7QuZmTey0/Xvo7+C8ny8ARCG9+U++M21IfZclwI2JKjDOkubbp3JHyvskbnU
         Vlizwc+a5IG0IcWFMgtNuRRim3iBgHvk7OFmf42f7cqYNegKXUzc6obsZ8xO91gfB3B2
         6SNuvTmX39mSPoHC4SbhcwbJh09czVMVIUZbIjV4BaVRSysd+YXrxoKolKXHnGgHbgnb
         wVbg57Yeqa6SC4e7BJfffqQGw2hkfaVmiVqhLx9e0iXujazPDbuPHMGNsJrf++oJ/fMR
         CKERPqyXJWQpoLSPPVEADgMKfKr14UGToOBA63u1xJt3TQ+W5eF5HFIJxkdenaGMpQ5r
         DxQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519555; x=1798124355;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        b=LkN89/fV6BbW3BQPRBhLoVUAHRPXAvruAkNkzqDNr2xShJoEkp3zpyIy0k88tRLC/0
         b7gCeZMbMKOPxnh6knLMw++we793pIkXmVZE3xzN7Y8ihLeQurBtxGqdYYmNYWOUTkNp
         jKoFevMSdyQmmLYaHoEDwlpnmy0FIDlBLcV/rgJN34o0VWoBPWpssoDfL4c6OywcI1hY
         dV9snETICdPcfvaxBCedwmNTL4vgKPrtC/hW5ulbc2wdCUQfb18OV+QjpDXdfkAmBSn5
         xVCvwb2RWjWbh8gyl7o6sPWfUD1F3DEA/JC4C5x0Yo/TxPPZtC60R2KYQKZJ3dg4s70j
         bMCw==
X-Forwarded-Encrypted: i=1; AL+hErGYK1IZcc4GiU4R77wgd6WPXPzmlvmiKw/w2/o5dfxv1LXUoVS+t93ITlM54HRiOlPK0kg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZ7nIP1WOhEcownswLJ0IY7qU/v8e7ggWEC0FY/R1bdI3DsC93
	btu4U4GkLSkuEQ805CpBzs71nvJjo1oNVixpA7NsT+TXs4arxf3ltDVazeHVPNMqsMxsTMoVrRP
	ySrrqBB+INzS/tkPmR+rCD/IxamzJO5I=
X-Gm-Gg: AZFdTZd9LcQDxlczD9iBK5NUw35PAfVHIGGh47+UcPUkfGwApi9FnLWa+w6owR9sCrr
	CKxRtxcjSV9stWPVYwbvUE3KIQcPGAVsusI2hux3B4sBoy/jNtu7ASLknI3xqiB9mdgtNjK5D4y
	VaFH8rIkP3c0BPMKnTpuEKd5y1ofydEnADiyvQFUGpJc5ewhFkSwSb2tjd2b3NpwSY1K4vmTjKb
	Fd3MPTtfdZ95rrc3v81B7OJYhDM2Akko04P9356BPxiZuAL/PLwPIAWako3g7VpLkH1zeSDxxUy
	cyXsigBbDdJ1UxAw97wvdPflMorTtpk1Cm4wGF/Rertq12BjUpCRr1LSo/2wRAnDbMPd0APPZ77
	h+2lH6EMsScsNRP58Q75cqdklkMkfL42rqOo+Z7M77Ns4SWBmm1jv32FTQ1menqI/s3seWoVko6
	wu1KdELHGzhlT0T6E7gCI=
X-Received: by 2002:a05:6512:3b8c:b0:5c5:5c16:db81 with SMTP id
 2adb3069b0e04-5c55c16dce2mr642343e87.25.1797519553359; Thu, 17 Dec 2026
 06:59:13 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com>
 <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk> <20261215170405.2073856-1-weihong.guan@gmail.com>
 <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
In-Reply-To: <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 22:59:01 +0800
X-Gm-Features: Aa3M54r5B1TC0va30cW_I7RajS-m0biTiST_q-TAYQD8XnnguKXQ-MlHS1PpCwI
Message-ID: <CADOC9A9F=Z51BAxYj3PqHV_6X=O_nN8xj_xKFqpww3dz-h1v1Q@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Weihong,

> > On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> > > +     if (option3 & SC8886_OTG_RANGE_LOW)
> > > +             return field * SC8886_OTG_VOLT_STEP_UV;
> > > +
> > > +     return SC8886_OTG_VOLT_OFFSET_UV +
> > > +            field * SC8886_OTG_VOLT_STEP_UV;
> >
> > Hi Jun,
> >
> > On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
> > never used), with nothing in Linux writing the OTG registers, OTG_VOLT
> > (0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
> > clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
> > microvolts reads 1.28 V (1280000).
> >
> > That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
> > With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
> > minimum. What does the datasheet say the output is for OTG_VOLT values
> > below the selected range's minimum? If it clamps, the getter could
> > report that; if not, probe may want to program a valid value. I haven't
> > enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
> > constraints.
> >
>
> You're correct. The SC8886 datasheet states:
>
>     OTG voltage ranges from 3000mV to 20800mV, with 8mV resolution.
>     Any OTG voltage command which is not among 3000mV to 20800mV
>     is ignored.
>
> When the range bit is clear and OTG_VOLT (0x06) is 0x0000,
> we should return 0V in this case.
>

Sorry, my previous reply was wrong.

The register holds an out-of-range DAC command that the hardware ignores,
so the voltage has not been set yet.
include/linux/regulator/driver.h documents .get_voltage as:
    return -ENOTRECOVERABLE if regulator can't be read at bootup and
    hasn't been set yet.

That matches this case, so returning -ENOTRECOVERABLE is more appropriate.
Regulator core then programs a valid voltage from the DT constraints
during probe.

Thanks for testing and catching this.

Regards,
Jun
