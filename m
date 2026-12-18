Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589786;
	b=B0SqJjfNIhaCHjHmEt6dOF7LV6A6NTdVwbUNgwHZzS9FWsN6Ta91T5re64UCDoF0H3jK
	 hz9uXOU6aZlF191UaKxmU5RIS7szj+0BzxcLmCRlCK020vutqnpfv/+QG6/4OMpXg2Tsq
	 OTA3FzOj6c4i91SkbnNoa3kb7uoSEDHT5V+YNIOU+rcd33NEO1JP/ceM2ZMOGVft/HQpc
	 TSgTTSax4fDCcZ9UUo+qb64jG2KEA38Do1vIiC8Uw+vlFFIRHVqa93mTrFXR5p0PUQni/
	 3HQNl1fycq+T9g//GqGknKD1pQMUZkMoMfPWTC/9SlKGubFNxms1UvzRut5B3stiHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
	b=VMVhIJjU7eeMuRuTZOGPXOwnptZbCM+ryr8oCA9tHXEQj18qgkxrLKWqwjvAPAvLXTRP
	 Ee1O1JpDFHfZsad3jP5+nZoBLCM9ID3TFZf4Z8M0VFbuA3/j0T8rEKSB1luQZenVVYb+e
	 SIecJxDN5aVZA45fKnt1LZdzC0Bj05PjyVmgpOIXaeIAExq4k8HN/L7nS5uIiYKHMeeiP
	 yv7Wf6SwJKWZYLR3nrWP2tnHxiiTpOaWs61gix8YNjUNprcuxlNYNzvTDjU2lQf7ejMS7
	 1xA5xNEZbRKwaDplnZhf71u0jakLoHUuA/oopMAwc+9vZ/iN4ThY9WCQq/F2824V7IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnoi2s68;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8quOmct;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0516F606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0516F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnoi2s68;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8quOmct
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5Zp3189083
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=; b=Pnoi2s68jYC19aj1
	uzhw52t4t2CdR/mJsKAs/N88g0IHMghl26oLg1AN4Va+9IxUqpQAoOm0jPGk6bqo
	DFs94HD7JsTy5iS9fVXmu3w9mXu984IQAAGQkZC3ENFLsyQFni1bpJRiaOcZadhS
	cT8f+ZpbKDQlQ6y37YFvGNMllkzsHDBavrXVuHSBjyBim6LH5xqoHHTQRsNOFq3k
	3o49UpK2yVgfLyVksm3lpLuq+g5Z6tZJnvMZGd+P1oAV447NGAa+hvvq4vPlDZZg
	fyGwJrnxEHfA276cnA7z2UVKxTEoxZeYxswDTa12RIggbnlhvPcIM6Q54H9CdoAI
	8DsPsw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313s4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so310398585a.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 02:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589784; x=1798194584; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
        b=X8quOmctMbCC/4xGJdrh6lvTsDnAD+jCvRCdExHckqmXJKSyw3QTCleCUuLbwS7Ujw
         CL59GYl3FYpWLk0kwCpRSc8Bq1xsR9/O+2bXw77D48l/4LjhQaoez4ZwdOB4ALgRVCsL
         NbGlW7FXXs5x52z5DdHzElaP1ffhLWutikMWSulTpRsHAld0R4osRZCr9f9DTN5+zXG2
         9I9U+UbFJngoaGCHy781r7o6CEkfcA5UU9xO5354vQWeOCEV73EQ1SUKZBebVtXKyZ0g
         SuA+Xz+gIfu/nlFlVRSZuqTYaiZSH+nzfJvPkszLOCfwP+h3GxOZ7YxG49JRZLZsVXFK
         Ffsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589784; x=1798194584;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
        b=Qf7W2ZZ7gc0+g6tHil8009CY7YC62vUObJvC/2ctPOX2cnMvBaOz813tcRq2+sFdfh
         7/DnW/XMpXnxmmjC/0pRhsztxcAsMsqBAGzNiGGr0la0ytOrnf9kmQahtCZqyR1aOwbE
         63a2k5fEzdWUeLAZz6467NIyHzHTmPDIOon94eePY1f0bn9uv/ytmoYsbPsvRM1gBmGL
         i0OOyCsft8aFEZ0L2lZI3/MeDy/zV0JMd+FTcEo9SN6PvaFRJZwjUXYTKYyrb8K+73bt
         yxEUp5MmtfzORQqdQMtHJbKK6DET3EoD6EIYpaup87L0DgNhITvlTxxkCqUtIXBLO1dP
         hCyg==
