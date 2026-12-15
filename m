Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347638;
	b=rPdL9yKvNGD833OVUGIfpnhk0A6SCWhxRQU1RDN2Hkyzte1KuHwgsA6WdVn+tGNpoEeW
	 s2sSzZY9A52WXjQwaaMU17zrPXdd/cpE8hHmSyHRaS/8sCkPac5QEgcpZwmvJdFvrW8y4
	 0rbUpOU7uJ6pBK47DeHqi5UcRxv6feVsJRVcOqZSRZV842f2qElsD6/jN7+NwSjmbCtRR
	 BcitI2V6sHED+5V+1KpE8tffvonJAD7k1vsY6z4AP2j7peu88sbvtnfW37fkMB1k1xqjv
	 TDeUAOhO9l4d/YfHCv6Cbzyi4IfEGfM581dKQqZDeOio3CYrMNBounG8egkVMYsdUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
	b=Mv0nL0H34YvPwxCeskICn4YSFv5zKpBH1ODCK372HvV+oubh1c3JvVSWlbCAI1THcbB4
	 iX/wa6Tf4tBsxZe2GxpOW+crD+DueVPub+QnPLmDkoDDji8D8uqN/vS11NaTkQQnPPHsD
	 fw4p+udMNkl/QA40FoDQH5YrDux0bSIKMNRk0d0ENngRpM0AE0Ucph2+d2zKlBNRtd0Nl
	 wN4MUv3id+7+/PebyGN/mtdCgK1go2P3uoJvvLJFtLMfURbSK0bLT0gQVtaibi4A3kXHD
	 NtWDwBfwvtWJB+D7tlp/mRNxihKz4BJWqd0+3XW2jQDalrGif+7STxD+13NjGwbbryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuKEFYzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hl3x/6w4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AC4606A322
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AC4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuKEFYzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hl3x/6w4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD27u52573159
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:13:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vNaRCxcOu+KxVjM+/kkIXHhA
	ny296aNkmznG/yB0bME=; b=KuKEFYzs6wxo8OsPG3OjkinTdVdzoR5KfiqlnAUd
	cswUYxlMrm6G9dh1H7hySonAO9jQ2ItcjZNB25LjuNT0ZD2AMCb01MzZsQs1uztU
	NqUkXZiNZFjUMqniP9xzm3xzOl0GYm1D83dIrIBbrZRuakCK7FPdLytQH/dM9PfV
	nrYZQGlHhlxObBjBT9NKoEesdJi3wQZlTqmQf9tYy4cj9YG1J31aSmvB9vyUz+a3
	H6pufGsFkQCdRLOwuiNgNoOKPW76zXfRVM+Y4SRg23h4r81FcXdYNvGkXxwzuFO0
	hIyhDbT8O5cuk/3RwsR2GkEKj+OnMMTXJdXNKi+EMAsWaA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42k4t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:13:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so881392a91.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347636; x=1797952436; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
        b=Hl3x/6w40tm+Nd4uAhTRS52jMrTOJKbE6rYQEG+/0Jck4klgIWkC9O9kvJqoT/KWYt
         eBZ1X6XGKPJuueP5fiv4mHSl/kapgLKbf1MUi1aSS/3c1WiA+u/sjwT2JiAoi/uGER5g
         B/4xokRqU7dGQSk5hmPCnSGrWTU9CfbCR5tX6d8OasgXffLBbVwIlLDTSoO9DvkbxvI6
         /ciwMZLV3uNPbmzV2+geiJkOpklbb1AhNqlS+LByo1CoFiq9lG7daKX0GSgWxRlUlVf1
         aosQH2E0NNmJ45JOh2YJUERoDk9h+WJAG8rcvD/iyM8NDttpiJXp1vhcBt0jc+/qzuNF
         PWvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347636; x=1797952436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
        b=vVFk8/3prCDZxiNWGoSSe0HBQ+ixMT9imOJ00vEbmKLSe+lQlqXwfANdSjZj+b7369
         Es/O/T7Gj1oCpIuqFw+3wiO/aLN+sauSQLv1oOH1YRLJ9aIp32M7eD9cbLsBxfiFPVEz
         JQXwHl/RMZN0A3NaeFKCd7kRuxhXmu2YT1R1/tTPQNVfmEdANUEqciZ+3HNDgo1PDJVt
         OH0drmpQXqp7TTvrDhruGpbRszgKTYnGYOCbgyZct3vA+Mul+KvTs3R21TGtHvglGZ6x
         CQSnCiPgxOFhZAI2DVHLnRNVnHvtA4Idg8ioaLIRHWiHy7W89ehKzPe+XV9NTak3GDLS
         bxcw==
X-Forwarded-Encrypted: i=1; AL+hErHRjA+7xFUClih6RGo+QbvUQpUM3rb4oXhWvL818fM1IYNPesBR1EV7UW2TnqlpV/AmzVE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHccDBBLCzrrLQM2c1z+5ICTzfuGzsxR5JXyLi/SwirrQoZkxa3
	lL3+fnQe+FDlmD+NloXwS8VQ51sT0xXgpfIikWL232qoikSzc5EOjCnVveU5vBpGii8k45WYfSd
	pFQYfbH06nlC+K19hp09ubs831RnsyakhpRmpE742R7W1HUbQE3ofbos=
