Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649586;
	b=KAOhYdC+hNYN15NLSB3fJY1BAxZMKZG+oVxX9A2U9vYFYKSg8iEsmjdtCdYI7SQAa4N4
	 OWoQl7oxv39ufKGSI0qWYObN8HUup5rv4zcXV7num0QgIM5F1T+AvjkHev9aihgW38F1Y
	 ioxU+F4hnup1dJnoDo+l88pcQYqc790GHFE5i03YAqBC1QM/3sBXLs3Rwv1n9odLCa5Qr
	 /I+ZuvHt9ZFHjCc1WY2riihzrs1mAogyDcaHp5fMXS1L1NJLTC8YqQa82n77LgEG48f49
	 0uEpV14khPKpkSQw6QoRwxgRmUkH6QDmcs/ji8Dqr9cfLWszyW4Z9l/4hUF0eZyYFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
	b=gwvj5jOpTn/UjputDUSkz3syYjj6X+rod9T7a+oPwpFGyMpUFrTkPv5Ls9n2tCHLZJJl
	 OW2Wq/9FmqxsfKQh/1hJ+ysseIZ2mfpv+nF4MERAGmamPJ2cjtcmwIb63F/F1adJh3pqI
	 rv8i8i7ciIzFVdoRFnI6nyqMbHJOrku12BHovZvuwMH/ISAzocZlogHo7b7FLC9OC+NrC
	 bq8yPqHGY7yFPwZHCbCULdsJ6OubUxz/4ZoG3k/YV+ik69LIXL7x9p38uF+WSnRhOgAff
	 UlLHlyEu7Q1L3wfO3X2Fe9y2Uq0srdeji1C+qW0SEuvvrHwoYRNMs2TWZ6zSKavNKtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hQ7H6XJR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ed3S9otu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC88E606A68A
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC88E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hQ7H6XJR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ed3S9otu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqqDo1173467
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ze4aQ4cI5zG
	0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=; b=hQ7H6XJRKpGPjSX8RyFmfFf9sbq
	gDFRTzov5gTMp6p9dGshIukGj1nDP+FlCrauLtjjUCB2VOnMwNPW5me+Eiu/X0Ey
	5F4eINgdEFVVu9bW7poELl01HCv5PHtHlM+F0UezX6tFD1QNXLNOh4/NLrc4fWso
	zrclDcAASoBPaoh/rqRKvb6U+fotuosx6/B7L/yqUSFrYagNeW9v+hH8U+MLa0I2
	KMCtHsXNSk8EU+M38rqkkNKiE72HNUBCfUgFdGq6pOIlO5OvEgBFahABzKhF+TiP
	XO/R00GdAoSv94LsfjwGZsuagbcsaZS+VN5B7q+FZ/Np+xdKqjnj4W+Vovw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawk0n7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:04 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f246e6eeceso5261095b3a.1
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649584; x=1799254384; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
        b=ed3S9otuXr+FTD6whNE2gZJiC9I5OM0e3p8OZN/ahcJTpr9nDE2FTQ6mnAG9z+gWSb
         OmB4cl8XmGNoXr5YWxDKt7LLqLBG3Fb0VrsqOzaCHnn5C8H5wUjg6yHK9TLnFuR3HbJ3
         1frjWeChrRX7CDquTx8hhRQdlNaDlWUV0en1ryH919KfbKOapldL1s2kN3TzQIh44gL1
         wIUsQhHstpn7ibmzpD5thPG+iTS2Ngo75Sv7Hi4o3vKtN/1VCo207zk9nS7n9Y5RzX+a
         Az2uiueQlr5ZVGGNMKXFAqzp2r8ocgxRQhVHgA2+f5hMWg4iVq9qZCNHkikOa+GnGbgc
         /UzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649584; x=1799254384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
        b=URADuoWfC32t0kdZqja4uIT6WDDve9y5J+hfRjJiPHazr2H/LF+DWvPY8riqMGDB5m
         Djzh0SoyZRYa5w8lFdT0c+D0Od3YpcBHa8rgjrpy2JiEG9VTLVr8AdYdjThiTuwEEfMh
         tG9kW12cWzKDgXdcrqLAgcmas3wjclPYY4f7t+YLtW8ZkcGYPqCjJ46pPrNizSc8abIZ
         GNLl/n+oM6TE6IoLvsM4imVDPENUJi0SvTqIVJBGxLuWdMT+bnXE7Oe00tW91W/1IMib
         PsrFrzr4WUtNZdZUz6LWPzdqSiDPi54oyq5+Kxuwrlsd9ai3TyVTSp8DsPywQ/dgX2hT
         wBfA==
