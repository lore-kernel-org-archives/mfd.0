Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001716;
	b=E7HAud9Jh0wYFfm7yb+8jbiTpeMDqe5SmmzYWByRx50MDGc10Y8wMb/F2G7JoRbFC6J6
	 iB5zUewWGYC234OE1raeUnvCs7yUCeT8gNXql+fWFd8b228oV+qYk/3RMwD2P1NXF5S4e
	 OJAo3r68Yqw/cZMhKCWmQAK0n0Tz5wnzxtYPWrCEyKEnbcMgMuohiPVHbfd+XjNRib5ZH
	 DNkMqI7d38mkA0PYyEVQ769P8C5kMY/NYm7I04BYW3oikFD3qjILMwtYQJS1foXZdCPtZ
	 wZpOr4VZfr17zoVM/u6iC9e1BXng3kbcIRiXJm2anoRH8vkSaS3DkBbsqEXfb6C9CXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
	b=4uv9Is97KxXX0Gm4U5d8R1nOYlWXdy+8LXRByP4Xr8aDWdrL92k2mvM/jbz1k+fy6+MZ
	 YzWefY8cuz9RQFOP2iLm70hVeQH8V5DnvFVty0sxFugNbK20qyCoHGpaguoPMWD8Hcv/a
	 evBxmeU7kzvWyoKstAxKL5wJroUVTi4wPo22aaFgrnVRlMeZA/zxke8HIR1z4DSNMAzng
	 b8pmGV2KKTOipsucJa16bdMk62qmMb6tYdCPnc886W91oGSG6V1dphCY6KMrQhhY44BE8
	 o3ZAS6QHcQbwrLsgKs+O4lkgZqcJlHZonlZmWaAbZFYvHTK4SO0IcgLy1AjtsLxcp/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouzxqs0I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01ADC606A329
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 15:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01ADC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouzxqs0I
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvFFa946286
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 15:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=; b=mZujek9o+s5dyZuP
	7VeOpbNod64W6TdqLLd9hOZbe2l9TQpVeJzJRQfReAQ3i3T7BBuK7hZsfZoc/f+r
	NsnkG4SiO33+cvgbnMpy3mapRIGVOXlfUGUZwJEW8GNleiVSQLb7ZMGLAm0bBFzZ
	dR7EMVjeMbuHOKRXdEbPjsJaLZo8zn3Btuv51cU2mWvm6kN2gdJyO5psUvmRf/eS
	cp+Z0XT82T6gV7ocjJ9jsa+gFFsHgGdlwGfgudmcJi+UBQJuVRho2PhOdMnqBxUa
	wGyMI8/kOKWE5SOUoB06Ke7QONURMzmDUxy2i1Jvup0f7cdlH2XyAizhAg1tB3EF
	d0lccA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hsdj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 15:08:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso135484685a.1
        for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 07:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001714; cv=none;
        d=google.com; s=arc-20260327;
        b=Nq3ABjbt9iAsNQp1Pz00EkDmBEZncSyN4QIfpy/iwzvWzwXnFuEeWDuso5zcY722Cg
         fYFUgJ92A1TR8gdS+RyAEvS79egECrRHqzZt/+P5a//ZMhVwDya1tFz7DYOXcfTsW/qH
         /WUMr4BkZEhXtD/yPd8mTcnnu5sSdGs4JnH18p1j/fK+iYwz+yrA/j1DQonwGJSUuAVl
         WOL4sMi9YM88Rz0npX7JITNZz39fQJozZjU3nNtVV66VXiBJewWb5Xu5bmdOISyR0Lil
         83dYrbSv7htFAJ/GFWtl1fns2zbdL4ACB1yjYwQ5NAkQ27vDs3WYlsC/pptWvODH02BO
         0+PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        fh=HGQimtsQdVW/bd1RKoIkdxG4BF5cXnRGzXBTpx3VlEU=;
        b=moqlzLywGx+BPu7k4WrTywa6sK/KvU3FbwqfCp3T+x0fv4yYjyOACMhUNMNL3SOGCH
         2kBES1T+6o3H4LYmwYFQLmzyGbAULRQeZnxBMgwpTe1bziNUGcFcvdOoc6UP6bcH5dbo
         Ds6liXKqae3aHnUSk556bEActU6dhMXN7DzQE84tQrPnzghOZ+1X4rsFkX/cZm9iPAxW
         JpQ1aDc4ah0T7ocQ5dsCBzOCGPQ85O/BIP8P6bQ/ghJbXYMrKRaIL/6xy71sro7ciBZo
         Sk9FeZw69FO1erQLitRiPvw/xDgrYSV5Qka6LWW1wJwlHTy1XOyquuZlwBGwIfD3DqQi
         SPjg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001714; x=1797606514; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=Ouzxqs0I2xrjm/xb/uF2ynBYRNyNUx8WayoTTiSZnQdKKeeoqylN8nwh4Y7zM/7j7H
         /ocFF6OBtUAATeuhR9GqzT4EDji+36jEU4G7PFC7nYmrbMS0RuA/g/DhOjY3lIuMGJLs
         XaBUE9aLcIZocaCkHk0QlxviL6Cd28r9z+taTkScWeaPx3drraXfcKMS6mR8w3JByJN8
         VpXREBZ61rc8EQaaIOeZPAAhRxmeWMGSuG3kaNmdo7Fjz2oomlVw/hshObs73KEb+yXu
         y4nbbapxo/Sg9k9EKfeypKM5X/HshxJJm4Bir/fEkdFbBOcKQhTi4/s2qFZknuWy1EuT
         VmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001714; x=1797606514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=pMtyHzf1zoIrqoIdgR0E19gt0fCiRM30VRZq0xZRxLTO2BaJGierUz6O8fuhXn7EUg
         oiz+qfaT/S/kJ9sSLPE8puSOqzgLHInax1mB2xfH63YCB3QB2LXp9VP8dtNIyPEgGD0u
         0aclWJSQ8Ztvx3rRfkiz8RPfFjYIomwAx5Bf6wDsHsudoK9THmyVWoLEI4rZk+xefiDd
         8/cRqV1uKebnkOz0rrJ1caHQYeBnFh+AiD28OfoeciI8/QxVqGyp4Yfq9jwoCLRznlFP
         9GskP2B4IgPhe885yZApmtDwigppJ73RBYPW4nB3Z2z7adQEe1weOB1q+Ema2LlWOgrL
         ISbg==
