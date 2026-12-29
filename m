Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548232;
	b=3c2nXUv1uoKoyYOUzE+RcbXIUS4w/NfmOErKKR9JKLdv8OgkrdzS2hNM+2Tg/fwk8zjn
	 9OIE0r+9SuOuOStJ4GrRK5XL3mifzhMMIiCSUZ6oRYt5GuX9AA1tGvGzqO3422vkRrl90
	 W6nbUK9DMpEubE5ZK2XPI0pA352XFjhYKOMsfQG/AwYCPZp/ftorY5xLrDD1eOQ+AbMRf
	 AAh9etcw0ChU2fo9iftf3DIcM+hltRiYcw+y6C/axpgdJIHss1hhJy+QruR9pnolmUVDA
	 aTW/MHpM/n/qi1d/psV7r1AzW0BNIGgVAf1rQjOROQrGITKJ1jSDGNZr4RR+cOmYdPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
	b=D4BZiJ5tZd1XtPk3wqTbGXEuxHqwsEbQwzEeqs7dTksbngQ8GPVdcovkxiqxw9285KsM
	 bsTHdPfr9/CAz6lHR4DnueFnLul/dIbKrmtRpNmofGdFa+xYKVZJcigsLHSURZcurMIAJ
	 SehsZJRbp8K+oDVWVAhuIp3ntoAdcs+vDVYGvBBQH/OTfv2gSA0viuXjIS/ZhPoYLK0+U
	 n3m/Xx5v/xgjj36c3PpmdcTMfDQcxal7Q5OuGMUVwqWhkYn77IAHeOqNUUk3E6IKxrkci
	 hxlrd9cou+XUtN2hcpdQsta00zutsTJpQeJ6itHefZWAOxUBQlKsFBENTfcWj4X7qOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EAnKzVH+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVOfS9LV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33A2606A330
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33A2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EAnKzVH+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVOfS9LV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkimh2066488
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:43:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=; b=EAnKzVH+b7bGjyWk
	6ToXn33bwcq99AYFrGSRFbvQexe88lNoW9oiCpsZOQTmeNkrBAHp1BzNyELm+YJQ
	vxilny+34SMw9L6KwLllpW6B4FKEfCbRpX8xu+mPjqUpGi6dxl+oaObwT8tGC7sm
	O5YQs+d5cvRSbnirFGE8OLFpe7WY/JlI96qRP+znWe5bSasZW9jZMSY7Hb8MpdJX
	gdq9I4S/HtQF2eRFw03fIAI9U8B6Ldyf0+Ej8dJFEJJxCXlCoQUKO7/TSwXPGESJ
	iuWvtZXQ2yfo1LBWHls9Iob/eeTlea8jzAyITgLvrS3H4HV9c62C7OG49ZLf5MrU
	UF5GXA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2xe3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:43:50 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f24493769eso3270180b3a.2
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 04:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548229; x=1799153029; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
        b=SVOfS9LVNT4nXRXjlQ1p6+0SodbGPkl5o9Sj7NrIUHTCOBIvLH7yVj44jnv9pdBfY3
         rNtW/8hbCeT8mu75EwmbhAMq3Mk+Qy+PhnrAEIQBzQ5sTsMyG34nlUHJP/2n494/YTsN
         3SqRrVRdhd1AfIYMZXrxXIWDfKpH7uEs29Ei0krQez5gBv0nxVRiQVRPxWbKekuYAlq2
         P21Uer/Adm8NcMLByfHAOvCBIeRlk6vnxZhjuPHGkDh17HiXrxmPpt5X2XLpDDtHdaq9
         5XGMKqybXSr5XuTRwNyHS9Iiw1vpkIuVVLAzq8KeBphXPMD48a1fnunmJlRc1eGY8een
         N0GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548229; x=1799153029;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
        b=MLoFBRRqUmHzdsEggNHBBmr0cMUgPAe0ihej90Z1/zIFyHrSzZ+EwH/rxUbI+SKlCu
         Zj+PP7ivbsHMrpUrvNcLZ2vy6Y/Qq2e49jJwHGlBrzzH5sNaMeMoxj+vhiQmsTVeLJ0p
         zMN0Mr977xbLugZ/KKCYX9RUOocPmbsDpTNURQZym4ARhDp6h/wTWRae9CdYEyt6HXfJ
         5xAijWwMPYrGT5x1/N1aK5eN7tJu/jGegCydHY2LfO1MGRnB93ouctfVutpoNFbNc0mS
         EfR2f8y8IqmXptys83dW6j8sOk3XbOyxCelqJNTOgOktQ5y/CYIiNNFUCiVT/vtGuHIH
         5Cjw==
X-Forwarded-Encrypted: i=1; AL+hErHdHVPOzcvnd2U6Ub8aDQ1jPexUCamxRbFn9+74xxaEWO9YWKqJkSLgbRcmWIz1k87iy2Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uGnFXm6UpCP4/dw0K9BPgY442ctEasKOIgiuz/+b3F6NMWC3msR
	94Up6wXggmK7E7GBzrpmhnhC1uhIQgofZ/9Dj1+O020oNIiGFgfcldyV2e2jsgG8+TYWKsix1TL
	nw6pdx8bdkI1Ek90WJtBBDj8o44xPjBAYA5LMesRoM+u3nkx1YxN9r9I=
