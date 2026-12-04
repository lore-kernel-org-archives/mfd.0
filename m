Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363446;
	b=amsmQn430APp45p6A0//T2vfB4koXEo2BXFWL6n0d+33af43QdBqmXTi9APIS5nJyjsC
	 koDF9/m8ZJ95v+Tc9/d98XumR4pm1HNBoXCJHikWp1GHbktBmLWbUNQ1bnNZ3N6jR9Uz1
	 N1/scrcVNfjgPcXCEcLUR08zn0wEdpT8PLRuBP2gvdpNoJ6Gd6viWmIxhbnYtJCX3FNvj
	 r44qHxi3PT8JF1Y0g/Ytmjodj7x+uv6NjKqqZhO5IBHtEDgappJWJwBnWKN1jx1aDDi66
	 TJqda+4zsPFjhFDQZ5qibjLR1BMuDuI2N6jvz7Ok/SSdYZm2mqm1MlNcIf68ReXOE3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
	b=ce8jcvRLM+8Ih/y1ahe97zS+WWOSC093/RyxeHdZtTHmTur4VOp/6S4ayEeh3s+pjyv7
	 Qewov9e8o+78liHnAT6kYqcutBw6HgbMx+0msqvkgGCQGk+hXKzXkzsSkAaqq+UD+vN3H
	 uw0KQxAsgHof7fUN3CDCsjAPgnv/14U18/pFTlNCwJr+a1O/648uEmO/Sl1yJKm5nZJ4P
	 QMiU+cqzfoRGaZy658iUe6YzRXPo2MAv1Nk0WzZ1WqOzyZ0xdGpaSivuEjBxRsmpHxBH7
	 jLdF1zTB8+vaVcL2QqbP5oSkBYKfKKBBxp+gy+ViF+dkD0RGSOTS10XnGvE47tnfogw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjRgiSPH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYNCAgUq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC7B606A33B
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 05:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC7B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjRgiSPH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYNCAgUq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45MME31698871
	for <mfd@lists.linux.dev>; Fri, 4 Dec 2026 05:50:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=; b=pjRgiSPHUkvzI6+g
	cp5+h01OOyeL7x3fsbQlbWdIwTIOoYUzlsNecFdZ5izu/tTZML0omdt3YivY/rlF
	8e07EBh/q/sSQ8vebY2VICbDm8M2jnbvVwI9FirxFBBMOb2nsGMl0sswJMH9WDMJ
	kDl3epT6pp4qyP67UlBUMR9uTv4mmgb9vEOIS2lY9hiMqnyybUIcL3IMD6zfRER0
	XlVBUViljpUWmDkK0CbTA6huLzDjF+9n5Dx7cUcKiigV47gT2qca5a9DEUzfFbmN
	yEjZSAFdfw5YBF41PbGmpg7O5MJAmB7hLWTvGNuEeNYW5JOrFCRSgpcIzLOsnsSv
	g2Lw9w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xr3ap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:50:44 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so855744a91.2
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 21:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363443; x=1796968243; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
        b=hYNCAgUqxQiue9GxwM3ed1adtNznzcLIQ4rvD4Cu4pikUob7klV+hNIuY/ehH1giy9
         g17Mf6F7LhI89NG/o3ZLWEUsfHwEm5v8+hJGyClUC8PQo8Cp1AktmXnoErPnmKbIm413
         5FuIkNDmoc9+JH64lXhAbJt0BYgiEEzFAUwVzKtckRjrx2Isxiq6RHVMa8YyjQ2VSJXm
         h4ibl9NEX2WVP1H5dnr1/4lk8qANAWg050+gkjx0NQCOQFPT6FV8YWR5yHSwKy9HHid0
         ZgagaVDVm3iCjZVgXAFjPFKpeT43BOtg0lWsV6qn9SaojXwQrSkVk3xq2VvccQYH6Dyh
         nz2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363443; x=1796968243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
        b=hx5ez+W7jnVQUvpG0hJ8t5rwm2/0H9+yGtSQ9FZB+89M16vTT+UfeptLelJfcaY87G
         /Fl/0pbvSuWHhC7aNZ+tbCaM/NJ7eserM8J2cJzkiT8dZawRI5sxsqLjx+C7H7lrNo2Q
         5iBa6b14nm1r4YjEP60h14ZlJ+osTJp/GLPJljdUovSkbOUlBWzNaMgmbAIJlJFogZqj
         WvmY3X/lJUBTBDpXENujGp9zSZEQMWZZqx1xGLf7GKJ/qfH83/0eBnRzIpUCD5MpXYFR
         M+gTWvgD9zERpN2Q0xD8IqA6A4DiXXhOpnargTOV2XzeWgz5zF369W1ztq5QiWW0puBp
         Fj9A==
