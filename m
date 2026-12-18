Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635250;
	b=AO16RRCOJCVkqm3x7O+Z5vaKqzpZcUlKr5GXIkHtuQ6Gg+7DDejLH7Hlc0E2kcaUmkOs
	 kYjoRxw41SmbcbTobdcRgKdjVv20XWqwdnRP91HkLDxzvyPV1206YkPGkCRY0tdAhp6oB
	 GTEFFZHr9IAlrJ6SOW3BYjpCIhtTgB2p3dlxX4+0jEksoC/7wUTNxJAuRkrg4o0+qpVJp
	 1GQTm2Dem+dQNs7ASv0bUX1YRKVtqCCoALho1dnclJ+Fi7zZi1pAf/FksVLH5EeQYKJgl
	 viXHJ7bln3huAqcSBcO1M/KMyMrI978bFc/rwEbHNMm+NDSBj9yddn/KRmzNkYjBCwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=;
	b=jr98th/JSo8jxHwm/+TD1aBwZXbMKY65Vt/X6+I9+nMBZSKoFUfPqbHCMc3TkJliGO63
	 QO7b19/zZZ0S17J1jNaomZAn7GT41ltFL/Or52T8YdW54kr8r6fyieg9Yqqhkov2kwoCc
	 hDoWBRHTn3Pj1T/ioH/eRb/kuI7n5SAl5oTkzNB5779MKcnN8uSWaEHULW6vp5Ts6NY8d
	 JO4Yxy4hf1thd0mdZR/VTKfbYnKYll8fgS+oj8a4euCwDKQmZl0Loh5D8iCSLVv2UfvS1
	 7KMFQbhupi5Gk8CnC/r4HPdKsfB2XAsnxrJwNxN84Ho2S3BKgyX6epKZyI26ZjR3sDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jiOIcsKg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yy3F6e4M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63279606A33E
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63279606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jiOIcsKg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yy3F6e4M
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQYVC331607
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=; b=jiOIcsKgkGnJhBDQ
	lBJgu6825uWmB0BGLjEoJiKfugB9j1xZotxG4ijhCEFX4BqvfMpiFo6ePzh49OLc
	MN6kmwg7IIUcjRTKTBMQUM/UkUOyOrH2J6YqLYhS5/wkR3n+DDgOLYLVD3iBsJ4L
	RqbWgOSeHHjJSJmHoYcRJe9cjV9vDgiGrtWD/fW6C/9pSauqx8d9ArClN47IDgf0
	rLdBDtPb3bqxY/Pmqj5xfW0Q9OCFPXhbRqIJwjlAeE52A5FG7sAqvfdeq1BbtKgd
	is9GFDtNHx8lNfw4xEMwPwB9VLuA8whwGQVqNdgNLrvWf8o/g0s7kEHpF6Jc8c5t
	TVbbHw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbru6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so551316485a.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635245; x=1798240045; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=;
        b=Yy3F6e4MUf+s4J9JfqVXGBjbHbotr7VrX1KEhchTjUy2H3LPpH+zZSAecdKUYgHni6
         x0X0bMMfx2Q1WTsWSAuKKtJc9s60nuI0ayeVCSIvUzCOzgQ4gutRAz2uxFNuqgBh+biS
         GASyUpgfSbO5naD7juN1QOGv/DCTXh0vXIkbOmXgixe1bRmxuk1AHv/IWBwQ59pqJ+Nz
         Dffaai/V1jOreM/qpK5sI7Mbb4DZyiqPIUJTYJxwszOq18/HIt9AHo9uKat7qf1cdWwB
         RqxhHf8WdThdQqBTOT8LZjZsi62wDdAKWsf0a4sXSd2BOBw737pzWXPTgGXaNIIR+rK4
         +3qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635245; x=1798240045;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJmbrGgV8bH8YxlGZGWyi0iJ28F3kUeRdZ5Cn8jQt7Y=;
        b=o74T1mpX6WT26Qylhovxd1HBfxgXc1EI7OQWAOU09oPN13DjCvjrYmY58BlmXEvvHq
         4N+FRDJtLw9j/j+cbcbKe4x2Fx3dJgCh/2vGCkKWKRm8+7Zo0N4yVhDaU8+TeuNHKZid
         VD+VzmZpdghew9Kjb/dJ2sSqJvrZaLMeyWVOQpRQJhGHdufqbiQwEBoG8zAkmfPq16OR
         WqzhI+im94vfQHnr/XyDYefYEFVTtK+1i9g7hj43IxErlY6PKCu5tC30CL8pW0VdsrE4
         y8/xejQ6BP8QEuyn+IJxU8AjXGoRwWvuYrjRAJ0YcZGwE+or87kl1y1a5agZnY5h6PK3
         tohA==
