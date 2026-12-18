Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635250;
	b=BJ8lJHzwmKx55vpkRVn/KAwhG16Anf2Gqc4A739UzBAp6Cp8tSTzn4GTguIxhl2Cnodj
	 FzHt2rhc3JUVXoqVfvYJH6SWvRXVs56vdqPcIbm7uljwJrFS3yE5Is3xmr+lyojVGlYRd
	 ZLUxXvB6IO+jmuOE+8Wj3mma0ZjSBEWOrmufmr925Hw65o2IoKh4tFacLalxTvazm19o0
	 ver/Y+N7Uqyq7QiXGJORaODY7RD1XuxUGa9K+nOf4LqlQf+tzufRN/SAn5l05FxSzUgR6
	 sbT5YnLpgXCBWr9lbUHvCQn6+1AK7wh6A4N5OoQ0IgI91nvf8UsqXE8BJ+WdBiqtM/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6nCdsL3Stf4L+PSNEIrxpFkrCi/U27C4h2R8uFNbs7U=;
	b=aIknuSk5zp1qb6dGctSG2RC5iWYRtt8nwZLGW5v29LcXb/a+1/e7UC8JrsNrzc47js/b
	 qVle6PL1DbA8symKsf71+ucHUugDoTEVu/NDz8w3rES6KFavGm1+/+VI6xFXHeQiCmQi3
	 PHpLwd1+71uaM29/eRcK6R5sfa7oontpwr65x2xQeWjf+IdgWJhnk8jUnmbWZmD2w9qcE
	 LzbYibfSgUaPedX+HRyDvodscfh8+9YZdx8tACSupSvbUfIvs0tzUzFCA8bRoBrJXeS/b
	 /4oXYnbLZBIKSO+kz6spGhpqGoVGv4sNJ2o7Lkboye1i4TQC/4PLkZ7o6z811MTMK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRJk1B5Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuDa3Ok1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FAC606A6A0
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0FAC606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRJk1B5Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuDa3Ok1
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJRBjR106889
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6nCdsL3Stf4L+PSNEIrxpFkrCi/U27C4h2R8uFNbs7U=; b=nRJk1B5YJsKNdEPL
	+NMKDG0/VjpmjgZ7x2yFLUWQF6n9re1W0tEoP0RipKv9kiuPPbTYkFKHgfnWvAs7
	YDlSLTW1USDyRtoN4EDGgAFHwHLhHsBpM/c0Ky1Ties3+tZ7HgPol+rk5JlhxbTV
	LM91URTYinwyshpNeoktSuLuBrS69+j5XdtEDt+1+QGB03GRKA8oCrPYGoOm3HTB
	j2N9P7PkAvMWqUAQnEqiAYLm8exT0mddQaOE9LAxuDTdweCVtw0bhVBeq8nHofoq
	RNMx3OCUVZOZlhkTlaMmCjeXDAf/kmgeF7uNdcfBqPAIGWMHJO1qKSrl/5ZPcNoG
	kn0Yug==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjuy9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-544019b1831so43474761cf.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635248; x=1798240048; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6nCdsL3Stf4L+PSNEIrxpFkrCi/U27C4h2R8uFNbs7U=;
        b=WuDa3Ok1o1yeE/O6tCFlCtNyxAkXrabg46HSQjY+qqmXTMK8dFFJjB+/FE4CLzDTra
         x0cIYWVi3vVkN7rkJnZ3E/eW+J0Dv8OXWcLIuAmRhEKMpyxNyPzGP9ncPBBzA/xDglo3
         jGWY5qyHaFiasEsu7/jb4RPZlyAMeqCEAsuZLZASaOmxq2r+ReaisLhwVGG+5LQqjYX9
         WlkGq7LICATlg0D170jnHAUQqM2rVbYcydgCEFZv73IbMdmJLip9oH0Qo9H0nfeedCMG
         Li0lNr+/L2GTU2iUTBRsUyIhGaKHKJBHbAYPRnA00ywLWHvG2dnbjmWIaLJQVvIAObzQ
         FV0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635248; x=1798240048;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6nCdsL3Stf4L+PSNEIrxpFkrCi/U27C4h2R8uFNbs7U=;
        b=VNOpPBfSUtu/5vjeuDv3ILkWLnSVfRiwjgHXncD5GndgjsO8xj7k3bnfXyaYyuk83M
         55sM0ch7GAcQzdUsvk35K4dMgPSqB5zlUwSDoUpnB3hEGkHbqocVEwlSKeVcro9FyInq
         NNDGkHE8r+uVFUZqSg7fhXdP9vcZP8ukxZk3o7/b6zIV2LCw/yy10xzJFCRHeKGPzovu
         yr9BMKbMYnu2lle4YK8nxDur3R6TshIs4MlZHmWEWBmcruIesnzB/vGels413AVsmDen
         8kKrIdI69IYrOrC8RUmjYJ7pKK/XnrlZlFyWZtCkU4tzfIaya4bOktpx7P9E9WXTgwq9
         kXVg==
