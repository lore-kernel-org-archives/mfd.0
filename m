Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649570;
	b=UkZeFQazrvqIS8sv+0oHsAfVpI6RgVdmyKHqBiy7mUf0p48j3cQylIeZgyta7eQylJXL
	 vxaPffZnZwHOFQyzUCrifzo3fEje36Zr6GHSqVleIPmoWiqR3KR7bnnY9VGCfEv9bfQvS
	 GdnwA0N7jtNzoCR8BUjeiozn5Gk0fZTbobugz9EXTWAeQh36qRxZidri3eHN8HQLuUEqX
	 JhhO0bi9khYbGzDOkIQyYXOUeO8sLPRK3JMhmDwCQMsatFRexlDWPyoM0/Onv65oJcpVd
	 97V2DOays9l+4yztNpGBsyZaXZ5TCbg459mzdjO6sVmxxmo95WwKisolbekRepkB7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
	b=NlZO/X/M9tPd5Q0Z17Ly65ljBzUKKMo6qNZN7KbfbkyF/w6//k0BW6I32c3AO2Jz9JM6
	 3XR6RporhVyezfo+iJ/mkZ/VI4w1satyaOAJ6D4I5grA/2Ky5q9Ix7FAl+HU3LOZdbc57
	 FiCCWgCXPMXlmdALCmUjK5YX/t9euDhFpJihnWtqmYCn8ztzf+SAylHcHIJPK3TAiUiqs
	 C9rtOgRglu7oyCv/Uq/BsCtZONjhTbk/q6k6FvyRSEdagXQr06vSIpr3bhFNzXalumtOA
	 nfvh/MRIjhu/ie2aqBLID5mtgDj7TXSyrUyEA0maWiNGpg3Z/XjSySfxzaeobp7HU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qkr048uc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XxuZW1WA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FD7606A688
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FD7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qkr048uc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XxuZW1WA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqFnn3416893
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBE
	UGFx5joE=; b=Qkr048uczpDYbD5WA/fp9QeVQvrXaAoejTccWgQcyycoQnuJAP/
	PEUYTCXN109H81zm5wB0gg+hzWdnA09iO3LUSvdnwJGIkeM5GJI8wP3kWDZps33/
	kMBwlHN2tow/OhlAGIFl2m5PKcsuuH9B6KGTBr8meu/cvusgkT9r9cCCz2Io938s
	Vj8OQfLCZG8sHXFPSgQVvGCCgs0Fj8fg/u2z7GWjzjIlA8T0H7kVkjHwm56C0zpO
	iUWLwsNCalvhRpu0p9iouKxlyV3OWsZa078omnbKFB5oInjTCfaJLJSQfwCYkgOE
	bHW4rwWpamxRLpVusNTewRWUvlF2AHiU0Dg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hf4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:52:48 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so3642011b3a.2
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649567; x=1799254367; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
        b=XxuZW1WAs7c9J27cwE/4e/k7PBUzZoVoXrYQ36HFtrCN0GnkvrH3lygYZfuASO5zFj
         yjNgoOCzSbCzBhCOvg9umsZHarxfjHSUMpQfr5bR/TdDESmLSYYRyi4wY+BiTkZ5KJK0
         PxQ++/MN4FuCTd4FXPAYTQA30DOzEZYi3Xa/LWhFVpBfNcDri/T2rR17fRZloKwQJuBs
         4gnoanQzGw8KP3L2TVooLVAu/zYmZRU4XugJKDrmj8EcLg5/jYOMkEp6gz5etJEPX+QG
         3WUEl5WR5MScnJXl0fVGFKD/GtdffZAXPfwOOaHLgIsEPEQu2mQAoGzhmJ1N9PjwP1Eg
         WXRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649567; x=1799254367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
        b=BToi4D3JBjmOCJ24U0ccfCU5Y05rL/V8DHy5unaHMZJ9oHi9u5l5G6ow7lHRhAsICK
         SO4e9nhkdU8Ix5GRiZvx5RXYgZrVWpb49RvMV/VcukSGfQqIRJOxL/ih6RjbQY0wgvnj
         ebqDGSyOMErgSNFXiUBWsYtUIkJl5IjIcabnu8M9By8pQt8FglSn1EZi7QVAgzufH7e5
         D/nKd7FKQnRJSYEb9qN43w9pvT5/C56fohqFnCcmurAo4B4TvQfBugMAf+x5idpUv2MG
         V7pSqbGjYdnHrWdRjqiq/VA/fcDYgo3uKzTY/8jDc0u6UUFV9nw3WiFi83KFhLtCc+cQ
         9Ryw==
X-Forwarded-Encrypted: i=1; AL+hErFhQUc2EM4kKyRhv8qV9O4bLhM9l7HR5nQnS+OPjHB+4T1x3fprHFcANLW63ty7sQZI1CQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHbP4/R6MeYQCQuQNDhj2FfugR3l8PDa8f4wje2o/AXBckaZTpQ
	WHbNtq4cDtfWhLhPh0G5sgcPMfW7hcVFQMtrZNr8D+ZrtLcNOoj7O3/NzMa48CYOOnnIwqTgE2r
	LYVatcqSpPLISMEUr1WCM7F+9jvgaoUbqxqkY5x+TgFxyv+pBGG5Sm6U=
