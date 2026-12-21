Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861570;
	b=w98TMGc+Tkd5bAjw3yrwPswcVsLzLU0x/gO0ebhsdbnXynBUDwZMoow3ggv0AT30PsZW
	 f3nRKXCgxTAkdzJRMUOAjsHopMtl3ddXFHRHF1gzQfTbbnhV55lVAt+Jy2iZiHztfNjET
	 XbGj1qyPy8Y0wXxaJSR9N1DWLFUukgyphFlwzY01VokHlsoOMJdGWUJAzYMex7eMW6U1d
	 2CBB95UAZsFktbOAZD0CkfRBLBEEMl5N/2KtSZuFuaEig3PjBqNQWp8MfhB4zCG3ePF2f
	 FlwIUqYUeOaNWkCz9bCgVNI6ZXdUzgVmX+vToIa0L4gdPtrvknj5xhxV9DR8C9rg82w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=1ez/C7Y8rQWKx69AxLA9LT5x5S0Ioz9uv79uHERkjCA=;
	b=zehywUhmNo+3xf/gvusBLOAkXmiZWEkQJdkk5NO+4MFpFA9bDKEXBm/z7LRaEby/KHiH
	 PBlVvWRBJJgbBTZ4im+HZbGcOUFMwLBVGIcZCxcLgafHLXYvCbnfHk3ilxb5xjE+WGK5q
	 jtzmlKB67txeVK0stLfTxmF5us0VFZ+EJX56JgDwulUifAcaKyvzmn6wC747fUEQ3xROr
	 fdb95khcYSxnd7jqfWeb6wuPdhhGyjH/DuLbctxmaR4H+h5cO0WOJiOJIl315C9YGQev9
	 ALnW2lFj+w8y9VUcmuSezJkIgHnf/nTtVlRtFPBpBvTUi8+z4qUVYd6i3MW15RY4hsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=HfRjTxMg;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83C3606A31A
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=HfRjTxMg
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so5804389a12.3
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 05:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797861567; x=1798466367; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1ez/C7Y8rQWKx69AxLA9LT5x5S0Ioz9uv79uHERkjCA=;
        b=HfRjTxMgtxELQHYZI3ARGw91UIERFPIl1oLj9ANYioa+IJSuPLACCY+BI3vh90hPhA
         SoLY8AjER+WLWrZ0BTiROB9X08g2GDUyoT1XQgyuqtzY64PB1B5SaYIeSdPUhQJNdSdI
         BxnFCPfzD5uWilVpmP/s2Aw4Xxy1dppFWgNNsbTeFmHJKFotwNJ4fIz6BSQdkkT4A8Di
         5+Jq739obXYubeCZQiQ32ap1oYWc8B0ZuXZTcefUg6u21UryX+0Ndj4KaQYmXnmmD/hL
         S7PYtnl/L0pHw8bRON2qT4n5/+XNqxJVqmoexzjw3Fgo2bazQEVIDYg/nTU7qRR8J8HM
         Tbhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861567; x=1798466367;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ez/C7Y8rQWKx69AxLA9LT5x5S0Ioz9uv79uHERkjCA=;
        b=kbGaBR3u5VL6YE4HtuwHZpCSVMJx0jSD+JZvXcqNL+8jPXd8D1SIcrVGhFmthVED7I
         iiuaqXFj3u3PRLaHvNDrIQT7fQtz8oSfQZlE69q7bzf/r9OM3OZhKq9pZlICN3NWnjT6
         8QOYjoN3XxF6dnmoQ9Yq35NZ5YQrws0/jk3ELK2gTriyB8kz+QzTmbEtTiFhCF6qF1Hq
         l/vK2tuj0XTdoXuMa6c7nG8jh/axElhGiwsMSp9NqAVpAuetA9yCndHTz90jNMGZMvlo
         PPI8sLROH4rWRReYFKnQkc9nbUIuz1u6VsINyZbval7AUe1Pi2zh06wcAmTRtKLJdjet
         i7jg==
X-Forwarded-Encrypted: i=1; AL+hErEVYdD3L7gcE5SvCXuR/C/vMBgio/GVuKhvZKOxjKkd24HnMHUofevsZVaAXHgUYCKPeqA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFh8v7joVtpQXrp5voJHXPPtcaOJhBM7umRLXIP1jBAdmqmeOLL
	VWiHrSxn+/zvsfR9vfY5uQP3MhCxr9/D/zCetAebyXC6MuZA6iJ5fzReIdUel9+lLa4=
