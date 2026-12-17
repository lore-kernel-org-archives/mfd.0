Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502155;
	b=v5zbrTunhmQu8x4wgu5oXT1DBE9M5EEzfUU+kU/12lDB9p7GafoCJ0UsB+2Cg9tpv4vj
	 N1y1fMezWgXWKJgT45yp/XXMk9dR4Abi1wknL2iUtmmGpLT3Dk4xYj+2WluJ63yx6LR65
	 u6j9kJPFcyaZsHLRNSbvJXBNBKbYBSEkp0ySKsM2Ajf2tH42HRmPL1I9tw2edxWt9Plhv
	 08KFMzqtVi0jzQo2d4umRT+UGBd/6e3BBHVep23+OgeP59PUQhX67U/QctTOUlxQf5gNe
	 ov/9lQPv/B1oeW85BfFtvt8n5HIBGlYL7iSS4t6iFKPABUJMwLYxKsS0VDcFmFgW1Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
	b=CtGpCq+K7619fFfc1Zd3afCQawgU9JdlapSptSrxw/BFdKxqBPBikMNz6ZMEbr5Yqh6V
	 aCHwMv2hLs+5g1on0duZlhLtum2mjhliIrBsRqwE7C+Vi9xmr+gEcPen8ZwJUjVmD8GyS
	 4+Nd873UQUsH8El/fHfeplLEdRhRJ3RntYt5sCqAaHGPyPPLZ7VYzHMsyUyyeyV37lxis
	 cjvfF1zstdpDlEpumVLEcNUAqSuVWTMKaLY60rwOcn+2ouAeyi0kS7qGT7ysZDWSVonj1
	 RnrhmfPvste0T9bIAI2xJtm5vilpR2r0iD8ZF6EBpg1pEnSBLmTd01OH4gYpuDwCaoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dB1Y/bUS";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrKW2fJM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EC8606A33A
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67EC8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dB1Y/bUS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrKW2fJM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bvPZ2395335
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=; b=dB1Y/bUSHZExxYwy
	GSOp5G5f/aq2ceLPbVLnaPz1PSSNX+1xFWOKUWYp0373q8ZiQpQbpwDNd9484xG/
	mCZIs6BYC7xBXEEZl8/GiCxSwh0EDwyQxC2l2Un7cR6MFoUol/8erKCLg6+BJIkH
	GXdxBoi57U2seSL1db2xXfcUkfqNs+Q/RsZxyIGnKkValHJQPlFkJ6PA4uavpCXt
	RLzskFfCtbM4YZRjK359WveSbNxcgZnl9wxstzZ80LGZD4erLpgwovahdMXUCGHJ
	g3fSgj/kzr2H7gk1AUz6iX3BDRqT3cgoRoVd/cV1hxznOXVFmzEARm5M7XZqWwwL
	7uNYmg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkrat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so129098085a.1
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502154; x=1798106954; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
        b=RrKW2fJM3bdyZcOCivzpDBzdJisWJcxHE8iqA16nYEXKVQ+0hVDTTDpR+5aZ/YSdlG
         GOOEqOG2a5OHsE0+JRgsYo1I8QIooLDgBTmbi4y3D1B9YZiOqGkg71DPSfa4Or4vn2j1
         QKFaRa8zGlgkqjNGzK5LJKJhn2Fw//lMEDZM+RZPSS6ZCMXBTJwP8pGx4tf3NnTeOrw3
         NMiNwNsLTn8fzOy6JTjOdfFDmpOsiIux5H98lY8GjrJGO+3b/eTGhAiDh5k9saB8UK8n
         9dDff1VJoaqXDcFa49XGqfF3GhTZfFq3+J5cvArm7vpaUo7qQK8sD1PQ4uoCKigxDZIO
         Qi1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502154; x=1798106954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
        b=v1sPtFKlMEycOdPS0J+havvKezJ8ttZKrllUuQZivMDhsgRGJmBNvrucGQJpwHROVB
         avyQtaoYzoXUQiCQecYvWnqxflE63sqngMo+gJY0U+71geTh7jSisJIXNqTMbSn4KI09
         xucYei/ulHdHwwc6a/cQ0qzTVnqDjx++Wza64Omq4T19ZLhF6jXkvsHXFI/v/JlmPXvd
         v+DTnV6AGzqTnzrVNeDidjb4UoY7S+kZEjrQ/+cEzKdNjeY2r6EHUVGVLPjIljtufRL8
         QGWC2J2INkO7CbGXGmu/bxxnj7fDtTifOvmrGHqppbM+Gw0oxsIZx+LpbEwZR6EyF7uK
         Jo7g==