X-Gm-Gg: AZFdTZc340wAmbBsYKS2ka/aRgZwmN8B8PNOjo2J5a7fMI0Pz2YHS/XXkQjiaXaMCmp
	42GFV8V3SVGfI0SD4swRj0oO/aYyV/3S/RbinAm3rxSR5UYmgmY9scKeDAtsYjE3DD2YDVAadQM
	LU8ikxCmn3y141v4Tbi9uaHG0WCe54x6Db4cp0qvBbxs86yBvbQ1NR4QVg/HrRKKxIebajpu/qd
	8dfc5QX+kM0sLGY/mmj3ssFuYpR0B8L7sesFrCvY1RfOXMusHymCSQxyat4bkhjGQiGi5v3YSeD
	v9mrTaFik9SyP7oPLpL2rhV+y260zzWQ5V0I/i/ayF4G3vHTj0L/C3LZdGUo6k9aMpC0uuHsTol
	JPFPxlt2KczQ99EgG6uyHEH3GTebnVCHcZxDZsAW8spq06p4RVGwIp+M1G1EL3C4io/DeuD1BZN
	peADzCjBz3SSWYwnNi6xdvtTTKwAqUzfyYn8UBiybztOzI65rI4jcay0h0bbpMKexarbGUeMDvz
	hg=
X-Received: by 2002:a05:6a00:600b:b0:8f2:39ff:820f with SMTP id d2e1a72fcca58-8f274d806e0mr19891867b3a.15.1798649567179;
        Wed, 30 Dec 2026 08:52:47 -0800 (PST)
X-Received: by 2002:a05:6a00:600b:b0:8f2:39ff:820f with SMTP id d2e1a72fcca58-8f274d806e0mr19891851b3a.15.1798649566682;
        Wed, 30 Dec 2026 08:52:46 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:46 -0800 (PST)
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
Subject: [PATCH 0/8] Add RTSS IPC Device Tree groundwork for Lemans and Monaco Qualcomm SoCs
Date: Wed, 30 Dec 2026 22:22:31 +0530
Message-Id: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-GUID: g4PfZeglHi_Z6_225gr3xStLvdMl4-Z_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXwMCE7nfh+91s
 ///q1X0WAltGB76JsqUmljm7BxT/RfmC2HCJ1KpCP6eRUQq5U2MI4oL3VqMAkgEELCOctiu+K59
 83z1mHEeM6u9BhYRwnzAYxZvZ/pgHMY=
X-Proofpoint-ORIG-GUID: g4PfZeglHi_Z6_225gr3xStLvdMl4-Z_
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3536e0 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=SY4-wZqyWy8tLEPKpYEA:9
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXzCqwL8GmVlp+
 xsrv3yoalCpAF6pCcFgvigKYcpz3s36+Ru4oXOuIO8wj680USqcoyOL91OVEdEvF/yHEMJFk3b3
 m5RkMyQitJTh5V2mC9OcqoDWNMoXex9cheu/9OslgtbI4TX60KxjN6v+9MkBQRPKoIJWWZ+Dc0+
 iftuRSeO8yU5/XDU2GlFQZqH6Ulf0NwNuSW3oq8k0EjMDE/NFGj5VEt5939uG9Ip4kZGdG6qgwN
 F9lwtyy7EBVgrokZ6tl7z4SmDYl5/f2idiJGqKas8CvfpJIxfLDIJXaIlUSvodm11C89oKjScq2
 CJhsdbctFtsq2N7OgOC0utcEkWoss/bTDpkrHW6nYsXN+UTHGuZ38kUKWUGaPST+HtvkjtTg5Kr
 DUnfFZibTmv8gn6+8k1O348w/znPYtowG/urUWLKUBIfoeYJDkdzGqNyE4aGYddNNnQJZiF3dka
 7p6IQQgnrkns9rnCyGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1011 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

This series adds the foundational Device Tree hardware
descriptions for RTSS IPC support on Qualcomm Lemans and
Monaco platforms.

Both platforms provide dedicated inter-processor communication
hardware resources, including subsystem-specific IPCC instances,
APSS Shared Memory Interrupt Notification Unit registers, and
TCSR request/response registers used for milestone communication
between the HLOS and RTSS subsystems.

The series introduces:

  - A Device Tree binding for the Qualcomm APSS Shared
    Memory Interrupt Notification Unit.

  - RTSS Cores related IPCC client IDs used to identify
    communication endpoints within the SoC.

  - The RTSS IPCC Compute L1 protocol hardware instances
    (ipcc1-ipcc4) on each platform.

  - An extended TCSR syscon register range to describe
    the additional request/response registers.

  - Device Tree nodes describing the APSS Shared Memory
    Interrupt Notification Unit on both platforms.

These changes extend the SoC-level hardware descriptions
for inter-processor communication between RTSS and HLOS.

Boot-tested on lemans and monaco hardware with all the
patches applied, no regressions observed.

The series is limited to Device Tree bindings, hardware
definitions, and SoC-level descriptions, establishing the
hardware description for RTSS support in upstream Linux.

Ram Sargar (8):
  dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
  dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
  arm64: dts: qcom: lemans: Add ipcc1-ipcc4 mailbox instances
  arm64: dts: qcom: lemans: Extend TCSR register range
  arm64: dts: qcom: lemans: Add APSS shared interrupt unit
  arm64: dts: qcom: monaco: Add ipcc1-ipcc4 mailbox instances
  arm64: dts: qcom: monaco: Extend TCSR register range
  arm64: dts: qcom: monaco: Add APSS shared interrupt unit

 .../bindings/mfd/qcom,apsshm-shared-intu.yaml | 38 ++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 43 ++++++++++++++++++-
 arch/arm64/boot/dts/qcom/monaco.dtsi          | 43 ++++++++++++++++++-
 include/dt-bindings/mailbox/qcom-ipcc.h       |  4 ++
 4 files changed, 126 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml

-- 
2.34.1

