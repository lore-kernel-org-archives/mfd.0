Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635264;
	b=MCq9xKNyvWEh48vfY6UpYX6p5Kucw6L3IZJtWDVU9nIvP8lOzUao4rAI/cZ8ouGugn1o
	 SCmHs7U8x3D/FdrJiW5hGLQOzYK3Q5QEZ5CMnGNvUcZXHmPD430sabNU7zucXntuDXyC1
	 h2gjlURm/0pfLqydLCDk6CKHpTXzctDTIYUqvqVGdMH/lzyhoQqpCSh/WOGuflaKOSCPw
	 kkc4JT88Pb141+fO/kke/0yUr3IPlNkYQxim3doIrFswUabvdtLQigOAmAh4rIAEIjNop
	 Bz3ZNLqTcJFzkC0QkNSb9W28kI0Kkwm+tnuHR+QXL1v3jcDvR1h+dpMHppOkDbOnP4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=;
	b=A6UPg4dP3zce1z05F2nBg+EVrsswwX5kW9qLcehBnRvk8Ja0K+lq8fODwD4/FrD27dxI
	 HgcpuCjWF4CkPzT4l7U8+OgoluySGYBLd/JaJ9Mt5aWtz9+G1FSbDaJQL1NS7bTW8WmCA
	 5EXgnTWS7vpnlQ98UOG1I0+qG5qhTAT0PXzVh4BppN4h6Ar2b0R8XFqyMy1h9Eb7HRWNi
	 El/HZ0r0kDgpixW97TL2KuXiTaFzVKKxh4J6FwxM7nSRfmFdbgWGnHA9A/PMo2CcmD+7A
	 y2gGq/BTPiwn4R3T13qyapzUQor3qsNuSG034YoUl2p/wnUfulZNpCU/NgmYR7c+hgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a8pL0d/W";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W+zvz/iX";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D9460A381B
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D9460A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a8pL0d/W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W+zvz/iX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJR864106700
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=; b=a8pL0d/WLHg+YWaP
	icPc95EQdP6PY9+To9IURRnF9ApbT5N3wXCiJ1EUnrFNoQ4RIMyQFvTaoDQpRt9d
	NRyaMnEOKFwRfxaZEPLt5pAV88JlIWgkEusoobaFEy4QzTC6DuN/uEgqsCNzejNt
	vqumoEDykbWueDGRb1Qy69TxS0CQ4OKErBLPSPHKNBALmYn4cYZvVk0+Hq5gYH8q
	z61JB8Qp/P2oagvb6pGw86KM859Z0pWLmRb3aKLAkwN+qTiPkCb3CA8/FEDc6Qu5
	26K9caFMMiV0F2fwZNHOcwVRrAr/uxvbfFqbm0ixw2A4lM5wYPXw5dtr9BnlLnxW
	64XOaw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjv1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e09c4d687so432078085a.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635262; x=1798240062; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=;
        b=W+zvz/iXmwhVR5Y4b1aarEJrxDJ9V1JxJaw5gAm7O+LmR+ogy7Ip7PkCqIUnWmAxa7
         /y9pOStH+BtUSS92j9Ln+N+x1TACZHLGboKmBprFP+E45aHmUHN0YLl1UcCP9SX54oZ4
         2FuTlwln/WB0wlYa3+9MJUVR8NMct44l3x0+izjfT3c7NWWaKnNVRom5JtlhwojTWbys
         7icmV0wCRmlKfF9MuHtJuO/yHRxrf7bDKNTJrgSraUJNhK3FneuP2dI763IOXr3YkttL
         CBLaS9EgctzLlxAvuI5ZyVZ+sTXdU/ve7itqFM36f8k2vqGmR87gg0oWWbvzzIzLymu0
         RBmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635262; x=1798240062;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=;
        b=0zozm3+zsVwXZTebQe/IMlTJ2RQW8/vkspORU1EeMo6cXqgNDbTRhpbcMAvPsFzUsB
         Eo7PfZPkvdgrdeE1WvhRswGC38G/doiKEwaCdL1BwxMlbKKlShg3stKZlI0ofPxWmNQl
         iitc0V8MDPcmuGM5P1e+JvKrtAbOHRtGqalM1DDs5FD+L1Apc95On8Xwz5U71wGk3SIA
         N8SXg+xC60OyPUUbFnWgVfvnPxz36i+chhd8ANnrcN4F1Rd6sebfFJm1ApRI9i5+nTJ1
         SaV9c+yRdi1eICBAWjtBZly1x21QrD03Nyq4vyuGst6GEjP8qPNWAlWXtaMXbQBA6Ipv
         56cg==
