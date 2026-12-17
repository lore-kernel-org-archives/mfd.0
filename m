Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502166;
	b=29BPM0k+TrZRWvwcpNoen8e2FdLz8WzWvTFOn1rh/cenmmGQ80uq8IGuwws4bAMGLlw0
	 ozy3JSOJAXAE/LSNoCJwu8vCMEhAWUXu7DP90jxwVnoZpTOfjH4nnfnVdFrq7IQRhVx8Z
	 +LCUxLkX6dK7xEdSJl6405ToiBgsMmurvOudFQ+hwrxpwVfil/O6e3ZER+ZIdGQYhI/OT
	 GBENsSh51npknEMpTJ68KsUJlrSbeiT9XELfeg70BCHQFNaVJEGzSjDQ99r/r4sjl2S4K
	 e+fCnHxJKK1gOfkUHTH+uEpwakrsWwG7j5ru1ukkEpMmYqbzzTz733JMIlGef7INwGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
	b=bkEp1aCX+37bAgmQP8a5MMVGMYn1lhQNgnRHiflBnTtRDBp9hX7sMiH+CS4judrJRRwQ
	 0MmT04fxlIs5W8CqBVByYET/4WNNtVzDuf5UqNmySkY6ahpA0+OB3FTYeo1oonqSI75p1
	 lMLLctMK9ZMGPfVapiDPOkfzqTNjud3+AJLWVo4IOoSOYitw0E9s3L4p+qYlG88XAxacf
	 ZvDiu3uyjk82OMBMLT3WEtQo59OmLF7QlTe+fBypg62MMDoaeL0OksKsji7tYdwSYSIth
	 1aIAY8sT0I3RybiAoNWos2tzPZBO58L6DvL/wMp68eaefzVe+Y5W/O4RstK0N+kTxew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mu3BHdkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b5RnwxiD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F7A606A697
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F7A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mu3BHdkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b5RnwxiD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AXLh1013712
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=; b=mu3BHdkgaeO6sxWY
	AhS4qQiDJwapY1FDWijN5ok7h14KrNQtNB2RlY7Cm3p/NTRpXth8iPeTMAXx0X9O
	TA6av59XfBCPVx/AaWaaZRCG4SY6es+y2JeFp/XZb7gPdYYwEeg++Nn5ZbIdXyS4
	WbG0th7jbS5MsqzZ7iTVisxBzxH2duSfGm6eL0a1hZLpKjILvG6fcvtAhw1fFotV
	sJg/hASgWOIND4a3n5aQV83k+RkBMN8dx1aGXfoVFXBIYKKLNLFfgFzRRPnEs1yS
	MxJpDVDzCd84JD6PVEHYKKRqv7iA5xDFRW63GaeSEsfrzTEkp3r3nX+e+md1iPxM
	ZUM4Kg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg7nj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so129120585a.1
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502165; x=1798106965; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
        b=b5RnwxiDHh95ubgM0f0rYlL1tqcGKinHQl/dTlr44wRWb8cifFbSS0b/HkmNEPuUTa
         ZUwKNz5ljPkCMrWiF0sFKImbFyX1fDOfC7Snn0dd5PflKtMBT4nJEXU37Vy2CFmw/wtL
         KGtCKNPjw13dB+M/sELPpomEaEatTrhSP78PAU6MmBlnW0MuSJqQd4QHQZI+qf6/5oR2
         OVR3F9sHy2vI9gftsIlGNCfL4VwEz2g7koSlEF9ycelwONDWx2iFi/NXNfIc6m5nF+9H
         9g1aK4c/FHdqR5enC1Wxzdk0qKytUvViTMS+YbqIhQ3XUO4mCIMZMu0gEOePYG10WKrT
         vMjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502165; x=1798106965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
        b=ZQSGuxfZVvXZyVKFzFNRyL3vmCXh1QA1Q0LfkfcZR75+Q3GkpfpprWxA4wW6zzSJiU
         57FMs10B60SshrCpO8SsXaiUb8OhQ39vUywmZ3dVvSxJgMZm1OvXJi2Lfm3ws9jHyX2J
         +/G+sUiFvudCyC2tb0Tn1XYVRpviB0yRJ87CTeyyFlyRo+nLJVklCD8DsCyDJjj+FqOs
         Vm2Mot2oOnnqBwwb5Kr6kveKhdAoBkHmv2mn0kXxQGQnl9q3ZCVNudbFPWM88yTQvUFQ
         TUTQ0Au0pCbwyY5v0EQt7I45uO0f4suj7hzrhFUYGYOCVbRT1NPd3y4JS4CbhEvoOA6h
         5xXQ==
