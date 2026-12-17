Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502164;
	b=Q8t8SMazkoHPD+WsrtQyVlvowobxewCrOw3hdUgtvnRVi0IYL7YITFBrpB8w6izGVdob
	 kcGWFV0Az9dhq3z02WLd2ABL8MBC+4BGAvVZPxSTvpxOW0IvT6VNb6aeKezxmdb1iJSW4
	 jObM/J9R1h2yB764n3tfMLix/tOk3HJgiJiZErF6Uswp030nw9+3CFfPWxzYrD/dWOK4H
	 Rg2Rvu4tbGCUpkbjO6VRKr2h+EZ4+rWt2PIjabVOLNiDkOgNiO7Hk35TSaxVgMF/z7lCD
	 wruqb8QlSC/SDucZeRwFZlm0WmJ/uDWIsE6cmc+5Vi3pIKWaMcPqeDPGetqiUDg63HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
	b=MLZt/XkvANZdgl+cA5Yksxfpj5kJzdxXeJ+WZLtIognhiG87jqVruFSR69PGH7rRoD/8
	 5YIER0v1/gxiGQ0C3prP4/UzvAZnR1Fwl+nG9Vk8tJIzNu3TSkIa+i+3iM8teNxrGIcA7
	 0D5v5lAQFi9sn4Ch2sKfpIHoj4+zEP6Ezh5QFf2cNIX2NS5S8rzP956F2dB0RRF7TgydR
	 N6Ve59NhpSARC0PYxPlY4lPik5mW3UO2ITb+AV3BV5lAIKeWmAcSTCp4sBHjpKtxaCHMK
	 g10w84tH5JuvCB+sn2cQH4rj1S907fvgOKGTrQgBBxcf4QnalPQD3GHQGlZ9i8Kd5jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DSj4/Y4H";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICz9YJfA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7D5606A6A1
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7D5606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DSj4/Y4H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICz9YJfA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7blBN1859706
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=; b=DSj4/Y4H5X2iSdgo
	2CLDcDtkBgRlWEtezG3WN7SsOHfsFCBMoO3XHBFamzHMGGr4lQEP0ZKVmVL4FR3Q
	MIZt5FnDSK53a7kmTZSWujLPuJfaF+t2jcC3UKcyhs81tMnAqBy1/xxF8mK4Jzbv
	2PrdBOQ2Zf7K9zWZav9sIOaNhIxeCRxBgRjI/1xmeDk9GnSrfhSvKGyt+39g1OfE
	WEuYWYjXaonySa4qpKfR4Vek3rfuZIdB1j0EZJb2MQ2VltcMlDMafV0zZe1ZOwnr
	V0ceEEMbuy++FkSLLKI8hfk+1zfU6/x/mOLmJtg2qkcfMi7tw93sqweorZN24HrE
	fpdAtw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj3y8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so100737385a.0
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502163; x=1798106963; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=ICz9YJfAZwCvFPJ54poUWyVFIK0KszTPmCJ30C49mMPhu4ArJZ4yBfFKamXmkZ2qWP
         5RprlfPJGGrpTUDZviq4t3ctRY48fYlb2q1rgJA4w/O5QkXGOihGlot5ofjucgsBiB/a
         UTNvHJzkJMYtjQZhBJ1pTJVgQCRp3xFoOpK9YXUBz7KVs/336dDW3n/oAyrlj+S4nx6h
         xntzUEuwD3rf4220y+nKnVu10GqcWbOrNDiJIlW1pxWAuAC6gz0zs/kXUAh3+sSH+2hG
         4+7T7WQb0boHHVvEAsipmg02uwZlk7r6m/4qZ3sGobnmvalKQf95UBtL5fbHHGdSJ/eX
         6hLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502163; x=1798106963;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=AGTmwjjmrfOT1Tgsj/Sij62gdJIdInhDcjbcWt/KFVbEE5D8vXjg+cIJfl4AJo776q
         C/Bjbi4Fp//mR2zmeBLC1jpr6zfs//faVMqZwkW9aVvS1WgRwdmXAFusquQCYe1M5PDn
         3PoKNSbW3NRf1+dG1Zh9RWt2PcS3nXmm3YbMqZwcmZOkc33IbTr9UvIPCXHVhKOIHXXW
         2YbQEoYdL3z9hK+vqYS3To9AxAZaqT05IhIbLswOHtchzMKyxEPJ3oynEZMgFmslxnnp
         f/3rfciYfqcUmVy8PkhUjmUls07y/cJ4nW6p2h5hRgasPCLD1vzjFmEkv0EwqGCXjG6F
         q6yQ==
X-Forwarded-Encrypted: i=1; AL+hErE515kOMaygCrv8V+s3OHvTIG6w/M3VrmCiSxVCCgG/rmkx2P/O12PbcsuT8aZuGDGb9RE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEl6U1lwTS3XntxYQmqyr8Iunk19drG8svG5BysLa8YWDEg2D5c
	0raoZmH89BqRvZC5zsAae1lTAH/W/H74hzc/RM87p2YNsSXsx3/VGs4yeulkgoIhCBR+G2foNfX
	6IUOmRtSjonuazlTh+GJ/2K0KfVAqyWS6irvGe+aUno99/Dq+BW8UB2BE01AVou4=