X-Forwarded-Encrypted: i=1; AL+hErEjvgN2iU/JQ4Fez0ufpx0LdKjgY4Up/rv7n+iBsadoM3CwWDWoTEYOV28MgR4lYSLP9I8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHoklp5y9tesmO2zFEhAKk6+MyUokp7ADxBIFqrEuDq5WU+Sw7Z
	Xb2Nj1iUYSbsj1Jt0w/XF7Qaf43telqPji3IHfKc0M1EZ1Xl/8qI24WbNDn1CRWCjHO1rSxmQUp
	wPfxq3JgGbS5ymLb2l7VnE08Jrjlk+pA6/YASEayaLH7AO5QSaE4wG7WNoZVj6lY=
X-Gm-Gg: AZFdTZczEUk89+KfNQhoUN35WSQuGzjyKdFiY0eOJYELsoWQ4nO+CsMgfU8SkQML0f1
	RG2Gmt9lLtFa8a4lCBH3PoLU17uTl5G/h3QryjarCuf/RqpQuQl2v4LwZVYRsQTYd7u6sTCAZVK
	xKyKCPPVnY/jsMiGwzom1DQH7ki3jgQ2nC6w8Ry86jyGL2WJQ2+alF5LCIP/atrz7OHFScEvH/S
	tNvCVy1bdTFmZCFzLZ2O1xCX+8VoM9Tb538gkxIQf1OjmCvfV7y4Z5J4vCPcZilkLvlCYCVJ34B
	wmVAu+4HwA0gTDOStbWky8llGVn6uQO+1OeoCpD9XF48CF73NHFdMgOxL/vefydlpPwBngb3XLL
	is/iDZeGTovmPzc2RhDNPKz4f6sWYkCpbztpAhhsfVuTECEQlFg1gQGIc0mckQA8CP5yGa86Kzm
	RKHiq4lga4RzqFSbdLDHZIbPOBEiVUrLDLvpiZRXS8e/d2Gb6dfv3kWpxtJHg5q6aXKn6tTkzI
X-Received: by 2002:a05:620a:44d6:b0:94a:7baf:a2cd with SMTP id af79cd13be357-951d9cb373amr16820385a.8.1797635261438;
        Fri, 18 Dec 2026 15:07:41 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:94a:7baf:a2cd with SMTP id af79cd13be357-951d9cb373amr16811085a.8.1797635260793;
        Fri, 18 Dec 2026 15:07:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:22 +0200
Subject: [PATCH v16 38/70] pmdomain: qcom: cpr3-gfx: run the closed loop on
 MSM8996Pro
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
Message-Id: <20261219-cpr3-gfx-v16-38-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3729;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DMrMUp73i5pIFzhargtk8Y8k8ZuG690CUKCLEq2C/hM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwyGptLiEAMEVPQUkvAjpcCFf3QVSwql0Qe/
 qKk74j2UNqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8MgAKCRCLPIo+Aiko
 1SPjB/9y+2VKdyvHQ5QNBr7ax7090z4FRjLijuoQdqYr4K2voWF24pWSwHldlHflhM+/oM1rCwW
 YkJeeqpVbFoVrPZsuAG1KWV0OZ6XZUWDp6NS8PT8R+OwHaQhBxFfGt/7lnb4APA61qzLGiVT9v6
 3kLAoUIACb4N9/Poq0OsjGDjTqwVX6LuRcSgzHZPtbkTUMUk5NVcyrOBRrtnTxIAm/Ae4FwRAYa
 P/QXGRUt8c29RJSWXQpGmygpLdfsJhXQjbrSaKK/bOCWhNrChQnNzQi/dRjvlokCS6ROMLc3ypt
 /WGLeisR0HAQuTbsR/409JUlewM2OayQPMGaNFdljudqgp+U
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: oiEA4pofhfQCDe_FhC5q21KpX2bNDrwQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1wEW/tZS8gql
 y7J9xlcQXkfZQqKvJe2/eU5DpPXjgalvP5ba1JIH44hKLVUqnTYGVy4Ra8dLvnqfFh2JMMN70Hr
 Cz5zP2hZG9bYlDigKATh7tjEHVItYxmOHn/hdBUj8X35ui0mixoQLiqqnhwWlzDsPPUYpodV+Tx
 7S4fQJvItpe13BRHc8WGd8M79ib0GN/1D9uW81uSOjSve3V5ezBs7Yb9l9opTvW9hWUW1FWQR09
 ylJeHW3orJpiLiwEebfXkoXoXKGwFEidqFT+PRL6sArcHk26jbOmllhMXFM3cyfPqxsqU/bWfca
 A1KHqwojYHPnL3gnIugRxqA1+2/iPGN7AwmFCY8yd/aLVJMWM/JFArKzufR50fcHr0U3fUu04Xe
 FKcmitQlFR3qzoPhfmwxuziHpny+bTlVjJnYR7vvJGWtM/qvSpSSFmNEGQgS4q8lOwc9Y5Ou2b+
 4MMhMlXmdmgRf0gcgXA==