X-Gm-Gg: AZFdTZdf9mabZ38tuUahU0UWOEob84NOD6zcoabCs1txIp+e9GysGPMVnOykVSdA6Fh
	gQAR5C04ZjIKz1Xmll1nD2iqiu+8N65IHVniraEqASnHvHHQoDWKn50upaPfyx+6k5lNTGe9pg6
	sFueeAVNMQYYwOeksfhX/4NoUR7NNeIy0dycOmyer4VBNmK32rpAeWVK4sLyLGcIAghVnDxmpcS
	pJX8sGPb2weW3Qc59JceNSyV2QlbU5pA2githLDirZoWQS/+WMcsJ3/vCYG+dWXVj01dMpR6Vqa
	HN3HGmskhA3dhMv/hl96oopDtEMPtzQLbzZWJEuzHI04YSD0E1KPPPB3oQ5YnELMr4PNDdBlBwS
	11WTS/ImL40qBD3q3NR+Q1+dIahWekpuIAHo73pIlDG+vEsaKsmsSEBkvfuybA4jBwOEnex2so5
	1q7V9tgFYNJHmJPt1+sHlMOrkWTGF3Kcz6afEZupBcuOW1YIJr2nzb1EWh3swPpCojDl/LgY4T2
	iHIumL9K6IURFWZYqokbqcP28PPTlvld8aHgbQovscYKVUaDNHOVdtO6a+OBBOiPzK4qZqs3fOs
	LUtkReRRXvykaL/hBZBVnyz9c7SIVIPQa3fWFFM/GkA4UsBiYQ3n/b+kLy1TQiBTSP1BOzh2Nda
	wBSp5H/4mVj/GBaFkLdw=
X-Received: by 2002:a05:6402:52d8:b0:6d2:3db4:130e with SMTP id 4fb4d7f45d1cf-6d23db470a0mr223172a12.20.1797861567182;
        Mon, 21 Dec 2026 05:59:27 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60cd2sm1797648a12.11.2026.12.21.05.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:59:26 -0800 (PST)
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
Date: Mon, 21 Dec 2026 14:59:26 +0100
Message-Id: <DNQGQHK24WB1.1R5DIY5NPPJLQ@fairphone.com>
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
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
 <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
 <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>
In-Reply-To: <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>

On Mon Dec 21, 2026 at 2:54 PM CET, Konrad Dybcio wrote:
> On 12/21/26 2:03 PM, Luca Weiss wrote:
>> On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
>>> On 12/21/26 1:32 PM, Luca Weiss wrote:
>>>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (spec=
ial
>>>>>> function 2).
>>>>>>
>>>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>>>> ---
>>>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>>>  1 file changed, 10 insertions(+)
>>>>>>
>>>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot=
/dts/qcom/pmk8350.dtsi
>>>>>> index 565752af2204..b846af3f5ec3 100644
>>>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>>>  			status =3D "disabled";
>>>>>>  		};
>>>>>> =20
>>>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>>>> +			compatible =3D "qcom,spmi-clkdiv";
>>>>>> +			reg =3D <0x5e00>;
>>>>>> +			#clock-cells =3D <1>;
>>>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer =
*/
>>>>>> +			clock-names =3D "xo";
>>>>>
>>>>> I think we can skip the -names here in bindings
>>>>>
>>>>>> +			qcom,num-clkdivs =3D <1>;
>>>>>
>>>>> This should be a hardware fact (# of instances of this block)
>>>>
>>>> Are you suggesting to update the bindings and driver? Both are a
>>>> requirement by bindings+driver currently.
>>>
>>> We can surely drop the -names requirement (as it doesn't impact
>>> anyone) and use index-based lookup (since there's only one input
>>> clk that's trivial)
>>>
>>> For the other property, it seems like there are no in-tree users
>>> of this anyway, so perhaps we should just add another compatible
>>> (pmk8350-spmi-clkdiv or what have you) and not require it there.
>>=20
>> Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
>> DIV_CLK2 0x5c00), I think it would even be reasonable to have two
>> devicetree nodes for it, as it's probably just hardware copy-paste. And
>> I'm guessing they're just completely indepent clocks with no need to
>> manage two clocks from within the same driver.
>
> Indeed it seems like an exact copy
>
>> Or otherwise have it like the PMIC GPIO driver, a one-line compatible
>> entry that defines the number of GPIOs on a given PMIC. We could have
>> the same here.
>
> I can't really decide here.. maybe it's 51/49 for separate nodes..
> unless someone else has some meaningful argument

That's for the binding folks to decide then..?

>
>> Most PMICs seem to have DIV_CLK1 only also.
>
> Yeah I was surprised to see that too

I dug around a bit more, and pm8998 has the most (where I have access),
with DIV_CLK3!

So even for those PMICs, it's just 3 nodes, so fairly limited impact.
It's not like a PMIC will suddently have 20 DIV_CLKs I imagine.

Regards
Luca

>
> Konrad


