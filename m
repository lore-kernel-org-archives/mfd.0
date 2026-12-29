Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548138;
	b=roQEQZG8XD4kFmGi+uourJf1gGUaxwn3fkk4bVPq4XePaRI5oy3CWZtF6OH1AtUEShOf
	 mPmuseVBTRzG8bK5cOIEFhwDe/FCiQGuoJqFIpA2SUPGJNvoQFM7XJ1uuA0tKCtx1xgxp
	 J9TJawQx/+J+q8irM9WuO8Eyg9RNAYHCQkNQNhfmFr2gYYhbQ09uMBuH5FSlUIPzuvXvO
	 M3pa50I2pCHbA5acdQlsDEiN6adOfrEj+xmejuxT/Y2YPrpDRUj2/SBHBNPViLxDmxfge
	 EXj0Pa1YbEcYWqVNQvmRBvcBuGp9diO+AYx16c6JshFqywrlsHgTEttEWB4oOb82Zng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
	b=bswMZcxaGu+ZsFq/8F30ukGyd6tpXJaYAPMlKBIfBHo0DC/UXefaDIDaFAkQSoBfkVgY
	 IfoqbGXS2g/9VwN8f83XWsauolFRSnYLFzwCxg6YdNH798LGMV4iWwbHSZgI8BJ3867oN
	 UsL9+T2eklea39gZKUdpGQ8BP3N27rZHeJMwMVLeaiJGtLpUUI2QL6BhZhUC/m0b9oY8k
	 wWFRXlOSW9vydfXbwy1CbSDf87W3A0SJb1fJ51+zYB5yGV0FoFn9GZbVXcVrIyLEJ6DeW
	 9AT8MLqFys9AmKLMYx7KwoMfp2FLOETGjiQ9SIude0WF6bLvjYZmS2oc+BZWvtzTcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovPmJYBe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hR/9kX/g";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FE9606A686
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FE9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovPmJYBe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hR/9kX/g
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkY0m074597
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:42:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=; b=ovPmJYBe4o6sz3++
	R/0x4UyPr4f6gMKiJr8A+O2IgN/+DnXY8V0EdQxnyuaj+sO7TvqscQK7LewGW9FH
	ay1rZ3FI7NziYSBwK177Zs5aiONpM2IjDkZgb0dRrf/wB1o5xCax56Xa6+nXLG0d
	Lw1GmSbnIZ5tnaHo1J+964Mzk6N721z7qocLMG9xh0sfT0J3rFAk7tH2cD7k9OuN
	J1nIIF+OuwNj/34CZXSCfNrFs+/V0eeXyCbg90n6FC3uZnJnxz+UByDHrCXONsUo
	EtqNyEuLLH05HkE5zod/rR9kwoup/xVsbmlnX5KmRJYLgOE6jH6HpaAveE6ivIUk
	HxskmA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn3wsf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:42:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba327a527so8531446a91.3
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 04:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548135; x=1799152935; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=hR/9kX/gBzWmt9YX+qpydzZH/avFFAmQAyckKanfvtw5wU74YHWFRc57UyMs7hWKWs
         mg7vY18ZaBJtAJyMNDagPcE6o2FLIImWiCqInC5InJRw/lPnQBMUwthXNhZJimYYuN7Y
         HsaODCPAJwbrP8y/eeQh0EI7xb96mQ1iqvimM3pNYeZbNHaJJTSyRWXaQIJ09YYXGTqz
         mycxoOsj6XRAmsrYwaFYUgUrvuEbkbC1m3STszefLov4z1HEC5Xa2JhkcyJKfLuVYjfI
         AKCOMXVF8xHOQ8fIIin7vIkg/Y8Ofx49fzRsyqC1e48bELFNQfJZ7hRh8KK8FOOSqd9v
         GvyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548135; x=1799152935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=EPX00KZIVXpKZ2yQlq3h2HS2ga/Vq+xJcgYHE/8s/4crxn0iGcSxEuuMGoLbvIL2cx
         6MhuqIoQ94rpNsdFfJb2b/YOodFfA/Ci1dcbXeF/j8hlBmzS0l07e6BfdCMxcC+cIVNU
         ydMMvS38AyQaktjcPN8uuHKqSxuU0N7RY9rOg5NeTRdJkk30nyEnsep4iI6iRTQNVTuJ
         cL5oj89EW3ChbrZXHEXXCV3yPWqBpsfSbs2pt05BxRQ9cVPtP9CWbq0sdvP+PCeR3gwO
         fCDF4WJ41QZsymgw06AjsV+cyxsG390cvA9ejwNXiGihk6lE0/WtfLNuPzDur3Xj24LG
         MHuA==
