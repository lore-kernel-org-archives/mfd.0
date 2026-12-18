Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635233;
	b=vuCSUBw/SD4tcW0dHJLCEtowdpEkeF/z7kabmY746oJmU2Vxjr4etALB2VfH8XrzneFh
	 sOXbLHhxYBKiRXZGcp5LV4P5lI3btfRuvyZ/YAi8+0yq04yXnYiJY7/oQZXYoafU2vuCO
	 /jc2G/N4rnxs2qjQLzWr9CR532OaImNXCPoSgtaKrOCwFw8JQdZS15gWjWUSKcL1IIPhD
	 kFrMJNgdKLMHCGbXmk7hfybqz+cejsAycBnbwIx2BIWDfxeQPWSMgBUjjztwSMtA+Csd2
	 hy0vYQRGdXeuCM5aTI0sR3oB6nhuD3d/FVWw6qr1Ci3qZnPtfP96RIth8QPjENMx3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
	b=DkYmiNrIWJ6vKz8NFa50B6qLiJGy0W1r/B9f+GlzvZfzlRJXot+Q3PLlk5pLF6SSHRbh
	 ErCkyzIL3FLVxYkEgilHeDmy3nXpHikqkTVzXHYECXki88HYTGEBIf24WUbcW/VxOhkQx
	 mKLTIPrW7Jy1GIeB+TlPqlrt7VFrjJghPHWGd2wvl36RnIWzTSgr++ky6qhgPUnKefi8L
	 QdoIwCR6sEuegkV3TYcNFep7lLXIHVM8CyHXfqLyoL1ExEIdU7GH8vemfb03yRDjRBYHu
	 pFBzv9iRWUBUBtrfki+qkVlCZuFBL0R0cpZ9kD24yUiVqTqt7LtZIWct2/fefyIK4nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bk8iq1Sx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNPyiKlH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E31F606A689
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E31F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bk8iq1Sx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNPyiKlH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQmbw332317
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=; b=bk8iq1SxKTXWOviP
	0abtZSxQUC/MB2BcMkIlVPS3y+YcxLf0dpgtLAbg9Xy3oquSgt5Pg51ZG+3cUrSb
	iH+2qXkj6s3lOris8N7HFeybhYgYhSVUy5L4ovX7kBVUjvgwXMUGQ0dP/gBK4ftN
	X3FM0ZjDaYvSHWLBHVNo3k+NunWcRISlbbmVFcMd44J/TBYYAQeWDAD5cGV4h9x0
	+Ed23c5+QfsKxFyi4AL8R4MJm0MU/wB+uDNCS2EX4EkQHplBkIq33PM51MAiJ7fD
	ay2ORr663+HaV1h1GqQcVQyiUrlN6vF0rfat/3iWXAQyO/670AkZbUwx2I3lMoyr
	ksW15g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrsh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so213253985a.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635228; x=1798240028; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
        b=HNPyiKlHKrDHiXHb20f89hhe5RPjp71M2sI7PurGPbAkW4vbd4BmqdiNJhUrzf/W5N
         ERsNEK+noz7JuBpsY/0k/SkfZvhOitRqAHn2/XtvUCcjnbQ6ho2jR8sUzh9hVX/e3YYq
         Mn9n0FlADZOlpfiq4/ZerH21KB4z6nsVA9egtw9fAXmvryInBdBe3pAr2c9Fyd03XR55
         fW4OKJLWaXdW3MHsEDMjAouia8Z7WVRLIo7OJTdsD/aPUQNrXdY7EoezReRJ3I3WR9lq
         yYa4xMGf4yVXOJOgl85F4yQI6T2l+4WvpCnzECGRJalGqNElXkJf+/g0gRI4BmZM8M1v
         OFXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635228; x=1798240028;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
        b=GNkfxs8/b9ktLTVU3NnNP37n9/SoxMemNFPgbp3IRdT2ZjV9B8bImSWCGwoqMLAWzx
         jpKMX53JEQtn01xTxJ2LJB4zvL7Ybrm3hIFPT3yPAZ40wsg16YICdlUni7Sjadg0JXu8
         4frj4i/yELDDdIuAxf7YJNhSGJdZs8QxqPOJej8KnqPOJDIA4z6ooqhSrHjr+Z6DCJwk
         sCkbuhWoOU6V+huHw81cyLBWulCRs30sH7JrYcQI/jeFnN+D8HiHHiFpppW3Ma6uejC9
         uZZ1+CtLBgtRtdSuT31KGDrif8zNiD9t69BiRsIwYehgXojEQ4bTocsIzYehmZDSCwRy
         hdSQ==
