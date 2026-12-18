Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635235;
	b=ZcZrl2Xx7VkWpe6en/6lfOHTg++77GZ2KSnLgMI1weleY01iP097TZ8xGIGZE+VeQtlb
	 kn/I0t3on5l12QPWHlV1VBS63CdUxGM1iF0zryQ7jfij4S2gOUDEUwwWiUfnmjh5Pzfmu
	 t0BlrIt3RYwPRuY6GqdMAnMezRmxewAkA+burgDuhLvBByvEVyCWrzdkArAhCwKImIUaF
	 khAytQAduzN4cmHOZf1oRZvxgONBlzZdIchxgTI9VMzUfzCE1+aKE/0Qs3uR7YvtXo1Mk
	 4O3FMOmtrVA18uUKI7GwfUrKpfKVAB0lsURZJS3NUYz+/dEdxi8foznAJAY4JVc4/eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
	b=WF0O01JMPTMSPQHV9tydE2viEcO47Z3HUEcuyD0j2hQSLPr0MiORZrD/gaZ0OBChPeVg
	 5BoUPojZ6LV0gIUCYpBQdTChBiW/4wT1idNHWlkHZ/wGMscMMy27SMm26EvHXAGc+0dQz
	 ch4GqjQO5erDjLt4RjJzVxTXfmEPmpeDKdil+mFWNdK3FJhsQnqkFQCfcGFmGokigpt/r
	 2CohuvTgYpseCdFu6vIN35vDCXYn7k5g08ZCiKbCAGuIuPj0KrDG53JNzVRIns6g1xVw1
	 53V6Ts8WZeKb5km5HDur4vVnm0MRAgGFeYy32iMD67O6SGM5ADEz+6NL34I3w22PsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7vwuKH8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C8r1aAYi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6193560A2602
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6193560A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7vwuKH8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C8r1aAYi
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJa6S33540943
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=; b=F7vwuKH8wnVkG4l1
	0OCrSKaPlPftjDe5z1NemKbfTYf7oAKy4BzrNWKPaCxzlHhn8UW3ugJd31mL4r+C
	Jwn8WKNj53GRsHL5P7qMsYmYaeIByzLq9lqJHd8fwO9/I+zbR4KP+kxnyH6bKj5f
	8b71bsArgIjFFUPqNEM86vZpLYHFROVoAPueiQuO+3ZIcKZowHD92c5pS/Nh3O9S
	ODz0QZCGITKCtqKQCSNJA6eT3VHqwAZhivoTlRQ/1y7kLRurqk8dWvgXyqv+Os8e
	Op7n5o7fViFssQ4gR6QRX69aIgtIVJFA0krJFSwAQP4lVINesWTG7VX5taSRo3Te
	IFwKQQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rrkap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:13 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d44e2cebso33807306d6.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635233; x=1798240033; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
        b=C8r1aAYiC5WuXfFiUl/+5FckY1Jbv0CVGfSQ1/POsTB63a0FVd4LBdFm4xPPcC/T+5
         ryZ1EnnWIDwESnCLoU09+v08ASbrxdGyMJfzNiJQgUF89gFtGcnkmbjhHsCNFQ0F+jVo
         AvDdUS2cKtMTaHfsY6UYJqhz1hrciYl8HV0QwKX3O7KESpVysxFcz+1nBzSE/lNCfTJx
         geSlCx7HIud8quYMR48CKQkQGHYSa6PbUYRk0AxUVKqAdxqVsgA8aCRq7vPyNHi5K4vE
         TrQaMak1VIS1jA0Woa4yYHZ9NkefZABO3oIqT04YBsHDAIIQK8sI4dpQacb4CAHc13jS
         0TXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635233; x=1798240033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
        b=MZ//AmvKUwFxOjlc4pf1bP7tKarc2TcnCdnImxpiKl09moZ0SCfWsQs5YG+xcDkS+J
         L1jnd/wGJGz9Z0846hgD2e+cuAWejJil6M+/CVH/eBAfGAxiX+5uQqkUYg0nG6Pz4F/0
         52fP6EmdReJKCcqjOGeXcj/p6KjuzHZUeifcFgxEdhRYDe7B4OCS4Wcer1eVqfdSQIzT
         k8D4nlNOZ2hwaqVp/c+XieT/cg914nbnbA1wo8tql1Itel5FKO+kDJBCCpYpXOvqcsoX
         KeMODufARPEFVS7pN6p4Yy7vXLIoxgyRG2HUM/HQtBWB0+12WRuf2mp+TVqyDJqlRpgX
         9y5w==
