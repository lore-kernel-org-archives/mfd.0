Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858237;
	b=Nu/Iqh5Bl1NoT63N0WKjxuQG8bbHm8R1EC4TcbUntTG2f/TVqcLNK5LibKpBPlCR//j9
	 gM6zH5cJ+mozG9cnl58xFc6NxiCcaF/nwq7U+ftzp+vVIZDEl2Zu/3lbXvAoCtWDWL/zi
	 iPEOVcjtAV21fN3+KJwQ36nQKFvadOjqqMhVSVOEkFMX+rYGhxp0LbRTsLWsVtmOzlSZw
	 xf0QB387JA2ELk7AcBFT48/J6rhy/nKvqoj9m87HbUA/iyS7J20lMSLG8tzIrbzS47vCR
	 6Fns6XDY+Ps5Rxi7mFDKsBXIg/UxRbnWwxH/HwOBqXeM607hKTczWxePkLO2AbHMW4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
	b=Ut4aRvWtWCinu8iNNrSi6rWZM3E5xuN7S0LT2aUMgwv+Zq6pHFcVUxvX1ZbUtqg0mMrL
	 DIlhSrsifZKvU6oKGtvcqnY6kt8fqOQWwyhGTd5dKjkMHq3PgAzO+R0EgtYfEVwCCo6UU
	 PmVyYx/S8mcIvYnOhN7zANiJcjJoaIM9tmLBPob4tCVKvDCUzZPzDRg7Nx4qVqz1vvprK
	 mHkjAI3zdDKkGFgRT7Qr/QeKfBAiVQVvtEUuMZiYoelKOuUo4bgPTRd5atPlFQSIDD8i6
	 HjNz5QSevkHQhgg9XnTE/iwX4yhFKZXxOWVKDdOaWIpEajlO0fEahkyROVCkW27/RQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="S40icM/c";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9FE606A333
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9FE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=S40icM/c
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5678b92ac1so615306366b.0
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 05:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797858234; x=1798463034; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=S40icM/cQdzYSwUhv8MsE0WtWZOz4ABVyiO5nG+yus3eoiNvDd/fztx/BNuq/8JTdM
         Q3Emhe6rtThNYaf2ArKCKPUIZaGsAX8mIHD0gxIszSWrW3a/w1NyXHee4jvo9vDSM8oL
         1LySWvXxZy+TZxwyf9nSH73eV3YFPKRqpNFmHWKSX9lxbkONoglgIyDteUKAohjksnrp
         WPbpaOaWlR65LwFxqfRjLQndDA6Ee1Ix3ttH7CIWbwfxkt+Ze0ObjubwstsjiZYFxXxD
         ZcdHUAcSV/MSLIIaVjlU+kACQccHkWYSnboIBT2myAw9FIq4vMBq+dcR3f6OVPKGQcta
         Fggg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858234; x=1798463034;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=tdk+5amCPkd4UuikgUHb+gkEwh5zgjYG8Qp5Efgt0U/yftXKlOkE6PSk5gpeQcCUFj
         4FXWydCtXZxqS8qZdmycnGtoM3m23NuSM7apex8HMAHiwXlw17zBF07bsFzriW4TQ2QW
         xGCbKpT+251C6u9v1AwFLMDt51QJA3UCS4jlFc00guJpmMZKyD3zPGSIqH1TmRZdJnii
         +hGNO4CwAkYR/RgGQ5Po7XccAYIMLyuJBihgLv/1CfonlK9NrrNlIuQt4DH/8PW8tvBG
         gCftMPhiKHH0Cypt9ZSGCh3KkxPeOf59zDnMs7w7aSUcqQk3L9CPfd3yq8hsZmf7qt5d
         QRtQ==
X-Forwarded-Encrypted: i=1; AL+hErHgsr9RIApIYOkJXRuayLrX0QVkgdgAEdyC3HjrkNFMjkFoq1ej3/9Q31hw9KJUFawmlUA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFyP6iAfz5H+EsXsWzi/Fd2RzXRt6MpuFoZrVxsoV804+MFb7dS
	Z0I3HFT7cRjf9WD2h3iTjfuA9ho2Qw/jMjppO2SLMruUPQFMs8XtxbHn78EZZBMQdeI=
