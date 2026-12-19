Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678791;
	b=XXUY4K4FRGdt49Q7qkUKyv6s+0aM+xhYglcanWl8zPuo8OlGdtS/1ahWZTpPYPesmnwn
	 dlEzSv4kUSU4gQuS9h54mHvath6Oi+vxJD+ChT/RUYSKZKN9uRvmJpgqKmHC9Tg6l32mU
	 7eOBTUDAkRZxo4CCrhwBAcbaYwDl+HlwFmbJiFU38uPPzfaw2nSxbaEbw6GaiQmfi4cQ2
	 OutqBNBoIZUJnylNOXTN4o8rL52uTlxJXv5sJ8VmT4jJAUzfbFDSy56NdtzrrnNiHpAO6
	 vIqaMRISeiQ8RK3Xxc1NeJQG3/X59+JqcsnzA0QtNbyCObOGzo5wGQ3QfGD9HNkzzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
	b=IUixrayqinpHNxMiz2cPKrThqeNF4snfiY21rPWjBP60/nY+g3Rig5DEnVvEA5WG7rtq
	 gOXmwQC+hyohNXMPHnYz/suOylYPOtXu2fMARBjoeCBe3ec0R1AxZJDUxv/2ZBBZRhPLV
	 ZUGAHUYhAKs9HpUuFHPFDU6hi7lIbuwhXFGiQ0KlWjX1LwdVlN32pBftap4JX/q04xBpP
	 qMT5RnK4a19U2WTnm0+ZEQjvCKjTqEJBo6LnWAve65ocA1bfeF5jA67HrV9BiYzJ4YWzf
	 UHd7ARuOU8B9GEEjWPXZDy6o0r88c2lBy75IIvUx3AjkPpsSYohlnWxL/WEH9+SxNnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmJjtu1V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=flAZAu5b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2A4606A69B
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2A4606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmJjtu1V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=flAZAu5b
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uQxO2719469
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=MmJjtu1VJElm2Mpl
	y4cjBLajprXtPQmXcfTbgZ9kVVwK85ACrNp5eTmsIB/9mTv1fvjgpO+iA/I8wl3R
	SHJsvrmtPfBecIWGKhSLgbZVTDynzBRrudGY5JRxU8kjEYicEGjXgZKqcGQiwFqg
	zs1y9tgBPuQ7k+IsC7bRImqGXuWBvmp5pRmDPcCjndbamNIn8t8ak3o8aRMJx6Bu
	0HulAmeeORxk0XuhOJh2NGtQnPOqlUF3sKyEm39/4KIQreKgOqrK1FTjE1sikAwW
	DR0nunTY/ONgLkKRoB4H3DTXOxfDsh+G/Mnheii02SOxLJxPKYvFSIUPGu0M9OyM
	f9sZIw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8nmy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so681377785a.0
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678790; x=1798283590; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=flAZAu5bDRgva6X9ywkXWteYPiaW3SKLFSgPzEGmlKrLI3Js/xCUVD090k5gGrMk+2
         s6JIJEr/QhFeTgXjKh76EyUUg6+gFY4XQlDbDyF+4knrOA6otRkPPazxwr8KHtS1t59p
         n6lVVjEhxH58oYvWwdWi2VZ0G2EqN/1zrpZxiPyfpJDQ5KvpyhuQrPN0jM6FsYkULeGe
         tBaDIyS3PG/5HLdYlTj62Oo1F97Tv6YScR9LnZYpV9xPdP6BxRI8bOfKl7qcIXpfVv1r
         fAqerVj3R04E4u6pApSnafEff2o5wrwopYcFZCbF0WT3Tj3vuflFC+WZkNsk2xLYoUS4
         CLQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678790; x=1798283590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=TQ5weSVCrQQg08BYkW5WIHkyEfwyD7gm4w2bUc0nTl0qtoTjwzMqPxK2QTizrzrqPz
         /6lf+ss/GeGhQwJuPp2LMfxSZQkHRPjVs/AewBnNeJ+oBKvUIcOUzl05Yx7uXtd0u/iz
         TGh8uCk71lFXs4F9JxVFXTXo/nINfQD8fD19y7LI79t+1CgjlvaheHB+7OuevY9JP9lK
         uNa/qyo8UXern2rLLfsJPLzo4l+EtxExcsbnVtpjDilZEZugektqow00yp+YxCr8u7vi
         hQzmLcZj7VMMsUFgVpuRtpMaeq0rcHGqNZDMUKFPd6Ii1OBCG65Qw1X4SR/3HuhS1L3g
         Mj9g==
X-Forwarded-Encrypted: i=1; AL+hErFGCx/E/8C1pCnB1u+DlIDn1PwlzH864/C923FzXuf7PMYLI0nSnW8EfiffByCfvlTLqM8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGNrWYNtMH2f2cacgoP9CjnZmLVCQF2pLLOYMK7PFTda3HsuE+T
	vP2aele12xAh+hGCoe896XMkwhue53784GUcw1Mn5AwLHSNLWeC967JDtXpqqKOQrvR4NAgZ+FK
	L/KqUyZ2NcYpgvBBUOMyrnerc6vGTHn9Zukx2Po3rN8l1AwkliYphsR8=
