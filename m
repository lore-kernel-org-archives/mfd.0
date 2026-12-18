Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635214;
	b=NWhyesK/QE7MjcMATsZDkqMQQuTfL1TjKwlaS0sMWVib16nIoGgdGj4+PS3hT8+tbzH8
	 o7C1op+44IJ3Kk/R692JIywPGTlwDMKp9UQDu7WZGlWQhO/u/Ehk1knoYsvWrIzu/F0hV
	 QbqeEpHtsMKCAb6rBYSVMphNTyBNMmACZ/a2JI//2VnxG3iuHcgrNYliAXa6gwy8XudaD
	 wpzj/0961UasYE8C/extMr9lZcaoH0ZYZ9YNlRMWSm2QnogBUnrp/X8ckynHSmeArEW3F
	 wIxePLSMzztZoDAyNoaHVu9mN251fbS1y50a2uk0jFQ4MYTVgTQ/h/dZ5OSCPhe30mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
	b=cfeNz9JfXYMDfmfyPHP+MbsS79C7B3Y/iRGXwp9uKM7ls26p1vdCU/RXNNDwVvW3YYAx
	 GrnOqCUAZw+Xz9YJhaAtRBf1r/vmN3sRjQxUNaHKaIowtJy5k9mrgU+ZbNn+7QN3k6ywS
	 leq4V+Yor93blxye0rDhEVN34XehE+/qT/nq+YAryRoSBpRHVNpT1KOJORZsXZu456iSF
	 8tRGfw2cfpPM6SZWFMxIwhMRhnj1k4l9B9Vu2nepngGTMkDQjTTQG4njkiCgK0h2RIAKR
	 w1tmWC5JocRqm6s4TbLg9DLYtGIvlQJXNgmrqmcB/qhWnG6vgd+r7+HByhuFzCnUreg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGsphQOs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE2uRTE6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19532606A693
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19532606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGsphQOs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE2uRTE6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJa56D3540936
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=; b=ZGsphQOsMHc6qv0q
	oILnE+M7Vgxco5+oCx0gtEV1KoR/b5Hxf9L0xMssR+6Sy3gSYwIhc61mLPxMKC7i
	SD1I7WtJNMPDD9L5feGfVwfQfI2GdCbPa0tniqt9Q+8xcNunvQD97AQ7dL639tNJ
	sZmSN/pF8s22H3xcwjmBaNf7ANtYkEAm9L7Czgv+SiDU9UoGov4WMP6hTJg8rhcu
	24dkc1AyC7qLAswsji5cVV0kcotZpqR6klMYVQ0YQXnNGoIBBFr1YHCly9S2+DoI
	XoMktLNcaf/UTc6d5qgAPZWXqo+lndYc6dtZ2HXx+PpxazbHbOd2ISmV5yW+xShD
	gsx/9A==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rrk6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:52 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd8e051bcaso56289137.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635212; x=1798240012; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
        b=NE2uRTE6qw+WJzRLEtHbFZxVZJeRe1bz2q+we3xdCrZaAno2cehpq7l8U/rbvloP0/
         kNuBWCah8MFiufDFwb8D1oDIkYUVXGknP261io7S7aDyWQDz1UpvzcQoNLoRAd58SM8o
         /n+yV47U5LWrjx0vs5Kj+h1+dc+bghpQp+WHveIp4YOtaNk9ugF6dcPPYgpBjBXGsL6n
         lrjEBgZ6eU/MRgmxFA0rwpBA9czQM8shStYO4RYgqLvMfIEMWfEd/dTMjwrwsNlHYg/4
         NOWRZAadmm6vFoHIqg3WWJlASe110Oat9ivOannjbVi1GmD7trk8EZ1BJenu1PwZI7M+
         PDvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635212; x=1798240012;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
        b=KZpbv7lddF51gn72VS/5otRQZuErmHHasvanuIsStsXoCH+gBwwxMulish1NhtwcWM
         ajgs5VSveNGXzNfCfhpMLkAVOY2/Ekw19HeneBeK0Y3fkpAMCsL5Onka6x7tnnnVCyxB
         Xq+KT0YjPCD/5QN8T6JRnIcjlI4oRGvYvyKcpKbYahtAymsey5tnKkS8PzePFrssd6qM
         oohxeWsUgEloHJxEFHCCjHh94d5XNoh49KKG6lgmUoJ3DG72L456kYu/5mJjV4ppmXUK
         79bvC1nYKcOnDT/zz7zHjXGDheJvnUKYn6korffB5+VYsl7KbE3rNqMzZpRgS0JjLFBo
         VZ3w==
X-Forwarded-Encrypted: i=1; AL+hErHljV+AX4sQmVLpBSfD1M54uXHTa6e/zrFzE+1Nf+4fgxuiGjEPKeXaL0yBDEwPQX3WEb8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFkm+RsPCp0GOBX7O56cUXvGucUXnLVva2TovYTna1pP2s8aNCl
	nqrqciohwzObtCye6n97MQpF6EUSOJ+m8KoUEIMMrA3J3bveTbKfDypwAGofst8HHhwRI1/D1fu
	46Io/9lgM5gzwDvZLZ4zf3UvRopgOtkeMh1iJzClrDdZbpuPLqJ85Vr4=