X-Forwarded-Encrypted: i=1; AL+hErFqExhDyifFATf7Kpe1CeePDeSTmGBbuKO9vJBStjIYa/YFXXJcmwGrxnfywQY7lQ7Yd7c=@lists.linux.dev
X-Gm-Message-State: AB4q+uE/i+4nZdMIlVsz/5iLkeHVUieRfFlUyf4YXsXHabCsmZTIpiQU
	nZyQW069NM2IWRi5pLmdhV0YZkkucxSvlnIEGXPGMXBYe0uH+BQq59k1DUgis/6SaeweIppQ6Yz
	+Mnnqqd6sem5ii7I3NDZiM3145aqUZC1KFMSKO7mBaeXhjfikNYBr3Ms=
X-Gm-Gg: AZFdTZf5fa3jk1Xwmd1QZdFoURau2fXUgRTwPhftlTpt2y+VlXeu484ZvbEbSAk9sbT
	x74dzgpuXxvYG2UiwE2e0d4IX94bXq9u+T+Of9TUd61KH4zjSmXbqBR8j3m7LBnnk459RpCWPHT
	MDyHe+BOY7VubgDhx9CLvmZeazFqcnt+70p6KrJLtcUM3smG0v1wZzRFJU2k2QL1yING/7tTITg
	0Gyi0DvvmWSJ5YamjQuNax2AavrLjmT7GLvmPtrLZ3AEiqQPTXUaf4oSxttwBoh16WXMpHocDNw
	BU4F+dk4pty9UinwqWFaQjYOhXlmKBbuz4f8joJ1ZH4+d6Awl0OTx3zzsOLWp1liCevUYfIbZ0Y
	bIjhfyvdRAi/6Ga/c7bLMJVlA0+zvUXqdiAb2xx+5y6bEkgu6hZ3NsCh7RicbtaKy4BX8ev0P/M
	G0pRll0ggfAAqDZ2zD8x7rF7FSeumz1pu92N5HcufOFYk8ChCcdzMHouHm9BeCii9MflVG5zAT
X-Received: by 2002:a05:620a:199b:b0:949:7fc8:c71a with SMTP id af79cd13be357-94f0e883ff5mr200331685a.3.1797502153709;
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
X-Received: by 2002:a05:620a:199b:b0:949:7fc8:c71a with SMTP id af79cd13be357-94f0e883ff5mr200329185a.3.1797502153263;
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:57 +0200
Subject: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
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
Message-Id: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4555;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=80a381R6+57qbn+NhL3zoQIJWdJcgYvFTBZoeej4jEA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TATt8WAtf7tr+MnVSVtFXTfaerXc3P1xoJL
 vk9wpnrbIiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wAAKCRCLPIo+Aiko
 1RGvCACgkld0/xEj0zLOv3UKuH80lHZxXB+vc6mXQoR2UDqT2XRF4Rjg+KaJAMlXH4X86eKAvL3
 BqIUePVFWvLLj/KFHKM3B8FqHS/vdiNErt+6/y4X6GZ0hFwR3GIW0sj1GYaK3V+Nu0fPfL82Zwc
 LKUDshV46AzVIYPRZOdhAYC5q6kdgf6FDGxvx7vHGv4dfnz6fGkzAa8viOUq+00pWPbfwib0juT
 4LU+WWipB5w3V7Zuj+LqB6nG2CWmZTRLL4ISuRLqb92vVisgmji+7vjz7KFL0r90/+jHl4pXKqx
 zbDsj86yRuIfMgogjkXOqi0uAapqzCwGdeCESfhIuiIeloTi
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: f5YMhKz3-MZrIihzgK5p6iS--pB8kPeD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX6+BVMcLD1hu6
 g1LETPJqSz2RfyEwUFqqe9BvrxTVpob9Bc2O8w3GDAg3AeEDUt/ZuC/i7vNzPkLW9+zo8Ay6vpY
 PL/x+wQ3JESKIdrDqOF23eneLxeteYg=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23b4ca cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=hFKwaYh5mWT670dYNJEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzjoFUdHzfhU5
 edStscFLDflmpKEdtOL1Q1eF0vhv5ySTDHcKL3XSt8bJuIcElqSax3Qsdu2bbNBFXX2Fp20Gxx8
 rkcyz94aB1vxoNabdaQm36gCGGu57IV/6ASayqR8N76SywtVX1rhq0wKKNRMaS2dEX7fl2UezUT
 jiZXKZOK2n9hwEN0jIZrO5IBmnNSevVhDiRa/r3wXvzGCd3DiKv+Bk9iqFaQu9aHOdD5xcH9II+
 HcqKBTyngkZMhFqg/np+a/SBfmE+SbNBVqnIJFh2GqlKp5V/HejsS1aAEpvVhM9zSxV1amIF96S
 YO8lhPXK6aRih9KXMeraY6NulUhK4Dv55Gb205VNFi95j7wF8eFoE5eDQqNE4XJDvpMfJxZZX4l
 kU8iWSZx4AY+BmOVu/YXUFR9sLIAyPucpOk90rb7K1qqt6FEJz5wvwgIsjaiVt2RDjvhCLNFIgT
 XYLlME3L55LFPU1G7Jw==
