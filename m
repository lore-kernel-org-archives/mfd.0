Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607280;
	b=Vqrqn1eO2f2eK+RgN+G4NBtMriU8+g64f4AQQNS/88/tWRqMSoWWI0EbAfdb9oEtgwOR
	 IYKnfXZNev6D6HHGUzcrRcnFHf6VM3TsRwHIms7RIKlyc1VM13NIugoxYGFzl5Rplsixn
	 4uTvsft+u94LmeuceIU0EHahA+Ng/E9JRp8KVoP32Z7VBXBQpIuW6r0WTUG7EnyaFt3Al
	 0e2mnhsiUV2OeaTYwMAIolhUIzGeo1tpvU8OBIsP3rFMt9o8iav4Q6/Qwrmi41Was+BXI
	 KRrFuuhUA3+/PAKANjfDyHADz2UfnCAKIBtP2pv92Nq2U7TIhUmUJzSgW+BqiYLUs2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lkj2NFcI+gKJ0gOyU2HJ5/g1yOojTtIIwJIVovPcyu8=;
	b=SceUSjEnVAWF0MJH4IF4g/ApWB206HA3xkLJstJ6VlOuq+bRzsg19IzzHRXLncXVPdtw
	 ztrrwFWWRJFDqv2/uhTBrh5E3qPgsVtKxoL7pRdmUV9QEeudPWcqvccZbSAJlYuOJjQ+d
	 F3QdnEB2w5wIiTiZYV8VsU7YycvAPEZu/ENp2PeOYPVD80AbubdgfUoJGYtdx9MgFXt88
	 CwJ5FOUN+LI18Eg6O588Ow4XRdD+/Z+QYMxqMmUgCzvl4mAqg6FVEl5/KE6QuH7q0jn0G
	 QwUICFMAQqiz8vyTghB3bPEkg1+URpZ4U57HfguAocpO7PGNJ+UEHsaWk5kEscxnnfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h3sjaI1N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fepShHgn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4A0606A684
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 05:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4A0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h3sjaI1N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fepShHgn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNc6Ks1553779
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 05:07:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lkj2NFcI+gKJ0gOyU2HJ5/g1
	yOojTtIIwJIVovPcyu8=; b=h3sjaI1Nw2gOGmc2rME5E40g/ioFpLZnNvIf8WFH
	pN+GMAGL/z7nQKgGPobQl7VxJ0lSWOTv1RWksxjm4rs2y0fYInhyZR1M8icVQOgw
	HqiymPhiMtnnPnMNhCq/EPH90Efnfs1T3S3g6+MDt2Bl7bzh+t+b6GmxkQGbVEbk
	KXVQrpu/5gDqtk3bMyQpPkXejBSxdMxujrY1aqp0R1SuFv1Cy2c7Y44hzzvsJEAe
	SdULVN1TPGw8E/2Npu1+DgWZkFj77A4tIHVEr4np/vXLVQjQIFeQurnyjwYUIpxK
	UPNzkPmAKuTdoM/+0RL9uMvVjuw1IuWHPoumXGcIXAVLpg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne1e8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 05:07:58 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso3206574a91.1
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 21:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798607278; x=1799212078; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkj2NFcI+gKJ0gOyU2HJ5/g1yOojTtIIwJIVovPcyu8=;
        b=fepShHgnDytyys90sGL6DOyMZm+aSBeKZLFQshNzLRa4JZlm2tJbF4WjbDWQQoRNWk
         l5S21luIFZ9TIH9bdi+mCVoOT6Epf+vJ/h1nMd38VNz5zyTlKSjZ+vYD8oRkC7o3nPlk
         WWFbO6ppSntwMt55xbDjGo7fyOkND3BPLF8uT/w9OV5268uVEiCd/0xC4ZOSbuWJ/enN
         EdIMkbZQNWPWP75NZ14KgH4DgiNXYtJ7DlhGGkjw9Wmv5231YiY+rj+MZjmn3FExuwdk
         eG53G9Pzd+2m5WMAtsrD6BHKIROhB/uE3Jbak/a2ypWXFrQrqyNrJZZYOMX6xFQ8dHG9
         T78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607278; x=1799212078;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkj2NFcI+gKJ0gOyU2HJ5/g1yOojTtIIwJIVovPcyu8=;
        b=lenRt0D3lSVtvyrLwg6CJ+58vUo/PQEjHeXt1AZZmNBjI/uUi3IrO9pt0pBGL3+pFU
         TMz3O1TbKDJ6YkJrj9bVEmagvvqswbCZY61IhTotk0mEy3pwjEycWywXZpgh3yOH4Db0
         EUFfn0DeKDZW4Yyf0200WoysKYNAsRVzD6rv4n8kTetqGwhRPnUbk5Pv5spqVN9HHcEN
         OAqLsMP/KEYbJM8hN2MEFFH/b+g3dQRT35mTZiQmWjAcWTiCeZwAgQQjNsvAY5mNDypd
         7lhLR1wtsI0f9XwPDZm6HcwjddxGtm2+072KF0F4ZAj5DsV4aNeNz891haQqvCWEuRRr
         umOg==
