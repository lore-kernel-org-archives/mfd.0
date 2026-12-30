Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621807;
	b=k6I9u7AymeWxhcP/XPYowiocWl6o/EqgAmDcovTHB1ec6LYSWad1MoJeE/vx/dcmGhCZ
	 lCnuU5VXPhkHlR7co7iaKxTr8iZ6S87KSP8nX70geDa+bEvmpTJa6mJLyw5JPdfpP1gQ5
	 3lN15WV5WU99c8uN/dS7ZgK93xxM+hC3ZqHRp7StALdJLASrjTAqr9pRnqEyTGq4ZnaYz
	 +NFsOnze/Y+5767wudhIQYBDvX/dDwcs7ei8ZZMuSvTJGruWDQQTY5FgVbp8vzz2ivGYS
	 PzjBUO6NgeeGfVXEwZe4wZOV5OOdtNsqDbnIcoWhtYltowqzMf11bw5iRVv+FUY/d7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=P2NLU0EbyAhliW1ohA1c33FzAoLxuYmTMqQ3OI0PvvCQjcZg90pWnnThvLzR/7V9MO1C
	 ZTjs7NA4BwAlwwlcekiJ8JirPUDEGvM1CW0oKzs0+C1EOUwu7Twh1kgcWoMgWPUbvknZz
	 O9LXLUuzbQjhU5qRCppgwSLhIzVTQQl4bQJyWoyKK8Urk+0ONFdk8/7vEweSWK6e0VVQh
	 egHRDFS4dsTugWXfboBWtzd+rthjaSXh8XDvc9cUuhHt9KWsRL5EB0PeC8cdmpfD2XaWQ
	 aaAVArM3DRcQDUsdEC5yAgQDb/S17ZSQZyHTDpW894FSqKmKUG3Favu80ZwM/U7HJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Juhxnlrz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PiOdZvMr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2B2606A68B
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2B2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Juhxnlrz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PiOdZvMr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a7Yq1201291
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=JuhxnlrzGu0VCidx
	ZbxhmzF7CaF+ksP5Pv2kOKjXjVUFjVOD2lkeaGXEQ1XWL9O7tbu9F2vDaNU1Glbe
	gq48OwCVBTD9OjXzi7S8FtgqZJT0tA4IaQEV9I0K9PHDgL8hM9AGULaObi8TTVht
	L5YH8Rp2uoU1EXKwmFW+mOT9viudGLDZb6g4E/txzrsMLC6LLfDmJZHvsuRgDYXo
	yFbtjAtUxoWqdescKNrLMFqHPM7Id/e8fmniShnqA1skvHKhf2PYi5jy8TKmwoRC
	uZoYZE9ryq7drAsjrbGwlpq/2urKmqxzKW1r7oJgU8FhagbVCqYtFsmcYNv3B97D
	amZgmw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8a5x2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:05 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f84ff0f5aeso10613605ad.3
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 01:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621805; x=1799226605; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=PiOdZvMrEN9uYDoD+51Iy5x5t81gNzNunMDRi+Uf/tjHt63CUtoAzItMnu0YP70DMN
         rFzU7/YrwqK6wS+GVdadnqnugbzNI1zf6qLRq45vts+YqKb1ZesQMoDxqZZ+cyqX0IpS
         Vko+Q3nnfka7wQl17FNwQ6S4KLHI59OLWUSHsVmc2K0Tj+anQILKyhYwcvbkw5PN/9dB
         ojpj1GtlwQjoT+dv/LND8aLH5NpJXh62pWMbY2eYVo8DqcFwnqB9uM4PySQESMH9TVTu
         CXGqRKPMKG6nkZ7taD0x1Bp9kL1LqpjnsmRY9tilNE+PP99gSEQBgXYdmDsGrWWdQ8q/
         /oPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621805; x=1799226605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=B2O49fhfwBnCzfFgttlbI0Pdrt/s3w5rHowPK7hFTn6cfymWFAVVSV1lg7nwrAwI+A
         4M0n4xKd65WfvYxftgTDd5mhX4/b1VrBSYSbyBZkBlMiBJi3/K2Z7EEEia18oGZll22l
         oaCuUwQ6AZnQPFqoIbs4GLs+kpK8RdYgyZW+k41M1oN4Faf8d+tDZE5Ww1e08L7tcYA/
         JqD/6bLgiOT2WLBh9Wkdx4PxcZYkDn1QhM8cVlaLrTuu9CjdIiMj/Kuvsyts5PdhazlK
         lSrJ2j8R2A3FoakZxvXhXAJCiuQS4lOOWvAeUnD2w7bZRutABLGYsqnp1q/krjQYis7a
         eXrg==
