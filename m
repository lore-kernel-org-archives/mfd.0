Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502159;
	b=Mka23YEBGPb/OE3jqp6oFvDRLrESq4Mk0nIP7CvBM2eo11jeceIKZpmtrMzSAcB+L0zm
	 6iwEbv1DBpKlSXHnOkaZIWtS5PwI8QUhRT0yvlXAV1X6RFehb0v4JZbDgbORNdN9+xZtX
	 ihR4CR1U7b3bmdq4qeUvsqoiuMdOCx7INdr2/HjKjo3V7WKX12XZeSQbOG5PcIJx+TyEd
	 PMvBJieRQXZaFiKsO5IzuHEE2XgGLw5mFNTc+mXN/rOo6hpO4H73NCKSGeixqCc9vZcVN
	 sSW7AXr0Vz4xXmtdwAqklGdg6vnekfUmH0lVtOD/kxYBL4WmAA92040H6O9tCOCfT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
	b=vWQL9RGPlTEEYwTsZileec6k/EcSy5YC3jnD65gIwq/XJ1Bp4rO0rdPLfek/I2wWZotF
	 mt0DCL5Y3MHrqRr1OXZX/soPZr8RWy6k2FS1N3hCIu/lXwQAVZIo/XJVGdHyPXD8YxJPC
	 Bi5tiN+RYhuAA0OUbZSXvdaVh6T5u9xoWa2edUi5waezks4p+Bmvkx6crO3u6PE4nNCsC
	 h2WQR+NmOEoZipWl5um14YZe6GqGXTIicMrPRYVXcjx7PnJO4NhNs8G9hIqu/qRgBfZVQ
	 TjDQbS6BjTrPu2Q5Xp5891nCFkPsSzdyIrSwyz/jyq+lww4qJYiEmy4XBxUJ2iJ10Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hv01lMf2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832F3606A681
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832F3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hv01lMf2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bikt2773866
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=oqp58MMFZUKWqSJU
	UFwOTXC0BzqS9xBabBVLKDKc8GptUMsyEELs4v0LbRWZfzRz24+ThR6U9YnKfolY
	uxjfcWEB4qrdx2MVmKGPEWtrAn7ZbxAPC3M5PhiTQppIvvDPzH4qciLFstTnqFBO
	JFbvyGX1tTqj/Et4G5a7+01zmgQvqPN0rj2tPsLzT65fxcO6/njEnqauYLSplydf
	x66elJyZiMsR/Oikx6kQ440FQeWT9InYcwngulpJ1DiP8BAmLt5iHkrgDHqeYsS6
	8h1FGCCd9Ub3vKQFmyWADrQ2fLB/LFe8Sm0JZ+XGRMoESCgFCRR3j0TWgXZwX+lO
	O1KnSg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygpdr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so64052085a.3
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502158; x=1798106958; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=hv01lMf2fytmWe4o2nvLFj7JfZ2fDaWpqLEmwKY7zGn3REqpGgzdaSTJanE+UieHG+
         HqgNRropbteQkcnvtM/uVpJuoBLe0G4/Hu+0B0+Pe2dA4W00PqVaCz5kPWKC1IBLdtoe
         MqQtI1o1enlkFdIepT6kKAjVhLioD3U/p/BBnVYDV+LYuK3NvtQWDaUN7sJDGyyj/K3c
         6lsXDIZKEzcm4QclEzlPRabHiGnzkMnZYFPsAPK3X0DTkcugtPp/V8pWvU3vvBwzbivc
         AVWPaMc7L2xZCdWxU0bTC2yPd+0pV8+qV6AzyF2DXUWjSEGNHMD0VqYb6miFKS8qFGS8
         K8kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502158; x=1798106958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=LZQFPqc0sAaC49PEXg5wLYrjFFVZ40nGYrKjq6/yugNe+p+hPzMT0OD0Lu8IMCJscy
         ThvKMGHA/S8uihbdnFzQTIGDnMm/2XXlaEZI3sZ4XJ/YmWCC9fwpipiJHBAcfcICgY9i
         8AIsFLfdAEn1S8kQhaL2HeoLM6mUqXx9XpWn3iT3ahtGm4GWk1O4wzQYnU5CF5iYPttU
         j4xJeQ8og5YE9V4iINih+Q3MKpjRZrjdyA4Dz9PsMtVwEmB4lJofaKf8QkOSWvg9Eckx
         wYCyLTRdHUWu+F1dlDzOwJrjJ6xVJPJwyZvMUs2h2ARYzVpsW5KZDkgYTLImgoofpAS9
         AdEg==
