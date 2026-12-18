Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635149;
	b=WzmRmaWFo7Hu4F0ymo1lMNIg4sXlNwqskDCAixw09on69I0AieWkxB6KG0VAvuZzadUK
	 qx4sa4ltj+ACMONHN/3KTTtFaOtiDmL9iL72hGk3+bMncOms2TBUs+fvMYabShNRFjjkX
	 RZ63eE/NZwzRpSZ+Nchpyg2uEpLuSdeAvCiYt2xB++3uVVm4wSiDT4VJRY64vwAf268zp
	 dSdUgDHHXEql+VlWBfwX3Kxd+WfyjTY9wW3Gu/NGQwQu337UDU+205KMKL+ySqN2Iw8J5
	 7ZgIWy28zjpxqbHZ2tOpDojMPlmcuvbV1BWNkWQ2em1TaODK9L6yzN9v5mB0LqR7Oyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
	b=4OC6TZ4svQsy3briabIdkmSGhzcZ8t3r8GMPcnQfrP8OOk/796A1FXPjnZLRDcD/DJ9M
	 ssqYRpnw2QV8IgkdjZGt6ZupUUjEWsfXuNVxZo1w2RyxxmtK22Lr2+u+Bu6dnL5WyP7RI
	 NZfOjQ7w2A0ytKdV5Ys+Wlwqk8E2ETun5DKiBD46kxYw3bY31q1f6xAGEihSO6yEC1vWc
	 YhkcboTvXKUaavOgp93mA4nWFKQIvCIqwrk1fLdjaOLt3/85g3Nqi1DW8JSHeLXz7FKPF
	 l223Edyl/x2LnyhX6rJ7RYAre+NqFbIQslMS8d5q9IByNHm47Idw8DNNIS8gy9slKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W9erP6i+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378C7606A33B
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 378C7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W9erP6i+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQmNi332314
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=; b=PvVEDudcfBP41Bpt
	Zb2P+/odaWhR/F1pJf73O5WYefBmqG8DFtyZyL7uxvkIGL6CcpVfwSz65bSEc5IW
	SW8LnkeQf5AMD1RHVmyeREtauchnOBWszMa1qA1nYCLv8+jn/FwxdKNjrO0q3DSi
	qYYBdqmTdLzilSNRbtVQjJZ0QZL7z2ZuOiBO0E0AvfHB6yzEzRdEXFAMsCJwFBvk
	AK4ULT2tsazaQp+Xs301uifTwD7jeupKkTTeuA+5Oz7uvifFJm1G+5CDfOaiSkPR
	J0mrElgjzO0MeGM5hD6dUIc5bbGqbaVMVbO/ofe6aqQna2QHBFJc5stWwc4zcv1r
	pHxpxA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrfu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:05:48 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99082f450bfso1552435241.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635147; x=1798239947; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=W9erP6i+fJ4SHQ5nK/WAAiYWj9i3y7J/fV1SWoV6atj9CjyQ7/A72UISd4wWl/gITv
         7L7T7XIahPQiIalW1Av48iDiy3qc/mmoPyTtKLLAofcVliWtT6h3EAjpP14+JAlEqLnr
         1a71cjpffOfthtp+p0doXVr4Ev2nBIHWEM6VHjf7vtYuhiA1ggUD6cKw4IQ7suYPjbo8
         CQGKkYQ5DJ7an7NdR2q1xoAtrPHnsz+w9j6Cb48ZU9ta5D9lu8ESUWqs5kro+4JRwZ0E
         9Vvz1tlvIvLu4+forhgHtGK+UxNmCu89onOFPONaFaBN7Ysig4HsZdDYPgsCK3Wds/db
         qDfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635147; x=1798239947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=soc7coyIaz8/y4obl/T0eh561qjmTMopS9x1pvHQhpXk+QvvcboTJrW8oMWtaAC7Cd
         kgFNRW26EdWp5UqrCv5rXIUBxDDKc4RCbzNkd3aJTQ/AlBkq9sF1NBkHok15+6VoEMl6
         bowMo7eJY2Y+NmqDDrcdQ6yJoyoK+tlRHgjvJZhyCZKgQPqwfKLAvzEvHUz5YA4q3RHd
         u4cIX/NzpTnqdI76mRPl2UQEQrG7yvN4X2rpy2n/G8ZBd7ptGice8iDUsE0n8Abj0hkn
         ckL5H35LQrUWzJ3ruPGh13PScnYRi7JP4KTXhp4zaOiqn1avmt6PC1zd1KP20UvurKRl
         6mZA==
X-Forwarded-Encrypted: i=1; AL+hErFOyYr1e7M6HdYVSWK6wUthQyrJln2iR+pm3dgfYgyMcm7kOWvbnK+VE4wd6HnpPVvdJT4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHTSdC5/z0ut9vwnEegNM59pKpL0GUgItN6EFz99+T5Z+ciBgN
	4rctKcqG4IwlNIQjj9E/Cn2e/NWgSNir/Uf3mNmbGu99mGT2RXV5bIuwFYPVZf9WBYWdwJoVoNX
	jOja/qF7+xavq9q/ueEYpWU9yj8L1am4S+7r6L1wNkhi36kWBGlpMrAA=