X-Proofpoint-ORIG-GUID: oiEA4pofhfQCDe_FhC5q21KpX2bNDrwQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzb19NIsVH7xf
 8YNUywVerTzS1f3/AKZ8mE62IN90VGqK2LVvzxuC5iWPoCY53j86Krq3WzCzoXp24x5B6CJ9agk
 B2ZWpVlqfdfd2/SD5kg0TUyIzeR1cvY=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bcbe cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=jPCs34KT9dQ0Sua5YO8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

MSM8996Pro runs the GPU rail at its open-loop voltages because the
driver has no closed-loop data for it. The vendor driver runs the loop
there, with the MSM8996 target quotients plus one more corner for
652.8 MHz. Without the loop the aging sensor cannot be measured either,
so the part also carries the full aging margin.

The Pro data differs little from MSM8996. Every fusing revision uses
the adjustments MSM8996 applies from fusing revision 3 on, with -35 mV
at 652.8 MHz, and the fused SVS and Turbo offsets apply from revision 0.
Extend the MSM8996 tables with the 652.8 MHz corner, which MSM8996
never reaches, and describe the Pro loop with them.

On a db820c the MSM8996 tables were checked to produce the same
values. The Pro loop has not been tested on hardware yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index 9fd7d2470e5d..6fb4435f3e64 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -855,6 +855,8 @@ static const struct cpr_cl_corner_data msm8996_gfx_cl_corners[] = {
 	{ { [6] = 669, [7] = 629, [8] = 886, [9] = 864, [10] = 924, [11] = 911 } },
 	/* 624 MHz */
 	{ { [6] = 771, [7] = 725, [8] = 984, [9] = 970, [10] = 1036, [11] = 1024 } },
+	/* 652.8 MHz, MSM8996Pro only */
+	{ { [6] = 908, [7] = 868, [8] = 1118, [9] = 1106, [10] = 1179, [11] = 1174 } },
 };
 
 static const int msm8996_gfx_cl_ro_scale[CPR3_RO_COUNT] = {
@@ -863,9 +865,9 @@ static const int msm8996_gfx_cl_ro_scale[CPR3_RO_COUNT] = {
 };
 
 static const int msm8996_gfx_cl_volt_adjust[] = {
-	45000, -5000, 20000, 20000, 30000, 10000, -5000,
-	30000, 60000, 40000, 40000, 45000, 25000, 35000,
-	    0, 30000, 10000, 10000, 45000, 25000, 25000,
+	45000, -5000, 20000, 20000, 30000, 10000, -5000, -35000,
+	30000, 60000, 40000, 40000, 45000, 25000, 35000, -35000,
+	    0, 30000, 10000, 10000, 45000, 25000, 25000, -35000,
 };
 
 static const u8 msm8996_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
@@ -873,11 +875,11 @@ static const u8 msm8996_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
 };
 
 static const int msm8996_gfx_cl_floor_range[] = {
-	70000, 70000, 75000, 80000, 90000, 95000, 100000,
+	70000, 70000, 75000, 80000, 90000, 95000, 100000, 100000,
 };
 
 static const u8 msm8996_gfx_cl_offset_map[] = {
-	2, 2, 2, 2, 0, 0, 4,
+	2, 2, 2, 2, 0, 0, 4, 4,
 };
 
 static const struct cpr3_loop_thread_desc cpr_gfx_cl_thread = {
@@ -914,6 +916,22 @@ static const struct cpr_cl_desc msm8996_gfx_cl_desc = {
 	.offset_min_rev = 4,
 };
 
+static const u8 msm8996pro_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
+	2, 2, 2, 2, 2, 2, 2, 2,
+};
+
+static const struct cpr_cl_desc msm8996pro_gfx_cl_desc = {
+	.loop = &msm8996_gfx_cl_loop,
+	.corners = msm8996_gfx_cl_corners,
+	.num_corners = ARRAY_SIZE(msm8996_gfx_cl_corners),
+	.ro_scale = msm8996_gfx_cl_ro_scale,
+	.volt_adjust = msm8996_gfx_cl_volt_adjust,
+	.rev_group = msm8996pro_gfx_cl_rev_group,
+	.floor_range = msm8996_gfx_cl_floor_range,
+	.offset_map = msm8996_gfx_cl_offset_map,
+	.offset_width = { 0, 3, 0, 4 },
+};
+
 static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.min_soc_version = SOCINFO_VERSION(3, 1),
 	.num_threads = 1,
@@ -1026,6 +1044,7 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.cl = &msm8996pro_gfx_cl_desc,
 	.aging = {
 		.sensor = {
 			.sensor = 29,

-- 
2.47.3