X-Forwarded-Encrypted: i=1; AL+hErFx0xQ7VuqFq2ty/jIVrGNthVnnrYr8cItu3T1DA/JfBWlY7gxyeSYMnNyEPs3YcGNd0jo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGsAcq2FbqnwxyzTUawSqp054bYZUw3zVwi2uUegRXda8hZSYzo
	7iXHX3Ff8raEdKM7/9gsfMcyTqaSAncpeuXQ/dcZh20ZDqv3UuE7qk6eqwn7S2b6o0enUDiRoUf
	DEq05ImqDRcJrH+G6iNWmsp5PoyjiWwVuL91xmUFOJ6LHcCvXgwxs7F8=
X-Gm-Gg: AZFdTZfbMVa3wDfEPc2YPZusy340lD97yrDtN8zVX8gNiRNut46lJ04eQuYPf18YPgX
	aPkGkcnE3YsqV6MNz/xkH9mZPT6ck/tzNBsKmK+c3HHt7GmrXrlTIAY1c3Z0PqxApbBIj3UT2wr
	Q6VE5Vl97Ea/k/UnvbvAkJ7de1BQxHEK+N6saSo/IvfNLci+92KKh4GOli42EBhCkN1jrrrsaCF
	d8ZsJaIGuBnveaDNU0QXu1L/kuwyuyasycSETxF/dhPvys/5tOOwUAqjL5BlTqS4VLsMwsFQoqc
	cOr4o3n2T48lj/IdvvX5781W3N7tPJRTp1gMgl5m3yJHPphuUT6vpxOpJlURVyyiNpfwrS5PQSo
	fJq2sHQpRYXRtuaaNOILxelC1AXjmdrXvjX/1IzVjgir7yY4+F+dBY7nNnindv49OcNFSDGwNDm
	gWtx4lde71lDwp7Tzb1f/O+fteANQJrY+vLS4o3WFCb5o3sZYdPurK/4jVcYNWzPA/MSL8rA1M
X-Received: by 2002:a05:622a:652:b0:55d:be45:fc8b with SMTP id d75a77b69052e-5606a48999emr1226311cf.8.1797635247544;
        Fri, 18 Dec 2026 15:07:27 -0800 (PST)
X-Received: by 2002:a05:622a:652:b0:55d:be45:fc8b with SMTP id d75a77b69052e-5606a48999emr1225291cf.8.1797635246939;
        Fri, 18 Dec 2026 15:07:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:15 +0200