X-Forwarded-Encrypted: i=1; AL+hErFGWFJJvqwgTAFpzevjzf2FuE+phVNrDsLK06RGIFHU5QoHfPCEb3KPaFJ6CgDFuhgyKoc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHHFWxxxVm9eSkrwMAafSPptW1PTqUbqvb/sa/DfP5wMRKYsH/s
	b6IeUBJn/9ugbuJS08oDjoT64XbPLxqpvaapauHRMhp6ZwMan6MxEAP9GsEP3z4nKqXtQ+MltPf
	2BBlUENsSFNNCPAMFFtDcEaZzsA9RH+KpiZbsS9oWLP+VOVZzIKaAxjA=
X-Gm-Gg: AZFdTZe1xW+GDu/1WMpn3opFyJjJil3WtcCqF1JdGnWKu7CIwXp4KYcWQo947FabZxz
	qbVjbrw5pVeIsN4UWqTk7gnrfhFujB61F4oBEZcbSyioSUcHCVhM4aoGj8BIwtgxk0avWcGh6C7
	0MpbtUXYOwrcnY9IjkbRfzIvbcWOKZ4QCqpNAxUHH9E1QaVRGNSrw9LSBSLK+6DvYvGnKlEo/JT
	9M0YrXR5ErhdYMPCV9CK02vOJekTso6qq0mGlZ2qCCBJhZDGJw7gcrQQuBtAjBZEL43qPTgwqHT
	96Qvl6e3+V7kcgc4L5wHx2W/bSqJXWA1ty1lNLTW88V35mOnrQRx1yKa6OME2wVvxBm94DGnU8A
	s0UTuR612A2c/2E6h6EmwfTScg7apQfj/tL4yr97FCJFO7cBOt1r2we+EkAgEcUuyHiuunC7SuO
	BKfHn9i8EhlgaPOEOaDXY4Bx+/89EltBAX8uvMctdKHyGz1JHOg9IlmmQXeb4k+3MYCE04FgcW
X-Received: by 2002:a05:620a:4709:b0:946:1dc:a276 with SMTP id af79cd13be357-9515c439b63mr290263685a.18.1797635228402;
        Fri, 18 Dec 2026 15:07:08 -0800 (PST)
X-Received: by 2002:a05:620a:4709:b0:946:1dc:a276 with SMTP id af79cd13be357-9515c439b63mr290255385a.18.1797635227907;
        Fri, 18 Dec 2026 15:07:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:09 +0200