X-Gm-Gg: AZFdTZc0Vlwnpv/wssLEHdZVW+LsN85F9ZEgHGiJ3w5Vwdn6jYjcnrPZIWPjnwdehAh
	G9xt08dnQ1kHSjVIJ2jHJXQzSJulKyPizRSXkLf0Fa8mzLd1MMrx2QqJoSIkfIASsNxQ+28lQTx
	/5SQxl7+DO4d0JWfbiZLHzeMSbHGbDbqxf1lgaqPfY4LTQtnBkiR4IZcGDnJWqLybhrQirvVFuh
	dFsu7CTQJsa11H8+VUJkjhASby4sAN6I3u0MXFKsmYwLimGqVQnvK5gImzjSVOBj2nb38lbK1cF
	AA0h9N1btnqh28McsIne5gB19CbE4Arbpbu9qjGW/Jp2ycqoy/y+0PGybCsQ3ZGLBmj2VyWFYpR
	/q//zcXhP6XdBnRTEZ2NqsPA5kwwvVnWA2Mpucn2aQZanDD4C720eANF8Rk2EnX0DD2oauClHuI
	o7RY2hQx0sH0bSEbxFbbA53LL2DXo9CfGdRVZ+1Im1U//odRtQ049J9OjmUwOLPF6A+gAR7d131
	FLiuFVhyZJBFDnDp1hWHvhtnWFxhI2Ix8TpHWKBLDApXuKAnzTZ5V6zTHKFuF4BHmMtdzzIEoUu
	ZVpqa9stZJJPW0vymnSZJqpPImWmWpXfSweAnjCDlrF2pi9J+dJeoZB1PK7a0i6Gu2kZ/sH/HVr
	CixGgDXWVU5ushCvKG0pm
X-Received: by 2002:a17:906:4fc8:b0:c52:750d:881c with SMTP id a640c23a62f3a-c599c71927bmr403249866b.42.1797858234032;
        Mon, 21 Dec 2026 05:03:54 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm170817966b.38.2026.12.21.05.03.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:03:53 -0800 (PST)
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
Date: Mon, 21 Dec 2026 14:03:53 +0100
Message-Id: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
In-Reply-To: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
> On 12/21/26 1:32 PM, Luca Weiss wrote:
>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (specia=
l
>>>> function 2).
>>>>
>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>> ---
>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>  1 file changed, 10 insertions(+)
>>>>
>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/d=
ts/qcom/pmk8350.dtsi
>>>> index 565752af2204..b846af3f5ec3 100644
>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>  			status =3D "disabled";
>>>>  		};
>>>> =20
>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>> +			compatible =3D "qcom,spmi-clkdiv";
>>>> +			reg =3D <0x5e00>;
>>>> +			#clock-cells =3D <1>;
>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>> +			clock-names =3D "xo";
>>>
>>> I think we can skip the -names here in bindings
>>>
>>>> +			qcom,num-clkdivs =3D <1>;
>>>
>>> This should be a hardware fact (# of instances of this block)
>>=20
>> Are you suggesting to update the bindings and driver? Both are a
>> requirement by bindings+driver currently.
>
> We can surely drop the -names requirement (as it doesn't impact
> anyone) and use index-based lookup (since there's only one input
> clk that's trivial)
>
> For the other property, it seems like there are no in-tree users
> of this anyway, so perhaps we should just add another compatible
> (pmk8350-spmi-clkdiv or what have you) and not require it there.

Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
DIV_CLK2 0x5c00), I think it would even be reasonable to have two
devicetree nodes for it, as it's probably just hardware copy-paste. And
I'm guessing they're just completely indepent clocks with no need to
manage two clocks from within the same driver.

Or otherwise have it like the PMIC GPIO driver, a one-line compatible
entry that defines the number of GPIOs on a given PMIC. We could have
the same here.

Most PMICs seem to have DIV_CLK1 only also.

Regards
Luca

>
> We can then probably drop the generic compatible given it was
> never exercised.. Krzysztof?
>
> Konrad


