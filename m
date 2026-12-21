Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856340;
	b=bUSfeWo3ct4r5vBiPl353JSoZH6H1G7/JPfKQ685c8uEYS5Cueo7igrXM9iMR8KRWcMi
	 y8Da0HLq9pGqns1RQu6wM3dgrF72LsiHYgj6xUxH2FIWdf3stVpomoZNnrG+ZhkQ3bEjv
	 ZIXRrMLyoK786NO8X0xYjqZAn73RPG/JkqKFHD/FzpTmr1ZWLi5we0syTt4i5RYm5/z8f
	 YYmXy4W33D5oZeMXfmE8DBpSEJmkcE44NgHsd3RIBZckTRMnDruuEpbiNAV1b/1G2qty+
	 kVtbCAlqy/ABsOgqQTD6azx9+l+dyh+5O/04CF/mh9uSoiSbjE3IAHWglFebGtN7Hkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
	b=363xnFoFr3mNVCcbsqpamp2ZJ6pqF1gSk4BDEVj3E3QAI3Lx5tLAJAnJXlZzOJXay1BC
	 Ruf7Jk6HNxoRVRiYKKaV+p34gPc4KO26M8sJeW6RslM0jXkRfpfBKVg7CqR3Dq8zd/knT
	 SyCl24mMH6/Bc4pR3bwltzOds3dHLdOULPgU03J5UdIaXTAqhNmQkP+1c82VnxCDAX1mR
	 N8gwDEQMy92dgThOOQUTJY5+ObTXggt2WSL38T9oY3lYECjtgN0JOKAp2unjefwnTxtBl
	 D8xOkhMaQU1psOm917ucsV26JTvE2WSdIx6xqIVF63hzanZWBEhESaYJWMTDCy/arFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zl99j9c0;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0503B606A333
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0503B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zl99j9c0
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so4495177a12.2
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 04:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797856337; x=1798461137; darn=lists.linux.dev;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=zl99j9c0BF/VCmpgtrjCIGr/emuSES24L07EiBV08NH+pv7Ul8gejBI0slZhyiT6mo
         wSSdL2/2tHkL8d5xTPRtP5XpAeGs9XHKdDTzIjLg4VwLb5wcfWEJn5DsaoJWjHaHNn37
         At+I48sdcb+hsmHFHDa8Ti9TPB6mOkEtTIaL/Y6pd+Fikn64irFEaN5+63usnI1a33t9
         EEc9Uj+HiCQo+P/ujhDp/HNQABA4+EftMjmGxPXADFu/WiqXO5ZGgkKyd6daY56VR77c
         FSo6lPtcGfebSX/vrb+xLuuzZW4hlkVP2c2o0Ct8DAcRVll9d9DPUeV9vRgStxx6et39
         9teg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856337; x=1798461137;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=jjcPgS4nqiw2Z/dy6aWfp3zHuPcuyZNa7IQ6vQ5R05NM0JmCkbljbWZtCgkn1mKaOO
         iqnisBy+KdcMwLZEGCY3itXA+l+Bz3xDNp89TalyTA/rfBBJ1DX5rwWD5sb3M68Nd9vW
         bpCR5gFvkArCGWp+Sgntb0Iwtb4x6fT0/9397PE7F2zDXxr3CxPZQ+zMotiHTwdiZd7k
         OXzPT5x8LJAuGP/Tog4PikDzy+znsOa2R1Kpaqv2pfDPvQmBgj+m0uagmrS01gNV/c/k
         992FEDBUJHW8IBBFubkr2yDmumnusLjDA37QyCt5xAGdisDEBaHHznY6I75NrBHC/rBJ
         JjJQ==
X-Forwarded-Encrypted: i=1; AL+hErE9yMmgfu4T990o5sI8X7Aj1dDG6GnqP44rmxKMpEoMq/Im8YBJyF+O4FLdA7ULVmsgRpg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHzVXVOWUFFh3T79XU63m8YSMp6rZaARH/Ywp1pLUIADveFCa4+
	uukUBtsK7ilBcgc26eSIz/uNA/OgJ2US+KiidWxBsUMcR+HF+dPDkNPvqhhL4JWWkaE=
X-Gm-Gg: AZFdTZdq0IbgkvXQdMTC5rKrPD4a61gWap7dqUO0MENDw+L2dl1w6hyJGdR7wjx2rZ7
	DkMbKNZZjOtIN7OqBFZD8lHcAvybZmmefg8SisScAkWn3sb/V0iMMeHL3x8vSTL+2FzigaOSe6T
	PE/i2Xdh9dFebmAHJR9vhvf2rkW2MKUtFctrZMt9OmGSyC/hH/6m353VRObw0b6Ns9e/AACZ4yy
	xX/cEHh+lzSTWz0BwCdS5Le6Qg5lxhA2Lj2KlxikRA1pYFmn3Qhn09Pf3vBiFub5+k6UAF2FLBi
	YfT2IIksi8rjEJtPKJJvJ9keTdwgyCU1jcmK2w6Kndzs/EnlmVwTmAZxeLXAw+xwZGtoBgmNsEK
	Szr1UfnBQcu337wDDagOojsv5Z6/azfdkvpQAE/7cLuBEkJfQqhK8hRy1fVq/jdC+YnJexNObK0
	v0Y0nxWhZKclH4YIOrgBNRZxMVO9QcB+j5eJYvhHIy9iH5jggdvJ0CidzUPL1v4bJullarOx7wm
	4R8yPnoEU8l0x47fB+q8xfXtPQ0wd2qaEFUEl8eAah8iQKu2Cmt0M0pYL/v6shPnGDc4X/rLAQ1
	pEJXbYaseuVr0U/zQy3EOIyP+49C6r3ZEaoZYIuF52vKOe8yt/Gghgsn4YFOK6tnGCMKqPZBksd
	vqwcGCcftSOPEX311QNA=
X-Received: by 2002:a05:6402:cd8b:10b0:6b4:329:109c with SMTP id 4fb4d7f45d1cf-6ce613e309cmr2329271a12.4.1797856337215;
        Mon, 21 Dec 2026 04:32:17 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44443c77sm1898875a12.18.2026.12.21.04.32.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:16 -0800 (PST)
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
Date: Mon, 21 Dec 2026 13:32:15 +0100
Message-Id: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>=20
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts=
/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status =3D "disabled";
>>  		};
>> =20
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible =3D "qcom,spmi-clkdiv";
>> +			reg =3D <0x5e00>;
>> +			#clock-cells =3D <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names =3D "xo";
>
> I think we can skip the -names here in bindings
>
>> +			qcom,num-clkdivs =3D <1>;
>
> This should be a hardware fact (# of instances of this block)

Are you suggesting to update the bindings and driver? Both are a
requirement by bindings+driver currently.

(for clock-names I realized that even with status=3Ddisabled the
validation fails, so with bindings as-is even clock-names needs to be
moved to .dts)

Regards
Luca

>
> Konrad