Subject: [PATCH v16 31/70] pmdomain: qcom: cpr-common: add the CPR3 aging
 measurement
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
Message-Id: <20261219-cpr3-gfx-v16-31-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10774;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GDljfCEv+bDdffP0nkc5YL7ZaMo9HBCNV2T+9fUQPnk=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwu9W6T3lMiXb3g5IIcIogoC5+Jr5YjAMQqV
 Rp7smECbD6JATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LgAKCRCLPIo+Aiko
 1aT0B/j6/MNCpQ5dCCvp0v07iW6k+ihR+mw1upQQm1dAuIwhiqVgUN4M9/NRU40awSSb7MvMhv5
 JVbihS1zlzxkPX16sjm0NA0QvivvUkXp2F11iVRwp0vowYabmDCHpjiVP7sEcipWhQtQRkIv+9r
 /9rRznd8RJ3j6hg0yKrJ7DGjOM62gJ4Gtp4wtI0Z+CaHShZd6n1+Pe/qCCbTRKCEUOzQXFwsKN2
 WMkm1s75weCSZ7DgnrvrznvZG7cB2SnB6NRqyAS1oPVshmi6dwmoOIbLy6qcQ7QNbZKCMhuMkaf
 4FbZlCd5dsuq2FlezMY8wt+RmGjzjPZCE67OzQcLdVoaA7Q=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Pyh-X7un-vzyrQuLxre8jH0GaEapLAHE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXztLuNXRpbGa5
 kafoR1MoTZW+Syv6uoSSOuG8XIm9BM2TwtCTCVv0EP6qpI+uyZ4aw0o33IvFiWV/XzeQ4Lb9Bfd
 MUeFLt106SvOXRWZa5LacqzzsDf61aRCtbCxJ7h3omJ1KPfYMAhQtrPIWaY9GN3KG0OTs9qjdl7
 IUbQNDRgTE4fO4gjGG0kPi6NBeW2kVibtUlUBtm6YN22fsDZTTNa2nh/ugnJR9yfiQimOkDrl0K
 WMO3PdSXEDmQ0Ore2TV8re/uMPQkQ8zanVP7VASAI3qF4h0BtTlhh0lkgZLZpzs668m1BwsSlGZ
 vYE/2x0XeZUQFI/wHOBIF7qRkXwZ2MpaDYKyfprFIYLkN9VLfD28+hE8ONPWAUj3dc7itsjT/mV
 dDgqQTTljtHXjJ7xfaTrQiv+ex3RyDylvvl4KGthLzyrWVYT/CmMxujQ1tjly5I+2vCPVsdy3al
 Ymi9to6LnELD6aakCQg==
X-Proofpoint-ORIG-GUID: Pyh-X7un-vzyrQuLxre8jH0GaEapLAHE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+Q9os2SvvkP0
 rRFpVrEXYyVAZoj0ipjTaOX2BT1xG5KixmgfxXjCEO9/deYqQMT6dtdffTfWTAUMWAuHzdMYqOr
 7GUZ+OKDgCAzu1tLW0XVnEF/+a30/XE=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bcb0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=3UzXQf8IRuRqeTsLwW8A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

Silicon slows down as it ages, and the CPR ring oscillators do not age
like the critical paths, so the closed loop gradually loses margin.
CPR3 controllers carry an aging sensor to measure it.

Add the measurement the vendor driver does, for the GFX and CPU CPR3
drivers that follow: route the aging sensor alone to thread 0, run
sixteen measurements in the aging count mode at a scaled gate count,
drop the three lowest and three highest results and average the rest,
then restore the loop configuration. The quotient difference is scaled
back to the gate count of the fused value.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 191 +++++++++++++++++++++++++++++++++++++
 drivers/pmdomain/qcom/cpr-common.h |  19 ++++
 drivers/pmdomain/qcom/cpr3-regs.h  |   4 +
 3 files changed, 214 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index d028dadabef7..107bc3fe3c40 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -12,6 +12,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/mfd/syscon.h>
@@ -25,6 +26,7 @@
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/slab.h>
+#include <linux/sort.h>
 #include <linux/string.h>
 
 #include "cpr-common.h"
