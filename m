Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635219;
	b=l+SjGMHT5+qsWfvkM0R3KHtTJ9jT3MFgXI3NkKlN9ah83VnS9Bfw5vF2QFtjmS89GRSl
	 6UaQ24wajM0mOKhQpIUtm/KcdyoIdIWD9yJXqdk0Nyqxsj1ExyasyZdbGbePiZbsMgGC1
	 rapeB1QBCkOaFkOs/kuh85ixwt6TUv63slmkoDghQvbwEvtFJy4+abdJnNYnm5Zux0fCo
	 Tptopuukj34ujgk/kG8puSIe9Y8kgfe7jrVNoEBa/rTGxpbZE7yS2+tgBqwM9imMc5unD
	 pnWsV+ZUcH6D/JirbwILmue2AbdtIboiYcJHnhm7GJo4xtc4sp6LrZpqQZTFcapy2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
	b=5V+ws5k/KGd4mOhvgQVMdPwx89Olp0PgVyIiR8//xDZAWuS+NS7w72WK4MTdnk4el3s6
	 ohYfgDprovtDV2GbfmZdLY+saAibmT3qg+JUkLSu4NUI0IBzK2HgLRgNsqyYgmtwI+5VQ
	 ptGhDPqkPgK0lRB4XeHwRuV9wKeSTUohiLQQ1nu1xVYyXDneAZP3WotUKC2FIVoGdL7cT
	 0W/MlZrB+IBQeiNuSvZpTnLR5jNglAbpWVHWOIshbX5NT/DylNB4qSqsq/1mCh9Tu/TDJ
	 vdsoWYZcTHgVH/IRVgHFQRR3WAvIg8y64kox1aSdjF4mXJnZ5JJcT+jIk4JQgf0ANAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SK4Gr5Fl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B168606A33A
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B168606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SK4Gr5Fl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQbQ5665616
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=; b=XeXtxLIDwX5TpohL
	E+KfdbzoExwgekyjMO4tFudfw1DBSaPMhe3FB0sRGv+o4If9Im4lnnBBC/9GZKXL
	jKdzCPU2o6Nxwfcf+zf4HOAK7XHerVoDkgzy5wO9OX1eUIWD8WNwEro+HTDhUPid
	PXQK6WKt2GQDOOwHdhxoAgd2tcIq4kSFNACV4Yz4G9BPZCI9KIMJaTshC9rMU8lC
	SLkcWBFiUjRQtgSQN17M4w/VRW3kV2K7nHSEtGc3NNYcUZHfMjZ0JcaJsGOL0qsl
	1qDRwmj1yvaJYmNAwSMWS7lHycbYc6TNBgdHsSoLTFsQx3dm899prK0Qr7QftU+w
	4BojjQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6sv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so434514185a.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635217; x=1798240017; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=SK4Gr5FlJf6n6Y+ZhMWVJUnUG4VLiGwiwSopaT3kcnDa2T+MrmUeontFbt72JGzVHe
         r8pCL25paF3Eo6ZxLu33Z41r8aQc7m2PeGJXD0iM20sjvJwU8RIZu2+iaKzbnPYaiQPy
         BgnlAAD/yfa/BOqw0F/fT7CjyTVuO339NeOpt1R61sz0Ig6hOV5xTPQYaqddljmqb1Sa
         87sys+pzkGY7t7BOEPLA3e2CVaQsmSPJ+WTpgXB2AQ43BA2rR6gdeFOywb6pv29KWf2+
         ElhKxvVYTH2UEhx1AuJM9HKM8TKl10YTpIj7lzS3KCqeW0YmBZPiY+sx0PKzeA7ZEJuA
         aF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635217; x=1798240017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=xhwJ4Stx0+vgjNchLWb8+i6TWyO9bF1v4K0orXb0IJ2OUcgedakQpQaW1ggftkW1hD
         KZ994l89S5zOjD0nwJnwpl/FGEE1xx9MS722ghhiYtjMbM1cAwO/tC3m1B+9DTegh59H
         1z0b60Tld0EGlqs93GmPrMId0PKt0KH7yzIj+CWVAvkSL7g6bIBu1EloX+s2UjmSSv3t
         6AkVSIN70ppBaOHbmC1jRKURnHT0rYnFAvmuKGd/0PAcyyswP6NJmUJdkyQUsKbyyChw
         zw0Yow/uBndXLzZQJH9dN3y/2TzrrSU5mZjcM0fb7hk4j2+8UVvHqwrSYT5Rz6arggxI
         jIwQ==
X-Forwarded-Encrypted: i=1; AL+hErHbwtSt5Qnr7llJUDUleqqcBpHq4ozb4USWddEUQ47SH37hFXGEGmhY/NRLwnHkapq/F/Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uGXn5MDyEbzU4BhGs8vzaTOrCmhATIvsjHtTqvR0NUWOEIxzmtC
	ZsrqayotMlMYhAX0CrFuR16U9b47cOUTuzGacnszeWsS18V60Qp4PCxlMOkRIowRvBpNjc3DFN5
	8okBh1T6VKf3dvrIg7ESYwdUIujqlpKsiUYqTroAhiLeRtTWxa2+Tc6g=
