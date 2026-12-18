Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596532;
	b=pIKOUVD5MuNRh4UDbJugqLO3LFIZTjsPCfYzTeI+B/eZnn0Brbmj+/upV1GXXq7Jjhw9
	 Y/4rK/MmNlmLBS225h+kZ+8y9e8yozYBQMMk5CKgi3i1nh9Pcuf84zuJErFedgpbHS118
	 Bm9i/2D1wWqAzVSsLX2ieo7ZNIvNmUObshXkaykEXea72NHcEfxib4YM5QGWrVLZGRWos
	 d9ykwFLpWqUjYouiDz6ll0Xqd2p7kDj9B6H8pXFBrSZyBq4H/CVs9QdMUK8TLs+sMQx6p
	 eZRu+1wUel1/8lHMiwIxiASQpLgFjs9qPrdowUSh1S44+Iby8JzgEMiPIZ7Lfx8w3Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Gd3jq0cBHnX9lvfMj9D5FI3N3j6M+iVhlNMDRrKNU10=;
	b=KjYxVmKDm3JZDwUbpjdE+GAKVDtV/C74bF+k8lXTGeR4IuxUeX3QLsbhoxp+evxq5+v8
	 SR4+Oalt+9ec3cgFQ2aJAeN/pnEosBKgTLUyYjhWq+KjJk9ydakx02KrpGkqamGjn6JlH
	 fGU9XPzhin/HJ5Hrdvzr1Q0BbaJTT04MLLZKXQSx0WdUF/N9myA7+KQrq5wzRqgYY2DAt
	 t1DdYk5iXlUEjUw6HrKJupmc71lzov4w1+avrHYv2zRG2gMr3rN9kG+x24onoDKsx7MoW
	 csO8AhhFvdQW8rP37zzBhDuvoJQWfnYJY10OVqkaEyvkxytOhsKO+A7FdD527m3Um1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NNtkD+2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4lqrvZ0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9F4606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 12:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NNtkD+2b;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4lqrvZ0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6gl173565
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 12:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Gd3jq0cBHnX9lvfMj9D5FI3N
	3j6M+iVhlNMDRrKNU10=; b=NNtkD+2bFBr3rtuPqDDSru3QR7cfUzRkvZiFtsLU
	/tFlCGT7MxQ9dKAJH3bCYbsNMIJIFzO3z8nObG28Vq6B9O7oZispHYUY7CQEv8BS
	XQZROh7UXGiphsSkcFVwu+p0HfEFfV/eEBxo2ABUgdlsx64kPLK7aec6Yt4S5CXk
	N+bHHP+ZV8224HUiUzbQQ3LIulS2ZNkYk1UgTs+CUs0mPwFqToJu31ov5YQVNoCQ
	z3E7bmcX7wzeGAbKJ33nrgP0uFtJeW85ZryztGt+Hhzemrh5aT5p3C6u1F2kuLCA
	QqzxI7QD4rwjF7qmluf6Q62+Hc9IJ2m3kdAGkreSt+lfkg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vr3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 12:22:11 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so2299615a91.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 04:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596530; x=1798201330; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gd3jq0cBHnX9lvfMj9D5FI3N3j6M+iVhlNMDRrKNU10=;
        b=R4lqrvZ0vbCmbmthBNC/BUzJWzeZMH1MVlNmrfaZ+UWZVg4dV8/5RCY8cwNSFnkccS
         IaR4ENVvQHmC2jVC2Qrl647u8/pkjdgOkpc+VcEPbC9KBwOXLBSJrQFNLbmd+unYMRhN
         AdksK++aPRDE+4eW7pFBc+vzczmTt2v8L7HAZduHYLsKywoH3l5jGMoFu1kEBJtgdWHH
         4sVWP4Gro+c/wnqHDI20fvFJ+qFTeheBG1MXX3pBtID2fD1f0V1WDn2atakeYga/xplb
         8RkdcQQyionjepXZWYlPD8JWk6KWleK4dv75y98/KDG2/5aCgAKI4VE9zkZpVqE6n70n
         BiXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596530; x=1798201330;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gd3jq0cBHnX9lvfMj9D5FI3N3j6M+iVhlNMDRrKNU10=;
        b=NnQnOPryuucf0ptY9fZpxZbMPJS91OXja63x3g+Qc3KaxuamOYPEtKfw/CEjEWkMt3
         LnNVvql/yvcEmMR5xaZTrGRso8iRU3RE5PHXpbJQhahwVZj46K/CA/AXAo18AyOdco32
         tqYSglYXpL5D3ng8fSAaJ0tVzeipMeoorcW29W3JdXqAjknMuf+YCezV3C9sM2IYX46/
         H5oVQu5c9k64EiChKLjdAAKufVEJgILKyVWyNvX6wR+jfoH8WxuJm5R1TAJjLJMGoKbX
         zLSEaG8O/9VaPjljBY14fFCT/hAOxV61YOne+LxEY7yrrtLfDD1IOb+poI8dYwxEXFk2
         Kz/Q==