X-Forwarded-Encrypted: i=1; AL+hErGnbQA2+ovVCOnUmkZT5cieN4Q0Kt2PXvIBhRaDoHfX5KJ2pHDw84uZ0d+KSwGR+ulpdak=@lists.linux.dev
X-Gm-Message-State: AB4q+uHQjibiew/BorGtgfG/cZ1FrNDWuW5cxUcZyo4PKJ+4rYs3wbDP
	6wOnLTcH+mX6yZoBAagXgzlMFan9eN2Ja2dIoU9GLA1+aIE2Nl/ln4MtsC/crvpApok3bjvWZe5
	u8Kh9k+smJgfDZUezx2dkPyVBibqtIXREvYYBc/TJRomJcxGRGXpZI/A=
X-Gm-Gg: AZFdTZdYlTf6FnCwQsk0uuDB0/CzsT0RHRK6nfr/fnXmpxhFw5FNGz8tScvjoSp5mna
	HOxw5wwmbFyb//6YvkGoMr3FJ+ZmoTgAbmBk8tc5aPWJBkjubFcQ2D3yQlmzOloELuI8XG5nExQ
	1VKUgGxchNRPp//7izlAWmRz89cN0jyypKSUE8Lz/ZUaT9G9DIT3CFmk0hf0RxetYWrY8p2b7ag
	AHKdfDmMZV+S5mkKl/kRSQl17tdKqy2/8asWvPDLgnC+AQ8tcmJk7nzU61weRNOyvBJ8fgcMOTY
	DBKfswqzIf0iAu0WUtw1Xl4VxUN6R8hPlOuOMgw2q8ejziSLOz5NT0vgltt5FEjt+J+US17HISt
	b4DD51Aqx5Zp2+nkLbvaoZZc9gmT5DftC+RagpxzxvERrPac2WWBDcoOAtICPNASIziKohlMN7g
	jOtgqktUD93atuHNfgAmgT+4V6aqj56OuO9jJQOi3yJRZwfafu+ZT5Kz1wtMucNU5a2Yll0ibq
X-Received: by 2002:a05:620a:3712:b0:94c:b0f5:7aa8 with SMTP id af79cd13be357-951dcc06a6fmr12208385a.33.1797635232596;
        Fri, 18 Dec 2026 15:07:12 -0800 (PST)
X-Received: by 2002:a05:620a:3712:b0:94c:b0f5:7aa8 with SMTP id af79cd13be357-951dcc06a6fmr12197185a.33.1797635231929;
        Fri, 18 Dec 2026 15:07:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:10 +0200
