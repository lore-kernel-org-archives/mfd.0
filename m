Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721961;
	b=Ai2q0IZnFBoiKm/ufV3BuaUqBF2lFl5V2c8jVTGwJ2kNXylXGq8bs4pThJEtaV3Gspms
	 AoQRls3iyQuy6k1qWwGJRf4x+ug/faXkkACOuL3NoU8nFUtUWp0Wl8ZKa8CNPJxnlTEWY
	 cdsbHUH73w1vJ9b0wkvKoA/778dYwd4FaIVPCd4VMZv0R6iGXIH4gke+lgn4CvTIVJUmu
	 n+NhhJMpSowajiCqtsbDf45h1aNnaoasJG5rcM3JgziH0iQ1lc0RkUL1dVLNauCk+NgHD
	 DrHzZEZvXsKIPO4KiqBiZZzg6CKSWwIhM8g+sm3w2j16GK2zteWr6gB4mca0tV0+Y2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
	b=qpgXdDlOLCNtEibjHJzu3hSlcWCGkGVrgn4ffWL23lvamgEEiYabc+inflrevPpn0snP
	 bHaKLPNoH1mQbJp7vGz/2DsQM9Bx0b8opVMXy6NhSZweP1jtMy5FAY1XSCMEvTU5NwEiK
	 YcX6hGaKuhET1aM9Ct9F7N3C4GU/ut794A/xoxwnQu++eKrXVvS0/Oup088ZSdTELE0Id
	 LJKGMyUUVqEjzAL2yDHCpSzT7cLbnM1ZZIA9uZan/VCwxxlssWKDwOt2AKQEkhQzBBfME
	 cE1zyFacnajzw8RBmEZ3+K93gL7nljlL21fhHUSqLSZXCdC1FQFw2VHt7v9Ree2+1CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dbmhjefz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8uToJvL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5F5606A683
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5F5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dbmhjefz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8uToJvL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgdAv1769034
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 12:59:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=; b=dbmhjefzxSrsOZO8
	C5wBRmhtnw/fYA8uQ4KJ+fie0gTi4XcqdDW5Jm8gi2K9rTy8CVOcv2dbslbjdqpQ
	2W+O4unXai/1ViLFGLjfDzsToucEVW/oUAWHIguO86RrI0Kf/X4SJNssPNLibWfo
	KxECs1BnNweeTlgho4rWUD6Y9cGI2Ksw+EAzIrCCAmBx2MFl2unAfDxCz2ysQOLc
	bjqiv4tqLAZID8X6gqVVbWA1N/KI6z4a75JS/6k2AdWDL/Ig3WRI1e9nQlqOW547
	eYPtq8hvZSEc5R/pm4io6q358nuAp0wV7AUWM/96bgcCo8hmqNRNIBD9yAoNqz/r
	EeXrdA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kwxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 12:59:19 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f76b869f9aso106057725ad.1
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 04:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798721958; x=1799326758; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
        b=D8uToJvLXOGAx8F01EHMtdLuoMU0+yukc7RuqEyZO8mZ6iNBn9NikfTaJR7dBHvnPl
         Yxx4j7R7LJ8dY1HmcwDtPhuAjJ7iBaYNqn8gZuWURiZfqV9cLJA4wjJFLHkM2f90oApk
         g60Iw2x7W+EAlQ59m4/Eey81jZvcIOBzgBT6Mz8XkKW0xzMUd5RgW5xCR1Rrrrs7Ms2P
         Pmr06kDAn13ZuUV9lM2YmYYbHYYiLGOm1QVzeLSpJb91Ij3lsYbkg2jSnu0EkRTG3B20
         TQnZgADS/BmdmIPNHYQ3vC+5kdTIdaSLPjgzbQdcTjEA/GOjWuGpM29VI4UKhkezkXtj
         GjOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721958; x=1799326758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
        b=UWIXlnn37KJpPm+6XfVYj9MX6t8RM7tvAJ2qKXKalrKg46p6PuxP+ApjWkQ8nLigYZ
         nCND6T/bZBB87f+mvJqK4E3X6JNguuoNcHo4aOd7074g+QoLn5R41Tluzffa7J1pWp+2
         JIi+yXtT96bflX10kZHvADkotj9SqJV4r8BRhA26MLJOdPhTgX/nYWXRzLvOPEoK8WEK
         QnCgLHYaXSSbwdyZOJqt4+pM49PmV9XIDCUGosH9XZrCBdphcyxzMMqLZaAqtyqGiAfY
         qVXuNJJyhm6w8BGaKH08Vev/wr3GCjj3H2cmbkLwl6UGLtJM5vEBALbS6SeYr1fkVIHU
         PhDw==
X-Forwarded-Encrypted: i=1; AL+hErFONZOZjxaHKA9G/Yy/4XJJVYzw8LMaVeOvN9N2nxDXJZE3P9aoGpZw0MA+7NM2R5w7syY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHLVpc10KIxUt1nOFkoTKHFNAiV2GSjslbxsbCy9y5CC1Xr8AAU
	3AkiLqXiybpD9EIQD8xwoYiB6Sao5lUOA1XAuIfCWvuDrEkfrikLpMpxKWgMGJupNXHQEukNGF6
	nK4E3QGl/tJKbEGbreCUdNt1bwL3++qyOBT/7Vd2XijjvJmgx5/ezVSM=