X-Forwarded-Encrypted: i=1; AL+hErGemubysOm+mhqy2T0BEh2uIBVykExi8fOl+kOZxNmlUmk5z36npufcj6KYVsC3JopAA/4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEvTVn1ieyITZ3VHosKhTIplk5zgEJbNb3+SJ2eNSRef1sv7NQ2
	Iivry3nFb9GBsEmkbKjzlWlM+f4mU127im/1jzmGBBbFHTmtfyIryHsZN9xa5i2T4bEti4sYy+K
	Cmh1plhGrhCsMkj7XsseT22VWGfvz+AMvtXZSmlufTpF6ECdPAPGlnfY=
X-Gm-Gg: AZFdTZcO7J6LuuwAj8J33yadtyjoGTf7Ix9rX9nyRWsACVUVEpUZ5g2GkviKmk1U7Ns
	0jE6SDrcqb/YcVpPk95wBJoP4XOjvIW+5OgkGAz0zcf/k/+rZwGjYYhYZ3sIfeir5r1plLgwFns
	ckiuK3Wr9DRYtPETN4vG3gF+WydhuNvebMpxUnKbm+hUakGxUUiPWACGj8W0HmxjjS2eAPUnB6K
	H/tzqT9Xsiz/LP+WVpBLX/sGzLgv+hPoUm7y74P7o6jUiXcTp9Ao9gZ8uOGyplmJ2atusEGw2yc
	Y0/H/Ag0SBgsvtJV8oHlTHDSpRYvcd4wj5rWDBStu5soSO3bbpkcAwpwxeasob/MG1U5kQdxsfk
	AgwNbRQtWYoJ0rwBMUef2Lqy501CIgMjlgdbqed11M+Oz41T332PAuZuVeSF8kCjjSayfrFsesX
	2uUbO8IJ0vjt+8Wd6klauEMS5K0Dp+IOl0G/miFWMcQo5CuxjoGGNxeGwLC4oGTCcwlJnRldTY
X-Received: by 2002:a05:620a:4550:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-951dc72b485mr11331685a.26.1797635244679;
        Fri, 18 Dec 2026 15:07:24 -0800 (PST)
X-Received: by 2002:a05:620a:4550:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-951dc72b485mr11323885a.26.1797635244055;
        Fri, 18 Dec 2026 15:07:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:14 +0200
