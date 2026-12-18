Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589790;
	b=1ml1m0kdDMqX8dEIUBjapNtp7ZSfqcM2GYQAMY9nGSt/WuDCMjOPIfRIB1mYu1xpCRUy
	 TiRl4TxfU5E9Pumqx1eq9ZhSWNhb/9vkEb2KgI5tmja897h9egIH93I34gt6+rk44k+Am
	 BUPDPkwohOwcxIa4qx37KNef7qBvODvthq+M5kPc3xJX+QRMKPoq1OfL/JQjlPBD5U4DR
	 7vg9fhwBlo9pBoIhrdrhZXA9hvHN2kh2fPTRkABt3MttLGKrP+33u/1CzkeiZug32Dzcw
	 Gr1nM7IEmBwJGlgkkT9mTKghMOLPk70SN6Yv6gXNwwkGG2kMsA7WNtEOLHl2DSqv6uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=;
	b=hiiLhWI/KO5/gT7mBG6nmgnur2ZOzEgXIiyN4fH4c0YlBITgFTimrmHAyslCWdRqCz6x
	 2EgCt+kUCiwQptR3c317GJkrYJahgDTfJsb8SUptGtHTY2RNIBBCaCbVF0EnbVjI9nuYv
	 RsMcH1JE9+r6L1J5vIajO8Lckx73ETPLfE3u71P3kIYik5MhiRxlSjc5zWDW/pl33+MX4
	 CaAktmZyx8hywcdw9S1QkGoNGIJSWZuYo92lnWqlGMYZpI6qDHMd3fcDu3PTdJMbBdjcP
	 YmfEW135Rjvp1FazYuNRXc0wWRBjO7QKQCEZJHijAFspNGdJ00Eo+k8ycjIEjvusLXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JPU6obMp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="PfnKtBy/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C177D606A331
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C177D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JPU6obMp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PfnKtBy/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8H02015403
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=; b=JPU6obMpwuN6Yigb
	J+B1Gu0o+/UyMKUT64zGc9yZIk6n81hnkb7DSYiPLDzHF2ZRGWCq8eJlA4tq0Mi2
	nso2+nh76P3UEUSCyeDCfv9WqDWKlKrL/Q0wkpfF1IAORUmgSjfDmUT28vPBRptS
	/tnPW0vT0c2czb5jzcjbbaFb/XMTrFtC1ieCtqZUYCQBb2AiZmoOTqfRmwRN4Amn
	KAtqVjh1FLPBerJynL3oflrhNa3K5fJmLjAgYBdop2sqji9x6lLJDWiVvYBSxnoV
	IW7IAvF4Axhrm7v8ynEK94GNP4YBSrt3WWguJ1s0SvTBLwTL5KPnMYhuosemjaf9
	uHRHcA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab7a7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:48 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so392529685a.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 02:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589788; x=1798194588; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=;
        b=PfnKtBy/QvvFAeOl4Rn58chhzFLytiyKg2ntG7gx9MzBAkUVVTHtlGfI0E5DC0BjyT
         uCbYYbNvhNsr/xR5ne5/X5ScxGDuI8GXBma6+6ZP4+TVUqABvHllSmmQvUmbOgC6YeBQ
         7R19zgd/I/1SV5VMo2/GnyiddGI3/MRjWWHKEFrcKJ1EsEb2OvUdmRUWYNsoP+PkCIcT
         qdX94IsYIPMcDbuTTbHwddRWa6sk4eWlDP58G/eO/yVp10rv7vU19pECjDwypbxOJ8NR
         /8HWKOUGFF7kM6rHdZQH1ZaFtUBVEFiKAQsll56GOoVRKAxRbZoro7FDWU8MSbHCubV7
         OWGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589788; x=1798194588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=;
        b=QUGEQB3PDUU1Gk6LyCoFLllrGnBhVNxr4p3i4mZ6jfpkhfWo8Raq5m38BYVuH1s6TZ
         sPxnEeNmZrfzPShJyJkxeaowZyxxvRB1DT5bidER3XKvJJ/vhPTiS3iFutiKaNkVP8Zv
         29XwCt94vNEkEgqXhrSPDLKcfRUQvNHAO6coDAvSUn+Dku1rWjRRUrqTul66cBJa30ZA
         3JnFxaV8PX8nuLbkUck7yHgl+uAdAQKkAajqH822Bw0bLFxAD1vZYzJvCEw2VdgfZO+n
         W+X730e0jVz2nzyeB7R03ctEzruxDX/+SnEGl13tYJmgC24Ske4mGEwDFxJtN2O+Ylc6
         DxJg==
X-Forwarded-Encrypted: i=1; AL+hErFrz2jVxcNxDnrecYJOuyZ6/JlEAR+o50fQGhx7ewzT4wGzGUXlDOteh6P5xVZBdXowu+Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uHviELYqHJdQDLZZSPOlNW8FrU73D5hAs4aY3LUfUM7IF+MXgVL
	47UwJULvtVGb+RdPpTafoa0NgDkDaB9XBc9wzsDEBPk4SSEqa0cgrxMPMkTaegVbnjh4UqrFUzO
	cyj7QVKZTwLeAB6QmgMmadnbLbn11wHUyqhInYhO1gcNpvzJGv4kVbDo=