X-Gm-Gg: AZFdTZfmWOw22XDESKSygEKiXoecpKAkN1ChuNUjN2BsFMrJcZYNv2B1eqS/XDDPb3m
	5zQBKkZc8kj8r7COgVwgCu9MRXFarh5rAjWDt/S1pJsZS5FY/jlgzpbsMAp6dc3B3LPqUMpSVzr
	XPbsTBbX/CBTr3vlI7vAAOc0BYX6pdrs7fFg9mwx3ayXQqnQ45tLir/rS2xhCA80o56Q+/j82T/
	1Q3hf7pTzlDpmNMrBnP22FyRQe7b2F+oDbediZH6CCfHL4Z+rd0PO4muAXu3qQ/Wj7CVuQZEDQc
	GcOMCR/9w167mrrjNG0ViEQ0g2WvhUPeaYW0b1zCnbRET8RUHMzJ8cAKkSvryCIBBGqYJlptdy5
	gggnrNXrzpB+aNN8WW8AWKRStDiV7ZpDt172/zQigrik54fPc1PkDLiQoKwqm0vRf43uNWZdvym
	PJ1oehkoy97AgD
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7720179a91.33.1797347635977;
        Tue, 15 Dec 2026 07:13:55 -0800 (PST)
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7720144a91.33.1797347635460;
        Tue, 15 Dec 2026 07:13:55 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm4693605a91.10.2026.12.15.07.13.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:13:54 -0800 (PST)
Date: Tue, 15 Dec 2026 20:43:47 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
Message-ID: <kmigyh2bv2ilazg4qgtiaef7fbxrtgzlvjar55nj5m22savg23@hnoqjfhccskr>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
 <20261204-pm8010_i2c_support-v6-3-55c4146e1bd4@oss.qualcomm.com>
 <20261207-galago-of-strongest-luck-bbfc95@quoll>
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
In-Reply-To: <20261207-galago-of-strongest-luck-bbfc95@quoll>
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b215934 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r7wLNM66CcO55qlQdfQA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 6-qF_FRaq7lx4t3monUYReaN2yY4Ey0k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3a40Qafk7qUo
 oyXJXJgRBDj0frqgor/7AFxXhmc413L1t2eJjxGTvdDTdLcdDlTcv7ZFmaoz659k4B07wnw19HI
 CDEuohZ/yTYY3Z/I3fnTgu+XYqTJAL+IWVGmw8+Mc5YU56VcpFplXJ1IUkrtJeWfcC+Xh3WFpTO
 uJaScSlkrR6YFfTHqCmYu/6i43s+fFnwvwM4anccyPAwnQy0mlhVYnqRtRbXGw7S4BnVXXnfa9n
 CsGCcak9caMgZ1AVfgmDoCJsqVJOYBN/18vaf7KhDJYJNslKCoSV4B/EgCO7hYwXQYQu1LBbpLJ
 SdFJjmIjixPBIynx8/xZ4U/6JKUGeA5VYQzB4dfB7X102GPLNeO5x9CmrlTOaMbe3Q1V93BW37g
 RWLUtMaZQuPtTcHQRSt4QVf5HN5CwL9Gyw2XM4DYv4FXcWI4uqsocoHhm5yW8PNX+3IFC/f7bNN
 O4fbAEKd6CQYPw00aLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX5eu1ALRB8dnN
 2Q+XOxZvUvzoc1P+gdp2wmju/vW5Ao3g3c/pjztuUge3AP3QWZAV+9CKi16xAAMH/BAfXgzlN20
 SkuzUIOzi9r1rswSRPNVQBX+hsopTGA=
X-Proofpoint-GUID: 6-qF_FRaq7lx4t3monUYReaN2yY4Ey0k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Mon, Dec 07, 2026 at 05:04:41AM +0100, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 11:20:04AM +0530, Jishnu Prakash wrote:
> > diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > index 2701aa755f31..64d4e26d16fa 100644
> > --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > @@ -82,11 +82,42 @@ properties:
> >      type: object
> >      additionalProperties: false
> >      patternProperties:
> > -      "^ldo[1-7]$":
> > +      "^ldo[1-2]$":
> >          type: object
> >          $ref: /schemas/regulator/regulator.yaml#
> > +
> > +        properties:
> > +          regulator-allowed-modes:
> > +            items:
> > +              enum: [ 0, 1 ]
> > +          regulator-initial-mode:
> > +            enum: [ 0, 1 ]
> 
> Here you explain the meaning of values and provide path to the bindings
> header file.

Ack. fixed in the latest series: https://lore.kernel.org/all/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com/

> 
> > +        unevaluatedProperties: false
> > +
> > +      "^ldo[3-7]$":
> > +        type: object
> > +        $ref: /schemas/regulator/regulator.yaml#
> > +
> > +        properties:
> > +          regulator-allowed-modes: false
> > +          regulator-initial-mode: false
> >          unevaluatedProperties: false
> >  
> > +allOf:
> 
> Please place it after "required:" block.
> 

Ack. fixed in the latest series:
https://lore.kernel.org/all/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com/

> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: qcom,pm8008
> > +    then:
> > +      properties:
> > +        regulators:
> > +          patternProperties:
> > +            "^ldo[1-2]$":
> > +              properties:
> > +                regulator-allowed-modes: false
> > +                regulator-initial-mode: false
> 
> Best regards,
> Krzysztof

Regards,
Kamal
> 
