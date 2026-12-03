Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313211;
	b=jRq3sOT75V/U3SgfHytLAv8ZWx9+iJu8kfOTOvTYAkbwQcEbpTofVl207BT7iH0j3/jm
	 rC2wxGzY+asEt7Qa/w2IwQPfncQNDDCnk9pnfdAJx45EDHh4d39LHCmLd15Bu/P8B7hZZ
	 fmipIwjtVi/CB2T/ZUeUC8tpnem8xwHizVOwyBKrtN7KCzDfPtpJnTAcMKmwrC5R6X8lf
	 ahbt9AP85OqToXYdxljxOosGY77TT74AmA5S3U3NcWB+RK761JDh4t1IQMJZ2cVONJQNC
	 xYf3zYqXXWwCzrCuKCHyfqa2SDhTL5Pu3sNMoIh33IDBhrRdTeYuTBdmgDc0JAIbP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=;
	b=tCjfHyFrUaqtMKVsboXwEwUGbsMCVeWEyslDK2jHrE41jZaL5GOAw97KToRXRLs3l5Vh
	 a96CKiIIKF3lZtrAYFLbPsUDM4zrIaFkOmbAIYxL1gcMo8bajr5w+DUL59FDvgaCd4EVq
	 Ir19VLy5R1hUjmilBxoXAtJpivta6My+5UYfeWh/p1DjofO8GTci+pVBFBhX5xXonhYVg
	 OiDd9f/IR+OvqMu6LJLrfo25RGiIUSbidvC/weS83kO6DpkCJMwm+zg10TkrCzZIsM33p
	 2QHC940LewbQWzxsuGjvB+H7jSz/THjvLp41x7y0YcIW3SmZlW1QknO2hZDod4H30tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djvs+Hpt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IMTitI4H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A5D606A32F
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 15:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A5D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djvs+Hpt;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IMTitI4H
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmPSJ165284
	for <mfd@lists.linux.dev>; Thu, 3 Dec 2026 15:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=; b=Djvs+Hptm7zmkv+m
	UH/obgu2+xOwkDwcILwr/N6z55/OTUr4r5NlS6bnSm4HRiG2vMfWKhkgqYyeOqNh
	QeeEF3LoUfmO8p0T9GfuUMS8THkcGS84EAnD/4GZo9urlGHeSBiG2s7stu2MDLSt
	JJgP21EH9vSQO00VXXiFB8rO9M1vcZ7ElS57+X6HqZhHTPpFEm5YDtuYQRxX/uqH
	XGRymeDR1xOYkLfBJd4ZzJ82XEXL02vvNJwXHXjqbq7InRWzI/Ce24RyMsG0pIV/
	WfcGzkorrppviTqxpfVAkyhNfOe6DIpmIb8b1YL5I5X/dQQ/6g/jb2STN2tytjfd
	vvZhRg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9a3g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 15:53:30 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdec55db650so5824a12.0
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 07:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313209; x=1796918009; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=;
        b=IMTitI4H+jGDTuiYqBlQXt1/iB6H7Q7vqIcxUKmlApAHn+FqP6sD0UBTeu/pUAm6s1
         ltMlejYjbYMmXfvhQ4k3DaoQM55RVrWoi1TopWdn76uF2lEs3xl9OF49zIiack307yGB
         S+47wFBNBhFaXe5a2REWduQEVzdhbsAGNVSugINZWeHfk9rVItblAdyy0d/nagPKFhAM
         JggeoeaC1eQ7pn4kkRP2zgeRFsNURptjUPimeHdwCU3bg2gq2dZZomZHBkK7ibYqb9DY
         1B8dtUQ8B9qTmDGfqurp4CGn7zf9ipEAaBTLV3zomnvCc1xuTv/4zRZ4jK9EqGt2PjRP
         A1sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313209; x=1796918009;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=;
        b=evbRQ47qx8z071AWbvAJb9pEWeOzCd/wkCYw097POMHOTNMl99DmOsbaIUZKIqdrWG
         F1aEvOZhyJlGm/MPnrilzT3/8ZUGcQ722TZc8yKTFOXfO3deswV1WsSForfBzO7mIII3
         JzalknRReh892YxjocbZrJCu3+kwbIu0JHvOn69h+usFkcBWP7icUCZChiFXRHzZ3CuD
         mnKrFi3qnc2D547twxOkgcxToo5QWlh6OCXl9fsIiaDIwhU3Yq2V8ZOVzQAiq2Pa+/Qo
         JGGhaURuPvT/UH6sHYO9qigkkNXNDVvthmhasVnIt3XLbvtFTOgS/hA4P+BkSU8YkfhZ
         GQmw==
X-Forwarded-Encrypted: i=1; AL+hErFGYXjxPxeBoPlq9g8f20AkO4czjscahjoyVt9OqgYuq+ZoDVjn6L81+KsS5t49fqmWRKY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8QWZI4PNEeaXm+LnwYrCCP7sqUYQnGVu1P1500sxa8ujXkji6x
	zk1wCWwL9SSS737WHN36EmUJ9qslvo37wC5aWs5eq78DBKvEJlQXf/HNnb/mHuAd9bGOl1nrXyX
	DuzrOQce9aGzuL/FuK9B7gHfiBTG8MaqK1vR6fJc667JG+95kkRLJQc0=