X-Gm-Gg: AZFdTZcFpXArY0YNShufZHGwcpu8mssEUJ5qH4AG5N4SymxnloVfWdDBVpTVTQ3pqxS
	8kGpbffzIUaXr+xPxQiwK6DtGmV5An/bMhuA+5GIPdMuglkTRUigzVR955xJJl5m8xo5K7ac9eS
	AId0x1oWvPMFEapcdl5+HB4ETQO9dPJUS1mRlx6yNXmfABF7Ua474jgokUhIwwAKaE6ueAFFXQZ
	Bkpp0p7JewTZypeB/34THvyOi5dVLF9//hisgS9Q09+fOmb/0rCL3fh1EgnXySRTtpCpSmZUhFU
	CN93GKq4x3YGFiih/1S6aMjJhyclY7nld4f1VHm7i/F2itwgsqCbT93fPVLswif6sTUcOXroE0K
	z92xNh8mpKKq4zQ1ng9YWO0LtDztmF6vrbNoa2IbR8lfJzkyIb/WnHa6BOmNi/Kciu+Jivccz0f
	miYUQ9oMb5bGQ9h9L2CVa9eg7E046Lj9HwsWbw5KrJf9vzeysnTcJKrvAoZZ+uJ3IHrn/CbfNB
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dd90891466mr66803137.14.1797635212025;
        Fri, 18 Dec 2026 15:06:52 -0800 (PST)
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dd90891466mr66783137.14.1797635211574;
        Fri, 18 Dec 2026 15:06:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:02 +0200
Subject: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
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
Message-Id: <20261219-cpr3-gfx-v16-18-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1304;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AUt2UEoNEQix6oYFzZtdhejVmuV5kTRhY8/GSO8ziPQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwnVlZ7gUGQzcOzF14NVy33apc56bPgSkLEt
 HOUbJ1eaAqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JwAKCRCLPIo+Aiko
 1aOEB/0SLyr0M+mVObJJ5H8B3k1jwCVXLmLBIkydgyldoRf+iIrx8gkSa0TpDcWphB17jA5zNfh
 BiMz0c2KQH6Ob51jd5wsFX7R/JqyFLN+/9sIgvVBZiBsSV4nQaMxzA3UhMBKFRDC7v4tohCR3CS
 pek3MfcvZWl5THxl0xwz+h0wzANOmfozv4ZTwg3cOwHZc8ycCMHTyIEfQxUfUs8v0D7lnp3Fcbo
 NyQGkfSPqK3QMGwGA/rqlRJ7qzV0ZywtTxgOeyE+Y184kUjgMlF2hJ1OXWeMHLUZPQh3c2yjokp
 FSK/X0B/lWb9xnBMyHZ+pQ3K/wSagclkLp/tlFbdnTmJtyMc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: FjVHJTqj7Dq9cTUTT0k1YYf0aF1qFlq_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7Nh/JWpTPh8N
 ufl8lBd4dxbXrDwwCLXJkTBveUeFUwty3Y4jU3Wb+1XyuFp4y0mAzs2brhgHNPi5zAWGeofEph4
 /KZ0sT5SAtQcnCtfMj1ok6pKoc29qMDNxHHkwUZ4BNUsNL8DF3nBhw7yxTmpK5APG9UZLcY9iPV
 33XgR489xSOi3WFmAXN7w6MIzo8BeZCQBrhJ7aIN288Lpt4Gmxguu+fd3LQAFlmBYku4gzJEfWg
 1dCr+DWJSq6zBo/sBo8ghVfALHC0qkBu+IEFe2JLSUiiMm6prhLOHaPaA/fhlLPANnXOegbK6q1
 C2IT/98/q8xlz4YeLB+B/Ta0PfcrHbDYTocKgp/gvkoAyW3iu7BU2q06AS46lV+8+2f75/04iPB
 LPxbHkQVt6IP2J/YALq1rLkJkuKGEWb59w0spg3jhTwuewE0yW7MtFMZZW37pILyHLnWCZ17w/z
 NGtun5505nnGWwUadcw==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25bc8c cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=JQlAjZcjFW7O2yE0KxwA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: FjVHJTqj7Dq9cTUTT0k1YYf0aF1qFlq_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6FmVzYLaLDDE
 rq4F2ojkFArEsBV15C+MBcR68WGQFSRZSwUp3JOTAgDxV4CPwuLfozHytarks0+xJFzUB/A79Xb
 bizCrbQR16N5D4BHCKvsFr0CHoadB1Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The ACC settings are static configuration tables that are only ever
passed to regmap_multi_reg_write(); make them const.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 7a2559db2c7b..d49bb286d7c2 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -188,8 +188,8 @@ struct acc_desc {
 	unsigned int	enable_reg;
 	u32		enable_mask;
 
-	struct reg_sequence	*config;
-	struct reg_sequence	*settings;
+	const struct reg_sequence	*config;
+	const struct reg_sequence	*settings;
 	int			num_regs_per_fuse;
 };
 
@@ -1393,7 +1393,7 @@ static const struct cpr_desc qcs404_cpr_desc = {
 };
 
 static const struct acc_desc qcs404_acc_desc = {
-	.settings = (struct reg_sequence[]){
+	.settings = (const struct reg_sequence[]){
 		{ 0xb120, 0x1041040 },
 		{ 0xb124, 0x41 },
 		{ 0xb120, 0x0 },
@@ -1401,7 +1401,7 @@ static const struct acc_desc qcs404_acc_desc = {
 		{ 0xb120, 0x0 },
 		{ 0xb124, 0x0 },
 	},
-	.config = (struct reg_sequence[]){
+	.config = (const struct reg_sequence[]){
 		{ 0xb138, 0xff },
 		{ 0xb130, 0x5555 },
 	},

-- 
2.47.3

