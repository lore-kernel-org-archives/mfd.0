Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649575;
	b=UQW2d1dgi2x/++CMdiJbEWt7p6zfWAKELyibqvt0a7kI5ocqupi8i8Vhq9/fwjn0GaTV
	 defSoQjl+ZJTyqZ4NJ93VoNXmr5Wxph8bZU+KjdZsCsKJiMkRvCYz9dhuLLC+PnTj5I1n
	 eA6OUk/UK1alM66wnJjbxy4laJl9nGIW1rFH4yyOdqBo3kB/dT7ufc8xh7Dd88UZTYCV+
	 WfeafwCBkfQ4gzNBRmIIPPx64Lt94DAlV2v7C/8HrtQlT5Oy0217+sOe01NpLAg13PIr5
	 bEk8vTgKfJUCljXgCLttVCw7qodQyj2hYVqM0cLNWgJz4rC7NEAg+NsyUorRqOFN9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
	b=O8Qu17w2tu4krmL9bnRZ8TbeaeEsH2wixj9TnARAHVJNw/hYgwv/RNSfZZrvpNrDWsLX
	 gN2p8TxkR9boCcIKxY+49QEriHV1rD70P+fmw9S9gDgQVgTlfHLSAijh9V1R2r+KhIRVW
	 0k6FpK5d+DOognR1jk6G7yLqQnMLGKZSa+NUo9Hd4MFzWIclbH6gzRz+pM/GfwtO+XZVY
	 YX+N7pegQHoKR9lGxR6kLbPtEtYtNFK8HsJpX25jx9t+YJH73d8tfonn5T32EDto4hzPn
	 QN6/MIY2HEmjvWCdOP2HLr6xlzYwZSEI0fIVlm6yS3CVF8OmaG2MqO0fX0f8/FNYjag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOQkA3pH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KKXrHfs9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BF9606A69F
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BF9606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOQkA3pH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KKXrHfs9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqTcd3417950
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:52:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rKhuZUmhKPQ
	BA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=; b=TOQkA3pHPibfEYdWF9wC2j1d3H5
	eA3cyKTT655tgbcLQFfK7BszrINDSiN3RvTdHVqSaN6DzIKhBVD1SKrLxavkmZHA
	KMbYawkp2HiEDWfZGaYqKPBzXnQwNlUXmGTbHoi6/3FL78LSO5vM9RUwu0c9JknX
	JQnbcTtV0fcn0DyvrUeVOu3dvu3iPBSW299yrxLTGm3u1b9Yl2Mlyz+HyRXdybpg
	3zeEtSyhBRCI+MLCBVNWZlACH9LkAStWI+DRqx+Irq/1ABSbW1Yfxa9y5mMc/qm2
	/LDt0bFHa4d645gQ5jljIWPys5AIbT0EVyOKGmwsm/4O8eBSuBY4P/7I79A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hf4t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:52:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4d184de76so65255015ad.3
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649572; x=1799254372; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
        b=KKXrHfs9+XOqixhiuOZVnqiCxFEIBSZWyeBLDwHkKDKqzpj+3jUlFgkfCJMMVVnmLr
         qYiSheGDKTJz3AYgz28fT9VJjh3zBRqGzDv1C0lbYcA5iM7pqL6K9cZ8unqNJe6EoNMU
         kX3WG4PS2IR/9Jk4LCJ+pRg47MOKmGeN0jHTwLBH6589NpgGTC2mr6XP76KPpXt/FCN3
         Xh32Dlr1BnxIohoKBDNf4t/zdjDXh8hpn+ymeuw9K9XmvDVWKL1IwHrSo0PQQge4yk+v
         k57PVYg7kHrC+id2IAiemMwVJOlG5xZ1abzSdytQAcZrRUsvFb2sqg/zMOXVVYeNwawp
         nlbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649572; x=1799254372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
        b=qzXNXBFUOKyjWeNTzle0xRvUB8bVXocbNovK0+kNZXuf21YGUb8VSYTL9dlIzi1ESE
         kJMVrXi5jy/lT4fO4xUdvqbquvDFImzfQjc0kqgazirVS5FjK+qJUQY6wyaRy5//nT0B
         U0kw7bIso74o45H6OUThgykn3a27npiPTIpMnh9+qLoAixFsEakof/xbajqOS1ZgvgRP
         Sg8X2K/BoeZNN2BBJRjreFbWCrPt6xvTdjuG81lYOX2BPzslwTZ/IJ7kcgM1ifHJKOU/
         W4KtjVNEnDpun+OuEpbtsR+2pQhR6FyBRUYCppPvJdE3L/ZswIv0yqDGIzKpcPEE7Nws
         et1w==