X-Gm-Gg: AZFdTZcV/R9psgBcDrSp6aXNcIjz4g1t4I5kFHU/qJsFEkCJueM6n42+pt8DqkP4T6W
	fk5Nhmo0TFZghoK4EWROosPQlSDfNkUcZBMoPdzKYpQCElOvKI7ffhTajIZXNLkL36vQqP/QDe4
	5nYNolSYaZtrPX7nY4I+f6BdVdd8oOmYcUBRw+oYl0mHGUKHX5BQvUnGi8rcar3fg3kqV5A2tSc
	O9HV8K/8HkG5Db6AipDyTlbi2aAHrle24FesGjavz3VbWrnDKkRbaUj0tXMYqBdRN50+0Bfv5I2
	qG2y88U48ybbw5zap9K+DvI5rZ3tML5V2dBR6vkXASY2qzaMN5q/4yol92ZFH9tGba+rx52y9DH
	8TqrU2g/2NfcPWApl2ObqBCYLlblkdzZLv87j8TtrrcMqenHpTj181i4vACgph+nG9zGzd17SIG
	Fcl4lStXNTOsc8TDU1lVxifusVY3G/E+37rRFD/rsaD+094QCPO813zorivGVrB9F3QGhioq+c
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6784585a.60.1797635216792;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6779485a.60.1797635216305;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:04 +0200
Subject: [PATCH v16 20/70] pmdomain: qcom: cpr-common: Add support for flat
 fuse adjustment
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
Message-Id: <20261219-cpr3-gfx-v16-20-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MX4wbn2s+2EqLGIgkylKNo/6xsB5BRCbG5oVQWdsAgg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwomrQBbPdoJF8f6CJNeMXHV1Qo1lJjdG3mB
 GTH/jJfY1eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KAAKCRCLPIo+Aiko
 1eNSCACiGNAV4eVkbtoty1biKys5op/1ojhc6ScJaX5mGiuUcfZCpkH3wSEc6lqW+unMTJYbLMG
 PEJlkqqlaShrwTxPni1JxoQokXtFBIoraFZcKkM23P1NSELDu+c3v4+FLLq0Tpwq+PgvPNbapec
 46TGCcMsCnkC7zokOdTL7riFwnR7r6gjJwMYpYhFCzb8h+GW2IfXq+zOAPVo3b/RbREfhxxSOsX
 C/5r59G8jNHbLyD8CYBILR+nEGPsN6+bpFbhiyKoviEppcIbjr0N1WKWYIQjk9IHvmxyfaG242n
 F8TIf8koIfmGTNoS/Mp9RE30fy008BlPFcgYCMWP9tlQjG1E
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc91 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=tVI0ZWmoAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=XbtVAuadWsDt54RRKHMA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXw9KLQIQrLcU9
 W4PpTIK5wvRMvOkxOyj67/wl0lLOTRhXAe8LChiRaWK8Wty3r7vpeYKU09x+H+8I0q1RJCSFaEt
 AJiFmhF40EW4jWMpsGuoU+7EJtbj5UvXi9APLwhmBLu/snNUlnsUTWWO4ceM3r8eaaDnmThlJkJ
 zl7z4UN7aUM4wylWUICBjqHG7xT9E/Eu34MZhR2uQFKAOvgm4jy2n4w3dhqQWJKc05S+HPPp5+k
 depB0aI7UahVN7GsviCQnujXxAg7fNVFviyTEEsPkJJq4MZF//w9mUw6wMY6xAPUSwQuE62jDsD
 FG+gdV4c+SRKQVqecrXE4dGh8oLsE8CJPKGDjE1JupQZ21PPgjGTBHRDu8HeroHEXVLAwNtrk2v
 4a/NvOSmNsu7np+pBusF0TNVIveocdKnPJhndc3kTQ+ToWBmXrE3xM7IHGB7i6Y09BjmRKSIcO+
 t09vNX9YcUpoG+l1s4A==
X-Proofpoint-ORIG-GUID: Un8WnDWPNvB0s-K7qP0T1m5eLdwhpM4f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwFv58cS/nD/7
 xeGUZc5mQY4TfMCabRnPpN80qBCrWzdt/trAFzLj7QI4ajVuIVuOK519xPBSACKVscc2WhG4RMB
 REjNiPEn9jIfXTToO542WUKwGpM4Dw0=
X-Proofpoint-GUID: Un8WnDWPNvB0s-K7qP0T1m5eLdwhpM4f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

CPR3 makes use of post-calculation flat value adjustments. Add the
necessary bits to the common functions to support it.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: separate this patch out of a bigger one]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 9 ++++++---
 drivers/pmdomain/qcom/cpr-common.h | 1 +
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index d10cfc8cf56f..f388263bfb55 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int step_volt, const char *init_v_efuse,
+			    int adj, int step_volt, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -67,6 +67,9 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 
 	uV = ref_uV + steps * step_size_uV;
 
+	/* Apply open-loop fixed adjustments to fused values */
+	uV += adj;
+
 	return DIV_ROUND_UP(uV, step_volt) * step_volt;
 }
 
@@ -119,8 +122,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
-			      fdata->ref_uV, step_volt,
-			      cpr_fuse->init_voltage, dev);
+			      fdata->ref_uV, fdata->volt_oloop_adjust,
+			      step_volt, cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 5cdfc6e80336..f3a297860c2c 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -22,6 +22,7 @@ struct fuse_corner_data {
 	int ref_uV;
 	int max_uV;
 	int min_uV;
+	int volt_oloop_adjust;
 	int max_volt_scale;
 	int max_quot_scale;
 	/* fuse quot */

-- 
2.47.3