X-Gm-Gg: AZFdTZcHbyOyJlEKJnA0B3Mzaj6RQve6n/5SPdw9SPWNSBojaw2OFm65HbUrIUxOLJl
	MWmxbc1iZLoNuIZRL/W6YlPiAYlgSXMq/2RCJZ/TGbBVzJFmEvJhuIjpsMsKlL+mbyFwotwYmgr
	uPsL7SWlyjKQsLZzrd0Y/fhBW61Z/oGVXZFhEfLoFKNWISzVsh63BiDrt2VOUrDdbAbrJDgAYX/
	wq5N8tNAsR89tPP1olCdfZo8TkxNHvyY5ZSf5/jC1ut4aS1cI1WS1LGs0/i675AcYG4zazkiiiK
	BMsuqluw4iU/iSFHOYU08FT6g10aEEF8o0RHS2KTHh8UyslEeoFh+A87AwBK0TtFh0jB1DMNDdD
	i9ZWV4ZB8y56ulxHuh1jPJkpft6FJj0jWeMDFQSQOXlh0y8stJXwznbn7tNRZyXl1BJMrluF53C
	PsNzt6pzNRmRUzwA==
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr186340165ad.3.1798548229461;
        Tue, 29 Dec 2026 04:43:49 -0800 (PST)
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr186339885ad.3.1798548228947;
        Tue, 29 Dec 2026 04:43:48 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm196147625ad.28.2026.12.29.04.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:43:48 -0800 (PST)
Date: Tue, 29 Dec 2026 18:13:42 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <kzjnt3f2ucbflmjpszsuchb2tlh34ucwjheastxihrg3pdn7eg@rnbjo7o5bli3>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
 <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
 <azOQDCIs3PovUFo4@tern>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azOQDCIs3PovUFo4@tern>
X-Proofpoint-ORIG-GUID: mZ_sab6IXvotEd1opu90NlQlvaVTfqVM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXxawgiQC7bIoy
 4xYZRh8b4Z/HyYVdyhh+0IcUF+BAjGBXTNMbesFR/ShzMarF5tLmiRBREoP69m3m2BPvp4fUpSH
 keGlMKecm7yd4ZV7TPRfDf2FaN1mqao=
X-Proofpoint-GUID: mZ_sab6IXvotEd1opu90NlQlvaVTfqVM
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33ab06 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=byeC8nSCOf91uNi9PnQA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXwaIta/4XMHjv
 5/lTpcmsurlE85GH2WfypPPoMp/OjzJUbTwKPSq0LqKJfTN5sXIrnGRsMbesXovIrP8XbNFr72S
 gyZ6ZqTNd1kIX9RGdYgpQrf/ZcI1yxRbtwQ2Tb9b6//GBPJ+CTem6+GkKRJ2tF1+u5YBwBWd0su
 3mY/+GyHN/a1y/EFx4O19AIBx/9X/yzGf8QzrW1Hplc+k6Go2Qrh5wqtsRzf/uJQDmh0VzQdbK/
 yUkK52rU8tLNqLnqNSg2Xc7dGw7lDUiyLJ9nhL0CfiGIOnXM02DZLZbfaB2f7yZesr/FJ9xLHUt
 FM7n1iH4rEGXY4OYg6hE9qCaJIxRyiSdH97t2gWcLtlh1D4bKrVPo/iCB8gxOG3VGrN0Ka/0wFr
 9QZdsCIZ90z4EnKbDAWFQrJtMex9Ho7F6Eu6dZKOWoq/b15bwNJL1kXdGocHaddLH2eBDPcbxb7
 uAtKrLUYNIzbDbslQCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

On Tue, Dec 29, 2026 at 11:48:44AM +0100, Loïc Minier wrote:
> On Fri, Dec 18, 2026 at 05:14:05PM +0530, Kamal Wadhwa wrote:
> > @@ -113,7 +113,6 @@ properties:
> >  required:
> >    - compatible
> >    - reg
> > -  - interrupts
> >    - vdd-l1-l2-supply
> >    - vdd-l3-l4-supply
> >    - vdd-l5-supply
> 
> Along the same lines as the interrupt pin, could vdd-l1-l2-supply be
> made optional in v10 as well?
> 
> On the Glymur-based ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA),
> LDO1 and LDO2 of the PM8010 are unused and their shared input is tied
> to ground, so there is no supply to point vdd-l1-l2-supply at. I'd like
> to send patches to A14 DT for the PM8010 that would omit it, and
> dtbs_check flags it as a missing required property with the proposed
> bindings.
> 
> Something like:
> 
> --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> @@ -113,7 +113,6 @@ properties:
>  required:
>    - compatible
>    - reg
> -  - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply
>    - vdd-l6-supply
> 
> The driver is unaffected: it registers all LDOs regardless, and the
> regulator core only resolves the input supply of an LDO when it gets
> used. On the A14, the PM8010 probes and registers all its LDOs without
> vdd-l1-l2-supply, and both cameras work.

ACK. Will add this change, and make the vdd-l1-l2-supply as optional - needed
only when ldo1 or/and ldo2 are defined.

> 
> Thanks,
> - Loïc