@@ -446,6 +448,7 @@ void cpr3_loop_init(struct cpr3_loop *loop, void __iomem *base,
 	/* GCNT == 0 means one reference clock cycle */
 	temp = (u64)desc->clock_rate * desc->sensor_time;
 	gcnt = DIV_ROUND_UP_ULL(temp, NSEC_PER_SEC) - 1;
+	loop->gcnt = gcnt;
 	for (i = 0; i < CPR3_RO_COUNT; i++)
 		if (ro_used & BIT(i))
 			cpr3_write(loop, CPR3_REG_GCNT(i), gcnt);
@@ -628,5 +631,193 @@ void cpr3_loop_ack(struct cpr3_loop *loop, bool up, bool stepped,
 }
 EXPORT_SYMBOL_GPL(cpr3_loop_ack);
 
+#define CPR3_AGING_ITERATIONS		16
+#define CPR3_AGING_FILTER		3
+#define CPR3_AGING_TIMEOUT_US		5000
+
+static int cpr3_loop_wait_idle(struct cpr3_loop *loop)
+{
+	u32 sts;
+
+	return read_poll_timeout(readl, sts, !(sts & CPR3_CPR_STATUS_BUSY),
+				 100, CPR3_AGING_TIMEOUT_US, true,
+				 loop->base + CPR3_REG_CPR_STATUS);
+}
+
+static int cpr3_cmp_int(const void *a, const void *b)
+{
+	return *(const int *)a - *(const int *)b;
+}
+
+static unsigned int cpr3_loop_num_sensors(const struct cpr3_loop_desc *desc)
+{
+	unsigned int t, n = 0;
+
+	for (t = 0; t < desc->num_threads; t++)
+		n = max_t(unsigned int, n, desc->threads[t].sensor_last + 1);
+
+	return n;
+}
+
+static unsigned int cpr3_loop_sensor_owner(const struct cpr3_loop_desc *desc,
+					   unsigned int sensor)
+{
+	unsigned int t;
+
+	for (t = 0; t < desc->num_threads; t++)
+		if (sensor >= desc->threads[t].sensor_first &&
+		    sensor <= desc->threads[t].sensor_last)
+			return t;
+
+	return 0;
+}
+
+/**
+ * cpr3_loop_measure_aging() - measure the aging of the silicon
+ * @loop:      loop state, with the loop stopped
+ * @aging:     aging sensor parameters
+ * @quot_diff: measured quotient difference of the aging sensor ROs
+ *
+ * The aging sensor compares a stressed RO with a reference one. Each
+ * CONT_CMD NACK runs one measurement on thread 0 with only the aging sensor
+ * left, and the extremes of the results are dropped before averaging them,
+ * like the vendor driver does. The rail must be at the aging reference
+ * voltage. The loop is left stopped, with its configuration restored.
+ *
+ * Return: 0 on success, -EAGAIN if the sensor is masked, -EBUSY if too few
+ * measurements completed, or another negative error code
+ */
+int cpr3_loop_measure_aging(struct cpr3_loop *loop,
+			    const struct cpr3_aging_desc *aging, int *quot_diff)
+{
+	const struct cpr3_loop_desc *desc = loop->desc;
+	unsigned int bank = aging->sensor / 32, nbanks, i, count = 0;
+	unsigned int sensors = cpr3_loop_num_sensors(desc);
+	int results[CPR3_AGING_ITERATIONS];
+	u32 gcnt, gcnt_restore[2], val;
+	int sum = 0, ret;
+
+	if (cpr3_read(loop, CPR3_REG_SENSOR_MASK_READ(bank)) &
+	    BIT(aging->sensor % 32))
+		return -EAGAIN;
+
+	nbanks = DIV_ROUND_UP(sensors, 32);
+	gcnt = loop->gcnt * aging->gcnt_scale / 1000;
+	gcnt_restore[0] = cpr3_read(loop, CPR3_REG_GCNT(0));
+	gcnt_restore[1] = cpr3_read(loop, CPR3_REG_GCNT(1));
+
+	cpr3_write(loop, CPR3_REG_IRQ_EN,
+		   CPR3_IRQ_UP | CPR3_IRQ_DOWN | CPR3_IRQ_MID);
+	cpr3_write(loop, CPR3_REG_SENSOR_OWNER(aging->sensor), 0);
+	cpr3_write(loop, CPR3_REG_GCNT(0), gcnt);
+	cpr3_write(loop, CPR3_REG_GCNT(1), gcnt);
+	cpr3_write(loop, CPR3_REG_RO_MASK(0), 0);
+
+	for (i = 0; i < nbanks; i++) {
+		u32 mask = GENMASK(min(31U, sensors - 1 - i * 32), 0);
+
+		if (i == bank)
+			mask &= ~BIT(aging->sensor % 32);
+		cpr3_write(loop, CPR3_REG_SENSOR_MASK_WRITE(i), mask);
+		cpr3_write(loop, CPR3_REG_SENSOR_BYPASS_WRITE(i),
+			   i < CPR3_AGING_BANKS ? aging->bypass_mask[i] : 0);
+	}
+
+	if (desc->up_down_delay) {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_MID_CONT, 0);
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_UP_DN_CONT, 0);
+	} else {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_AUTO_CONT, 0);
+	}
+
+	val = cpr3_read(loop, CPR3_REG_CPR_CTL);
+	val &= ~(CPR3_CPR_CTL_COUNT_MODE | CPR3_CPR_CTL_COUNT_REPEAT);
+	val |= FIELD_PREP(CPR3_CPR_CTL_COUNT_MODE,
+			  CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_MIN);
+	cpr3_write(loop, CPR3_REG_CPR_CTL, val);
+	cpr3_loop_enable(loop, true);
+
+	ret = cpr3_loop_wait_idle(loop);
+	if (ret)
+		goto restore;
+
+	val = cpr3_read(loop, CPR3_REG_CPR_CTL);
+	val &= ~CPR3_CPR_CTL_COUNT_MODE;
+	val |= FIELD_PREP(CPR3_CPR_CTL_COUNT_MODE,
+			  CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_AGE);
+	cpr3_write(loop, CPR3_REG_CPR_CTL, val);
+
+	for (i = 0; i < CPR3_AGING_ITERATIONS; i++) {
+		u32 res, qmin, qmax;
+
+		cpr3_write(loop, CPR3_REG_CONT_CMD, CPR3_CONT_CMD_NACK);
+		ret = cpr3_loop_wait_idle(loop);
+		if (ret)
+			goto restore;
+
+		if (!(cpr3_read(loop, CPR3_REG_CPR_STATUS) &
+		      CPR3_CPR_STATUS_PAGE_IS_AGE))
+			continue;
+
+		/* Scale the quotients to the gate count of the fused value */
+		res = cpr3_read(loop, CPR3_REG_RESULT1(0));
+		qmin = FIELD_GET(CPR3_RESULT1_QUOT_MIN, res) *
+		       (loop->gcnt + 1) / (gcnt + 1);
+		qmax = FIELD_GET(CPR3_RESULT1_QUOT_MAX, res) *
+		       (loop->gcnt + 1) / (gcnt + 1);
+
+		if (FIELD_GET(CPR3_RESULT1_RO_MAX, res) == 1)
+			results[count++] = qmax - qmin;
+		else
+			results[count++] = qmin - qmax;
+	}
+
+	if (count <= 2 * CPR3_AGING_FILTER) {
+		ret = -EBUSY;
+		goto restore;
+	}
+
+	sort(results, count, sizeof(*results), cpr3_cmp_int, NULL);
+	for (i = CPR3_AGING_FILTER; i < count - CPR3_AGING_FILTER; i++)
+		sum += results[i];
+	*quot_diff = sum / (int)(count - 2 * CPR3_AGING_FILTER);
+
+restore:
+	cpr3_loop_enable(loop, false);
+	cpr3_write(loop, CPR3_REG_IRQ_EN, loop->irq_en);
+	cpr3_write(loop, CPR3_REG_RO_MASK(0), loop->ro_mask[0]);
+	cpr3_write(loop, CPR3_REG_GCNT(0), gcnt_restore[0]);
+	cpr3_write(loop, CPR3_REG_GCNT(1), gcnt_restore[1]);
+
+	val = div_u64((u64)desc->clock_rate * desc->loop_time, NSEC_PER_SEC);
+	if (desc->up_down_delay) {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_MID_CONT, val);
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_UP_DN_CONT,
+			   div_u64((u64)desc->clock_rate * desc->up_down_delay,
+				   NSEC_PER_SEC));
+	} else {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_AUTO_CONT, val);
+	}
+
+	for (i = 0; i < nbanks; i++) {
+		cpr3_write(loop, CPR3_REG_SENSOR_MASK_WRITE(i), 0);
+		cpr3_write(loop, CPR3_REG_SENSOR_BYPASS_WRITE(i), 0);
+	}
+
+	val = cpr3_read(loop, CPR3_REG_CPR_CTL);
+	val &= ~(CPR3_CPR_CTL_COUNT_MODE | CPR3_CPR_CTL_COUNT_REPEAT);
+	val |= FIELD_PREP(CPR3_CPR_CTL_COUNT_MODE, desc->count_mode) |
+	       FIELD_PREP(CPR3_CPR_CTL_COUNT_REPEAT, desc->count_repeat);
+	cpr3_write(loop, CPR3_REG_CPR_CTL, val);
+
+	cpr3_write(loop, CPR3_REG_SENSOR_OWNER(aging->sensor),
+		   cpr3_loop_sensor_owner(desc, aging->sensor));
+	cpr3_write(loop, CPR3_REG_IRQ_CLEAR,
+		   CPR3_IRQ_UP | CPR3_IRQ_DOWN | CPR3_IRQ_MID);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(cpr3_loop_measure_aging);
+
 MODULE_DESCRIPTION("Core Power Reduction (CPR) common");
 MODULE_LICENSE("GPL");
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index f01bf0dd8358..7ec82b9a099b 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -206,10 +206,12 @@ struct cpr3_loop_desc {
  * @irq_en:  armed step requests
  * @ro_mask: per thread programmed RO mask
  * @quot:    per thread programmed target quotients
+ * @gcnt:    gate count of the measurements
  */
 struct cpr3_loop {
 	void __iomem *base;
 	const struct cpr3_loop_desc *desc;
+	u32 gcnt;
 	bool on;
 	u32 irq_en;
 	u32 ro_mask[CPR3_LOOP_MAX_THREADS];
@@ -231,3 +233,20 @@ void cpr3_loop_arm(struct cpr3_loop *loop, bool can_up, bool can_down);
 enum cpr3_loop_request cpr3_loop_request(struct cpr3_loop *loop);
 void cpr3_loop_ack(struct cpr3_loop *loop, bool up, bool stepped,
 		   bool can_up, bool can_down);
+
+#define CPR3_AGING_BANKS	2
+
+/**
+ * struct cpr3_aging_desc - CPR3 aging sensor parameters
+ * @sensor:      the aging sensor
+ * @bypass_mask: per bank sensors to bypass while measuring
+ * @gcnt_scale:  per mille scaling of the gate count while measuring
+ */
+struct cpr3_aging_desc {
+	unsigned int sensor;
+	u32 bypass_mask[CPR3_AGING_BANKS];
+	unsigned int gcnt_scale;
+};
+
+int cpr3_loop_measure_aging(struct cpr3_loop *loop,
+			    const struct cpr3_aging_desc *aging, int *quot_diff);
diff --git a/drivers/pmdomain/qcom/cpr3-regs.h b/drivers/pmdomain/qcom/cpr3-regs.h
index 0ae220076af1..bdd9c0c1af4a 100644
--- a/drivers/pmdomain/qcom/cpr3-regs.h
+++ b/drivers/pmdomain/qcom/cpr3-regs.h
@@ -25,6 +25,7 @@
 
 #define CPR3_REG_CPR_STATUS			0x8
 #define CPR3_CPR_STATUS_BUSY			BIT(0)
+#define CPR3_CPR_STATUS_PAGE_IS_AGE		BIT(1)
 
 /* Absent on controllers supporting HW closed loop, but for CPR4 APSS */
 #define CPR3_REG_CPR_TIMER_AUTO_CONT		0xc
@@ -34,7 +35,10 @@
 #define CPR3_CPR_STEP_QUOT_MAX			GENMASK(11, 6)
 
 #define CPR3_REG_GCNT(ro)			(0xa0 + 0x4 * (ro))
+#define CPR3_REG_SENSOR_BYPASS_WRITE(bank)	(0xe0 + 0x4 * (bank))
 #define CPR3_REG_PD_THROTTLE			0xe8
+#define CPR3_REG_SENSOR_MASK_WRITE(bank)	(0x120 + 0x4 * (bank))
+#define CPR3_REG_SENSOR_MASK_READ(bank)		(0x140 + 0x4 * (bank))
 #define CPR3_REG_SENSOR_OWNER(sensor)		(0x200 + 0x4 * (sensor))
 
 #define CPR3_REG_LAST_MEASUREMENT		0x7f8

-- 
2.47.3

