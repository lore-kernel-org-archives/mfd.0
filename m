Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649596;
	b=NMroL6eQQ/NablOPp3qwDx8etmTMNJ9h3nslA5DDACKKDdDiEzcv5++6gVjWGaJg7OaM
	 WWBTi8U53gLQH/M0vuP+u6g0I4Q0UEvuMzRMJcr1AGSXlaEud0U2RZM8FhaLM77B0SY00
	 5gNTtAewi3R/1xUnJslg4BEEgpAJYaxmnvcR2pRPsP+r2c52ORBrcEevioWci9VkjDEy8
	 vlCsKFE9ZcMgJ8Mdrfo7wv1SXo5CbyA5CiAiNScaU15xCfQL4lDYfiNsF5wmSsJxTpnPW
	 1WT+H9TaAltpKHR5yxxpXzgsw5TRfEMc6Z08RNqElCuHHn232tTo8izE75jbx8lEZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
	b=a60wgly4xp5tvg5375pv117O7AFVgaxfPAOoC4RiSKrkYjml1BB0OEfxNhiux+lbnI2f
	 blmIDlUS1YOI2sW1kvoAOWZFITJ43eYGf2APpKryPuAdP54pPHOUNXKNE13FkgZYqvwB+
	 CAFL4fylNsrEoWYeCcHuo6nMX7XnpvQM4SSHn8BZ6QNsnVv35h5lMd3DYa2XezIOEOVaQ
	 SfDXJKV6Lzjc22aB+8zatBwuVzrGzLT6rMNneg0J0fYj1hra3WOu1pIL8wUzc7JbgUKaJ
	 u7hQ4zBhk/sniEZdaqMajnb+/zL7dply/I1C2J/Crob3aUvf14yS+l4bu43ltruKxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+RCsVZ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O1uNHM89;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218AD606A693
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 218AD606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+RCsVZ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O1uNHM89
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqRiI2676684
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CB5qglNqUO4
	FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=; b=f+RCsVZ6WcsBOx/EfrpudMO43JI
	R0WsC2gEaN+3Fl7OMzxpcAo8lmXV5e2WTi9HA9+FZ9j+aXhTtjTr6/JKKeMMfPn3
	nstlxu9Vz/s4MoH5WVmWbYTorWSVFMEJaAzU5mnBfHhA1sJPZoSBnvU9UfHxXDHw
	yV6ITFlAznxrKlTFmMHp6sBRCKWqIlsjDLlNpPqrZlXmSRZ38MNHV7PeyEO9rcHd
	nzkCSPRNZ376B1xztOcc/gt9dRqgUoZ0AfNAOUGDIz1ammvQmqISijUxQg96BorX
	x5RpZzExp4TZ2a7zFbtfBhTs50kJPaWET8PGa9LVG1LH8YBQ+s1R9K/9Vww==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3eta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:14 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso5884337a91.1
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649594; x=1799254394; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
        b=O1uNHM89WTERzcwUutFnz+KAauJn8ULd7xaJgXGS+zGdD4LSQJ1taub+F2gCaSsLoa
         Re8r14agqracYZi5S0KkC9eNKFFE2RvokJgQP7WODxdV2AOmCq0Gi8klk6vIhc8YR+w9
         mPkcE7GgNqeoW9rrImZLhUL+mmgGlHJYbzyAw6PSgUeoZiGv6RPtWlSaWT629rcFfTOx
         EkM6lZkCsbMoFL9CVrOziohqiE3636kUDN8XFriljUt45rCvPn8r8B7qRMQjbgyUphkM
         fWMEgAciPzIlh5t3reAhLgYRoof3F5U9UCaL0NxHzCgIWdF5FJXoOdwR7ihBuRzFPfk5
         OTSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649594; x=1799254394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
        b=eP4tqIG7i9n6WYRNEVxl/k1LzFBAlbUfkiOkODRpjATGVvYLNrXLCBCHhIfefmG+ns
         qd3czVZgRty/F1s5/LmiYri6ypfyBzmfNgFWUScQPbXS8GwtzmMYT6NuowDLZGfhPUTg
         tawt8Taqcw1mFWmzrrd5moBlDC042pTVBxAbhtudmfHXC6R0L2zzJmSBxbGeQb1PZd9w
         wHU23R0RkQ4YxPMqjHelJvoHToRpoXLo3+G06PgHmfU5vI3r0sFLmLra3lgU67RmCHlh
         1ds2elxtUbcAGcBoAMHpk6PT9b2Wd6gTAaPUariYtvU3fzbhbwNGV24moVNQ1XMzxldU
         in2g==