X-Gm-Gg: AZFdTZfOr/9GeqxjaTmEn3knDSUItxq1Xq1x7MHiXA/GndrULRDmdW3ddx2yIifG3qt
	+p8Goj3N43h/QdDs1hFDz9EUsiEJToRWAdl8sMwp6/YoSraqjwTRJEnHzkJmZTaxyWRJ0Ur/NNE
	BbrCbghl0/HaDoR+fPwg+w57tqm6HSy0Dc/06ccj0ldSV4mPUBFpsXR3r6CqmGAPyiwJ3UcM/6y
	/ULtctV7wgoEVtlq/Bjzd/R2EsTB2k4c32B4rbINLBAtcsQUDdv3isB9zU0DW2GHYDY5N0nlQC2
	9XMVE002HwFXQLxuUzWuA6kga4gI+eLwwl0A12Q7zlcOPAxUjDI89JhmuXXbflQlrMvK7Squ8Xs
	MiM8QIuhPYKtEUW6n8RsdYvPBlzPmDtZB89iZBVdn9RxCEJiXYZBzwtJ8F/WrpoQMA0QgOrdPr4
	YZ5u0R+d4=
X-Received: by 2002:a17:90a:e7d0:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b41c8d4881mr40402383a91.20.1796313209486;
        Thu, 03 Dec 2026 07:53:29 -0800 (PST)
X-Received: by 2002:a17:90a:e7d0:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b41c8d4881mr40402363a91.20.1796313208961;
        Thu, 03 Dec 2026 07:53:28 -0800 (PST)
Received: from [192.168.1.102] ([157.48.158.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm4964895a91.7.2026.12.03.07.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:53:28 -0800 (PST)
Message-ID: <9a78a041-69a7-4917-a0a3-c48d331c8238@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 21:23:18 +0530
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
Subject: Re: [PATCH v5 2/7] regulator: pm8008: Add PM8010 support
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio
 <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura
 <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta
 <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa
 <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261116-pm8010_i2c_support-v5-2-5626ba17c0fb@oss.qualcomm.com>
 <179572311831.838304.7206356885620187961.b4-review@b4>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <179572311831.838304.7206356885620187961.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11907a cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=aDZQcBGyHTBaoMaea+J5cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=D_Yxfhp8BLTQ2vxkIHMA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: TjoSEzcPVPmbptkQASoCycVSBvWZmdFo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXywd6153uT3jt
 W3P5EviJoMfVuqz7/1nRqfdajefxziIj04TogMQXLpaHXP5CsqtKh0qImuqc/q+IV8nB4fh/Pji
 Tf9cV/2Lb3IAeCN9fTcZdCfxEMLYIVASwDIChTKA2NM3dJm2bWPQtNiv/IGURoKRGSG/KJiCfHm
 mSKxOkK+1lR249WZIzWrMPI3uN1WnLW1TADYUiQLlsDFKuLQt+cCP0MgYqXYL1t+uYYZXlqomFI
 VPg7MXleAju5HmADKC8/CeeIIogSAi4yC6Dl/pmr3jTemMt6yi17+DGQixHoVibb1VlhZFAUM80
 bSxX+Q6W1xkpHmVs0IMAo3+20vxefezKxDcT/qm8OBc+ygESmameZkQUx6zwLJfoBE24nGxlb8M
 e4+Pun/7xVGk5QJf1jCJo3+voDboHt6WtsXjDFP8DZjrprkDs9xDsqPNpGIMuwzvAWUS+et24Gf
 bnmH/PnVQyUgSX22UgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXzC3mgvXTtoDL
 PkXSWOkZn1j3MmfE1glc/86F6nnNM7oyR0KXsUCtHzwvqbbxmLCKZmzeCNzNNcrYHyCUlNOjS11
 T+ohZAhIh3YDfzt4+BkKY3JdJJe1Qg4=
X-Proofpoint-GUID: TjoSEzcPVPmbptkQASoCycVSBvWZmdFo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030062

Hi Mark,

On 11/27/2026 1:28 AM, Mark Brown wrote:
>> PM8010 is effectively the next generation of PM8008.
>>
>> Like PM8008, PM8010 also has 7 LDOs under it which are used to power
>> camera sensors. The PM8010 LDO are of different types from the PM8008
>> ones and have different voltage dropout values. PM8010 LDOs do not have
>> a voltage step rate configuration register.
>>
>> Add the necessary changes to support PM8010 LDOs.
> 
>> @@ -145,18 +190,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
>>  		desc->owner = THIS_MODULE;
>>  
>>  		desc->linear_ranges = data->voltage_range;
>> -		desc->n_linear_ranges = 1;
>> -		desc->uV_step = desc->linear_ranges[0].step;
> 
> I'm not seeing this uV_step configuration replaced anywere, don't we
> need it for PM8008 which still uses regulator_get_linear_step()?

I don't think PM8008 uses regulator_get_linear_step() anywhere. This change
was needed because pm8010_pldo_lv_ranges has 3 different voltage ranges with
different step sizes, so having a fixed uV_step would be wrong for it.

And considering other places using uV_step, we have changed the .list_voltage
callback from regulator_list_voltage_linear() to regulator_list_voltage_linear_range()
now, so uV_step should not be needed there too.

Thanks,
Jishnu


> 