X-Forwarded-Encrypted: i=1; AL+hErF3cGmtF7fy8Tc9dhZ8vktkC2dZqQgnN/VbOSBoVnQ3d2JXhBKYT8nMdEsi5Li8uVy6nsw=@lists.linux.dev
X-Gm-Message-State: AB4q+uH2m+/ZnsaGBDRiNNeBM8+1eJ/JOhWstmAb9T7U4v7ssXS6j5yx
	6HTZzysKHeNmwp1OF6fJYaZ11MjuA9BG16qUG9PXp4823bvmtZ9Bu5Jhrq35LXSYzFhYOfGcwsN
	IV4vqThscvZ3RVekVgN2/Dr3765LA/wL/ESYfxoSVHlqL55QtR+FJonE=
X-Gm-Gg: AZFdTZcxgBZRsYGOSHFOgKrASPc9msGKdGnnflJPxD75oh59mGz8Akys0Fll5J9UFUP
	XD3PHulSJKVFws/WwgzZ04jg5WOKpFXkkezWpwKj6NH1nqfN3+3TqKa8bijizyEItmLTqOpay8S
	pq1v3OlCB9AaGs0EoSFynD9Uyvvuz+Qhaz8LTKTrUk1XuW4N22aXCghCz1T+Ptaw6sDeznlwGiC
	FMVWrioebIhsBJ4+lUsW9LPfGCnmkcKT7Q1tXHqsKAxypOvRXA8CvCznTr34o8kznd3+ild3hS1
	UcuAnaWEcWpxB3QLBXmvKi+SYMEQ42+rVrvd/NHoZ4nJCqRz4vLhOEhl5OWtBviwvxEyMAynAXa
	HrcGYKwLwSa3a2Y6qq81UF0j0CaAoFxRhSF3iQmd5eVizGEi1tGla4yFW0qSIduROCaWWl25Ls2
	vuv5vCGq2xpGvmGGi39Ki5u5FYYP9MTlTn7Ns6HMk1t7aHUWnJs2ocvRktxYaQ9c7Bk33UK92Y
X-Received: by 2002:a05:620a:294d:b0:94c:b159:dd37 with SMTP id af79cd13be357-94f0e97920amr192240385a.11.1797502164745;
        Thu, 17 Dec 2026 02:09:24 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:94c:b159:dd37 with SMTP id af79cd13be357-94f0e97920amr192236885a.11.1797502164159;
        Thu, 17 Dec 2026 02:09:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:03 +0200
Subject: [PATCH v3 7/7] arm64: dts: qcom: sm8150-hdk: add display card
 overlay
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
Message-Id: <20261217-sm8150-display-card-v3-7-19c16f1f2afe@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3993;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=muyrWJ44XGp7lNJ8sCDHllkxvGFgAU5l8SziSTODqKE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TEKAnFNo5IIOnqxrp2+xCBWPIx5iZS33LzO
 hk4GN1FE+GJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0xAAKCRCLPIo+Aiko
 1RJvB/46l7j/nBh7Y3VioOb2nWhyCCW6PDBOdcg41Ob8RUCZ4DZVdk4EbhcoGtrtxEopW4Z9jND
 Di9MYNCG+WcuU9t5x2GgWqY9LCIcs66uAjFfvv1T8IfOf3ZzE+yCLUwMVrBEl2o3IQinJ/niUFK
 ni/SN/ZQgw/JMMIvs9v4Nz1ja822Eu76OdAaeNAMip1sUikjgtw4axatlXIxFqwPnL1VVdx49wu
 B3hCGwD4hPHO4YLoZow2i9YWZ7hooAqpOLgkpyhxhMVOd8xHFnQR41T3vU7Cpyztj+SmHOT3zLD
 jLxReloVhvMNKKr5fKmB3KXakPwkn6L7H8m0kUscbOmPzMik
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX/A6gMH7Hr1P1
 VPJY8qhuUtm4/tTWcr098Oi59bncvm8hOzOr2CjohTQ+YbW6B6BKP3Alv3I3733FX5SLp+EDrEI
 cdGFrLRGPgRLjoI8JeuxGqUbJrhviTY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzLKaicvlUsez
 qVMc1A1IIM9JG3MU0cGYDaTqSjUKW6OtwMd8nWB7y3L0hLEysSgYjRWOku0AeTf7Ehhs2r5vazW
 3LYja6O50BzjKvvvKPmbUUPgM0aOlCrzw4gZFLaY2P7YEv5e7LWnlgr1tdXDumbi59refsl/ZRb
 d7xTBvxrkkAKJ+5XEigavXZyIDj8EluXdTWvN3byobfBD0fF4QjlDQLFm0nZ8FDvUhZk4MCth46
 F7WKEx8ORUZ1MKKfED9YhXTE5RT8EzO9TUv7VXocYAvo3WIe4zzCoqHnFlt9gRLGKHm5bGOUeto
 RhnS+/8ToKtfdxl+9ICi2qgM7f0rhQalqjPEPY33OoAl0W2tI1kNwuUogAW49vq2RPSpwPtzYJs
 yJjOzqlMc2+N3uYs93EELbTfW5Y1Fd46++QegYh6HrPFXzmRcQJ24wfdPoj2a1ZRsbjaImVlvo3
 5656HLtBWPEKhORbr1A==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b4d5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=k5xu95HCNwnmwRhsQXIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: ydqxk1dq0eFERsVpig4AiBZXuodkPAcy