X-Forwarded-Encrypted: i=1; AL+hErEG3UvFYsXCDm/QjmPxKJk7ijz9SoiqC8gttDY8zA/lUBvXCcvqickcuveF4b8UXvJ8+SM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHEmzqxyeem+rSYtQYgxC2rJW+n8rlux9om0/OmDtZe/IXQSwSo
	WlmNyn1yiNYA/8ySaxQXwqm3YOxaAWAj8bx2M51EUeA0KmTqQsW5ZwyZN5wIS8m9zwUmFwA3XtO
	UfKHAs74ZdmWzWaJlXXfZZicD3N3+u0CZIfap6QQiGfKTBVxSL/CeNxc=
X-Gm-Gg: AZFdTZc+CJb2KYGtRQoBdIGkuD3ZjOWuK+pZo9crTr/QdNss96dT/30JtE1GvLOAOQe
	ZsHLMbUtBqv+RdZKIlBCY2oHG3dCOpZ1uu/lSEGcHPIQjTH8H2MWpQ3277iV6zdu9UAiXdNmli1
	qNnZJz4eaGqlH6KX1kVxLiYrjS0eZwFpyEH1GB1A1LRfPJTAB38S6guplOgWwVUOA9EzKY4U4Oy
	+h998avHjFPARL2OrUQ+sIGA3HfphQCrKUfEb834ddZsysXhqB9Li2MotzrZX0dI1a/paNP6AFx
	VAk/yXapl5JBz7xX+jAvvQBsxVqaPEAC+yX1GdQ/Ry8mMpnowl7SkNSmSyF9C3uLqqhxWMEGxPX
	3fNTBX+SgGLdrUaFGmMzGHeIgWuXYXMlu+97EZ1j47s5LcKM+h20GJrLIPb+ordkoxReMb5CXIc
	YHKqmTqcxQUn7YJA==
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr244088445ad.39.1798621805153;
        Wed, 30 Dec 2026 01:10:05 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr244088255ad.39.1798621804689;
        Wed, 30 Dec 2026 01:10:04 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:04 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:43 +0530
Subject: [PATCH v11 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261230-pm8010_i2c_support-v11-1-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=YrJIBA8QotytY7Bv6n4TLdHazjzaIyAGelHpUyeDH/vjvpX7KUdm+37xetEcv6K5THnZgqebv
 CHKYjYWjRvPAfHAjnM9rJziSf73lelZfXjofG1IYeufUA4N/c6BU7+N
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX1Wkl/Nh1PKt4
 BQarGI6mugMmcDe/KTxnXHKbHS8I/moudw8+GHFPcHGRk0vTcF3NhhOs+ApSOad0Cir3rF/ZEkM
 +WoGpc3lvcYsNSNUB26hegMhDb8aKLfgSKj0JbvMQyyZvrR6xL0S6R5o5/3L2VZnX9A8gJJW3ja
 An7+ijYG/kp+y3Skn1/vXo56ZiF0B37m405VHe3Ux7JX0hfFNFIbo9Nc0MBAgTIdvH1Moe68c/M
 cPBkQQYc8trEvSM63Y5ja0iYdRAT24dTOYp0shVy4nQ33TJpfM2xcfTQpTeorXoxNVPfM/p0jNF
 L7DMOXE3YpvaF1jUOGUTtbstVYTPYdxzRsCWAzDdKCz5ilk6NJ4PNmoz9cey3MiPlGf6Pk2VLEH
 b94LB8IbrQ+CQu+exIqmGvkUTnEg3/pJn7hBca+FXRPTjaGy4atIFolCcmzTotexhwsmPeDOjS0
 QSB70W06OCIJ9PX8qMg==
X-Proofpoint-ORIG-GUID: 4llDFFaUkcSFI5vg8bK6xbaEDflRVUoX
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34ca6d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 4llDFFaUkcSFI5vg8bK6xbaEDflRVUoX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX619LWd6oT/+U
 fQXwMekeCBlbpaWu+IlBO938/p7y4I8WHzwVlgz8DegYhAxkTAGq4r9JgqIlDn6CAd7qEhCafJ9
 n4ph5iiaa8LtEluGJqR4z2cNK3xbS0I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

