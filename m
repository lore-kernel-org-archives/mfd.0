Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589789;
	b=NRrA1ACe6b5QZIyEzAwkVLVoo1MrQm1WZJtu4jrJgXAAmQ5uwO9iEXUqgvErwB67tElY
	 fOtpOn0km12r45cD4xQ1bUSryLObvArecxgPFd5w4T4QNrmlHiKL9Tzzg5W50EOH3cDIb
	 lb5yPcXnynG5jUoO+PuW7h3oKXR4GxqvTYZwVMC762EkhGL5Iem8xu6mCfTrPtmqArxMX
	 1OKkDmoWwTx6D/o9H4NpfM9Nk4SoMYu7AkuRB6dWmRTM+HlUhXPasT9sWmyHHiq1jd5J6
	 68Xxt6wPolCrmMbbEmsAHPxDhIt5A5OAGBQYwFoGMA1uyfhnYdStYkAlm9dPOMHN0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OEQMM42cm7HenrAVC44saXYcD8/0dFnvTun+jAJybY4=;
	b=PKbDOH9YXNU/QED0KtrynHY3AG8DZCgJCL5Vj7HMDVY426y3rvoOzDVC5s3p5YfIHKnV
	 K30zAxJ+6Ys9xuDVdle/mmCiP0HFArjWS3x1D7fw7/ERO0N4Dq+pcsjUfjvmGaZxg33RU
	 ohFp49VAQbXw93JQy0093rUSBvQ5evAc6YBWqHwte4jYyUsTUu+ifd6JpgPvjOfsCysa3
	 rnCYCxU0++a/LtGy64ehbTXrOgvwclqzjUl5dBFl8j0OJwosWWg6uDRrHMhYWCYLz8M99
	 QbH0+gs8i+AflDtwcJWwsc7Csr36Zv0DVHjFcrkx6EfYHvFtTW5H6BBv0yQJCTX1/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncEfDbbs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dVECe/FG";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F02606A338
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F02606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncEfDbbs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dVECe/FG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PtUc2852081
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OEQMM42cm7HenrAVC44saXYcD8/0dFnvTun+jAJybY4=; b=ncEfDbbs7Ydug4rb
	JnfDlY5SdjKbQN+qleu2YW3DqDDLDxYL7rXzfcdQs6wMwz0BcOIojGlqA+KuabLJ
	Nqb94g4Wr20mFJTxqLdMvfk/h66WC4lml5hgQK2b2tVHpqxdy3Hkej6IKD7LdQq4
	hxCk2peUVrQBNcFKAfybWh9ll9h7LP7svsCZSQ3PEGbe94T44M/OoGBLX/+t3zYB
	Yr7wnw6ylS9fn2n6TUGEkt5w+Bujr1Rg4qwU7KY8Mn1CnJdMD+UkR1sOXNOewJu7
	zDur4B2pPKaUZZlVkFLP9vfkZ1I7Va/V7QkCp9NSGAEaW5dvysS3XH72yOu2wPsF
	LJSeqg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8yt8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:46 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2005ce21so335688685a.3
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 02:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589786; x=1798194586; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OEQMM42cm7HenrAVC44saXYcD8/0dFnvTun+jAJybY4=;
        b=dVECe/FG/Bgv4K7HRrxSK+kjCiGQ9iBovG/8XkAor5HMs7tkgnOkrzCF3wADXkItui
         Tgz6ZkAkG8zs2qmclGLu5dU6H12O0IzC/N5r38HBA2asX3rEBIKDlri2DP97jA6lGJ6m
         TuydGbJZueRrCkrB1x7zB1HINJ3ffZbqIlxvCaBREqTWvqRDaa6ynSUBGxGzKu9H6rYx
         i6Y6JsHmx8iEAUwLdOAXsNe6WkA4vyCNMFtGgI9vNiXA5u5AqK2qxHlKWKJ/KZcg0FeQ
         QIU+L0ziGFN7NZnAdkYJuriP8m5qoltnD7gwvw2T61kUkxtS/qxmXaQ9DxK7UC+0lXb1
         tQXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589786; x=1798194586;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OEQMM42cm7HenrAVC44saXYcD8/0dFnvTun+jAJybY4=;
        b=a2D5VzAZZQr+5OQXRQ5Dfmom9lv3H/PaD3WD6aVtJa2fjxRoOHG/ou+ROaxYG2ssYn
         xw3ojMPDbMJ+mT7wd3MenKPWUemWCr6pvFGAS658I2h3BzesM+2GHPwTRKd0xGpb14vG
         B2H3r2VWaOPnb1LMN6uFPtdfOdfMOmxB2wERNsGCujzfMLCTWev07fs13EQ6g3qx2g/K
         sZn77B7fe/wwFnI7HaDIOTewkSLo0rAF08zzJtudJ4RsnC0Sao+8J3tXtW6SauucVFBS
         c52R3HCjFO5bDOXUDu5HeSQMbxlsKaPAXmsD2NVou4ZiqoyUeGkqmsiGM2107bO5upVz
         bxig==