X-Forwarded-Encrypted: i=1; AL+hErGRRD55zrMaC52CPM+qSv9ZuUGWPzq4cCptm2L3yeeDCelsE5l6djOWFACRybOvP/o697I=@lists.linux.dev
X-Gm-Message-State: APuU4Z92HpI7Sdfjfkv8ZDKGFuPivZFNykIJ5zxDn2AHW4CYCrEMsLvI
	lag/kwVDPTsXLmYmXr1HkVbGnlgCf0sbrPlCtKmaPTiqocX25GtRqdOETyu2W3hpzMiOYpZE+i+
	NHL/Y13+JJRpFYFBPyTKRz+iUOp4OL5CSss2TrSgVcDVdjL2UoucWkI9SqIzPDyI8v7IBqs9/fQ
	tIMnMd6KVZxMlvbSM+tYtzr1U8VtP2og==
X-Gm-Gg: AZFdTZeDJUWY8iGAprQx06S8i7n+s07fQjAMA8GHJ+hUjKCTLVkmluuP/jtt8uqjLDn
	MJ4F+8ZQbrNyvTCmoIjx7iOHLzX2jE8qs7Lteq0M+hlrj0/SPixc+w381SMNgZfc/JEd20LLbJB
	LLP/3voqZAnIIbEUIVmBjHxlGJwPzETpN8KyX8J300vTPKwXgJj5qh4Gqshw/4c+cFfnkrpl6kj
	P2q3mC51rpfs71iDtlwApYr4gf8EeYwEROZ0v1MOdEnI0famgS03MQCBdXWoyCa55X6By4raUy/
	8tY//bLJUg==
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id af79cd13be357-94ae6db2673mr385945685a.54.1797001714067;
        Fri, 11 Dec 2026 07:08:34 -0800 (PST)
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id
 af79cd13be357-94ae6db2673mr385939385a.54.1797001713617; Fri, 11 Dec 2026
 07:08:33 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com> <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