X-Forwarded-Encrypted: i=1; AL+hErGeO27aajlYTvXTbB28UO63JcRTy59o2haatuiwoSjiQKaAEQiSs0shnQ/4J/pVFk5ksZM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHxKiZUPzoMdKs2AfvZLXd36byA3A+1tL3TvKtav04aygU+tM8u
	TnEHNXV8lJhkyEee+tJEUOlvl1okJ9Kqd3fKQ9m336KRJfc3uVikozfLFrSrQN5ZU7IkRCBld+L
	H53OfAFZ1ycQYbDG7g/+4VL3/NeURgAZrlbYLYwqn7cx2qKFv5YJD5Nw=
X-Gm-Gg: AZFdTZfQ/7RNyrwxlI162KlIczOcz+rCr2IAg8lvCh4AVwB5KhILQ5V2EBx2pAPsmdd
	ZqaKhaexQedg5G9XzjnU/JkE/bE0aXMBgRlWr37H/PXfOY3El+1cHspbnOZxyOjPMQFcrkhQnaU
	VncLM44trzMZHlBYD29Be4L3/bYo9a2nWHsEIM8IwA2Rr5ijBh85xwBpdJlvNMtoqm69KmJTrlx
	BeG9/+YdiJccMeK2lqiILMFu//t4ueVTV61iBakccOrHW4RieEW80mz3+uvBOoyGIQfyteLrJOM
	Pm72FRkQ8Bl4MPN91CtfjCLD5MNx8jCV7b6lEt3LsEgRMBpN+SJJaPJGh4hbZEdXkk61XVjOU/s
	bck08/RMzZfKc3MFy973PA//xJTCLhdROpJu3DVhhB+SHy/9+5YYn5Xjammns/PCkEYrx82QCNI
	SoN4tAYOwe87cz6A==
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr21249039a91.31.1798548135129;
        Tue, 29 Dec 2026 04:42:15 -0800 (PST)
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr21249001a91.31.1798548134584;
        Tue, 29 Dec 2026 04:42:14 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:14 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:31 +0530
Subject: [PATCH v10 7/8] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261229-pm8010_i2c_support-v10-7-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Adine Vikash <hello@adinetech.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=4691;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=0NgYdDdhD1MEXzSohjfP03Oi4TQ/jM3cFEsjd3Jn7Gw=;
 b=0v4r5bsit0wHUmcHUwxZjI+kiKE5IDTdrGs3v4i4JV3hEoUVGpRA7cimNxpAjF0rnWfxwPzOC
 byhqEQNNiV5DjVf2Ogn77v4vGWrIxPs9jnfFYdnlPwN3oA2gmXg6Z1I
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX5e1C9WjaRLsk
 eTGurn698iYsqlJTvQjfH6+bxAdkb1uJ6UV6+ErUp7cQQgcdcspNJGKh6Lnug7srSSNZYNi7hYI
 RJLqDFJfPaqF/ncYNTNLqt8GdWiNYN+7KyRx+n+5Jhw48EBoDBsi8JvSigZrTZO7se95hPQ94pt
 ynNl8xCytm9PaI+U8Wfch5F+JVlFOLSd2rrNmX7qIvgPv9kZ/mcbcUY4nWkpSYpcUGeRe30Plnu
 4lm3kIRbjSxHB1k8QZ6GJ7SQf3LqRJadmPZ7ABThWm7/nL3NE3xqJyGnll+wMTaeFbBcVi8rosq
 1idEOEIIyCC1WvyFvConqH6szHofCP+SlMLOn7bExKmbI9SB7aOAjLB7+0aWxig3GBExDKHhgIl
 sF1nzrl+h6j+8TbMZohwtD08tZnfhm5VVAQxV5PhU3Bo5+h0Sr2RWhl8lvhSbGS1rmEX2mnCb4j
 Mpkvh+igJPssae+OoqA==
