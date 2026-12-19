Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678803;
	b=XUUIQTr8AD0FjkcitoH/0OrwhGysAGx93E0Ex/tMqktybqW8jPvIaAOZt2W2QYx7H3Mj
	 OH/DbAn0CI3DS94xykzw1ykLX4BRZ0eh5qcOqy/glftlIToZoXBQFfG5JyfZ5coLMaY/v
	 pGQvMcAVBkok3RHhMW4mSi+DCsmrTAn+LKEmnNRn6bPo9dEd0OmQBX5MhnT7p7gZwt4PM
	 L8Wg+C27UMSYi2XWuBEBqC+wtvxHC55Zvk0uPvvzJaZc1FkOzXCjeZKnwstcH8iYKWKmN
	 87VFuYx4kSDI/oefVA8Dwn6anaxmxLeRRI93DftKoenjQIAGyn7iXmyY1ZuVJTZxjlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
	b=U9xKJaHFPkzJ2AypUMmdzOgZvCX38mxqMxSjS4iHlGnoB2XEKldWlqToH89AiNlb0T2R
	 WCtTnJGKuFFUsRigiW73u04GWMMjjCMLH6qeowj1KcTjqElBUQfHsCueYwHgiqLwFPdXm
	 G/u5TS2BwH7Dtq36IDFufxZ1EhMzAGAzDMzdNBd+k5VIDprP0S6OxZCA+r1sDe6h2G4ID
	 HE+9pXFNEx6AGcgF8mUxKd3tcgQ5xcrrPX+lwYY+I1pelw6E5LajagslLhnduzKL2RXlU
	 ZU8vPM/z35dZnZUB9fZ4z559Hde0hTQBgtzRZIs74kDl0SpZqxDGurrjS5zdYuDGKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LO1Vp1JI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e4Lfvfvh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52AE606A334
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52AE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LO1Vp1JI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e4Lfvfvh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uuHj2076322
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=; b=LO1Vp1JIhaC4ho5r
	ql9euh8k3/h5lSAeQpJi/A7VD7QNIYOXwEy0nUs6vpdqDgGchZD1tc4JHcs+mSLS
	esrFPU5f99E0+QvXuExO6sQuKJUIp9luk48uIuhl+mbOgqaTMHHdqWmu+RpZ/AY6
	ayEOuNgWFdLKFk97qes76fOJbe9xrby6ZFJtZnJvlLN7fzdxy0X6sCE16uAvJ8/k
	XxX9bf5AgnJSoTGfZ4WFejfEPYfm49ud/RSOiARira7bIfpZ8zJQ//4y6gBki/1H
	18kj7evGabnfXceWeLwb/4ER2bphcP4VBt7xOR0hT6DpsJRF1ewwIP1J+1ih41t5
	28CPdw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0mh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524f0b3854so56160985a.1
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678801; x=1798283601; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
        b=e4LfvfvhmwPgMfuwlhuDoWs3LvXJ8pEFL/nH6jY0os966YhlWnq6LSh85bhXWlqtOV
         X6ikF1nt/NgSnJsVx+637WEVqfDI2j83LNzsbz5zMwoQ5yWD04fTviPaj6oMHNvXAsX7
         oZjsYCk5RBlJZsiK3+y9N0jwctik8azJez9pDJBHjcRLYlAR1Jt8cWKrNbGevgKGVmoQ
         dUgL0Z13Q57RFgn+n/i1Dlf1HAN0KxEHX3Lkho54eFwuD5WV5k4rKR88iEbDuF6gHaD1
         yXvUQKvJQk/LdU2HFDi2HZO7PLbrPmGvzkVJUeZun5y7lg7sWAGcomD94SPJZEV7tKwb
         v8YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678801; x=1798283601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
        b=MlNMU6imcq+HeC4W9O97IYCht1QgDWGe+VySIDNkNDmUP+JGkuqUJ8GpmQAeqgC+sy
         YbN7gF6h/nYGLohAdpoExpl191OraISwFX2K1QH4nsDGCwdx0xXN/sjSQdNpVGXK4Zgo
         hPEyJA9M8on9Odj0L9YrjWQMmlGhJs3+cV9wIOMjICryJTHIlaYIhoKukO1toKMW6NQ4
         EfBK2JmB8ZBKSZ2PYcjktxRd1DiBpQFFaz+te0SLqPK3I5m4BBPzy5RdTDND/iVkEDvL
         R5+NVIRzBCZahvmI957PsR+0NrfHq5UU7OCm5RWxjXH3CmSA9rABcyVfztHwCv/WxOC7
         lLwA==
X-Forwarded-Encrypted: i=1; AL+hErFecST+pj5qYXqmkYrU5r4+DDQnMtdHYnBBOh1ajpYnUWJ22McXmBXj9Eac5ROhgIXhkAM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFw3naTI1pIsb3/LK6UA1eloGVeR+7d1uBRAhyZZx8+AfsahlK8
	1zuNF/YkvJjBdialeWCnsWfC8jtOTuvdfmK5RJS1AXLugEvzV97xy4nTyb6PiAr3uoOFKieZrA1
	v9On5jHfRN/kiynEz2yafBghSAHMKTVOlXsnR1NiR9XOYqv0Igt16QGc=
