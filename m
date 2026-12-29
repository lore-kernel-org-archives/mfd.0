Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546123;
	b=1IFYbrtA9sdNxk/mLbeRZMerXl6U8GT7UUoE6ambhKPGDKnIYDMEC/Z6vobtB0o+HPFX
	 vUNwI0Myb/9qcHlYmwK8FUdt7j6HprbPqDK9R6cxIg2YUWA35KXvANBkGeCMmJshMC3S4
	 1Chb3Ges7FvEZSy7TDZIP7jOJn0Y7jczsbUQEAx73rP/pdj0EWRgtXTk1TVF5BCkBvwD8
	 LUYg5GuPYylShP6PTPwBtz1SnJPTW3AGD00b8KNt4v23EzgD4XF2tED/J0vqy2w7iwK9z
	 7zGa9turgldP6J/fqqbQDEiOh19ZQHv5Prfv95I1M7WBIm1mMuiC+bi6NonX0GG8ekQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
	b=tCMPlXF7mQZp1C4jB4fvDfRigNYjAwLepHqM/HYR7K3dGQN09NlNMyPR906X4uI26jIc
	 OIF6nlgb+am9K8LIGLv0B2YwXDyPhlH3uXE+tVp3aL3gtElsYYbQCaha5EKTV1aFGzBF9
	 dbvXlVhJa0CtOi5tSBGcKg/j6aSWtqWcEe2Rg1SM2mqQBqr/vDKD8c2XuEYVPX/YVYODv
	 RZ4LUutolqXB7rId9edSdsXXjXdcRmBTL9UBOjloLPBUHsQLzsA7pZ0M8+oSvK95AcXCa
	 ag4T6tjeQCbxotk1rS8I6L0Jo1zY6Ga0BSTUuwA3EIPzFzuEH6TOxCKvfoWuHUI8VDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMcDdPAj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ck+hIZa5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06F2606A335
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06F2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMcDdPAj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ck+hIZa5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkkCw834569
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:08:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=; b=lMcDdPAju+Hp1c3x
	N52NfzGZKBGKhzmiNRW0M9LOicpRvJbVz/1elP56B/UK6D0KF6UU5lKyy8FWzcQA
	cpQ1HJcyrBSt1UBs8EhK3Ih3AOClafTyDmL7GIL4ikTdTlGU6XojF7hFCXHbhPH9
	Cd396RwMRsdp6OemLuDY4DS0V21tjmR6aiFVbeMeuOV7sR2IX/5fPPV7vvFN5wTD
	1pT+9jLKxt70HB4Uyw2msUrCWJCLVL8hUPiUvv7NEs+xQJW3RiVy/mFtLL4I2NGX
	XLXwJg6BL1pCDpOpiHMOXtHpradQSmLFi2Pz9KRlOU4JSXTLuW81J3lDzTInhPcJ
	GEq6wg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs2uyf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:08:42 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so2843552a91.2
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 04:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798546121; x=1799150921; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
        b=Ck+hIZa5IG4Ta0azbCZGv5b0aiuRoSxOcnrOIeW6K7OM6XCen/oo49Km2OnMF3bokI
         s2znmx7xI5FTOzRa1CRYXV50XDOfSf9h01hvg07VAPLvH8nOHCD1xrbFp2XaiyrWbz/G
         pKdItRivQwichqnkGSpgh8gpSulUzMy1NrG7vVcDqB3ntHr/qH7CumDIpbm0QFQux1qS
         gKh7BxOLQ4EXdZ8wAYQ0RmwkZj7tJnalQTmgXIIGDvxXaM01SL9GH9H3S7Wp7VU8Ws/y
         t4yU1n0Ikm85TaAhGeoQbLhy4O1n3D+tZeazQ9XWdoX8/tOINao0C00l5dIHygFODuyC
         e6eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546121; x=1799150921;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
        b=oErN7A4vz38Gou3zgtgGAPPc8i+NXBnwNDDNLJ7SRfuR1v+YDPk4UXUicDM6/2WJeV
         8bMR4fARegDewIw5J1u6s+/X9B/FELuyG+InCm6QgDMgkB8T/dFdVZL5sZP56bFYJaHM
         w0cRNq5N5+Bv8zYkYfW+bpuw3wQGDps2zXQTbwquWvdSILau26c63XAp3j/m41K+lllF
         cdmqP9hFtnFfst+mYNX4EiAEOdGrHpdaOaUPPve8nBKMqmcMQKIMaUMjUa7yGPIDACeA
         8qkQkPrkGB9I8+R13QkxOZJpkPS5vIKX1eQ15Fq8mepXthoU4q/7KjYwxTNYlKfGMcXz
         X17Q==
X-Forwarded-Encrypted: i=1; AL+hErEh0/lLTdUZDIbwdNWjpJR3imtLKAU+/qtcrRsFXda9irAIl2OLQkphwjJCbRy28MhHYu4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFV9EdYNFuE64q3jOXI5CgqPwrBxuQ08KrVkqS40Aig9Jm+udZx
	hVSq1Pea8AW1dGqQFzDnimMx8XpnCQbAUCUIvSeoKnQWyoB22UFLX3DYm2rDXPzGSYeaiira0Xu
	N6RPOAgawmwB3NX2UfOsjqSiP1POSRGnaq5UJ9zClemKhEkWxDUvzW7U=