Subject: [PATCH v16 25/70] pmdomain: qcom: cpr-common: read quotient
 offsets split across two cells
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
Message-Id: <20261219-cpr3-gfx-v16-25-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3340;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=K78PJjFo319OU6K/YZcSi4BWGkmKbS+PBk1WFibsanU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwrw+/fYQTR7cQtdTWQB7qQ74j6+Q2Jqvfx+
 wwZ98KbFk2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KwAKCRCLPIo+Aiko
 1SrGB/4xWBaH1pX8PYjGHIBsFP2KPC3NXmWj1sy7q7AUqPJAK0ZTQ2Hah5QxoqGqrwdF17FmBsr
 M7jAgY4QARSlIR7P43E8ZC7+vqxQAdjwbETwOWGQ12ebLH0cL3pkxXs+rGBcWGnkLyqYdLVIAUj
 yXjw4iXonRWxAabetXjAUdFWQRs8hzIsJPzrxS3nsQ8D7KqabaVk3JYAlHW7aVBGye6zXKKwTBB
 6/H7csDWr+JnnTzHaCmPrSdGKgtbQ1esiuQxVvHIvi1iqC1H/IgySxxALGWiRhBikvtwimriyHh
 GULSAy+abGJ4J3wvk8h/NY+YxPtEZObcGLMxugq40o3t2mWj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: YDj392ZJ2bLLApVaopJaeLZ5P1GCzGMw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzXzJL/BKITg9
 biWmWYi5Vdqd2yqkYIPsq9L1FFpW7ihTpl7wXMC0fDpRkYtinZ62TjjAzpNPcXl+nk+n6H072ee
 wCHfjWRLTjxmPrqo0vL9Loly3VYBO54=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1kluj2C1k0/e
 8uPSP9n7Bx3BFy+Pfh8xUwcmcpQee8fdqCRleuov55JQhdfuaPg9mIJqU7LEOohyXvdTKcMI+oK
 mGkxFdcdIxUKYsZU0VWOxjnUP9nn+M03nEwreLKRVH773gOWSz/ehdag2j40x2ARDjgUvMH83Zy
 iYxj6BXbdYDHmf4RalGSs3nodiuufoQc0ghVQ+p1kI/7MSUHQhk/NILbrEwL1fzeUQL/yXbJDkn
 ptJHUCVujnwYbh5rNn73S7wely+AKeVNuArXeQIpNT35JtGEhsB7fqe+qudE91soObcy54XqF6Z
 UDE7uR6Z4vIhTPx3Kw6T1YniePYf2OOEJuVPaIwegvUXdV0ugxQabtlFcC3w1Z2XsEI3kat4Rrk
 a9PymzM25wYlusU665LpCNJgD8Hax3BiwPyCPa/lTSeNZLA1ol9HlZ3khtLICMWvJferGcoB6iy
 njjB6E1y9UtHMAXSirw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc9d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=eeCay0s4678IO-sIm3IA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: YDj392ZJ2bLLApVaopJaeLZ5P1GCzGMw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

On MSM8998 the first quotient offset fuse of the performance cluster is
made of two bit fields of the same fuse row, bits 13-15 and 21-24, with
other fuses in between. A single nvmem cell can't describe that.

Read such offsets from a "<name>" and a "<name>_msb" cell, combined by
the number of bits the first one holds, and export the helper for
drivers that need the scaled offset itself.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 37 +++++++++++++++++++++++++++++++++----
 drivers/pmdomain/qcom/cpr-common.h |  4 ++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index af8d15355ece..59831c56abaf 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -279,6 +279,38 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 }
 EXPORT_SYMBOL_GPL(cpr_get_opp_hz_for_req);
 
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset)
+{
+	u32 val;
+	int ret;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &val);
+	if (ret)
+		return ret;
+
+	if (fdata->quot_offset_lsb_bits) {
+		char *msb_name;
+		u32 msb;
+
+		msb_name = kasprintf(GFP_KERNEL, "%s_msb", quot_offset);
+		if (!msb_name)
+			return -ENOMEM;
+
+		ret = nvmem_cell_read_variable_le_u32(dev, msb_name, &msb);
+		kfree(msb_name);
+		if (ret)
+			return ret;
+
+		val |= msb << fdata->quot_offset_lsb_bits;
+	}
+
+	*offset = val * fdata->quot_offset_scale + fdata->quot_offset_adjust;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(cpr_read_quot_offset);
+
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,
@@ -294,12 +326,9 @@ int cpr_calculate_scaling(struct device *dev,
 	prev_fuse = fuse - 1;
 
 	if (quot_offset) {
-		ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &quot_diff);
+		ret = cpr_read_quot_offset(dev, quot_offset, fdata, &quot_diff);
 		if (ret)
 			return ret;
-
-		quot_diff *= fdata->quot_offset_scale;
-		quot_diff += fdata->quot_offset_adjust;
 	} else {
 		quot_diff = fuse->quot - prev_fuse->quot;
 	}
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 6919e7802483..c512ec4aacee 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -35,6 +35,8 @@ struct fuse_corner_data {
 	/* fuse quot_offset */
 	int quot_offset_scale;
 	int quot_offset_adjust;
+	/* bits of a split quot_offset fuse in its cell, the rest is in "_msb" */
+	int quot_offset_lsb_bits;
 };
 
 struct fuse_corner {
@@ -97,6 +99,8 @@ struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
 u32 cpr_get_fuse_corner(struct dev_pm_opp *opp, u32 tid);
 u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,

-- 
2.47.3