X-Gm-Gg: AZFdTZdTYwhmzL7xpXwbo+kkMsaswrdRUl45g7tcR59bRbs6ph58OeDPx5DHy5j9kT3
	svorrVXGfOwptY0HDfnQkHBettgzNxfA37zgcfFZGPMyM/qnljaHNdvfuCdK640pcaOhqcurP0A
	nAJF4kJSKTShLWdXQqXf78cjASwqL6vRL2BcGhpPDELCVYLdWsBLuVPbBoe6pK+XFp4Leu/nsN2
	9N2ENW+KkiS1asC9O+tNio05LLb0+4OL9MRpCTPpgoN1llIA+G9EtmfAXB0hUgnj80xqAr+dIfD
	pdadT0uLrgJhDliCbdsADZmO4st6rOAHlHa+sFo+R6lxN9MtLf0P+jYob5EtYSHNlTgzdu8rJ3Z
	DyeO9Aq3fDGDv1M0IMNlGwSf+UX3srtpFTqwy9WOIsWFWcgQLzVnhT6Vq3htgml3mwpJkOXYQeu
	lS1ILov5zyBrjG9yYBsDuzT70T/XeYnR0y9rxxErZqSm2N3DEUMhucWxGhxnXqlYK+Mrg9YB9V
X-Received: by 2002:a05:620a:489a:b0:93e:7944:b869 with SMTP id af79cd13be357-9520b2f074emr160000185a.42.1797678800661;
        Sat, 19 Dec 2026 03:13:20 -0800 (PST)
X-Received: by 2002:a05:620a:489a:b0:93e:7944:b869 with SMTP id af79cd13be357-9520b2f074emr159998085a.42.1797678800243;
        Sat, 19 Dec 2026 03:13:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:02 +0200
Subject: [PATCH v4 6/6] arm64: dts: qcom: sm8150-hdk: add display card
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
Message-Id: <20261219-sm8150-display-card-v4-6-693ea967f968@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3993;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=muyrWJ44XGp7lNJ8sCDHllkxvGFgAU5l8SziSTODqKE=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Za2p6We7UeH+uFLE8xbTx1Z9K/0mRf2Yq8ec3HnzxSe
 NS7okWzk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATya/kYFgoKHRmT0PPpNNe
 611uSn0/N/nx7j+FIlcZPrv4vrLQKnLLaLfV6tV9d+od8+L3wc9duHaoxX06YPChq7j0ne0FU7F
 pXsYSezaezr/4tvjBwcm+dvMjm5bN864rlJDw4+D6LSP0smBlscKC3ReP5Ap7NDJsjn04ozogp3
 7C3K7p8x4IM7IpHG40EIxd7cDi9aBInevQfedFK/rSY/k4zmzgypESNUmzWu1Tp7Wgd3Z8/O/NU
 20ta2I2rLQ7bTXv59IS1qBNB76vchUWkdY992Gq/MmQT0Elu3wM6pm9GQMc2Cac8bwYNbl22l6V
 Jdetg24H5OTwuBncz/f0X915zm1pwXsb+TTNmFqv3x9EAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6w4rK3ogD0bO
 ifuBa62yMhqFHgF5Zh2mGc/cvugdb0G/VvaDKbSb+hA7+zvedfKeOSwhrJhSwIUqAuUOEJ/6vna
 q3Pn0IDBvTrf31idJTHEN245HI8t3H0=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b2666d1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=k5xu95HCNwnmwRhsQXIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: OFwkRhcRIDL-LZMwgfqRJMEcegM-8JSx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXyZByidEYW7e8
 56VvFonjQ0EqPPCS4E3gzhsv1y/5rzeDKw+DDeN9j+kuESqflNGxVMdjgi92y6ZWuLRJqiD8+xg
 v9L8ADiDwjvylkPMayTB8YZHm8AJb9R38PSeUjufyPi7YJBnrOWNxk7NBSx+OcIPURoL66UdtxW
 faZ2nf1662zESXzQZGg3SNhdj7rX3rIdSR/7Wfv/DniGVCPSQ+qwCgjj0qpeqvEFVzklp3ud/S+
 f4fgCC4mL/r8roGxXGlu9mgN6MquC2+sa3jM7PL2VhzYSm7YY5aKXBGnstaE7eCNQd4vJ3QzUTR
 a+ko2rX7JQBL32sdxAR8OLdPb8dIV7h/QJLjbx/86qyYjrBAbyze+bu1R4ov+/mcvgmmCPAf4He
 5iIHgAMKUkRpFhK/WAzCFQ7BCXMKAykVUCzgfs2jMjXNRCDINkBu0qLeIZoxVIJ4dXgvO9Q17/8
 3fvgxE6fRgBB4670TzQ==
X-Proofpoint-GUID: OFwkRhcRIDL-LZMwgfqRJMEcegM-8JSx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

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