X-Forwarded-Encrypted: i=1; AL+hErHVhxeGFXvRKgLisCGQQPC6dgFvYRc4KgWBfsQA/QiRHBMfyJjz164TvilntrlrLFsbkwM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGjlCXw58yrvql7kwOcPKmzYVAcr7iVzk4x7qldSaKs1ogGbl7G
	b+vCgwEvSnV6xIXUhKcn1i4wNAW8V0luKxsfn1zFEbMXQfNCyJ0MX1GM0i1p12bxkmS+pRrp6GO
	ODWZ0rFERdDfFkL1jjQgvtlu3RJFNGnuq9R6asZ0Dq2+/aEce5sG8Hr4=
X-Gm-Gg: AZFdTZci1p8QsXtbujOh4AbUuZiz83MMEw1SoEQ/dej0LzA2wi+VxlPAt9LsSswZi0G
	htFScxxPVWRWMV4J6x/sWBLPxNuKYEx4oP+6wzLxxZPMjhgsz8SkgFZTojKffGENxYdkKfiX4ex
	YPllgN5GiThj++sDeHRMkmmdiSt90C5K9aTTji47kSAeUT9hx2cYm1JhUxbk/cmi6sU4cqw5Jzl
	tcrga4U25XMDYJ9qUqZd+qrbrhbtCYM/P/pEl4TEnR2q59vAcOiC6kWOAlninrzahpkM9LXkdES
	lCgzvoCKfp9bGIWsCRT7kNbNfJ50h0VcHxnVcgPs8rzZPgcqyWxEw4zir8Brnx/dHl1Uc4XkeR3
	FeM6jGf7QEc7eg3rnQgsveReGO+/z7P0tQy/9THZWpvGGFm6ooiPVj9b9o6LRPEdyzEJ+zwOtr0
	le3qGmdWz1IM2grRhFOlxgcoqSeGmie4Zkctl/857aa8ywUo9lRzeAaAG2hRTVvStqQjpZSC0yF
	Q==
X-Received: by 2002:a05:620a:414a:b0:93f:228c:5301 with SMTP id af79cd13be357-94f13843501mr976161185a.64.1797589784139;
        Fri, 18 Dec 2026 02:29:44 -0800 (PST)
X-Received: by 2002:a05:620a:414a:b0:93f:228c:5301 with SMTP id af79cd13be357-94f13843501mr976156285a.64.1797589783485;
        Fri, 18 Dec 2026 02:29:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:35 +0100
Subject: [PATCH v2 1/3] dt-bindings: clock: qcom: rename the Seca TCSR
 clock controller compatible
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
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-1-b2c23a755b4d@oss.qualcomm.com>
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2159;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=MZiCXxCTxRupwbtZY7y7c4Wa5EF5nCTpMFviuO3V56c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsR1JXWrO4j0Z0W0UAkRvVik756uOIWYaTX5
 1iYwHvjK7+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEQAKCRAFnS7L/zaE
 w6AkD/4tyrRH9lSfR5XkmSqqZNHC/tU2UedMSIbcYWTPICWxAimwmWjV/HpjfL/RF6E7VPUoRNY
 I2Lj05heOUoWKqpljXO1uiD2Q7MlUqRLTtcYZ/kfN7sk+oXUVsUbmfg2MtFIbVdxQ0Z/J88LA6g
 hZUrJQheaIu0Kua5eE+nLuvlbLFtpcjF/HThXtJqSNLYWUTTPwp3xgg1PSgaGJjBawhDtuLio9J
 nGX68ocEFmmNjRXxONKjO4P2hMIfIXQEC8H1SAmXNCEvDtL2bpozcM3OfuGWx0fh5vmUOHdgQyU
 9ib1bnrkG9HXZNIengU/cSWRA1jSb9k9HOKH2G+Og8wN3dgFT9pOyqz7WotRJGNQ2ZlclotPvQg
 kCGoKvJ+zgqpGk15anKLjyB+CImkQ0NAmiSks9LUiQs/VDHitBpnpeUwweor5nGUeCuktMRWkUy
 CKCZJLUEz4po4ebT92UaCOsTAstZs72WuIukxzKLeaKYBd+vJ7NInn5miSL/7NnMFo+rXNt6jg3
 TVzKTzuEvUkFnjugWoKjw/YxjgAClWpSZmUXxopIxvSwUdUzDdhekpQADY/GcBtQ42qzpXdL1wa
 v7i0N3+9V03Ce62kOZeeHe+T2sO4qCzRfSFuK6fP2ErzlkL7h2Q4TaIkSGoE6Tsla0vocAIG1bJ
 TfazcBDUvNM7sgQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX3F0B1cplQmCi
 yWrtlhofA7H63erRJT2tkR7cQ7/XUZM7alPKNqPJc/LzMk+J2QcbnhHvXstfkwe7I6Ff89cRk53
 mmTNdS6FUMRyhVhqRJ7us+WIHZBLmgQ=