X-Forwarded-Encrypted: i=1; AL+hErGsaf6M2ruv94hWVzDt43oSJWN9To6UTD3ybzmtUPbh+why0kOYzzclyzUZKbpj+e1Lmu4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFVZ2QYEuNTYM9upRzkDOQe0CBF8RXvW0CdVNn1vW+3sI1o6pyE
	BVga5rAMjBjtpnS51gtvkaFiBe5LSDft9LcBFJJsGxSzr9hB7g50JQBTXbU73TBmO5pC9e+O7YP
	WL8ACangJHlZ2FaCTqCu4WpxrJ1h8a3g/4AN0YuAtgNXXCi8vWR+7hWQ=
X-Gm-Gg: AZFdTZcsPDYKVR1rjBHV8tXDKoBtmiX0nQK3MKFwc36/V7G/Qwn735pHB8eygLbPz1t
	Vlqx1Fllcui4ij6d00EPryWId/btFvxa2rCnWwWkjM7bk7RN+oH39EGCD6X617FYbmatM5vQMOX
	/k6OTFFLTYNUOcDbFLUi1hxq6XjGMb0PZds9gEhMvLjfRMVN3kB3NBHZUo9snsrfc9aBmJ3bhGD
	I08Ulilkun65fbxcTZIcHQ4CyzA26vFaK63xO/TmOdd8IVHahYcawOp7oaKG+S4XCT9hNkHiZIL
	27g/nO8x8tfgTah+OYBK33oYXE/Vmfkgjbu6K7lUYMrAOcsPfehqvZrR4aDjt5l7nDueSD3+8r1
	el7dCHW/1JtIn4qR90IRfjc2db+PwffJsO5zrhToZx0kMYiCEnSKHv5b0WIPAuF/DzoXJ1cucdb
	PeMIVfhA14bEVrD7S9xfg/uGz72axJPU8UcdBGuSK7dLQLFeGZMI5ABD0JW9QfEYOUA4SNy140W
	uQ=
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr193944885ad.37.1798649572395;
        Wed, 30 Dec 2026 08:52:52 -0800 (PST)
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr193944745ad.37.1798649571925;
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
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
Subject: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
Date: Wed, 30 Dec 2026 22:22:32 +0530
Message-Id: <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-GUID: WMoWHX2DWzx4Y0jrD7rrSIiYq79Ef-Qi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX1pA1fnxD2nju
 6UmrAsfCfyGphGbVqA2ZO0LM2CN8H4hrNV50SvSxybkOZB0n61UGpOa2k0P2lLJ1V5G8OttrdVl
 pMKdYIkzeoGGvIkgWweoXFM6GmJre1A=
X-Proofpoint-ORIG-GUID: WMoWHX2DWzx4Y0jrD7rrSIiYq79Ef-Qi
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3536e5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=BXX-Tzz-VvpSXZCyi5EA:9 a=uG9DUKGECoFWVXl0Dc02:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXyEju1OJtlZ03
 4HktQXVlxS8pVI7+zn9LmDlAxgeW6b0V4wTW4rqutC8hV4D3gJmsmq42UwC4rbRueD6sDQGjy79
 ey/89a12SIwMUxQtd4GQFxUfrbMkB+xNxyS8TTPoh04fEouSusqOhXZ/RRj9eUUYhD5SUA9GSZ9
 YzCigHpjXh9Rf0m0mcxrqaLZTIUmPxbBGGIERTk8tNXZg24m9ga8yRHzrcZvbIFsorkGpszlL9D
 A2Y576xz+oU982F56l+C2amSh3gOmA7kVMbETzmaPCK7gDOZJTJ+hmLFSLxrlDgEVRe+g6OdTGc
 HmPoh9lA9hiPNcYT56W5fVdtKJAz5wDr7vi6EOghr/r/c2vDITw+tRYjek16jE8BnakYoxzeHaG
 s3CSLkAx0Sf8GEw/ezhmiBb6Mxl7zU3Sb13d0yOsP5XTela9zMmnqu2tZii1u8NN8B/xgLUSq9c
 Z/x6wfB8Zb8AGb1mYww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

Add a binding for the Qualcomm APSS Shared Memory Interrupt
Notification Unit, a SoC-level hardware block providing
interrupt notification registers for communication between
the application processor and other subsystems.

The unit provides doorbell notification mechanisms through
the APSS HM CSR register interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 .../bindings/mfd/qcom,apsshm-shared-intu.yaml | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml

diff --git a/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
new file mode 100644
index 000000000000..0b3bc48cb217
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
@@ -0,0 +1,38 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/qcom,apsshm-shared-intu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm APSS Shared Memory Interrupt Notification Unit registers
+
+maintainers:
+  - Ram Sargar <ram.sargar@oss.qualcomm.com>
+
+description:
+  A block of SoC-level APSS HM CSR registers used to trigger doorbells that
+  notify special event notifications to one or more subsystems within SOC.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qcom,sa8775p-apsshm-shared-intu
+          - qcom,qcs8300-apsshm-shared-intu
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    apsshm_shared_intu: syscon@17c00000 {
+        compatible = "qcom,sa8775p-apsshm-shared-intu", "syscon";
+        reg = <0x17c00000 0x38>;
+    };
-- 
2.34.1