In-Reply-To: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:08:22 +0100
X-Gm-Features: Aa3M54pWGmVnqPG-2RwRo57zvGF2S2bzesy6olmHYkfJSfwSqJ70a5t7K7K0OuQ
Message-ID: <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord compatible
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX9WUkAjTzZD8K
 x7HW1Vd3WztbRcBZvd96CDk7K45E+YEDR7Nos8UMRp5IMTLXaMl/Cwm7NT0o2rSmugAHgS4AmHi
 6fCMcEQHCeYi89DZciJ6bE0t0FooIQ1QtUe6p6zrzpzMPw1Dqx9rptPr8782qZTSxZQV8g6zVKb
 iNByTuX69dnsoJC+pGNx0Csbk2FjHhXAqsOZ9hx+j+SOasoQoHNJF2q3q0Z+RlaqXjATNYt3gB2
 KGV+9SRygkERl8hsqFCHFYTss9eF4wO9ex5NBtOZsEpGVSi7Y4+p7xYgiTuPcTGSeG1EpU7xiKc
 qvtq0DCboH9k2Y3T8uzV2E7rYjBFgTDJpwGhe2SfCQwNyOw7NFmGddEasMBVYo3LMM9U+YH7g1r
 qRoumgUPeyhdKcarcC/G/2i/H5fvwjl98Nr15jzSb3p7NOaQf5wFZ9p1hGJLclZ2GgnrX0gztO/
 nQbdxw8yHOcGt30FH5w==
X-Proofpoint-ORIG-GUID: Ck9oxFkyAFlxGFO_De-1QSVJOhKfV3nm
X-Proofpoint-GUID: Ck9oxFkyAFlxGFO_De-1QSVJOhKfV3nm
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c11f3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=OMsEkRIW3ffy7jh4DesA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX1uJm8bDGyjMN
 rKEpOBz0IzQKWpVFbijidaY8C9Gbw61ByBgp0LlDy6d3YSHYx5YNsoXGU+zjUHU1rQe3I8M8os0
 2zdUn7FW/CIrWEs3UX3njHUQwGxKUyM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110060

On Fri, Dec 11, 2026 at 3:34=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> > Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> > is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> > and the CCU output mux must select the CCI before any transfer can
> > take place.
>
> [...]
>
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: qcom,nord-cci
> > +    then:
> > +      properties:
> > +        clocks:
> > +          items:
> > +            - description: Camera subsystem top AHB clock, needed by t=
he CCI
> > +                register interface and to access the CCU output mux
> > +            - description: CCI core clock
> > +            - description: AHB clock of the CCU wrapper the CCI sits i=
n
>
> It's sort of my fault for not paying more attention to this discussion
> earlier, but I wasn't aware that skipping CCU impacts bindings.
>
> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
> the "CCU wrapper".
>
> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
> AFTER all the CCIs' address ranges..
>
> Then, CCU and CCI are mutually exclusive, but in my reading of the
> doc there is a usecase (gpio control) that the legacy CCI is still
> useful for.. do we know if that is consumed anywhere in the real
> world?

As far as I understand, CCU is a QUP-like controller with additional
features for specific automotive use cases. It's not intended to be a
successor of CCI, but rather as a temporary solution until those
hardware features eventually make their way into CCI hw/design. There
is no plan for an upstream CCU driver, so CCI is what should be used
in mainline, it's a bit unfortunate though that this is not the
default config/routing.

Regards,
Loic
