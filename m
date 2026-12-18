Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635152;
	b=1c+N4Ihkx1CAUSqq51uzBrML9DLX5ucHbbIazUo9A2EJ6+S7LU1TIrIz65mPXz0BuOCr
	 DviGmMh8Bbhd6O82kOobHSQpGhVzNa1WIVn466omksr761N8ahEHrpOpyPVhlbGuzA8rD
	 dBbahaOh5nnF0U5cbMkT0i36d5fHTTLXOiwidX9NV5etsXcJktUy148Si8ufzBQRNxVtZ
	 l6z4/q4qey3nYs+9rsszd3e7GuhpiEDk7J7n3Q3tq9eM+eduKD063OfvyJLfG7IHBPmoI
	 A8QXi6A5MvsE8lSYnEv6vT/Uuu6MMp4C60XgTsM2enfiPbjFlPXNn0VE+QRgyMFPY9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
	b=kyE10qI9+9GHOVWUOecbDv6yh5RuShBtkSUI4V5tsG/SDPpDthuBb+S8ulwhUKWVWsMS
	 yrfncyxx3jOWbOhwpC3JTSQ+AeBahTACUgg9CsX/B8UJ4cqArqFaJShBppsr/ArmChpAE
	 9i4wKpQnlc9BJ6950B3n+s7uP4CEicVpLyON4sRnPj/D1TjnvP7Ro3kCdZOowHFDxyiLq
	 URhU8CA0ZInrudNoT1FWontvHaZmaHGlqSnYgY8VYJr2loPV5Myl1YJZa0LuFQ6zlEcJS
	 9ZE4hjLSjjsH5YT1e+slqbVNSRYPMRdourhyXdOfXEjSqJE6o7TXjy8qB6+caWFmiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3YTSeZq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D+Bz52uh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3677B606A693
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3677B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3YTSeZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D+Bz52uh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQKHo3500579
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:05:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=; b=U3YTSeZqODOZgjGe
	FXzkWpeTm8oX0oJb+VEIFW9DbMVon1gF/628dwlHxlypSN6QUY7EUstb7Oc0Gjxe
	Sv4HqTH/dMFx37BnJR7OblLS1dmsJSpZcJb8gxFSrL5GJhrP0hKhns14sXo0LwYl
	7LqIL9wT7NlzAg4/UtJr3yrtEsfp4MbRPnlUbyjB9efMlesrxapVOoAfsP8uo61D
	q9QD7eUCD2pWa/j+E9Is2HbSDgjOMvO2D96H32LcRQH0iHQoLXAavcqeUi4AOQzH
	zGRBGnU2PGEl2KpBXEAMahOO64qOI6vTaff2styBPNxCtbDuOM3MCakixJ0SH7jN
	xd1NBA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jna2yrvjq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:05:51 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd8852f043so473648137.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635150; x=1798239950; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
        b=D+Bz52uhVkW2xVOCHhxPSVEhe6Ogx3PVXMBANeFJcBrhWjDWWr1sMTSTrd+jlF3WSu
         HMPK1BjsSNFM3hWPxbLVzZx1B3hbJPNidWVe2vYrCkP2MmSwvnit2ioj4FswSyBh4wc5
         Xmp2psyR6sg2h4fsG6IDi00sdo2H+El923REoSBcuZ/3QuuYRqGSyhPecgYQk0cGqwjg
         oDw3JccnvCpOVGCvpDat2fZXY7SOdX6GN77YYnn8juYqK1ciqsBUaYPRCT1leDUZ4yjP
         KDJCePmnynJHzlEEMf5BnkYQwJuqYZOAS+mKXCiD6z2e9BnwYCfov544fDgh8EylD4Te
         qBxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635150; x=1798239950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
        b=rGCb7TK8dnZWjGEzJzE5+mRR/0RPTELl7AspLL6Cf//f+2ZEhvsJILbiAcv7y9HeEl
         1szTWcJI4Om/6rtdiQcv2yv/Nl7OncqEl/KtK6EZaH9QWB0JMNAHuwQ3zsQj1IwQIQlH
         k7jroQfFolCwGHbfO2Eqc2gflntuDfR1MQ0MpfWwIbk7Duxibub7faNarusLa+RPlAA/
         MFgFtFxD/VAd85Qa42kCdEiFiFpvmbwBrXxzKYGP89bZ0KusxBkZlg0fZ2UzmXYNMJkq
         ZziGAdyTd8tye+o4ils6nWrF8xCsn3qTMREideeymHgLsOa5Yscf3KL85yvT3tfQtFsK
         bJSQ==