X-Forwarded-Encrypted: i=1; AL+hErEM7OLaF+7F2RGdQFm6Kc76AGKlWD8XeyB9U8wQm44EP88Lm3VrcO4dxuE2/p4lxPx/OUI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHtHokSp2KpjoR+mGQcjnhvl8J7jIPjK88S8fJ/goOAwWFV2cnx
	dP5TahipmnFK1L60spzA4Zo9gDkO2pDOSN6o/DKfh0Teo7m+Synah6RJM2O4nG9PyhnxRnMNeBd
	odVpg/YXVQIH7jBl68Q6ht1QGXho3GtiJE/WgqvybBc8WYYHuTqBX3HQ=
X-Gm-Gg: AZFdTZdI7rGeJYjnI+gbS8UXj4nfX//hp4dGevgUgUHNd9x5cZJkaGEpRIYkHSQsSIf
	Peg9W6BkN5Ynn5PdXlxj/tsUnHRH9a606EE0VWTpz6E1lND9+gt9HzTC9FU3HHW712yDgFHNYWK
	r1mBQSRSf58se6RTAD/xnyPrmsJnPzwxyrC9pZDVeo0YggbEAir0C6l/lDoVMaurbdhH7YL2/oR
	/GzlquioOAEAOYrW4EfYAQT48OFp/upFDTJGAF/WtchoFdFwANHp0ICQBKOxvZztpT0wTx/i7nV
	1xnOu6nhafwAPLCcf+24ZYCrfXHVNcTouDLRo05qOABmrDTO8oyi14leJPJ/ZVq9JNAyWhlLNgm
	KfObIY5UfsPKC8gFKws7ae1U13M8IwIB7fo3Sxd0lgQEp4fMDTG/T8l1RmmzWV8cyjtj+/XNoA0
	jY9b3wCB46y0juwx1bXuiTfZ/GsaoUzLsPLouimvWtTF83H/K+gN/FRmkuvpz32Lf3VR89fk3qd
	04=
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr20526202a91.34.1798649593506;
        Wed, 30 Dec 2026 08:53:13 -0800 (PST)
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr20526177a91.34.1798649593019;
        Wed, 30 Dec 2026 08:53:13 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:12 -0800 (PST)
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
Subject: [PATCH 5/8] arm64: dts: qcom: lemans: Add APSS shared interrupt unit
Date: Wed, 30 Dec 2026 22:22:36 +0530
Message-Id: <20261230165239.3626774-6-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX+BtYTgn6mj6U
 2z2VJ38UIAn/1LqBOHACnHeufO1ILo6vLOhcy363nO9D6dsQV2ewdiDkvq97I3bWsL0FHvKR6Xr
 Yiem5ybYiE7V9D9u1cj+Id8rzZGka+Q=
X-Proofpoint-ORIG-GUID: 83wKxE1kCkbEg3a-GcotdmUWIac0j2mS
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b3536fa cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ErG64RBXvffCc7K7nskA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 83wKxE1kCkbEg3a-GcotdmUWIac0j2mS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX9nJ1WqO+BQC2
 l2pB/0x+iIeIg7B7QNTqFeDai2ddBu6muCJnVkPzm2Fi/abLDKtkn4kQK5m8Uo+193r1hSxj3ZA
 1q6YQF/7MY+fOlIQQbMMmK8umgQVbB1SjAM83HkdBJlqceXRYfAkYCZqteLHVqA4phFgHL/kjr1
 Ki01GxAyxqNighhq5+jMd/SAIyEkSTLgotzr4jFfZT85Zbhrsr1Ky5miC9C6EANE7h80/PZy3Jd
 3UrX7jrUCBswhsjgwzGEDc6Ll7j8Z8cmd+My4HtwaxRH39u4EEPhTHo8yO96BgVtTx3FPzMed+P
 0IIG6JBH2VqkPejLS2aVerjv5STVbWrMnpWn5f4BhPGg5YG3RQiVf5X14N/067ziHYVDNmibR4e
 w90SqBFPzYIpvbjohfEQ+DTexh5PkK1DxaapPYm2bns5FmdcId5aIEPKKRPCp52SjQ9UHDrp2ZG
 4qk57fzzFJHijjx6dTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The lemans SoC includes an APSS Shared Memory Interrupt
Notification Unit providing doorbell notification registers
for communication with other subsystems.

Add the corresponding Device Tree node to describe the
hardware block and its register resources.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 7d915023814f..acfa383b6d1e 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -4096,6 +4096,11 @@ intc: interrupt-controller@17a00000 {
 			redistributor-stride = <0x0 0x20000>;
 		};
 
+		apsshm_shared_intu: syscon@17c00000 {
+			compatible = "qcom,sa8775p-apsshm-shared-intu", "syscon";
+			reg = <0x0 0x17c00000 0x0 0x38>;
+		};
+
 		watchdog@17c10000 {
 			compatible = "qcom,apss-wdt-sa8775p", "qcom,kpss-wdt";
 			reg = <0x0 0x17c10000 0x0 0x1000>;
-- 
2.34.1