X-Proofpoint-GUID: trc2XgrcvcGHNoAdBL65oE0bxUEydCbD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX0ktP5dKc62Zk
 o4vz4ZJ9fFFTwlrZNmJgoo7sKT5Pcy3Uile1U7oJQNAAMCTI5Xbl2I6anBDOo5AynZ90tS9o08n
 HN6WFmnavbnXJkOM/3YdSRG3bG6V/vw=
X-Proofpoint-ORIG-GUID: trc2XgrcvcGHNoAdBL65oE0bxUEydCbD
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b33aaa8 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=BGDOunw4AAAA:8 a=lbcZtXRpr0qBkvjFNboA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=Qvf6fRXNrUag_2cH1x3C:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is often wired up with the interrupt pin tied to ground. Only
register the IRQ infrastructure if we have a parent irq.

When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
cell and its IRQ resource, since that cell depends on the IRQ domain
created by pm8008_irq_config().

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # Glymur CRD
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Reviewed-by: Adine Vikash <hello@adinetech.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 82 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 22 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index e127b6fce849..968af642a934 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -208,6 +208,14 @@ static const struct mfd_cell pm8010_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8008_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8008-regulator"),
+};
+
+static const struct mfd_cell pm8010_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -215,20 +223,51 @@ static void devm_irq_domain_fwnode_release(void *data)
 	irq_domain_free_fwnode(fwnode);
 }
 
+static int pm8008_irq_config(struct device *dev, int irq, struct regmap *regmap,
+			     const struct regmap_irq_chip *irq_chip_desc,
+			     struct regmap_irq_chip_data **irq_data)
+{
+	struct fwnode_handle *fwnode;
+	char *name;
+	int ret;
+
+	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
+	if (!name)
+		return -ENOMEM;
+
+	name = strreplace(name, '/', ':');
+
+	fwnode = irq_domain_alloc_named_fwnode(name);
+	if (!fwnode)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
+	if (ret)
+		return ret;
+
+	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, irq,
+					      IRQF_SHARED, 0, irq_chip_desc,
+					      irq_data);
+	if (ret) {
+		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int pm8008_probe(struct i2c_client *client)
 {
-	struct regmap_irq_chip_data *irq_data;
+	struct regmap_irq_chip_data *irq_data = NULL;
 	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
 	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
-	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
 	unsigned long pmic_type;
 	const void *match_data;
 	int num_mfd_cells;
-	char *name;
 	int ret;
 
 	match_data = of_device_get_match_data(dev);
@@ -255,6 +294,19 @@ static int pm8008_probe(struct i2c_client *client)
 		return -EINVAL;
 	}
 
+	if (!client->irq) {
+		switch (pmic_type) {
+		case TYPE_PM8008:
+			mfd_cells = pm8008_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8008_no_irq_cells);
+			break;
+		case TYPE_PM8010:
+			mfd_cells = pm8010_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8010_no_irq_cells);
+			break;
+		}
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -285,25 +337,11 @@ static int pm8008_probe(struct i2c_client *client)
 	 */
 	usleep_range(1000, 2000);
 
-	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
-	if (!name)
-		return -ENOMEM;
-
-	name = strreplace(name, '/', ':');
-
-	fwnode = irq_domain_alloc_named_fwnode(name);
-	if (!fwnode)
-		return -ENOMEM;
-
-	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
-	if (ret)
-		return ret;
-
-	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
-	if (ret) {
-		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
-		return ret;
+	if (client->irq) {
+		ret = pm8008_irq_config(dev, client->irq, regmap, irq_chip_desc,
+					&irq_data);
+		if (ret)
+			return ret;
 	}
 
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,

-- 
2.43.0