X-Forwarded-Encrypted: i=1; AL+hErH7jGSnDmANH57bohRf1MxfQfpP9TYMBwEmLEJiCJtrxSbpzFHjYOe7MMslSfaF+HYIh+g=@lists.linux.dev
X-Gm-Message-State: AB4q+uE2Pn8VhyeObrJTfzCdoNUo8W1TGVvUVkyYUk8TVO0GAA6/F63b
	cdBS8Cs804XeEfEgzBCE2IzsOBmtw9ogM2oYVJkN0VbiP3YHHOYzYhmertd1cqBY96sdsCNDelG
	38vuAkLSp33j455nOLIxj25qwRtkZ0/FCcWBT0hK4dJvqxg/aTCVjqdI=
X-Gm-Gg: AZFdTZcaD14ISbWFghoYWICyfzLOy9ehUeXIMyOIJCAx/kakn6FAKbbXRoQRbUEj6Xo
	ONhIrVlTd2LEFS/kHrXyDHPwfZbFd3cu9cYLZ9w1DEzhVjjTu60rhl8y71S6UEsk+RIQjtdsYWZ
	0WpkW0IlWnIXlbjT1JPeGwqp1QZ3HUo8yfRdC9hDw129BEwcd8hfLulphcbi1X1S080mzyRarDL
	QjMWPZ4zrODUVHK+LYabraIjtuMv0o+heoc2403R4rhylEnw5TMJzb2DMazPSDIOGu7CsWPdkCL
	ngyfOMCrHjewjSkVQ9XLmW9pqnnipyXMSScrG2HE25fR+DKQdYX1jpxDVmWzA7FDv8khsTgzh59
	L9vUiEOndXGBImhd6RfKVFU00OFlYeNE649zsz3iBSR0xRSTkH3Td561seA+Zefz0ATqHt60vfW
	o9xTCaO6t5Aw==
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3bbbb7d8dabmr21854240a91.45.1798607277882;
        Tue, 29 Dec 2026 21:07:57 -0800 (PST)
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3bbbb7d8dabmr21854227a91.45.1798607277404;
        Tue, 29 Dec 2026 21:07:57 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm50336573a91.15.2026.12.29.21.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:07:56 -0800 (PST)
Date: Wed, 30 Dec 2026 10:37:49 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Raj Aryan <raj.aryan@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] power: supply: qcom_smbx: Add PM4125 SMBLite
 charger support
Message-ID: <azSRpe+DbEttSjn3@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
 <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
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
In-Reply-To: <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
X-Proofpoint-GUID: uXwFb8RomGztdbil43aQvlejibyPGoaS
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b3491ae cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=vWTuYemc84Dh6Lj4M_AA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfX26f9RG4lmj/u
 IB5xqh2+K0jfMopMlEvgAMdir3a9FCXo/0+mf4agHId4PG7SFC8bYiBaRv+pVtjZ1I7iJDvu16P
 e1eDA0VKWnjYGI/JogbkCILCVBJtYLo=
X-Proofpoint-ORIG-GUID: uXwFb8RomGztdbil43aQvlejibyPGoaS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfX7ZfAfxfpC420
 TsmlL3pZJEXk8wkziV1X+6t507JHY7j72MQfAOGWZw2AG9mMo5o/MeXila7wqSJ/F7aDM1JFWJ9
 ghtbqUozs8L5D7h87SDyvpzVW3rv0MQpUStHvHkdInXVm5DmXHEDnJ/EDwQE9uRKzuCD60Ig3uL
 w2z2p7q5mLvRm2zLa9dDyatkX2ZW4ZkAnCzUI1Xp8mOCA32c8n7L83oxYWYKsdV4fA85/IMvTr8
 q50cbec84jnRcrkv8DzIRtVniTufVzeiGQHULAkX8g8+tijIQOpAxwCkIRui9PbF3C/Yv5+nyPL
 H9vH+UXgGywtZ8TPFDGva/aCKbSMByf1PXOE+o92Q2tt2NHTVIO+GSwy2bq1AJJpxvtY3SZOr1v
 qrstC+Q4fAq+vZXYgkI+sI1IXpzMPPdD4kzBvAkKRVLv3qrMQS2oEosw98/CmHkkuNVQkY4f85e
 8UHpQ8IeIaHrBaC5+vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300020