X-Proofpoint-ORIG-GUID: ydqxk1dq0eFERsVpig4AiBZXuodkPAcy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The SM8150 HDK can be fitted with a display card carrying a Truly
NT36850 WQHD dual-DSI panel. It uses the PM8150L WLED for the backlight
and LCDB for the bias rails, and it is mutually exclusive with the
on-board LT9611 HDMI bridge.

Only two of the three WLED strings are connected on the card: the
backlight stays dark and the boost runs into the overvoltage limit if
only the third string is driven.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 .../boot/dts/qcom/sm8150-hdk-display-card.dtso     | 113 +++++++++++++++++++++
 2 files changed, 117 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..c7cd71b526dc 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -465,6 +465,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-nothing-spacewar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-lisa.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk.dtb
+
+sm8150-hdk-display-card-dtbs	:= sm8150-hdk.dtb sm8150-hdk-display-card.dtbo
+
+dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk-display-card.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-microsoft-surface-duo.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-sony-xperia-kumano-bahamut.dtb
diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
new file mode 100644
index 000000000000..bd57459f9c86
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Display Card kit overlay.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/dts-v1/;
+/plugin/;
+
+/* Disable HDMI bridge related nodes (mutually exclusive with the display card) */
+&lt9611_codec {
+	status = "disabled";
+};
+
+&mdss_dsi0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	panel@0 {
+		compatible = "truly,wqhd60-nt36850";
+		reg = <0>;
+
+		reset-gpios = <&tlmm 6 GPIO_ACTIVE_LOW>;
+
+		vddio-supply = <&vreg_l14a_1p8>;
+		avdd-supply = <&pm8150l_lcdb_ldo>;
+		avee-supply = <&pm8150l_lcdb_ncp>;
+
+		backlight = <&pm8150l_wled>;
+
+		pinctrl-0 = <&disp0_reset_n_active>, <&mdp_vsync>;
+		pinctrl-1 = <&disp0_reset_n_suspend>, <&mdp_vsync>;
+		pinctrl-names = "default", "sleep";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				panel0_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				panel1_in: endpoint {
+					remote-endpoint = <&mdss_dsi1_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	remote-endpoint = <&panel0_in>;
+};
+
+&mdss_dsi1_out {
+	remote-endpoint = <&panel1_in>;
+};
+
+&pm8150l_lcdb {
+	status = "okay";
+};
+
+&pm8150l_lcdb_ldo {
+	regulator-min-microvolt = <5500000>;
+	regulator-max-microvolt = <5500000>;
+};
+
+&pm8150l_lcdb_ncp {
+	regulator-min-microvolt = <5500000>;
+	regulator-max-microvolt = <5500000>;
+};
+
+&pm8150l_wled {
+	qcom,num-strings = <2>;
+
+	status = "okay";
+};
+
+&tlmm {
+	disp0_reset_n_active: disp0-reset-n-active-state {
+		pins = "gpio6";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	disp0_reset_n_suspend: disp0-reset-n-suspend-state {
+		pins = "gpio6";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	mdp_vsync: mdp-vsync-state {
+		pins = "gpio8";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+};

-- 
2.47.3