X-Forwarded-Encrypted: i=1; AL+hErEgv+83y/jH5EgU6+cUyALScS8ktWjJVLCZWA5XpwIRfO9Pbd/YA7icE+UswinPG2v2/Qk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFrU6XeRauDTO2DtKQpT/3guyE7tGCIzl4gv0+oVAMjkUxw+pvY
	B+Xg0BLKgOBsur0jXP1msoDLa3UW9DM/lwdCsZ2oUHgaqcDoDhnH8IYqC/P85msmm0GBdgOmsBd
	ZyXkjqSFnf8lkT3NE+1fz1DarZKDObnrQR1LCl53daFQsSb3Q63ITLPQ=
X-Gm-Gg: AZFdTZe7kfDVeeJkzJ59WUA+vvPHoVkCE3F/mLGfDUDrydoJpouGFTkqVXJ37/fNaOE
	zCxUJij79fdwrEHMTXX+fVYi7JVs+RVD9aqpfp+BXiQHvnkA0mngUKhYipxcqDm80x96rSrUSdp
	Or51lgD+CxxqShZkZeg+ppCXgZnDDb4btePuXCvXVOC7qFZQ4PG2tJlo4TI69r99i+M8PaJJ/vv
	v/WjpELJQnJI3tGLjnPIvqomXbwExdT1sDSPlKe686mXZqGRCQY9F17V6BA8Jqk//axEa/HPu/T
	eKQETtMUCyJD4WZO5DlSL/+hzVgdyvIOxa/ucoS4c1+snDIIaW0CYNMlial8tWIWsa0YEuNLiKn
	s0+k/+YXAFv4Pd/Sz3qjbKimukPEqhmcWs2ZUXxVwtLyw7UguuBiWNs/a0nqVfEVdcgmQztlwNR
	F+b7BMpthUaJVph+KiQtgCL7kLJviGah5wBd7BdHTBDcrxNsHBPfF7FtoNdk2UZ8UlycZ/D+N4k
	FY=
X-Received: by 2002:a05:6a00:2d0e:b0:8e1:b5d8:26eb with SMTP id d2e1a72fcca58-8f26fc1f68bmr16141547b3a.20.1798649582869;
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
X-Received: by 2002:a05:6a00:2d0e:b0:8e1:b5d8:26eb with SMTP id d2e1a72fcca58-8f26fc1f68bmr16141530b3a.20.1798649582400;
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 3/8] arm64: dts: qcom: lemans: Add ipcc1-ipcc4 mailbox instances
Date: Wed, 30 Dec 2026 22:22:34 +0530
Message-Id: <20261230165239.3626774-4-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: A04pVIWdz2guV_TM2VAkLm0AHuowmiaA
X-Proofpoint-ORIG-GUID: A04pVIWdz2guV_TM2VAkLm0AHuowmiaA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX3cc/eskFG9kU
 xXShSbslUBcLeNtm8bRM9SsX1UqDrCk4KMhBrhRC3vqc8VwxLcxZwYXZtM8GUz4Q21RYPXbBwRW
 I96XqyhJn7QkWpzFq2cNupjWn0Rppm4=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b3536f0 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=XHSuieiFdQju2A9pwCEA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX6UfVuKrqUIsN
 60MKMwBzhI+WkZvyA0edMsxQC1kMxooF/ZVi90R69Hj4xnOEBAni4xGejU9sXq4mmW6lNCZyzOd
 iT02zAVFlUVECxyz5RNMdlmaSZQ+YlGj7tDUVconiO3r18/DbS4ttz6bPXEKRQlVhV2coUgj5da
 9vgDMiLJnJ6e5V1KufDAM2BPmXhjzfNIIvvsg3VkrtROdOrOswFGo8umdn+yin8Sy3u0pv28oQM
 wvC3sNOy/IswonZoY54LMaByxyhcOFJ8Gw5cOC9d0yUnGxCLrqSFw2ASGHfVXPN1vq5CjyDe8YX
 DNeaWRgKM6tGRlAI16UXfit6k5+oK3Xl4lUxoqHFgcsIs8l1fiYzF0QE3F3yZxxsPGy46aDlSpM
 E4hQhzNZQsuCJv553orQahSktvPXnHvsOKy8pMYjAqaVx9oj6qi2pmTVW4znl2XrzW9H8ihc6vI
 c1N0gsdlStRFfUysuQw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065

The lemans SoC provides subsystem-specific IPCC hardware
instances for inter-processor communication.

Describe the IPCC instances (ipcc1-ipcc4) associated
with the RTSS IPCC interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..88db1863e306 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -740,6 +740,42 @@ ipcc: mailbox@408000 {
 			#mbox-cells = <2>;
 		};
 
+		ipcc1: mailbox@488000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x00488000 0x0 0x1000>;
+			interrupts = <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc2: mailbox@4a1000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a1000 0x0 0x1000>;
+			interrupts = <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc3: mailbox@4a2000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a2000 0x0 0x1000>;
+			interrupts = <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc4: mailbox@4a3000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a3000 0x0 0x1000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
 		qfprom: efuse@784000 {
 			compatible = "qcom,sa8775p-qfprom", "qcom,qfprom";
 			reg = <0x0 0x00784000 0x0 0x3000>;
-- 
2.34.1