X-Forwarded-Encrypted: i=1; AL+hErHRisNZVDqgdPhoX7ryxNuP7CijKUQnDwCZPly32ZforJczcvlOHh+rbJ2dQLXTN5dytZM=@lists.linux.dev
X-Gm-Message-State: AB4q+uE0ooORXmAUjvvXyr15vzxO3FjVL57V1z7wRSgFzRft84pdPHSO
	P6lnk3I5l+zMW6YRliiWnupmRYcOd7HGJB6A4876+cj9t40GbnPrMgIq73t61zOFRkNQtp4LZgz
	e12JRq3nPAlHI5+xaZJhqn5iOM4DmYDXm5TejHeu5p5Ei+/y2KH3yxBQ=
X-Gm-Gg: AZFdTZeEOjNz+Dv+dYngLdhhyhDIq8EIuSgQw8fDnak32NbIB3n+KAUX2pvqSsG3l7W
	hALySjJ8HW6Y8Pkm2BF5pssAWax+G46psy/jtDVe+7if7XWcEXsqpaVrTwWEOu3xmIYsMfHz1nd
	FpeUjNUh80Hh/aKnvqLFfc20+HLncyORBa9avuxa24ksj5ebCc50vzgauB02uqJA1EFzbVEjV1I
	IHFXwr/dXtOgnuYX718HJwEJrqVIAKl+4TDAVCpcu7+QQwx8+zqj5AEFu5wcqJUg4k7QzO+aaZd
	/+6Bi/o9WfnRMDWImZV8mS8PtKjm+7LEjY4Yp7BVt1iqxY60dvB+ze1QDrt8vU3dNiTCUMxXWQd
	5rVcVmUpBItgMBiQr+++2k2i3eL4rDgdtto74PCWpAZ8BUyyeYj0Kp6VIZV8dIwxnhUpPQBD1Po
	G1Buz9t/Mm+wy2/Qbkeh/7iOSkDGlRJCgDOT3RwZeUwhJYfXj6TwUGpjDuLrsYAKgZblSmScqc
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id ada2fe7eead31-7dd908e3e7emr60246137.20.1797635150296;
        Fri, 18 Dec 2026 15:05:50 -0800 (PST)
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id ada2fe7eead31-7dd908e3e7emr60225137.20.1797635149863;
        Fri, 18 Dec 2026 15:05:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:46 +0200
Subject: [PATCH v16 02/70] dt-bindings: display: msm: gpu: describe the
 A5xx GX and rail power domains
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
Message-Id: <20261219-cpr3-gfx-v16-2-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2333;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GXldrBgrRhHiegHNUmeVAT4mV0B/3QlcGu/3jSCI4vI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwe8fYmMfI+ZDtqTOIa8bv4jZTjlDXxOY4z+
 /+aJV8MgQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HgAKCRCLPIo+Aiko
 1WVyB/4hzljJBPZRkUJMTwl3Y54H6YMFVpRxmp5VUQGfegsgw6E9Upit0QyBLetS/qeLHo4g0d3
 HEWW8mkH62swUNvgFJJ9tNYGY83KcoV28l0XnoY2C5EjBQALvHuI1Q0an1pGKHanfn8n0M6+JiB
 VLrAPTjfKtHr00KhK4jqOv+irOSqbRpeEY/5M0CYDlB880fqoWQzf/2IS+crw1GXvlnp+i9hY5y
 mYn0OlcDUgnQdU/NLorPChDpeMIjbLGhF08eJqbQajQjgajw5WufivvPVqMiHx0n1fSgcqf3k3M
 uSuPX8spAXeo5Q0VEH3wNX4U/76/D3OKWgb3G1w+uBQYEuoE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXw3VjMkmyn77P
 mPnoWrAAXcU5H6tzwIPqfCTRD071dpdICc7f9D7RzzYP3yTQsBZjMf20wPxZgsYmJRrQj359lhJ
 dlUFTgdFqRk0az6RHjY5AQZ0nyhJ6MY=