X-Forwarded-Encrypted: i=1; AL+hErFHEciCmeptipYZynAJ1bjPRd9/guoTpR5KNnEUt+21Te6O98vpSit6B++FTLaw6wDKyuY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHGx+0yWW7egc4tbxU+JWJ9/tGWeY0gRsMGOzNBMPYoyKxo+ZL2
	4Ep1sLHHgPNVx9XuNJKxELnR7WuqrSxmCInUFv194t4mBib66oLQ0uzBA+Mpcv4gBNgvWXhj2NI
	za3EZE+z8/N7xscCXqj4o77W0rzy4SetURQXMpYkGyvxiDfQbZg7PKMw=
X-Gm-Gg: AZFdTZeE62969KV5i+TkOCHHIUVjfpmdxkR2sVMdNTIYWazZ6xgbizPqW62sSFjdiSy
	JIS5CME/D89ro14Z7hxoX6r/+1Xp+EeWWfekyHc3bIdOx+K11BxIb5Lmv+erQxFXUq2U1FfJj7l
	8a4grhOha5TuThPFQtxoIaOxvaPEVIpj+uJnVZBh/kTRm3w61olGS+/HXFrTdem3AwUDGK8vRMU
	EtUDDRZg7Hhe1ft0OKh7yAZAaYVbwHPv6tcq5kAUwxQIDagBXqKikbBayc5hx53sVkzPFavjBXz
	8fBcXN6RVi7c1oJ44LjfHBNu97IMSVujJF9TrzUvA9m0u6tibeAyDdh11I5gxR7Tx4YE7/fax2q
	ZNR6ADS8iSxoGaOrE5UtSEJupEePrVMSZqesw8LxlJ5nX0jzG3fM+ty2dQX/rZjJDO8BIbTcToz
	LC8ADzvDrzqhG1og==
X-Received: by 2002:a05:6372:4587:b0:423:c44:d478 with SMTP id adf61e73a8af0-429e8f8ddcdmr5210050637.16.1797596530353;
        Fri, 18 Dec 2026 04:22:10 -0800 (PST)
X-Received: by 2002:a05:6372:4587:b0:423:c44:d478 with SMTP id adf61e73a8af0-429e8f8ddcdmr5210019637.16.1797596529853;
        Fri, 18 Dec 2026 04:22:09 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm8683926a12.9.2026.12.18.04.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:22:09 -0800 (PST)
Date: Fri, 18 Dec 2026 17:52:02 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v8 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <gntr5zatdpj2xzu53mthpnshfgrrqsrdnsa5vxzo526d5nygrn@xsi64iyzhv6p>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
 <20261215-pm8010_i2c_support-v8-6-bcc15d4e5c75@oss.qualcomm.com>
 <20261217-acoustic-almond-bloodhound-c44b7f@quoll>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-acoustic-almond-bloodhound-c44b7f@quoll>
