Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541331;
	b=iRbbgbqVMZMf5sqlj+zfQqtBUvrMSA5KG9RuwUytpEsHmpp93CWaSKcgr2vj9FPbNwov
	 MIxxA3YnDV3ZmOB4Nk/B3Ouo/0ACXd4Bjsat/QCChs0sZjpwQDFzr4fQuhHplnwccNR9g
	 4Yc672sQB4iKsL5MVKa5nDz3Hr51qypAX3xNW5avNJqtxyyxvVRtb5QBd+1pnK6zaF0Bz
	 9+qKWYO+x1Bo2aoM6wxmxYYzEvkp03rbdWAHCrbwFf6kwZh2Rh5nk+dPzuEKKrOemJvHm
	 2sn3B/LdUi2xQQN6MuZqZWSWqTSlR1g1BTt6Dd9oHQHy68V1Oty7o/N2Uevdbu1tpdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
	b=Q5N/AMvfbQj88L/bOMD8ObvLSR8WFFe0Z0VOUCNxkmywShEF4UxNUcEyMqij9Cq7Gm8+
	 4H92NjJWEHjng/ooUy7G/jTMX/xrjcRIyGRyPK+nCkCx5y8O3KIxUl0SaQuqjZSPU/g1W
	 VlSjy4aPlEJnluU0p3f+28JmuKLkix5Kisos/eStjNNvTFDXybiLaeyt7/T4T2s546CQ4
	 Ys/DtL56HsgObr4ZnIcfGU+NIHkBFN9jglrRU2HUJsHxpZYA8JdbDvEcHlPge3ZaDMJ8m
	 XJbou3u879jC3nRu5N5+3Qa+uQcdydnjl2AwscRbqH3wo7y/jjzCYuGVsmyYi0j3dCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cH2eELc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZdy11d5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE599606A31F
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 10:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE599606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cH2eELc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZdy11d5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7l4x91540023
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 10:48:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=; b=cH2eELc6AZ6BZUf+
	+61aEuGTIAJYQBcVYRQ6Rm04bwCz8oNjPszYyH9F3vkbUx+TtwaaphSSUldqbpp1
	aWUILuN7Vy8FzBV0G8+0AIHfszzP1J+UhpPMXOFjXggGp9FBN/ohURqZGa+B3wB2
	Ci/+v9sgClazpyTVwIPzt/yKICKa0J9k0iohIXw6q/TMZh0CPCUwouO/FkDm/l6h
	Dvr1yyrpmC9lzFYepfTNdZdaVHrEoa2mhdf0/IwuN/6eM3o+6SJtOx1QANFmb/E8
	Q75cSRaZzKjBwQ6Foy6aiOPXT11+OMITe78w5C0mLKL0wk/OI/MQD745L0upKhAW
	LZ/XBQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2ne5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 10:48:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9545d18b186so637875685a.2
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 02:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798541329; x=1799146129; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
        b=BZdy11d5QjbKm7Q65jgrjVeifHjl8NRvrwBjWUYkw+R420w8t3nxSK/wfHvcN5SU3D
         MAGXux9jWoO3yL86M2WwYnuvKfc5NpeE6a+LwkczTCj1A68YnzqOtd8iS4Jzs4S41dOn
         cNJ6psVQLT4BazDeZmzQxJma/my+g3D2nTC0aD2Ivz2ZXCLTgo1JdeXx6uhrwkk6VNNk
         rfIfxeowf4Os8oPbJNEWgSpaW5WvVn8s8Nka7VvH7xqR3SDazlvoY1ZyzGuQgeS5f4KL
         7hz5Dm6iSMfLdHzmfmY5LiMoAz0zO+rhVFObTaV9cpAKIqH5+z1FxAUMZ/7lsDVh8+Nl
         Lm5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541329; x=1799146129;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
        b=UIRHVkdZaC5SYgodtaAwtZj4oMQXhZqVDnQ1g/O8PlSDwXsgn114p6v4Sgi1qokB5X
         6rWA8Pi7KUvsutsDQ/42Qp7xSrvvcoMJKxbBq/vq6CI3liLN7QalfW9dNb8gW9/2nfjM
         Nu55JAlxoWC4e3/MUnWs00tVtz8AMKTbvMQ1S7KMbdxmWpId7YPjgCXSGXJRiEHJhiJC
         CeBPsuzw6rSN/+pZ6db6bOXBLtUBOS+NKtTtGHvnTy5rKXGOoK2N3NcEyiiEjN465lXh
         UsEsSe+Nd6i13nMVVSM/ujIM98Qu5f6GVGGdUDm3z7fISHkpPc1pRbyGsxYcgd53X15W
         OPFQ==
X-Forwarded-Encrypted: i=1; AL+hErFjYCC7oIEXJsqhZGw96ZExCktiF7GmrlY9COtxBe1NZLd6pj9k/hC+VyKrIiC1/NV1v14=@lists.linux.dev
X-Gm-Message-State: AB4q+uEDWUwkHu+o3KIZbQ5soKdN6oWcf9I/TaWYq9QGg+yr7RDe/ZLg
	NIUKQg2+yPacbJRU7Aomohj5FKDJWZ5/e/G2GCB0tf0kqFxeDk7/Ec35lbPKY3FWWtO4fIYCvJz
	ww8YyOw5xK1akkDHAI2YrLL187870n5SzY/wHVXVymwT8oAEvXX6e4sU=