X-Gm-Gg: AZFdTZcP7TWJ7UPsQNj5jxQ5/8ojxMlB7PMmRjaoFsc08LIU1SFwAhp+h2fZhkVLvOP
	Zw3gusP0ghmaoRkgPpYWr+/nTvGPfun3/qWYdjs1zjgQfH6kyxlm/o5jxtDpZqVyqop4ULwv2Gv
	UGW7goX3XjH+cpod+jtGr4s+oFt+/7GBsLaEWK0e6Xfc3SN+KGscBIDA0vyOrZN9i0gIukGSXvN
	wKQJAEQK5XArZ0M72oNQCT93zJMX0alQfWhtPnnGNY3G9xpxnPxH93/WFDL4NfgExsE6IhZh5J2
	iKDPxG84pnymSoXNNr7ucNr+eDVQDGk6df2Sdemmvt4UV10fpUsKMIXEXVJzFrRbdrjjzqUI4vD
	tiVBcsWeMGaUaivlCNZtswOopge6awNyWt5N2/E34whVcwLYMmawYzZdnpIq3RCyuUxpeZnyO9q
	dFt40pAB40gKsCmlzxXgg2yGvzwVm1DZJOMYkzoyfJn8sJYkGLmjLBjyleTtK3hDx/cqmKfQ==
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr273564025ad.50.1798721958291;
        Thu, 31 Dec 2026 04:59:18 -0800 (PST)
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr273563675ad.50.1798721957837;
        Thu, 31 Dec 2026 04:59:17 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm248230795ad.30.2026.12.31.04.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:59:17 -0800 (PST)
Message-ID: <5a107457-3df3-4e00-9810-fa4908728516@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:29:11 +0530
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/8] dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>
 <20261231-nimble-amigurumi-cat-b6a736@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-nimble-amigurumi-cat-b6a736@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: LNgRAYUG6dHXHfmShMG3kGzoyRYxhhZA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MSBTYWx0ZWRfX6az5sJ51XdIy
 p2UdcCgmSCGlxdExCeEv4lC9kytP+kpSCrrf5tyiCWSJzZX/i5TjDAj2jsMSsWPI3mPNIT8TEh3
 BjlmNWRQSVZ1cLJ30Ff8Q3mU3uJ71gw=
X-Proofpoint-ORIG-GUID: LNgRAYUG6dHXHfmShMG3kGzoyRYxhhZA
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3651a7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=kabKJ9o28pRDmjrq__YA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MSBTYWx0ZWRfX4RrLFQmxg0px
 fOlQDfPgRROO5zJfNN8XQeBhFV1qA4tuNrMA1igsBlMjNhKwBBBrvYwPF722lrFA0r8QfMmVRG6
 twJLBam92oHkClfrBo287nnSqPSauctzvwO1Bh8RDylJnuW5XGi7b4Mtpaakgt2Luh7sGdr+xeO
 lEX7TwsMlfubiBTp64aky1LP2tsoq6NM/EPucWx2BcwaI0fEyzPFaWIj3ji5bVlD0PlUZ8EJw7q
 3hqPm6w1RDuR7MYt+lkAwJqH2CWNoGSI7DRuVCaiCcZBoL7KNZi0ZPvRFC94KlQzNECFRBRCRfl
 jyOzu+hHpooULwbEZq/DAAdseXIgFx0OhViy87RwxcAo3UT5HhmuizzAjIataRQBsf8Ho1Kfj/Y
 6G5l8XFAEWwV+C33Ddy132enyIGiOmQUoUxMtxwmszrBIQwBgZMNXF16XhfMwFx4Hu5BsP51SI3
 EdRgLiiyAyyp7wwsmVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310051



On 12/31/2026 4:00 PM, Krzysztof Kozlowski wrote:
> git grep lemans gives me no bindings, just a few filenames. Are you sure
> that is how this platform is spelled? Although in cover letter I see
> "Lemans", so even that part is not right :/

Yes, lowercase "lemans" is correct. it matches every existing
merged commit touching this platform. The cover letter capitalizing
"Lemans" was a mistake on my part, not a different spelling.

> Where is any user of these?

These IPCC client IDs identify the RTSS communication endpoints
used for mailbox IPC between HLOS and RTSS on lemans and monaco.

The RTSS mailbox IPC framework is already implemented and publicly
documented in the Qualcomm Dragonwing documentation:

https://dragonwingdocs.qualcomm.com/System/FreeRTOS/Mailbox-driver-overview

The documentation describes the RTSS mailbox architecture, including
the use of IPCC for asynchronous event notifications between HLOS
and RTSS.

We are upstreaming this support incrementally, starting with the
underlying hardware descriptions and IPCC interface definitions. The
corresponding RTSS mailbox consumer nodes and kernel driver will
follow in a separate series.

While these client IDs do not yet have an in-tree consumer,
they are used by the existing RTSS mailbox implementation.
Including them in this series establishes the IPCC interface
definitions independently of the consumer.

Would it be acceptable to retain these definitions in the
current series as part of the initial RTSS related 
hardware description?

Thank you for the review.

Best regards,
Ram