X-Proofpoint-ORIG-GUID: navoGPw74UE-u8R43FJeE2qC0L6l4Gy0
X-Proofpoint-GUID: navoGPw74UE-u8R43FJeE2qC0L6l4Gy0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX3h6ZjQT62FNe
 YcsYbQ7nfdRQSrSv7aj91mwAPEuPEThcCIrVDPDJAfmF46+HKjksOqkH+V2BI8yMn1kZcSEWY3e
 XZOFEn8DNdhHRyevzGPVqrghCMn/iOjrqBQ9Y0bjvAzdfXIovA9X0rbdgtb22GF/Ne7f6mUrwoU
 MGWebxwE2s2r/cXPebfO2MY5lmaVxmrn4bABcd3CpwOhUvEaEZzA6nXsTfWQ2XcWCiKsYYqLTIw
 FwG+i09gBhHX7x9Jp2cGof0zXzVPbQtNyUSGFHddaNWYrmK+lv4IsBGfq4CGruugEPqhRUdFu3S
 KetQWM0fCMGhNJ++aXvJ/hyF3/Q0Yxaq+MB0xgUvkENB/JnmjdhTjSGnuAnr9nU2tHh2YAcFWDs
 ilxZFZ1eOFerYjQSNL9lB8ydfl/FqanQGSX1052YQ33qofshuCTkvZBfQ4Ex9DeCzs5R6l9O72R
 6kDzJZsBI7306AC2CFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX6cX9wE0z7DBB
 IcLN/coTd8GAC5cvyRxsKHlURgaDZK/Hee2CaSaQq9Slum/P12eiRbwAYO5PuYlanFqVv3MFuJZ
 3/kHpyj5nIm/dKicMLF+44cyYv+g0cs=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b252573 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nPDFQX7Ho9zWGPWsYgoA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180049

On Thu, Dec 17, 2026 at 08:21:32AM +0100, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:07:54PM +0530, Kamal Wadhwa wrote:
> > From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> > 
> > Some designs integrate the PMIC with the interrupt pin left
> > unconnected, deliberately. That of course compromises some
> > functionality, but the core function of programming the voltage
> > regulators remains there.
> > 
> > Use an allOf: if/then/else to keep interrupt-controller and the
> > interrupt-cells count tied together while allowing interrupts to be
> > described with either the 'interrupts' or 'interrupts-extended'
> > property, matching the existing in-tree qcom,pm8008 users.
> 
> You repeated the diff. Instead say why do you need to encode
> interrupt-cells dependency duplicating one from dtschema.

Sorry - explained it in detail here on newer v9 version  -
https://lore.kernel.org/all/20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com/

> 
> > 
> > Also disallow #interrupt-cells in the else branch, alongside
> > interrupts, so that a node omitting interrupt-controller cannot still
> > declare #interrupt-cells and pass dtbs_check.
> > 
> > Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> > Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> > Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> > Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/mfd/qcom,pm8008.yaml          | 19 ++++++++++++++++---
> >  1 file changed, 16 insertions(+), 3 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > index 19db1cec4621..e409cd7e7bfb 100644
> > --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > @@ -113,7 +113,6 @@ properties:
> >  required:
> >    - compatible
> >    - reg
> > -  - interrupts
> >    - vdd-l1-l2-supply
> >    - vdd-l3-l4-supply
> >    - vdd-l5-supply
> > @@ -122,8 +121,6 @@ required:
> >    - gpio-controller
> >    - "#gpio-cells"
> >    - gpio-ranges
> > -  - interrupt-controller
> > -  - "#interrupt-cells"
> >    - "#thermal-sensor-cells"
> >  
> >  allOf:
> > @@ -141,6 +138,22 @@ allOf:
> >                  regulator-allowed-modes: false
> >                  regulator-initial-mode: false
> >  
> > +  - if:
> > +      required:
> > +        - interrupt-controller
> > +    then:
> > +      required:
> > +        - "#interrupt-cells"
> 
> Drop this one, core schema enforces it.

ACK - fixed in https://lore.kernel.org/all/20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com/

> 
> > +      oneOf:
> > +        - required:
> > +            - interrupts
> > +        - required:
> > +            - interrupts-extended
> 
> Also I do not understand this. Expectation is to require interrupts, if
> dtschema has some limits requiring a quirk here, then your commit msg
> explains that.

Ack - added more about it here in new commit on new v9 version.
https://lore.kernel.org/all/20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com/

> 
> Best regards,
> Krzysztof
> 

Regards,
Kamal 