X-Gm-Gg: AZFdTZeK4fpDhLfg8y/aX3EYp5cSMrVtg4ISecavYpTl7Xy7PcdtInJe8CAOfIlg8DL
	1JgFBOl/x6C9OaQLF6Pj4C5n4PHsHbA8b75LsWu1xsKaeO7x9MogDdn9PYtt/PgKhtO/isMfUJD
	x/DbO+QtKrKFyegxdQAAMrDlWqlkZsOmGptZFdwBoguBAnTt28Uy2yFM0mAe9DXnBSbBadbLXqF
	laWq2ngwaQ4yiEH9x5SBWyJT10jyJgopqYx1Agx32DlfqqNomAeoAghC6nrHDQOsKpScrAhVL7a
	UJ/LMadW2sQd117+ABys4QerM4N+toWvf9GOt1y1Mg8ZJrItQ4a+tV+Gro7UU6foC0/7ektnGMN
	9ecGJoM3sMPHOuIsvGfgdGMjE29EQU/l/AXfgFTIkDoPQmIp4ZY3BCFRaGzO8CGaJwHRRgG+yrx
	s0TwjVuttDo81ySg==
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17806435a91.20.1798546121326;
        Tue, 29 Dec 2026 04:08:41 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17806411a91.20.1798546120861;
        Tue, 29 Dec 2026 04:08:40 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm27092087a91.3.2026.12.29.04.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:08:40 -0800 (PST)
Date: Tue, 29 Dec 2026 17:38:32 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Adine Vikash <hello@adinetech.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
Message-ID: <j5tiepuuriqtwjuqqtjk3lhevkxmrw74acrsay55rusn2ukv6d@kkcge2xmdcmr>
References: <20261218-pm8010_i2c_support-v9-7-d2559081e265@oss.qualcomm.com>
 <20261228131825.26162-1-hello@adinetech.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261228131825.26162-1-hello@adinetech.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX7peWLT0/22sR
 4VqQY4uMt59berr8P8pQaaVCtypm20CrViQbapVjSqvjKY7Fxp735wjWMILomb0XR8MJXEb8N/g
 Bt1QmuyiWaeajkyMvIZMx4RqxPXCB6I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX9ZSc80QVJr72
 ZWw4H2c6excqXafR7X7Dkwr1luTWEXLCh01AsaCwMlHnM4uLB9g4fefxhwj6UmJwK9UomqEeTS/
 HKoF0+tUSoIhK/p7ROM/Jj8BZxxSNrj45w4Yxq/8YnljkCaJc4zlgMuHVNtEcqUjXldCpYendqE
 aa0/qAbQvepbuApgvVrLE3Bc9vnxsVvDsEMUPOrE0Z6yWz+IT4FnEfo0ozdVKKCkr1KgBHYfpyb
 Rd2TIPnIRTdLDnWkQ0M0eEs0o71uyFsyfE2rm9ReOH7RfPRqbfgwjLoDkHM8h7yROU/hprYVqxP
 4xpN19sbRqX7I/rggAY6mH0oxb6GcQjYrDa2Z9OkbF1MiZamMeWD08N7H5V0mCttto0S8ae6LmH
 w4u0x8K8xWRMBzKuliOE/c495IalL+4UbjDLzQ59iboAxoKnOn8zdy5eGhjP5BdILAIeOtdGGaV
 4dR9bODuGvdq4Q4kOUg==
X-Proofpoint-GUID: 3M-6eL4roq5XYNJZjQ6ubHmC28HYdiNE
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33a2ca cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=BGDOunw4AAAA:8 a=cAZxvivzNSbeYRfRGcEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=Qvf6fRXNrUag_2cH1x3C:22
X-Proofpoint-ORIG-GUID: 3M-6eL4roq5XYNJZjQ6ubHmC28HYdiNE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290048

On Mon, Dec 28, 2026 at 06:48:25PM +0530, Adine Vikash wrote:
> On Fri, Dec 18, 2026 at 05:14:06PM +0530, Kamal Wadhwa wrote:
> > From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >
> > PM8010 is often wired up with the interrupt pin tied to ground. Only
> > register the IRQ infrastructure if we have a parent irq.
> >
> > When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
> > cell and its IRQ resource, since that cell depends on the IRQ domain
> > created by pm8008_irq_config().
> 
> Just adding a data point from PM8008 hardware as well: the Realme 8 Pro
> (RMX3081 / SM7125) wires a PM8008 solely for its camera sensor LDOs with
> no interrupt line connected, and hits the exact same probe failure
> without this change.

Thanks Adine for the independent real-hardware confirmation (Realme 8 Pro /
RMX3081, plain PM8008, no IRQ line) — good supporting evidence this patch's
approach works beyond just the PM8010 case this series targets.

> 
> I have been running an equivalent regulator-only no-IRQ fallback on
> 6.14.7 on RMX3081 (registering only the pm8008-regulator cell when no
> IRQ is present), and this patch handles the TYPE_PM8008 path cleanly as
> well via pm8008_no_irq_cells and regmap_irq_get_domain(NULL) returning
> NULL.
> 
> (Minor note for completeness: on TYPE_PM8008, pm8008_no_irq_cells also omits
> pm8008-gpio in addition to qpnp-temp-alarm, which matches skipping the IRQ
> domain.)

There's no pm8008-gpio MFD cell in this driver right now — GPIO support was
dropped in already-merged commit 4a1d9b4fa4d9 ("Drop GPIO support")

> 
> Reviewed-by: Adine Vikash <hello@adinetech.com>

thanks for this!

Regards, Kamal