X-Forwarded-Encrypted: i=1; AL+hErG+AviyrI39ME+o1uELc7EkH5a37mZAe9iVe784YNJdpduwAH6RAL5H/W/FoQiMLFZisbQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+deNcLPhzZnCZdr+/SIK4c6TGWNNOu/KiFgxmsezl9lmk5mgPE
	62V44dSxPHQqWJXi3In+2HD6zSVlK/1p7cabM4MDNDIcCcIBGh4oaga+pAy52wYVYVXYYefE0LJ
	sD/MZDVSFetiYkQXNL3bONae9F5GtBp5SP5MyFKmhS8kjVHEDMbgtEU8=
X-Gm-Gg: AZFdTZekWlnZfd/vkwXxsHmcMPUcoyKhUTJu60StebhTMuAUU0P4I4FCvrBkt/niQgE
	AuN9OokQd4qtk1uv137w4X6tCxbyynYw7D1cply5x4mpPAEcwu2BCSzFgqXE+Lsp/tA7dycf26g
	/6mSe5RSC1BfRaozozYuoKXWX6mFhV9EdkENh9YBzZ5LEBkVEF97y5nk2HLMXjwVKSX9YkPJn6K
	On4x8jEV3a9iPc3QjVH3w1LtzXtNFUEJsELzpU8fH/eIS5ux2t7Ja2zBtW5wcT2QAnveJP12AQL
	nBIwrNAnsw9k3I4lsol5ow8jaztYyDHflbT725tt1XHp4/zmdI6rdCXvXcu30qeQLPjy4qxTl96
	LkjSzjzAAp0Ohirv+ICplI0+FTRKfRa7YehuePCO05t2w3hj2JwdDq32bdqpxKxeEvQ1t
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr847382a91.53.1796363443494;
        Thu, 03 Dec 2026 21:50:43 -0800 (PST)
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr847361a91.53.1796363443119;
        Thu, 03 Dec 2026 21:50:43 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:42 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:02 +0530
Subject: [PATCH v6 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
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
Message-Id: <20261204-pm8010_i2c_support-v6-1-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=1149;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=KZ9fG+H1Q7DY9ESZBQ4IQWSPZb00DXIlq+MsGsgkCzI=;
 b=+1h9NTi72WbM55TRSblLR2fKL0ADhTWpRgoMxgyq3uXMMnoYU7/fzIg0ITbPaiOAVEJxCbI2z
 jrCPJ3sZDVdCMJ+exS0pi0ZKmAqY5+C9QNdhi/rUwdzIRvfkW/1EGm5
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b1254b4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: MCKHW2zkMRQc0eHFIRBkdccS_nhiwAdc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX9ZK+hOAEJGTW
 WGBZScDyas0YijUlQamp40WKkZdHVN3XxNWlHsLwYUBRcWu6nxMeR1vwBtTrbdF4Om5p593SJYF
 qZNbxxOenOhyS1M/uSe4O3SguWu3ZZh8jbSwxBAXcvpiN4VXki+dxTRke/c1S6IY90REDbhSVt6
 WM0itBSvH1QITbEPWATpCzVs9oTOZLGsS+9to/0LST4fbYAOLnsPdMAPUbruFKIbJFTbFwRGIUE
 EQKbrLxMfl9jVgilyxa2e9VJLkHdij7kVnP6cN3E9ajJwFHXG3XiXhy+beLI9QGCO47U5EsNtvC
 rKPqil6fVT198kbCUDrfbUSWo+nBwu+wv+bSojJrnf8WxdwdJKbgOqid3PWViAERSGrNeiHXw2d
 TQm9eo7zauNM8FHf5TbhpuiPwZO8xVxpH2BwX35nw7hxDtF82P6jQKv2EiOm1eNM81SIwKHR/YA
 MMRxP5QMVKFIgIt8tNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX0xNj8RruKg3y
 An7fDxGKQJLaSZwQTBi2LSmavJ/9pqQpcx5y4iVwMqyE6gQTkHBL+Cx7eY1HxP0tWHCrpqbzY3e
 FRc1IpmMEClCD3pFGzd+UJLuPYQ2Rjo=
X-Proofpoint-GUID: MCKHW2zkMRQc0eHFIRBkdccS_nhiwAdc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040022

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