X-Gm-Gg: AZFdTZfQKznEAo4+Nq3ZK2o3GYFhOgxvzRMK8CsuTMWpdKJ1n7OwrYsAqws/YS2ZgEe
	RZ4+oRcm674u+JhX4mZovXyhN3DY3F4eTR9xd9K4m/kWFVYPakkDN2/vUTdzQlfEmDe90+Xp2yp
	3NpB/OG6y2ehsE8WboNZ1avYgYQ4Um6hPIFbqn1vHSwQIgzvRFiwIke7/D5AJsdiDXWPjB/aeZe
	OfsWV+FooARpOdE/ne1jWvN8IqfcYm3gRK0zAJZZ12pi6vZlaofih1iaySwAENO868WCmceV3p0
	+6lzslnHxcdC/9PHMuDu+UE14CfOyRTJ1dAXT3hdRlB8awhJGcHkEMhMVEY/Pl+8SGuJhpwmNL5
	NOIYcPbVvM/tnYqbi8bcZ3PyTIqspj2QyI8xPGiw7FxGthsFN+A2jtMy+vAn/HnFAlKC84tJdyM
	LgH1CoxwYxWlkR7FB081Zo1OhXFTku3G0EHvkeUR5ThN6GYLI4Cmwr/5INrClYSO+/TbXKZgQMc
	g==
X-Received: by 2002:a05:620a:1720:b0:93e:f9ba:6902 with SMTP id af79cd13be357-9504b60b62amr365176285a.9.1797589788036;
        Fri, 18 Dec 2026 02:29:48 -0800 (PST)
X-Received: by 2002:a05:620a:1720:b0:93e:f9ba:6902 with SMTP id af79cd13be357-9504b60b62amr365172785a.9.1797589787547;
        Fri, 18 Dec 2026 02:29:47 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:46 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:37 +0100
Subject: [PATCH v2 3/3] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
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
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-3-b2c23a755b4d@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=908;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=SO4vPC4iAOEalNB9juFzWDiYfoyKbZHu9okxo7RG1DQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsStPItTQvMwdodt/QT6jAzaIowpBQJEAhCw
 72XcdhbXeCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEgAKCRAFnS7L/zaE
 wxH6EACrFCxGTDQUWVi+fvIJqgIskLX54S/iwR3NDfP5qlSNuBRivKI45pDesLwGwsL+nEH/RX4
 15078TZsVWUiAKfVU00S+DuWtafhJcUrpaSQEj4cvzbhM0jO0XaFluSDq6W83whgzLIbI252ugR
 ProKal0nmC8gd8YSt3k8517h6eHx9YCjV6AaqvIR2fGM6KRoJUh1bxcElenXN7BhSwiPSQXx8OU
 /M9tgI82AJfw3iinlqfCV74WOPZ8YPwcKsrBkhD3Fte527JpA2S1VDuCJcw6mJWj5Col/PekrRJ
 h3VGQ/U5XTBBXcX8yDMZcaRCg8xxxhI2SFcwPfRHov0FWj6oC2IXWZ8/t973DkzP7Ml9KKTZIJR
 0pl+aKJ2H5yaW5+guvkCp0XAU3gGyTKp+CVpVJKJ50b6zr+vt+3TVTb4JWEPFP3GDffot9ozWpF
 U93lT/JPQ7+aWsDOV0vp6ERyxnRU/Vj8GoiTKXQjNYFCV6q56DMjiMLXkm2WxxtGKSohfgZHc5h
 oL+M1xjTGwfsDhPrAvSnYc9tno1tDeljqiPeOc0+4A3m7v0s/6pV/4k3dFMOQv/NW6hPDODAL2u
 NG4RM6J/xtuBh36Z5t5pNphN53+vg4k0SQkLAmWL6rQYIMQBUU2yt2QF+89vF9c4wgbGrCdbChK
 KdLhGEm2R9FEj+g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b250b1c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=qbvXIeDiz7mJ_XkFemkA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXxPd1cJvsP4id
 bzuP9L5rlbfjPcupoBd6bGwfIWFCjJWfTPz1ta0rLVPmsXZGq8OkjWclR7t1TlqVrikZQK9tPMz
 t0K0uo+TbTr7HVneVhbh023xZfQqp/g=
X-Proofpoint-GUID: pjQAABOAgX-bjMrb5e6ubqVNYwzkoyrV
X-Proofpoint-ORIG-GUID: pjQAABOAgX-bjMrb5e6ubqVNYwzkoyrV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX9IMLVWWG6dd+
 AJE1fEDzUGIzQ4UspfhdFWR4vQngyR3myvdpU6s2NxTbs7DjaX3UoidKkhqO4K7BaMWBTRIXVK6
 A4OCcJSQ3aIBXDyhNSIK6zHB3LaCGHnWI17dI30je96GgQl8jyaJoBVU+kHCzkNdZyxDkSLPXwb
 jIUZxifGdDCyDyag3MzDyRvmKuh2fvb54Jvg+JL8UXlRhiJIw24bpm9f2ZLQPzAU5kI/386LG+c
 CPc138LBIQ0Mij4c3X2UL7CTioaTAEnh6/NWo1/dpgLy2SSoWRrx5f9WVMOMEPHfmSVT1RxP/WC
 Rx2K3bzd6HjsJsKZmxuUESdSdmNnwZOTv6PDSiscJ4zQHz216YVxp57KdxI8gHH4rTCL/gvaox2
 WN8Tmd3bMQrCUAp/zUyZumhGzgNmSzC2uTIyz7b4kpltW99wAN5EOFuZiOLWCmf2w6lC0feOvGy
 Dp1w64jnTUBNXinvXjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

Document the TCSR register block on the Qualcomm Seca SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
index e8a681b5e6ad735e67dae93cb6678730f9ac621e..9bcbeb7a932060166bb48804cfcdb06d634104e5 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
@@ -37,6 +37,7 @@ properties:
           - qcom,sdx55-tcsr
           - qcom,sdx65-tcsr
           - qcom,sdx75-tcsr
+          - qcom,seca-tcsr
           - qcom,shikra-tcsr
           - qcom,sm4450-tcsr
           - qcom,sm6115-tcsr

-- 
2.47.3