X-Forwarded-Encrypted: i=1; AL+hErH7YknJSnMB5Isw7L6+p2hMfwn7L2oQ73hex0OPbx8Y70Yq/46f60uLwfDqN43tn0atdAw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGUOzmaGrYeqJjdkVYSaMoshyXqa5dePKB9TAUkQiVZYMxktiiZ
	J2aFAF47ffV+VD3do95lfo67194QM5y3ue+CD4YiHts0+69kOaSTbidA3ZQhwf38BtlMK5lXHNN
	H4uN8ufnkf5RdLZFEVXPFVAGyP0pevgZZTdwI3Mb0g6xhzH6Yzm7IOsU=
X-Gm-Gg: AZFdTZftN+mm6ZUOu4rUAO5LbZOOO061m4I23lV7k8rZlzBeotnuhsKCbw+57Om1aZ7
	tNWV9mjJRa9ygXr1efYs5WoA2IHaOXTlMImzRinswSOlcCyGb1kjz0pXeZrPiqm+x/yilzFSfth
	lH4XQJUciStLiyMv2fkG3UWmw2DVu7EdyugxP7LmMcQmlBkhHzUoGDxQhxBMS/PcLRlw6RfXLTi
	0CCRbVhDgGlcz1sKK2p1bZqVd5WpTIB0X3JJuxhDBaRFusYN8wRQmwHHJBi/DG6PDmM7qpCUShC
	dhhbxhOBFcSyd7pH31mLr7Roy9mliwbGOO84DlvXj1e7OciCkqQi78l5iwVaBxga23y2lM/xjj2
	KNVw5e+brHwrV7TGo6mG8dBrkks/xaalQj8pGQeeWQKCHPEpYlmW4z31x8FDEPA9Kx7AR5tPsLA
	LNJs2IDoVrXK8EY0Ycv0gYwSICeKSH9t7SKZVV0bifpee71QXCGPhIesEhLLAepxZcv6LiZuH7
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183622085a.71.1797502157928;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183616385a.71.1797502157263;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:59 +0200
Subject: [PATCH v3 3/7] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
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
Message-Id: <20261217-sm8150-display-card-v3-3-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TBiI0H7+DOjTjsUr8/NO2YcrTzT9fDa67pE
 kHBsmIE/VaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1c9vB/9NgeE+ygFpxfPOO6ua+DIsN822lnRq/jeTL5/u/hFcsqrrn45MLiZUqAEr2rpB+JOsuuX
 JQ9uQEHsz04WO9kmSgOLgWYq3z91D2rutLqk/xRygCBHkspoogV7TlF8KIz9dcseorfpHwC0qSy
 6O4eNitd+6KsXh7iz+/XeHF+BrEvwKDTd7J46yyS9fD7ekUJpxcSFfAEpDutJLxYF51BnZNuUwC
 1MuAKRSjU/aJXBOh0LiK2xFgcHkq2Y8txnwhVWQ+3StgE03heIaKmfKtKUb5C+ycSes7rmi6Sdl
 aEHTvYfmmWJRBdBNQ14CGzGTvm0rxoOKER1E3fzydP3v33F0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23b4ce cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXyI2/0WBEmQrI
 oh1ll3si3Wtt9zKkF2o8Fpn89kaMyqlDFrCNdd8EuHry0hdpTFhiiiorUl/xyeA/QvlaQ5Cwahh
 Hea87MToSKNzIVghrbzfc3eQjcn94eI=
X-Proofpoint-ORIG-GUID: aR4iXDhaNYmZFqSM78qtLuUY1r2vwhhZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzmNogq1IhO08
 hLgYBVnXWZQF6O+ZDtrBcN8fQbs6XFRqIm/WTtZEcykVTXEBWTzNLFfrUQcba41Y5qi/dRAJDGn
 rPN/z6WmR2L5MYXLYBCYhSJYvZbErh8X4qxXgeLcPWk/NUEEm4ahJpkya5m6HiEUIwAhE2yQKTx
 qH5p2UshAvdZBxVu++WN4rOPYmVObsGLZM+UVlk2ybuuW2DcKAXAg8LMr/88W7mmqHeCGWCSu0e
 XooYnMmGbiHQzEzwkYH+wcnwY4Mb70c4dSIG8nNMTMRZMoHn54aIo6E7F3QpHTEGWXHaBFwfKcC
 oasVSEjJtVnYdZaqpA4+HElfsPWHaDjVPDSJvQomdJX85Aj3PjXaWQguxFWZvYYTjXF+yFc1f+w
 KcaVB/VCfQPCaQo5I6m1NV97mzXaZcAoLB9F+Mko82tzGDo25Jy+57irWFY47O9YgXP5sKxQWb/
 ObgezCAaJW39JoiT4GQ==
X-Proofpoint-GUID: aR4iXDhaNYmZFqSM78qtLuUY1r2vwhhZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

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