X-Proofpoint-GUID: HpgVH1uwT0dV0eJ72IwRlnTJR_IXp8NZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxH2plKhsg8VF
 FF2dU2UiGWlaxB96VvIAMdi1Dea3V5dVijza/wGPGahZxbrbMIF6a2bJ+9GsvxUS6ARN+kBz9A+
 tDM8nN/SCuau9Kbxfzz/SZpC49tf1CyPBySuYo2U7WU+EGmmtdr5TZOhhqQZKsiZpOrc34CluS5
 KcAYWCjMpgtLakXVvcVHWYFbRjKUS6keIwDQp2YENPNLm/88QuZk/moMt5ga6rEcW61YOGHzMZM
 6VVm91jX97+yO4TLr9NTQi3lWH+FhbcOqVhB9J80ihwJfK02Olf0+YPWpm4ln0Iv3QToFhkM+Wf
 NNdqBOTJVXF+59pii+1T4+bp1zy1bGGEluoL2q4b2B+7W4rkTPn66xHR3YHDhISkzb2bG8CKph2
 GTLgt7tNOYvy+XS6f1/X2mFxE14RLOLmnpsYrZtpqKM2jS4VpCDaVCSkVXSYKGH4NQ4fxFqowBo
 4Jh/wDfHuJ7ulxjVFUA==
X-Authority-Analysis: v=2.4 cv=H7dOUOYi c=1 sm=1 tr=0 ts=6b25bc4f cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=PToxhg0myYJN1uefbfEA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: HpgVH1uwT0dV0eJ72IwRlnTJR_IXp8NZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 spamscore=0
 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0 phishscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

On MSM8996, MSM8998 and SDM630/SDM660 the A5xx GPU runs from a rail
whose voltage follows the GPU frequency, scaled by a CPR controller, and
the GPU OPPs also need a level on MX. The binding allows a single power
domain, so the GPU node can describe only GX.

Allow the A508, A509, A512, A530 and A540 to list the GX power domain
together with the CPR performance domain of their rail and the MX
domain, named, and require the names when more than one domain is
listed: the driver looks GX up by name. Keep a single domain for every
other Adreno.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gpu.yaml       | 41 +++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..4142c78d5160 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -96,7 +96,12 @@ properties:
     type: object
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    maxItems: 3
+
+  power-domain-names:
+    minItems: 1
+    maxItems: 3
 
   zap-shader:
     type: object
@@ -297,6 +302,40 @@ allOf:
             - const: core
               description: GPU Core clock
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            pattern: '^qcom,adreno-5(08|09|12|30|40)\.[0-9]+$'
+    then:
+      properties:
+        power-domains:
+          minItems: 1
+          items:
+            - description: GX power domain
+            - description: CPR performance domain of the GPU rail
+            - description: MX performance domain
+        power-domain-names:
+          minItems: 1
+          items:
+            - const: gx
+            - const: cpr
+            - const: mx
+      if:
+        properties:
+          power-domains:
+            minItems: 2
+        required:
+          - power-domains
+      then:
+        required:
+          - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
   - if:
       properties:
         compatible:

-- 
2.47.3