On Wed, Dec 09, 2026 at 05:30:02PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:00 PM, Raj Aryan wrote:
> > PM4125 uses the SMBLite charger IP, a reduced-feature variant of SMB2.
> > While both use the same SPMI bus and driver model, they differ in register
> > layout, status reporting, recharge mode and JEITA configuration. Extend
> > qcom_smbx to handle these differences so PM4125 can use the existing
> > charger driver. Select register bases and handling based on chip->type,
> > allowing SMB2 and SMBLite to share one driver and power-supply class
> > device.
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> 
> This tag chain is invalid - are you missing a co-developed-by
> (signifying pair programming)?
> 
> Your (sender's) s-o-b should additionally be last in the chain
>

ACK. I will add co-developed-by and correct s-o-b order in v3.

> [...]
> 
> 
> > +/* PMIC IP types */
> > +enum smb_type {
> > +	SMB2,		/* PMI8998, PM660 - SMB2 IP */
> > +	SMBLITE,	/* PM4125 - SMBLite IP */
> 
> Avoid tabs other than for indentation, please
> 

ACK.

> [...]
> 
> > +/* ================================================================
> > + * SMBLite specific registers and base addresses
> > + * Source: downstream smblite-reg.h (qpnp-smblite driver)
> > + * ================================================================
> > + */
> 
> Please follow the kernel coding style.
>

ACK.

> > +/* SMBLite peripheral base addresses (PM4125) */
> 
> 
> 
> > +#define SMBLITE_CHGR_BASE			0x1000
> > +#define SMBLITE_DCDC_BASE			0x1100
> > +#define SMBLITE_BATIF_BASE			0x1200
> > +#define SMBLITE_USBIN_BASE			0x1300
> > +/* 0x1500 (typec) belongs to the qcom,pm4125-typec peripheral, not this driver */
> > +#define SMBLITE_MISC_BASE			0x1600
> 
> Do not hardcode silicon-specific bases into the driver
>

ACK.

> [...]
> 
> > +/*
> > + * chg_base + 0x60 = CHGR_TERM_CFG_REG (termination current config).
> > + * SMBLite has NO pre-charge current register at this offset.
> > + * Do NOT write pre-charge current to 0x60.
> 
> The last line is at best unnecessary
> 

ACK.

> [...]
> > +	/*
> > +	 * SMBLite vendor bring-up register writes.
> > +	 * These are undocumented initialisation values derived from the
> > +	 * downstream qpnp-smblite driver.  They are SMBLITE-only.
> > +	 *
> > +	 * Float voltage is NOT written here: smb_probe() programs it from
> > +	 * the battery-info (or leaves the hardware default untouched if no
> > +	 * battery info is available), so an unconditional write here would
> > +	 * clobber that "preserve hardware setting" fallback.
> > +	 *
> > +	 * Charging is NOT enabled here either: smb_probe() enables it only
> > +	 * after the float voltage step above has run, matching the
> > +	 * downstream qpnp-smblite ordering (fv_votable before clearing
> > +	 * chg_disable_votable).
> > +	 *
> > +	 * IBAT_STATUS/VFLT_STATUS (chg_base + 0x0A/0x0B) are read-only
> > +	 * hardware status registers downstream -- there is nothing to
> > +	 * configure there, so they are not written.
> > +	 */
> 
> Use AI responsibly, no one is going to review this mess
>

I am sorry for the mess. It will be fixed in v3.

> [...]
> > +	if (strcmp(pmic_name, "pm4125") == 0) {
> 
> Huge "no", use match data
> 
> Please analyze whether keeping smblite in a separate driver would
> be better, there's a huge amount of diffs here
> 
> Konrad

After discussion on your comments, in v3 I will be adding separate driver
for SMBLite. Thank you for your guidance.

Thanks & Regards
Raj Aryan
