Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548105;
	b=L23SM9Apksak/A64WMAe8DlJGC4lJdcAUVWnjWDfzJpaxiN9KwgqDAb4Q0EgzqpLVaOu
	 OF7BFcDMpDU/moWPB6V93uOXfzdUPyydM2qR3NJj4FXMDWYIuRCWWiOhFP7knR472Wjyz
	 jDe6ppZAM8n0bpO5VTAzSqIMVi5+QC5umKPmqo3mq6Ha8/kDFb6dpGaS/0ZaJK/IFLoGc
	 znn5buB3MFO4Z9SGGHcz0TyBF3WucxKeLjMccVjgE5G8G8ihujkAKK/M9hUS3hPTVZobE
	 qySg86ddt+fqkznFcqWehhn/6dRmVz0Lxp+jWine8PcvhXbkRndLAYMWuVIaa9koXkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=qsCsYrz0izWb15aKJGNl8mgllTRDjUOehUdCIhnxyLgQ6i2eniA6K70yPdbnXKxra5qE
	 vjTNhJGdXzrcblpUaJV/DwFWSMPczKWumAB0G1PazBzPUpQj3UJfAKLX+XqZwvv+XPwxd
	 5fJ71DdYF+hPAKCeB4cLv+11f8bRAiWY4VEjbJcs3E1taf+xxW05WvgJlKD3Yf60URYd0
	 EIZylvvW0ns69s2yfS73Sl2WGcZHaMQnIBYZSROXCRO6sL49aWXTVlpAO0KVOjRR5dlEq
	 6MLbvAbWX5W6quxlVlE0x+V6EWbbjGW/MfppTjOyKVbX/LU8vBjwQ/+3JaGQwGAApxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfzfNchD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RWxNXgVX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A486F606A683
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A486F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfzfNchD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RWxNXgVX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkpm21550284
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:41:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=BfzfNchDEyPqqnrb
	X78LZ4PVTJVzKfakNZcWYkrwAuQmFFxUKC5Wa6R7FqLS32rcZHmiV5dbXlIX+Vwz
	yBZ6mG0UtdPYeYFH9OFjJ09y4S1fdA74JDI3g3jI+Mz2cIK1CnEyyWj1JoDP+rrC
	lW1gH1KDCpOaMAEwCo32MR2rc7kdi9m+aGa6QuUv1GWNgcs0oDqrGVgJgZ8BR4sN
	DqLlZ/Ksf3BiurPAOy3QUJ61ETGz8y0bfNaKN9wwj89aeNUTvxt76atw0cIfwpnk
	WF/SdCaxzInaDTENfMkgBumcDLsW8Pi45Z7Ox9DCEyOwMFOud56TtY057bTaEEQK
	HnphIw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttk3y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:41:43 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbb34bd09aso6865630a91.2
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 04:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548102; x=1799152902; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=RWxNXgVXAubRv0ooCI7HMHdvk/V8iwL2DuZHr4E0ZWidwCPnQ9JOy3P6w+toEAW/af
         HJ3PAhNrhf5IcTs4WSeDHthoRfDntyhht5rJfa8/xvS2c2ggYII1NI6UQskIIN2MtuCY
         kxIcoDUbcYODFs9ZgTSfDRcIUhH4MXUqNiwME5cG3tuteo4uZzz4++rMnj7hM4RGV/9N
         1INvtD+M1xbJgw+R/5rpJ/SekBeFNjPRkx75QEHvvKuJrvMoFBukRAnF6883g9njGnJ0
         QJXORKFVyf8EudIrekmAWWZQQbTyPPhwuliTTQi5yoXcVEWnOshRYt+WYpLiHuW/CymL
         UlqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548102; x=1799152902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=iIofweecI6H0jPFUv1dFAQqyliWonknJLxB5M3PnU4frc6oU4Ls/XkySwa9vdcbTjZ
         fFK0gxhY2ZPR6GS1Kkldmh/y0nq6sK9Z+rmdlvwuCosJXjfqmCtGgMOlr6CDa0V80mLZ
         +tehrye6p11uNI+rNCy4FCrEH8LDVjEfm9TLh6gf+tBhActSnnZYp3GaMKRMI9rGzAvQ
         9KNSARp2+xqY2KSTG11c1pCRn8zjOkUdaaf1EaLKe8FU/L83lWwogEogwAxks96MJJZo
         NTD96wi/t4Cq00VsYjBLJmfPXLX7f1ytHvjGYD6vHs9eg/3lToWx/QI/EeX+xdPEUbiG
         dyhw==