X-Forwarded-Encrypted: i=1; AL+hErE9ScQUqzEtIfG8EPqhfqAtsuhxQB67uBkuZT8+CGv4/zERsOxYIHmJXBIWvanf0Aqg/14=@lists.linux.dev
X-Gm-Message-State: AB4q+uHXgr8Pf8xdHdotRScFV3Q4LxD8UpqyZuNs8qfIAs8oMftB4SjH
	9yQAxl+eS8Wkpon2Tr2kdYKmTtZu4bFrBsEtnyJyL0z4g0easYWryEEy7HgyxqwvCBaE3X1LePd
	djecLRRiAmgFbp3ZB+7VWVcFp/LrVbp6Oem9lqbcz6Sf1xQPhUy/QFsQ=
X-Gm-Gg: AZFdTZcny8CDlA7bGNflml+qZfmxJ1GdTxNiyBPaIp3xrpnyYC5xkbFtq5bWapPcfsG
	9+ZnZizl0ndECAsihdMAypfooTiixUAvM5cOkuycA9rcPGrSM8sGK0hwWrq5N3io6aaphqWRwYU
	QS4OzI8XZqni6KtYxjQK8XL2Ue3T2w+o8DxS4f/PfQptX8AGR45lWswpg2iGX4QFgQCk411Pja8
	rKpCe4RZYZYz4EoT4EPf6hPFD1tBITvcJiIvlN7g1Dn+eIexD2fzrk34/q7cO1I+OpS1/vhyK9M
	rLOQA8PeDgj4NWVD9fqnKEt/sMehOtQ0H+g9iC4AnSKnCEfUEgRQAp8eFZNtMocrZrJGo4ODYOM
	fbwzzK8n7Jf6M0KCtMECsM7cGmBX9kkUEI79iZz+XW5MNBfG49UkgwU3L8TX714CBQO49/2rLES
	uQWyntCbuB56R/8mvbRwKeddG+bVl3L1Qbwxs0Nl7K04iCwANexiBvwFfUhHxW6aUiglPUZeSXx
	A==
X-Received: by 2002:a05:620a:2907:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9504d70baeemr331353585a.36.1797589786163;
        Fri, 18 Dec 2026 02:29:46 -0800 (PST)
X-Received: by 2002:a05:620a:2907:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9504d70baeemr331351385a.36.1797589785731;
        Fri, 18 Dec 2026 02:29:45 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:44 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:36 +0100