X-Gm-Gg: AZFdTZffXZJ2mLLRFr5a4FP4LVIas4qtEUYMFXRI0N7VvCVhRCBHj0T1W5nuBUsRfnR
	a7oMJhy0KJEhTPNk0MV+hKtQlEOQpxIPkktuZ0inuhFqsMZKShVxkl3+wGifVIMVyTXWrWVwvd7
	sV91Sc1oqjHBOWL0J9PLOkQOAOrkAKqZoJ05adS0OkpqWw+hK9XpKAtlJr9OBNfSoIXd6PA6qnF
	kfd8VncG9Dpw6rvZqW3CPIr96I7vDAm81gN7x4e4QLpeA+o+MOo1e7QbG/Lf2xsKGGXtToLZUTF
	Kdedo7a+F/kBKTLxppDRSI7n9X8fOGkfLBU52wH/WJ4QZbZPM+eQHgYVkBjwijlcKzmYIRFet6I
	aLLfw+Ap9koqNfY545C9WNQhGRxWdYxZ2cMvWXI3P4iu2Ku1As0ran5AefiNWwfnrYryPrEh5ew
	YO4IK79pB9bhgeZIi7G0WtCxR0jElYR5APZB9yGn07pDYywkXq50Y3ahIdDIe2RBV2TuLzoSjJ
X-Received: by 2002:a05:620a:4083:b0:94b:fe90:86ab with SMTP id af79cd13be357-94f0ea77d6bmr222649085a.7.1797502162666;
        Thu, 17 Dec 2026 02:09:22 -0800 (PST)
X-Received: by 2002:a05:620a:4083:b0:94b:fe90:86ab with SMTP id af79cd13be357-94f0ea77d6bmr222644485a.7.1797502162183;
        Thu, 17 Dec 2026 02:09:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:02 +0200
Subject: [PATCH v3 6/7] arm64: dts: qcom: sm8150: add MDSS reset
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-6-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Ha6ZUJgTdpjTWQV/iyxV1r5GbJunwW8JqkvzZYGBsc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bylsPKc7YtfsjM321vvyNzwlX9bNUFRy4KXoqc9qryt
 mBFmX9EJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmsqWQ/X9SUv2hsOhj89RU
 I8oV7jcHf3pwzL7qhaJRwsmKzcmZm7mifylx7ckOTg/LVF46jXV+V5/6t5aozW+u/9er3LAqSGF
 3RmRpUNMcli/2pdlX8uxzerv3VIcoiK/sjHtT7u+mu/LMPU/GRM3zxvfd5lVOmD99sXWK9U27iP
 Q0rsl9wVUqhtJcnILTvLU7a6SaPD/67uQ+8G/z+pgagXPnKmrnr1xqPufmh6iXM79vZzzS1391k
 rX5hkepkiumq/O+nfZpvtFtkZs5DN0pjAnpwQaMoRYrejdpijyZptf3xMNa8G3j6iXfv79VOSmU
 krrcV+j83fT6tCzuZ+VX54hbrG+4pOg5O0HwU3bevv+qAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX1D4OYw7N15X1
 alRjsKbgdM5U5+dxuffJmLFO2vQmvL1qVbvgLEOkrch74G3oJXCsQPJ+v/ld//mtwVOW7yM3xLF
 exSGgRX3UFxjn/6CBgyQtc0o9CTeqEY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX7rkWuWfPYYsX
 9/AeKVCK2jtAXTM93M6zioi7ZuP7EWeBrU8kiAryQFclDAFYsGWXuj58pxvxbSXrxShu4vfzR41
 hL3ggWlUknMxZT08Vt/sw5c6miKwtRd9Rjh16/B63v6fSpdXyDAIBizwnePs7Ur03sfQB1xhVla
 +P+TwY+TSG3UKXgpyEo4S+S05UUi18PDA5W3kvzA3fyrwnmSfC7Gti9KOAAJbNx679d1ymqg53M
 yhEO+wJrccfXAUop/6X7m8hQG45a7f5BlZ2WdnU8UIBfW+8+Kf/ETYK0pJie8/zFD2gTKRInZwy
 olS7sr0kAGnyBvRVeah2fJNvfbGsDzXRzwdMiuoyUnmBPdcRWYqKgaUPFCUMV4noB6Vk2ad57WL
 UqUtIJf8kdUXCbGiS/miUB+ZwQ062Jx72Ag2MGJkJOg2jqNGv4lqjxbCimRyWf6gNx1MblbpQKT
 aPnIGc4kuhqzMeWi1aw==
X-Proofpoint-ORIG-GUID: mlebC_IcUYp5x3fB5X_z0a8wuGYbg_ks
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b4d3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Bz10KyuN3JYNdhx7gBUA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: mlebC_IcUYp5x3fB5X_z0a8wuGYbg_ks
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The bootloader can leave the display running, as it does on the SM8150
HDK with the display card attached. Describe the MDSS reset so that the
driver can bring the hardware into a known state before using it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 5bf385abb1e6..d33846b7ace7 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -3832,6 +3832,7 @@ mdss: display-subsystem@ae00000 {
 
 			iommus = <&apps_smmu 0x800 0x420>;
 
+			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>;
 			status = "disabled";
 
 			#address-cells = <2>;

-- 
2.47.3