X-Forwarded-Encrypted: i=1; AL+hErFto332YKTyb5KReDvFw11q0emEoOsryPCsq/owwInjL8xuMxgcJXpfmkUAg+JGP6wvo+4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHKfxwwj+FQRcFF1CidjDooLYfr2IuJR11bOMZAsuLWV5CxdtsV
	X8ARTObftVAykasvKBq4YTXH5tTQM4gu8PR4Uotz9aEoMVONXGqDBqlSvBH3SPWOnZ8nPy/egX2
	XyZ2aD//RO2rAbRxFdFagYUkyeQ9PQfmxrBuPyeqRBcX66yV/IGHimPo=
X-Gm-Gg: AZFdTZcLpKgfNrV8my3itF4X8AT/j0R47tsmA/3w0Z8Av93U4bqRsx6euwcyWRFl/wM
	Jd72wN9OkU2JMSEfeDQxA5NRR8Ks9ViPxrPEj0wTidltRESZMJ8k3eV6DJVucBnlfw1kf2wfUeB
	ozgFmjCiyF5yaTZbi30njvCUo0HvXYFGsINM/UARrTS8OcKtLC6csD3n5goxoprif2U3PmUbQkm
	FbzpGygzJpOyhMUr93QLwCI2QOC0vymyyT0XepJDkruwscGvId6PDkqNAsBv5sljaXZpI+n2qWm
	hIm+RYQEVM3uk1H6e+9VfuueDvZeMQzfYN4PsgjDQlfQFJLmy2iSeec7Tl6Wqhvwrd5fAB+RWLu
	Wv3IThwo07YGfoq7Q6Ctuhf0Zd7554eCgQFAKe2uo9Z5tO4Zf6tlH7R25tF5qAFId4NbsxnBRVK
	oNcOfXJISmfo+ZZw==
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17981261a91.47.1798548102172;
        Tue, 29 Dec 2026 04:41:42 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17981244a91.47.1798548101689;
        Tue, 29 Dec 2026 04:41:41 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:25 +0530
Subject: [PATCH v10 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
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
Message-Id: <20261229-pm8010_i2c_support-v10-1-8aa52effc7c0@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=aqEIBxHPMzkQUaJWjJ6SpxDr+aIgOTav13bZsFWE6lxi6Y3Dp7U7DaS/ziHKHZzWW9ECGgBJh
 QQP1qC02ctvCboSDR8bKUz68rdXs6Z5FbK/1A6HsLzdbJBd9ql8ZRJz
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXw6qOaJ8ruJMv
 jJb4ZZEwcqhQ4bNBVQKiV0X8A4XWfCdvYoU+Wt09qbQMlFbCkq68K/c1NLjf+zKUHaMFHGY/hzt
 7v4CSEIjRRjvQ4eBl7F6VKTDM1OJqUI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX7pnXnWX/+oQl
 Ye39R64AETVWRAdGYCCtfKHP9gxN4//+Fwhrz5Wb4cOruh7AayigFPlH4UO2ti0sfeaJKycUpbT
 LHoIrY2UAHxY3+4HoczdysIF6GThdD9EKXu5AOJqBtY16IhLsFwHh+W0oMvpfLQwsdrI7nVAIhX
 pJrorEPa2xsQJ3qHuNEjLd+HUwvsECmdBV8Z4dAqbknerWzrKLDin/paITNsKJ+ALJl5udYrYbN
 2aCZoVP/Nmhf2QPrUMEHzqItePSeexxjIjz5eDuHxxx8Ss3ow8Sz4TEPaXyko2i7ToNPj9ohZUV
 4Kp8YLaIgJ7MPyGtjb6S67O2Cdc48LXZ+DuOriK/ZwOx3D0ICYVZ0ZSurZA7gaR9l29cMdq1Mav
 w8wxLQ9nerDN1HFdW56WxTdLVKHR7K/fYceTcTkTk/QwUH0g2ViJ9E8sRuw1kwv+peAukxxo8px
 JiUckLpuC+W3DU7p+dA==
X-Proofpoint-ORIG-GUID: uAiFet74ieNt8eE8cVjGW6F2j2XsKJtm
X-Proofpoint-GUID: uAiFet74ieNt8eE8cVjGW6F2j2XsKJtm
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33aa87 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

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