X-Proofpoint-ORIG-GUID: f5YMhKz3-MZrIihzgK5p6iS--pB8kPeD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The string detection sets the test brightness through
wled4_set_brightness(). On WLED5 that writes to unrelated registers and
the detection runs with whatever brightness has been programmed before.

Use the per-version callback. A WLED5 brightness write also only takes
effect once the module sync bit is toggled, which so far was done by
wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
so that every caller of the callback gets the new value.

The detection runs at probe, before the brightness is read back, and
restores a brightness of 0. wled5_set_brightness() raised any value
below 0.1% to that limit, so the module would be left lit and the
backlight registered with that brightness instead of the default one.
Clamp only non-zero values, as wled4_set_brightness() does.

Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/video/backlight/qcom-wled.c | 58 ++++++++++++++++---------------------
 1 file changed, 25 insertions(+), 33 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index 6643ecc96576..27fe5203abcc 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -270,6 +270,24 @@ static int wled4_set_brightness(struct wled *wled, u16 brightness)
 	return 0;
 }
 
+static int wled5_mod_sync_toggle(struct wled *wled)
+{
+	int rc;
+	u8 val;
+
+	rc = regmap_update_bits(wled->regmap,
+				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				WLED5_SINK_REG_SYNC_MASK, 0);
+	if (rc < 0)
+		return rc;
+
+	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
+					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
+	return regmap_update_bits(wled->regmap,
+				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				  WLED5_SINK_REG_SYNC_MASK, val);
+}
+
 static int wled5_set_brightness(struct wled *wled, u16 brightness)
 {
 	int rc, offset;
@@ -277,7 +295,7 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 	__le16 v;
 
 	/* WLED5's lower limit is 0.1% */
-	if (brightness < low_limit)
+	if (brightness > 0 && brightness < low_limit)
 		brightness = low_limit;
 
 	v = cpu_to_le16(brightness & WLED5_SINK_REG_BRIGHT_MAX_15B);
@@ -288,7 +306,10 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 
 	rc = regmap_bulk_write(wled->regmap, wled->sink_addr + offset,
 			       &v, sizeof(v));
-	return rc;
+	if (rc < 0)
+		return rc;
+
+	return wled5_mod_sync_toggle(wled);
 }
 
 static int wled_read_brightness(struct wled *wled)
@@ -392,24 +413,6 @@ static int wled3_sync_toggle(struct wled *wled)
 	return rc;
 }
 
-static int wled5_mod_sync_toggle(struct wled *wled)
-{
-	int rc;
-	u8 val;
-
-	rc = regmap_update_bits(wled->regmap,
-				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				WLED5_SINK_REG_SYNC_MASK, 0);
-	if (rc < 0)
-		return rc;
-
-	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
-					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
-	return regmap_update_bits(wled->regmap,
-				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				  WLED5_SINK_REG_SYNC_MASK, val);
-}
-
 static int wled_ovp_fault_status(struct wled *wled, bool *fault_set)
 {
 	int rc;
@@ -495,17 +498,6 @@ static int wled_update_status(struct backlight_device *bl)
 				dev_err(wled->dev, "wled sync failed rc:%d\n", rc);
 				goto unlock_mutex;
 			}
-		} else {
-			/*
-			 * For WLED5 toggling the MOD_SYNC_BIT updates the
-			 * brightness
-			 */
-			rc = wled5_mod_sync_toggle(wled);
-			if (rc < 0) {
-				dev_err(wled->dev, "wled mod sync failed rc:%d\n",
-					rc);
-				goto unlock_mutex;
-			}
 		}
 	}
 
@@ -652,7 +644,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Set low brightness across all sinks */
-	rc = wled4_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
+	rc = wled->wled_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness for auto detection rc=%d\n",
 			rc);
@@ -792,7 +784,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Restore brightness */
-	rc = wled4_set_brightness(wled, wled->brightness);
+	rc = wled->wled_set_brightness(wled, wled->brightness);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness after auto detection rc=%d\n",
 			rc);

-- 
2.47.3