Subject: [PATCH v16 26/70] pmdomain: qcom: cpr-common: keep the fused
 voltage before rounding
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
Message-Id: <20261219-cpr3-gfx-v16-26-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2735;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AI5rgSC1F9rlQRClmh0Fk89lsi1NeOSiPw8ECAaKWRg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwrvVUPvV12kD6tAeE+413XvGKswrwTktJdu
 GeiSbpYGzqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KwAKCRCLPIo+Aiko
 1VolB/9vnXn9fn19OqMPBZ5FAsplkcrBWpa5wnG31p4GpVvWPKYJn463n7xoJkpmmsHZ7KXjnaY
 IXmXMr+k+7auTZ8ReGPtOuzYKgwjkDZvnLcL7wLpGsEr5Rd+Mocj1wzZ16OPfo3Fy4Q6pxJOTxR
 leraecFjnSawro5kpWnzfBfot5wfelJWSdkTtlCeGGD7H78pTe3QrzrD5uEaGB0JNZ7tp4Q9ncH
 WSSW5pdwZpZZdnBikTW4bs1+JMsiLcLNLswcL7UbNMHhP1W6JvUeHR82SpRi5mTgctl19NVAh8Z
 O02c/wmN0u6ERMS7Gb+dbRp8gh1B+Ckfzq1opphwatBANUYy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: eLBVZoD3tQujOjXI4u7meXdfBwA9mJ8K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7ASnOjyPzLqf
 5YvPi+6Ct8KSg5funbw/+VxGj5qfGJTKjH6/tadbw1hsy1oAL81fUNCVqNThMqF6C3tbGVCnWxk
 Z4sSYNb/cku9QDUG12HOsnZKNG5AQYJ8kLyLLyHV+S78FTzLUtKYCzHnvdnLAj4b2Nr23qAJf2O
 fzVEeMRtk3Q6XGZ+6fSoXbf0ejdZNwubBlmN+3CiMW6i+njEvVAvqYntH+mTPmpWaj/b5eljtAy
 kxHrmPO10aZjz2HXFoQz0pReZn/qM2YwsD5MkOA1YxtEk6tnYSc1j5yhIREpWM5jBOAcgGTMG5r
 fjW/2oSpfHJ13xVrdvm4c0u9EHgcHrgBorjQo8rd4kL05zgfe9GAsxWf5JEdSdzgXwQzIlk1qON
 gbYr+e0zeltyjvkqlJkBWTbE0u51Bh8q4T7xD0N+/u7nmocQK6aUaqoqBZHlLqo7dzM/ottlKgG
 g48H3JL8qnGmpzteRkA==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25bca1 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=BQIq1DfzP39NVpN6XFsA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: eLBVZoD3tQujOjXI4u7meXdfBwA9mJ8K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxmMNqC/fWFnr
 KVf02K6PkgY6EPwIGXBEiSnu3zkRyKShVMZgJMImdqzFOWjIv1kZAaybkDXz/9luj+lB8ktlF7h
 pcBYW5g/oHlO70sE2CvjpXHq8JpWw4w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The vendor CPR drivers interpolate the open-loop voltage of each corner
between the fused voltages as read, and only round the result to a
regulator step and clamp it to the corner's limits. cpr-common rounds
and clamps the fused voltages first, so interpolated corners can end up
a step higher than the vendor driver would put them.

Keep the fused value, with its fixed adjustment, in fused_uV next to the
rounded and clamped uV, for the drivers that interpolate.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 10 +++++-----
 drivers/pmdomain/qcom/cpr-common.h |  2 ++
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 59831c56abaf..ab29aec1b1e1 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int adj, int step_volt, const char *init_v_efuse,
+			    int adj, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -68,9 +68,7 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	uV = ref_uV + steps * step_size_uV;
 
 	/* Apply open-loop fixed adjustments to fused values */
-	uV += adj;
-
-	return DIV_ROUND_UP(uV, step_volt) * step_volt;
+	return uV + adj;
 }
 
 const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
@@ -130,7 +128,7 @@ int cpr_populate_fuse_common(struct device *dev,
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
 			      fdata->ref_uV, fdata->volt_oloop_adjust,
-			      step_volt, cpr_fuse->init_voltage, dev);
+			      cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
@@ -144,6 +142,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	fuse_corner->min_uV = fdata->min_uV;
 	fuse_corner->max_uV = fdata->max_uV;
+	fuse_corner->fused_uV = uV;
+	uV = roundup(uV, step_volt);
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index c512ec4aacee..1f4268b8baf6 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -43,6 +43,8 @@ struct fuse_corner {
 	int min_uV;
 	int max_uV;
 	int uV;
+	/* fused open-loop voltage before rounding and clamping */
+	int fused_uV;
 	int quot;
 	int step_quot;
 	const struct reg_sequence *accs;

-- 
2.47.3