X-Gm-Gg: AZFdTZeQ7VVPfrOCx86/gWnrw9uXm7BRqp90zQjjRVzsBKiKpkO/J6o82SRwvpc7Iil
	I+XfKHBeASkQsa0fcy7EGk4ocnFNaNPoHN8XFd9ASW6iRXJ+zw97ZT48H7UG4X559yCXDOYX2SA
	9T8W7+BOPiUS7hAfG/X4CQR6TwaUlE1Z0R9ItSwkyEnCbQ/JSkHt2wf9pAw10YM1r4pkV7t1727
	KmI47PARYsUFOLiNBSJrrFGoqpkT+M4uWDkvXx2OKcESTjl6ioH/as8J1ZumqhPDI36ZbqKEBfi
	IFkNkP3CyA4Yd3qhinU8tjTHVNNQmlFCvQOgEfbFgy+KGlPoov1cTIsa8piLu0BHeNtKUlMcQmh
	oRVWqJV7XhPqwOsH0IEF4L1gSq3s+rMXz5BLZUn2Ge2rjZYycmS2Ew0R7/3PCUvX7bvuZAQewX+
	MyPSvNrJPVhoW2m4ILogbWMaA5VXNUZ6sMPjaW+3nwvw7MjmaIPTl+cF2eRoA/7NGQ1P7TpRea
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id af79cd13be357-9520c421f0fmr149571685a.82.1797678789730;
        Sat, 19 Dec 2026 03:13:09 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id af79cd13be357-9520c421f0fmr149568985a.82.1797678789295;
        Sat, 19 Dec 2026 03:13:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:58 +0200
Subject: [PATCH v4 2/6] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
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
Message-Id: <20261219-sm8150-display-card-v4-2-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6Sn/jK83ihYuovif4xL6I44n57VUMij5yq
 DX279FTpUCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1WYHB/48yxvQ2dxp83HvTZgDZvoq1MBUZ2YirMnirskmxOK5rxsUHcqk9LjNLZKTwgXHL7RgkBK
 +OPXunhBGq3xg2nVWxXR82mQCSa6wXLTT3/34WsnH9XfQZ1OlO2TYkawP6+8ACy4bLWE6jgmUw7
 b00+ggnxHVzt34jBXGPT8fY98whiuEbVT8ilIavnOMgaGdXMdAXzyCJmOaF+7xTuNMF90EKtMHg
 AnwTQQKTWIdLFEnjXJNlpBl6Khn45ivSveG5pOjOg9kTWM0AcTHa7vLcw3h3axJgetXooXYrkqZ
 EqtZRd7gpg/QedyG75q9YemV2GCWohmnwXBVGfOHsrw58ulZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: hdmAqFOjaHJZjBTN5rsC9Z9-oWZi9I77
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX49NGCxdQzO2i
 CPISWxh2iM7MDWPc1hwOUrDwv9LSz+XZDcZt5Ed1056GeDMNAxzV5+Wm+32WwasAoIwTKAlPMMV
 ZmnZDjmirb52qwRRQ9lPBvk7wTvmSXw=
X-Proofpoint-GUID: hdmAqFOjaHJZjBTN5rsC9Z9-oWZi9I77
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX1NdnxUtu7y7Z
 XdqZWQ/IIEy82XUnomxSfUNfZlWWvqMwzWJXjSkklpSzeOlbsCyxKFcbRFqdU659AFG+QI4zLOz
 aTA7GxrkgAQdut0MzKIb66g1hlDNwQ11fF4KxYQsA+GfBuIptWl163gaOSq9RmbKQtGC+TPcD3F
 Rgc8ErutCXKP8ETf0aHqwj88LfVi/CV41j0WdhpNaNS+Cf6IVnnhEr+MVgBUrmA3ZHhAZVpo7O9
 4BvHMN3y4iw5k69ZHQd6c+3VFbUx0OLH3dNoNrWfju9uTAq6pqpJIxNM+CkedAcX0yuHtQ6sMYs
 171dMyD76Aj0Knf0H3YHdbqAZIw+ggf61ByDGkHvT9kzpN5o3PU+bvoAZugXZBKH2mcToeDKJJO
 jbj8u1rnIE9v66kfh2CF54BNsMgTt4b3RWVnULelUDZa3E3ekKDo1sfoxOB5Rt74GSOdBAuoifq
 gUWq0RYUmBpnFztOweA==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b2666c6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Allow the LCDB regulator block as a child of the SPMI PMIC node.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..8f9beb283012 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -193,6 +193,10 @@ patternProperties:
     type: object
     $ref: /schemas/power/reset/qcom,pon.yaml#
 
+  "^regulator@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/regulator/qcom,pm8150l-lcdb.yaml#
+
   "^rtc@[0-9a-f]+$":
     type: object
     $ref: /schemas/rtc/qcom-pm8xxx-rtc.yaml#

-- 
2.47.3