Subject: [PATCH v2 2/3] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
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
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-2-b2c23a755b4d@oss.qualcomm.com>
References: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
In-Reply-To: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1077;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kkcX9AyYXppkkzlKUl+sbnYBCjcCwBS8eWBdyowr414=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsRKgGrsYtdxIGJXkC0AQI2cP1MHt3FIQv9m
 kkGbjlPGG6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEQAKCRAFnS7L/zaE
 wwsiD/4g39Kwt/bWe9EltmH0/d6d2uyUoaw2tJ56yU5o1cx95uirKhsoO237hSANMnM3v5VYVOK
 9olKxdjFtlQQcuIWNAZtEhZUHy56lPZupiuo3yTYjIoxyP06KGZNIQxlT+Ej/O/la9kb07Aat7j
 wrAdD+O9+Ji3E3k453qhVIHLPHpvTPkkVgNoLXrSDSy8U1AXVzPsdKZigFWloL+iZXwLbA2jBOo
 tmD772NNr0skXH+t62R+njBhi1cqxYWwcHVvd0FPPcRSAB08k4JdJSvw8V9N5VCiMXVK1gBqegw
 h2NqFTTG5weKaJN8W0M3nLS4Ivg+UQbX5Sn15F9iloLGgUjIy6qCrYOt2kd9w03RxylaM+ytmxT
 qYtQWaAABP0ZHABrQIFrZyxMkUe3TjcPnlCK3MCKJuF3vknX89fkcld17+Ecb9WnxwFJr3y3kBl
 3JquoUbXOmkW5AEWTTAMDFPOaSN1uZGouO8DfPgGWal7L7aRizA0sqZhzDcuX1EKdXRKGN8Cwc8
 WcV4ctM8iaLK2F3UjhdrE22su+i5RU8WcvGlDGbfCDW15RlYc3lIdZGJjfG3c8rWJmjStIWYAa2
 JOsn2MhTqKBN+b4KDvs8N6wCZghNLZUb1zTZlUzixnaSv2azTO7hs4ED+U5Uu4m63gSIiiSbrJF
 Mx1Ajhs0rNv/BbQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: thSQJqGZnGVvRRUnWzknQdMnorxWHSG5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX/CCaYfn65iWO
 Sp4X8Q51yN/WIej9N2rGb6LBhPOdL2P4PyC2+g+9tfmFfekaLshejh4DvcjYC6/ODTm1DE3aaG8
 006kfsWsmQP2tiXq714W4TrENWPWBmI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXx8DGugMZ6XuE
 0L71yqvNuYyN221gqglNTlULx2TdMCE6lKPXloyv42L57dYW2nDNTAlKNuzO8F1zLjjsq1rynQR
 jOaVNwZqZyHaj6hjTi7khvQ+2rin1jLa6BYHv+e0salet0liqFTpjBNPYhH1/4bsO8O/EW7lzlM
 XfgcEQ7shDDW4P7Z04lvvYmuq3Pg9hOSFc2gb8m10pzyjM6UQABLxhwFsaHeOp9hWy1ttmmfRRu
 SwylktbI8Nd+THwz46+Bd+zr5ZhYtCAQJawllLFiAbBCybxEj5oDTqYXjFIYEw2OLkuYiX8X0oY
 P+Uu7mrexAGhTHXEesh4wdBAUCKzD1nXr5lRxcQ/KT0CHk8mhFOoqZ3uF8/x/lunFZvVad3//j7
 +DDS9JjbiGGubwgS7rNJK5sM9Oz/V1DTiiVkL1fWbEC6j09uwZSklNQqyQz7yrk/ez0m+YoX28c
 PjaBL5SMAw/vpPNyWoQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250b1a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=TJNC8LzbHEPPVbfsQjQA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: thSQJqGZnGVvRRUnWzknQdMnorxWHSG5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
the same as qcom,nord-tcsrcc on Nord. Update the driver to match.

Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/tcsrcc-seca.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/tcsrcc-seca.c b/drivers/clk/qcom/tcsrcc-seca.c
index f24d9d2aad69df7fc89e43fb35426ebd3493bc1b..d9b23ead16978653c3852e76cbddcb800ec8d82c 100644
--- a/drivers/clk/qcom/tcsrcc-seca.c
+++ b/drivers/clk/qcom/tcsrcc-seca.c
@@ -121,7 +121,7 @@ static const struct qcom_clk_ref_desc * const tcsr_cc_seca_clk_descs[] = {
 };
 
 static const struct of_device_id tcsr_cc_seca_match_table[] = {
-	{ .compatible = "qcom,seca-tcsr" },
+	{ .compatible = "qcom,seca-tcsrcc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tcsr_cc_seca_match_table);

-- 
2.47.3