X-Gm-Gg: AZFdTZfHH/XFt1UoD/7miZauvLMbROiVqdH6wwIAKZ9yRY+KYd92sx21Ku1amDJ+5u8
	AC9knZZ83rlvR48v3Dif7su2aC/qIRov/2X1wyvmhktu3kgopSpcUW2bLYO8NV7t/4FhfAbskfy
	o+mZjFIfcnzemHAqidRw2DdLVpRPmP7FR/M+3MYpL/rkTYYlZKqwc2nqMdUBPm0DiNEwxPnDaFI
	XWzkK0uPNDd5XgLZEe4f2UthOwf0S7h5WojG67GDTi1YLeaf9RzMYZFMfVInzlM9W9s87T7IABQ
	n5cjze4hP5y5AOopsfr2aRS1XrMb8NM9QbBL5Q5xC9YKSyEXVLb93WXWY+7jMc/QjJjzDF2Zt9g
	7LhPrXOAtp1Uedn77DLa/KJb/mt/02ga4vBzMw0TVMxTUFE5thTskXMn1xoRbLDJzdw3qMLCDQa
	srlLGhySiaoBI9pMtJtpXIACY31r64Lm+KTY+BHbDaptl8KAUmTg4h5I+B399wV2zfMLIbW78WJ
	KTO5Pg=
X-Received: by 2002:a05:620a:4542:b0:94c:ed16:1008 with SMTP id af79cd13be357-9562c0042eemr4110146785a.79.1798541328987;
        Tue, 29 Dec 2026 02:48:48 -0800 (PST)
X-Received: by 2002:a05:620a:4542:b0:94c:ed16:1008 with SMTP id af79cd13be357-9562c0042eemr4110143685a.79.1798541328532;
        Tue, 29 Dec 2026 02:48:48 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm67383638f8f.40.2026.12.29.02.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:48:47 -0800 (PST)
Date: Tue, 29 Dec 2026 11:48:44 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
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
Message-ID: <azOQDCIs3PovUFo4@tern>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
 <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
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
In-Reply-To: <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: -kpnN9kQ8d_eB_ql3VVwdJujWR7xJuEt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfX2Fo6OqtHU4+7
 xKJr8+A9IW0F9q2kjdcf13BA8jZpqeatZeiWzPsaWxJcqOli6/hGPsYmmUpr1od4EfLbnSg1KfY
 cfQN/oCdeftPYN/tKfxlACWkok4E52I=
X-Proofpoint-GUID: -kpnN9kQ8d_eB_ql3VVwdJujWR7xJuEt
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b339012 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=U3KGN89A6gPYHXKV3VYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfXxaxD8sNwqcvZ
 msYxVSgtjXakkzJJSCspv71S80XXq3X8VCxmjm6oMHIPJQPCU8uXWrq0QpwuAXinfn/lPlBnlnH
 t0lzW2TXQ/HpR6NuZUKIuoecsCTioZ+NyNYqTMIDxAidJNzMjuxIDDFZDcVk1eEIwQIZe/vlU53
 tGlDYz60lVZ5IYlIEEuubbW7GdhN+L/Cer/YNCPvMpFcvaTuGCGWFH8T6CelTcI2W1D+KbAgkhI
 edG8mBRolWsCKL5lNVFOuvKlFIUXbnMTMeAv0bBCgJ2HUn6/VRkiYv0Nd5MEnkGu3TkFAu2uysa
 W6xIW/w4f+hoGUaud1gm5khGjAIpqHDdGHwya1Pp3WnfvIEx5gjSD0OstZHsKHIKktjI9xJY2Lw
 ZSB5DhFVSOuqXcUxpMvu57EbVAWUdzeSeTwdoblwSnEV+pBGce14CzZWsaT+SuGZUOfURJEJRHT
 TIMqG2+XmZh+nL2RhgQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290042

On Fri, Dec 18, 2026 at 05:14:05PM +0530, Kamal Wadhwa wrote:
> @@ -113,7 +113,6 @@ properties:
>  required:
>    - compatible
>    - reg
> -  - interrupts
>    - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply

Along the same lines as the interrupt pin, could vdd-l1-l2-supply be
made optional in v10 as well?

On the Glymur-based ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA),
LDO1 and LDO2 of the PM8010 are unused and their shared input is tied
to ground, so there is no supply to point vdd-l1-l2-supply at. I'd like
to send patches to A14 DT for the PM8010 that would omit it, and
dtbs_check flags it as a missing required property with the proposed
bindings.

Something like:

--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply

The driver is unaffected: it registers all LDOs regardless, and the
regulator core only resolves the input supply of an LDO when it gets
used. On the A14, the PM8010 probes and registers all its LDOs without
vdd-l1-l2-supply, and both cameras work.

Thanks,
- Loïc