X-Gm-Gg: AZFdTZct1YohsWjgVq35xYqP7g2TbUjo2+37xGlvAB7kYuULQPJoRVk6a4Lc0drWBBu
	1Kz/mUWcBGjLhmOcx3txJcgTQzLZZvubETO7OYxlb2WfRBniiZsH12gVCbBq3imZ9VMpZmGqbX4
	Ces2vsi/mAM/isdn5bcNbekW933EK4H5QUeyCURin16/rsqzWj8n8NnYm0kYEfCrKfXbuhrO2Kl
	RO8qEXfSaJTj/66nf8T7fOgzfbu7b+kSItpHcMZMQNxh5GsOD8NVd/y+348hw/AYe7+eRFoCHwn
	X1TtqnLElgri267IsHV1vRxgGPTdWPtmAwl6fgd43pLPUAou2rrCvJDzY21oc6JsNYRBRDTDbc7
	H6ArrC/YRNzNOiIOyNcbAYBNHsQzWso7UQ4PkqCOn3O66YVJCq3eP/56RdFcv1hQbopfqVYSEOP
	jhQ3nBodC4O83wdGEtrLdJRw1Y7FCZFkRTsv8qV5d9ESwDM0DyQr3F/XXQkqYBWyAXVtCqw5da
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69886137.20.1797635147534;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69824137.20.1797635147040;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:45 +0200
Subject: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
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
Message-Id: <20261219-cpr3-gfx-v16-1-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1431;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oFtuHONseb+vHmrkAFdIPbuEjp3kM+17AGiNZ4TieN8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwdv7lmip+1HMHlyQTum4qAqEYPQMZDSWGYt
 +gs8CtuFjGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HQAKCRCLPIo+Aiko
 1Z8iCACWB91PYFTDKlyeWXMOn6eIIhqR3AWScaepMWJK+88hyqD/mc00Ibod/XB5HemOKwfP/C3
 w47R7zM/O/NQv/IJXhIX5Z5JphFEiDkb0mlrD6sOr0gADM2Wf6wskFXTDDoRKb01muYMwDZiCaL
 gZuB9VLyrDtI8gk6e+2jUslryNyve/I/JmystRH7vaIySL1VpJpkBunK817q1T5CnEqyPI6TrsM
 VlUFufLJ4xC4RXACJpxRYXiQ5EAZWp0DizquLwNY1PQnyiOmqVBligSEXlrRPSZ2saWgz8EzR3o
 Lmq0UrueK5ZcEOXWq2huE8Itr0uZpxuLjH/ecR8bKBgSlMsC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: jecO-FXo18kqE65bbX2-qmPh_TxiJ2MK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzKq7ZPZ80nD6
 q/5YsFkNr21y4F7bdNaxhpvjzuv6sPzDtfTZReoCDFJkuEi1X288RbwPRwJrvjY/iw7ti5G+GvH
 iwy7h1J/Jh+AIRZZlArV6bBGqeh4Gtg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+ntlFBE1+NNf
 /jWRMiRAHh58PL6MhcNlAcKS3FukyZCYRmlf2RNBio9nISrpFCgNyukqTuNixLMVLLtNUiY7qVm
 ItZCkn4O2Hc7uTRbt5wBVqRIe1FhKXoiJnOKpOUNIZokkyU27gk8RfVIvMpbTr+TEe5kwJ6xxvs
 C4epJfH6peAwn2G/7/oEcn1OMbcdB+Ki3TqQFC4mJn+znIlJyz/pjOnwK0wxu6YdnYz35SCH456
 vgfg+2oNuIMr3MHQkMlY+y95X4WPFyw9sKJQn6jud8Tc+9qCyyBiSqj4Ekwj47vrD2zsE3E/Xjn
 FyDJxbzbSjkB44yw8hMkR//2AVJbG8BCG7J1WQYPrrCfw4dspJFqXMTdigQPb9FRvjRUZG3na3g
 E6YJrD3J6fAQLPsKfiScBai5yo+w0j2DJboyla9s6+NPmlQ0vwNl+qOwq8CfbTb6i+lWKvi68T6
 1MMd5FK51iZveUOaH8Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc4c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=lTDu8XOu4M1d4wXkRaEA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: jecO-FXo18kqE65bbX2-qmPh_TxiJ2MK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
returns an error with the core clocks and regulators still on. The
runtime PM core then considers the GPU suspended and never calls the
suspend callback, so they stay on for good.

Undo msm_gpu_pm_resume() on these errors.

Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..647628cc772e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1412,16 +1412,23 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 		DRM_ERROR("%s: timeout waiting for RBCCU GDSC enable: %X\n",
 			gpu->name,
 			gpu_read(gpu, REG_A5XX_GPMU_RBCCU_PWR_CLK_STATUS));
-		return ret;
+		goto err_suspend;
 	}
 
 	/* Turn on the SP domain */
 	gpu_write(gpu, REG_A5XX_GPMU_SP_POWER_CNTL, 0x778000);
 	ret = spin_usecs(gpu, 20, REG_A5XX_GPMU_SP_PWR_CLK_STATUS,
 		(1 << 20), (1 << 20));
-	if (ret)
+	if (ret) {
 		DRM_ERROR("%s: timeout waiting for SP GDSC enable\n",
 			gpu->name);
+		goto err_suspend;
+	}
+
+	return 0;
+
+err_suspend:
+	msm_gpu_pm_suspend(gpu);
 
 	return ret;
 }

-- 
2.47.3