Subject: [PATCH v16 30/70] pmdomain: qcom: cpr-common: add the corner
 threshold restriction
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
Message-Id: <20261219-cpr3-gfx-v16-30-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2180;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=pSq13Snovegijqn3/GbVqTnoHKkcMbRgSTb27uJFNZk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwuD2eiU0ipmVLrXsxRmsc51/pjD2Cx3VV+V
 oiW+smWJ3KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LgAKCRCLPIo+Aiko
 1ZahB/9BMeyysOVQxxvMYE5bS+5+JRZIPB9uRwDFWbjWp/4S1IEjnFjknK1rKlRdYON5EWJeuSE
 mpzqdrIfy2Hz2V1birvj7MllKw71oT2vkmSuo67yPlzZpnd+KmLo5qXpxEY9/COIXYPCGVNCTyi
 pS4kSWykrj8TgpM+eGnIMmFe0V8PE/dvSh3oFIJ5RvvpDNH0hrVjUqER9cl0pB6j0M/J+f83cA5
 rxp1o9Q168eUSX7uFB0/blJHwvzE2BfG62zihroMqOBVH+x7zy0olx5/+w3Eydb4Q36gVjFC/FX
 Z/8qDQHuQmT0aKLy41pNwLWWVDbgm0WBB1gC82J0dhbj+nNY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: wJwee-O3S5EOPxr3ZYweKcrDENKe_X3J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxGjxtJ3vr2bv
 a/Gko9g8VSmMvl7sSIZ7kgtZye+LDzEbKt2dp4Lak8XQ1JECWXAqq+Uwf1LCdse9/xqg/vQFlDI
 vu8NvloObyxu3/3WWv1MV2LX6CmSrZ0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4RB6CwXffc6V
 PT744kbqRlPEIcNiwPOEEfNspyTnrbbkPcLnixHKND+cHvolgvM+r8KAg9u+xb8BYEhN5/9MVya
 rO5xtL6rkGgadFXF+ZhBc74pYZlP3/onh9fStRj16i1CTWuh9vfRTf4c3hRD1eHOTh7UGBXJ+Cv
 wh5wcZluIQ1HinVzcCrMKmOC80SNL72mc7puSfmdItZltv4M1s1IIu03ST6vxVDH3trGMOEJVCc
 FpK8H9uU8fKZYmcaR1eB09xnoWGnukTUkAxlNKMk8NbLx9+4GbZh5+hEEA6QA+dHfG5H3XLWKdU
 DiQAzd32Q4Oq3nOaI+VQu1bC70/S2h+17IvI3d+qCY1ShGBlgUQfEidyRbg8r//RYzykSN9UKTh
 YWK3DloV7IbUtabMOdDzydqDnyl1kmIXct4+r4JWfbhMqgywTN7my+/ACNN4NxQPRm1+8oQYqjz
 in4PRL85vYOa2TrLe5Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bcad cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=i4JxwNjBNGTLWFtv6fsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: wJwee-O3S5EOPxr3ZYweKcrDENKe_X3J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

The vendor drivers keep each corner's voltage range on one side of the
APM and mem-acc thresholds: a corner running at or above a threshold
gets its floor raised to it, less the hysteresis, and one below it gets
its ceiling a step under it. The CPRh and the GFX CPR3 drivers that
follow both need this.

Add the helper to cpr-common.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 17 +++++++++++++++++
 drivers/pmdomain/qcom/cpr-common.h |  2 ++
 2 files changed, 19 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 7a44cd6ee00a..d028dadabef7 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -396,6 +396,23 @@ int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 }
 EXPORT_SYMBOL_GPL(cpr_check_vreg_constraints);
 
+void cpr_restrict_corner(struct corner *corner, int threshold, int hysteresis,
+			 int step)
+{
+	if (threshold > corner->min_uV && threshold <= corner->max_uV) {
+		if (corner->uV >= threshold) {
+			corner->min_uV = max(corner->min_uV,
+					     threshold - hysteresis);
+			if (corner->min_uV > corner->uV)
+				corner->uV = corner->min_uV;
+		} else {
+			corner->max_uV = threshold;
+			corner->max_uV -= step;
+		}
+	}
+}
+EXPORT_SYMBOL_GPL(cpr_restrict_corner);
+
 static void cpr3_write(struct cpr3_loop *loop, u32 offset, u32 value)
 {
 	writel(value, loop->base + offset);
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 1e410803bcad..f01bf0dd8358 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -115,6 +115,8 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata);
 int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 			       struct fuse_corner *f);
+void cpr_restrict_corner(struct corner *corner, int threshold, int hysteresis,
+			 int step);
 
 /*
  * Voltage of a fuse holding a sign-magnitude number of steps from the

-- 
2.47.3