X-Proofpoint-GUID: dD5zXiS7NxnEEcYws_-ASfdNq4OYW7lu
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b250b18 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=0T0GSI-QCUeNIzyyRBoA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX//0uEC3CQbZi
 XlbFx6re2L68zMdV8vuYgMk9kKf2MriploGAQbk27vRPjGbd7ylgZTjhvYXlO5RhgLWjQ8ZafFG
 9jMGYO9B5JzUrKGnsNlkxDUB4ClOigftnUAyPZvGnBLuBJ8+mTMrMYi1OlUfPRXucECtKeaW4UJ
 XbKekwQAmzOafS64Zem1BUyyJMpj+ENqDMzTgvCQGhCrkZQ4EELvIwALbakO2K/7t7ACy7W/nH5
 9o+0Tcrf1v5UOgcWKHV89kb0OCDILSQIGzJHfa0G0vW5ryYMS6q9bujgagKvwwVuCbQVnR7V0hQ
 ktkETJxbv+i51bB89jIkKHCPizVUmbI+78/Y/1o9+PbWld6V7TFA1LznAqA/PVSdHBaUfIo7v+t
 ZkXeBnU8s1QV2z9RGiNaMXTA4Y3EGSwddLdotXBNx935G4NqdGs7kpYjXtr72UIwMo0U4aOIF7b
 +wfO2dXar6YhG6vE1pg==
X-Proofpoint-ORIG-GUID: dD5zXiS7NxnEEcYws_-ASfdNq4OYW7lu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1011 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

The GCC clock changes for Seca used the "qcom,seca-tcsr" compatible to
refer to the TCSR *clock controller*. However, on its cousin platform
Nord, we use "qcom,nord-tcsrcc" to that end while "qcom,nord-tcsr" refers
to the register block modelled as syscon and provided to the SCM driver.

In order to avoid confusion and free up "qcom,seca-tcsr" for the syscon
device on Seca, align the naming convention between Nord and Seca by
changing the compatible to "qcom,seca-tcsrcc".

Fixes: 2606a05944a6 ("dt-bindings: clock: qcom: document the Seca TCSR Clock Controller")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
similarity index 90%
rename from Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
rename to Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
index c1ba7827cb83c26fb99a3905c287426cba30a4af..55d3db131bee7acc030fa68343862d1ac599b98b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/clock/qcom,seca-tcsr.yaml#
+$id: http://devicetree.org/schemas/clock/qcom,seca-tcsrcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: Top Control and Status Register Clock Controller on Qualcomm Seca SoC
@@ -17,7 +17,7 @@ description: |
 
 properties:
   compatible:
-    const: qcom,seca-tcsr
+    const: qcom,seca-tcsrcc
 
   reg:
     maxItems: 1
@@ -51,7 +51,7 @@ examples:
     #include <dt-bindings/clock/qcom,rpmh.h>
 
     clock-controller@f1d7000 {
-      compatible = "qcom,seca-tcsr";
+      compatible = "qcom,seca-tcsrcc";
       reg = <0xf1d7000 0xf00c>;
       clocks = <&rpmhcc RPMH_CXO_CLK>;
       #clock-cells = <1>;

-- 
2.47.3

