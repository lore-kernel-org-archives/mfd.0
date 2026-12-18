Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589784;
	b=VXNQHv2VGpmTwKjt+VeQNJHOWhRbwC7i0vgq/O0KkrUqtsz7Uh5QPVYW0Xpq8wcSknjy
	 MWg3Aswi4oAA7fC7CnU5WdoPMqDivqwcigDlgQ5uCdpqytfpfZlpEETAQ0xYBSN3bkkCC
	 vVa4Q3yQqUDEk88E04sOUOZUYwPjF4h6F+atpjV83ZrHp+qd4ClEtuoCYq0ABbzMngIyd
	 dHrl+YmXbUHRjq8DX26kxkWnCh9r+XcoEl4F8C1rjuUiRWmhzkU+mUzkA6fCu2DswFyZG
	 tUPY7I80B8MIeizj/IWalMDY8yghvADMP+iIxZNsyBHQKDKWw71tg5YBD/5+WPS6XmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ceNNHscxmbRaITAO7iB+3bWGYPkXGp5qiQKck9Pq1s8=;
	b=QaXHyWIY+LXnWI2fQmWRFxgYT4/7MTgABYoPXJXHFRHIRPlwD+4rPj05W46Nmqxsrk2X
	 PKZBPBywgoWjlQgBxLmdACPdNU+dPHfwtrUZLyN0+FQ+q5CpkhtXcGTyMobTr98MxTDqp
	 fqwN5ZInD+QTfxSEGB/5gBPl6Kka+NWBVOCrhNlZxZQlHkCXCoimYH78OKEGFeYNU8lwu
	 NlK+rhg6W6FJUD6VVFQ4RvTZWmMCO7lYoD4m3kQLfjd2h+AYjFxAnTVWvWxiyCvwNjGoQ
	 WLbQPEB6+tahve7D5m9qQ+aW4yNihcGosg6kZqiS0macbQUN7seiv3dp2sUUAgNSWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nI5Hq325;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IK//xi2j";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74ED0606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74ED0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nI5Hq325;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IK//xi2j
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Psgl2852078
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ceNNHscxmbRaITAO7iB+3b
	WGYPkXGp5qiQKck9Pq1s8=; b=nI5Hq325flcpMh1NJbl4rVb9pcrK/i6QirIArF
	ELKNeLejn21MNvx3rYr64CCJlxy8Fam9aNYCumjE8ljBtpFE/W72P/w5o/LSRV2C
	4ZW1wTqMJXLbUzJyNEsiUw8vlPGORDaq+GFk8HwlAOyDaeIvxEJwe8XsBRgOjZYP
	IEKg400REQunN83CR8yLh6NcCogUx7G5j778RTGZ5kDQXe/o+uNn+aI8ZjGvT1lT
	VLY27FglBhZTrJCyG/epB7UU3H+xDBtJoO48sb925qvzKm32vnXzzJ3z7S3Y6Kqh
	z4fFDsAP6lMzsby68cT3Qv5XKBEDJJrrWvSdPpxUuF2SZHYw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8ysm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:29:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so310030785a.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 02:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589782; x=1798194582; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ceNNHscxmbRaITAO7iB+3bWGYPkXGp5qiQKck9Pq1s8=;
        b=IK//xi2jeyzi1QyiWidDfLLy+XRumNmW+EUgJpbWBCiGdJr/n79O2mCeaul9Z/uBBw
         VnDOcmjzh+ukeiZdavujKQTrgSWJQSd7mYniJfwWUAVr1jeEJfuqYM7ewD4LYVPgYCmh
         6jjO7DswLkZ7IQxC4KXDIrkrz5gJGSdv5JWYSFMOnS8AOYB1b58MI/hhnvZFvhcMUY0l
         scioJLp4pSJb2XyofFC9MOTB9PIe8ZYP5Szg480RhBeYGHoYPaMEJ+vYBbm3+oZAv0jK
         VlgYI8zGEaC83N6WvunCNuKrJAxr95ufNc6AJ6TAFmxjgOXGphhXnEyUWQnyym+uLCGz
         0isw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589782; x=1798194582;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ceNNHscxmbRaITAO7iB+3bWGYPkXGp5qiQKck9Pq1s8=;
        b=fTKPWfu/YtOwisQzxKx0XGQdh7uUT5n5COcSFWzLUCTkCUzvc+3G/zjaNEFh9rqxPd
         x/TpG3hiEC5K4t84Hq60Z73mfO22Sy16+tzmO8hq2aKAflia5Q88Nw2dc9cBwgb7Ekbi
         9sg58+CSDxdFCfGkoQTY9JHo94CFJyUhLZTe7OoyPHYzxFNjjmLM5KBlWuAJdtQdgNHw
         5nDpGzQmO9LzKCvWcTS9KTxnrw/V5i4DR+cXNU0oQfenT0vkC94KQ9x1gAzj2tCe7dB0
         LkBJsWLQM0LGg/CSN3nv9KiluPHypKrMuRbzODJSInqBysLJLy7v956mrPOlK+sNyhgM
         bprw==
X-Forwarded-Encrypted: i=1; AL+hErH6ptKPI/A3id+aAU+/YJsec2y1WRTauylHga35RM0ZZ4ZpcmGFtFX861F5t97hhLcMQ4A=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5LsZxzO/iOl6L+ttWlfq2+gQLfqMt2rK1aNAf24xZ9XBrBV4p
	BkkJBbwxwpvSS+avlowY2SACfaOdiWW9BivkaxnH7jh1g65J83zQscgvKPnetkVUMBukshD7i+k
	0CsroppZ1rdglyLkTcXNriBi8rmhxyOiDDo9zmxxDode2wvO20E0r7rDuz8J6wfU=
X-Gm-Gg: AZFdTZdqmQrV2hsQ4LnAaAPcgFG72qw+qO/0OkicRWCaVIFtg26LYoYNgTkJ8itFxf/
	0HfrKHOzOSfsJEnWSWv7vC9ND6Z2Rb7+6ldArDltYp5xZDMdeNCqz1O7mV0ts5OgWKslSd/kX1D
	DqnNuUF+2hmUVzUl6G6TN/Jy0+i27GgdcRe+x5rwhfLFutFLwQzuQF+Dgq9KiyDtS94xII0hLng
	oS2MUgjgmoaIO4hDrPqwQxkwvfSpdEFUKgF2XVNGvDHNIGmqU35OQk1i4Gq6gVAsofnEHrWWuJ0
	sqiJcoLiImX9xXuBeXx+UDgstzM7FJZ9kw678vrlCUPLGne+uH2TWzaLmXx5paeG29P63zEx835
	wNMgjspKWitspN4gKq1RX45ByMBXclImML5i+RSD/RZ4xb30Ln9SGNUTTl3cetKcoFMoLDSntDO
	u8fuP+soLepDhKpXdWq7el82YsA/YzTP8FDOhrUDEcOWsyQuVESJAkioTO3M87L/P7miJojopVK
	A==
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr759375785a.78.1797589781629;
        Fri, 18 Dec 2026 02:29:41 -0800 (PST)
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr759371985a.78.1797589781133;
        Fri, 18 Dec 2026 02:29:41 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:40 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/3] clk: qcom: tcsrcc-seca: fix the naming convention
Date: Fri, 18 Dec 2026 11:29:34 +0100
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA4LJWsC/4WNwQ6CMBBEf4Xs2SXtCkg8+R+GQ7Mu0kSodLHRE
 P7dyg94meTNZGZWUIleFM7FClGSVx+mDHQogAc33QX9LTOQocaSrVGFHS6skRl7/8bJjYIswm1
 fiSGqIFefUXK2z167zIPXJcTP/pLsz/0zmCwadGRNI7Xtj6f2ElTL+eUeHMaxzALdtm1foErRn
 78AAAA=
X-Change-ID: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1745;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=6/f/Fcs6W9mkwEkv0IVMkhRjfWZHdmKqhwqas62qNlY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsRgbCU732SkklkHDagGwfvobo/670MKFSrw
 bp30ZWn/cmJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEQAKCRAFnS7L/zaE
 w6HoD/0akh4sZHoce6kGCLzBC1V3Q9EOT7k0d6N1+d/OHgefuPSiBKxhVwqO4HxpMxNg7Pz4PGo
 Q1/IaKFSNoYVeCjBf+MLOlPQ1jAGQwdYN9iC5BZO3/CfoH/I+bJbC3yDCEzK3Li2csg+aWYgfz+
 aFs8vosZdvOvaKltWcuL5k6Os9Gi/pkfmSLTdRPUwUSO+QJ7B3v4wfj1g7y9aGDApsDp0Zj+/vb
 lNK05Nqz0mxEe4oFHb3ugIpRVssxMdbAKwE8nP83w0pUMSDDTFcJTa729w75xVdL4p5bArwKcqF
 ApoQi4HtIJmLq5yk5IWzb5qO10t6B4GZaKGNtS3Gh6YwtAVfR/xtNohtWCynd5GlLAPu5qlnrxo
 4Xj82s/2UTlLqP0aOp9qYPkPV+qaPioxNzbQIT8SJJCbe7A+C3xCdOWXEHPGSJHpQCGJwyB3gX5
 QzGmYJFmWNsYmYpH8MsOIB4RV40lRgUQi4znAumkFRpR4vFB3n9ljrIWg7KrKzE6iJJiyC43IXy
 NOBolNopDSUV+RhQv13ndR8U2/6Cuh5ilpeJWf3j4xwhE7pQ37jBv8mxr4OmMzAe8+pK5BTiMwq
 xI2fhlU7yhU8KTLeCJiIzTtnR8N/yhwwzaFIBnkPaNynaiHFe4BH+A5Ibu7sD5+o6UDHDVjdvQj
 5TUuPswNSuQ3rKw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: GHqc0ICxZ9U9o6MOwKhPrRljMyjKXheX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXx8Etczh7AEs0
 HJWsRtGbcM5+ubnvV+ld5xHZV3oOxqQXyiQCAz7m/O4dLD0IFYE4HZ0thQ+Y0skPHnSsm5wsx3X
 cQLVZc2J8G/f1qE5I9AfPBNVwXrG2gk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXxeiZ+AQH2csG
 g6C5VTnkvgRV8aWKJLh+F4eZslMG/hqRYvapBw5ti80236iySJoWBIgPG6TaKHlAq9gZEs+lbUm
 kmfvbofZTkiD65ymng8NHmeeho7Opq6FGaXRcIHs0qumgEoItgbcpRydGZ8dqPkqukNw7sjeuse
 TrR5fR12Jv55KWJSL70lOf10dq2dL1JzFv9s9BAimxAehLjH9wrrAmlz5O3qEAZb30I2jUNggV7
 WSrcYKHJHEtZ+ODc5MLYmJGwsk4VUXuaBLzZJ2RBuSYrYSvSV3WXoqQG9kQi4WhlSeDfrQS2OBS
 2HbJOMGzA/pVzJVPauOpJ3UUUGFyD8GFgfQ0P8ABPtbebbL1g9fwPLThpMhWf6MPeE96zXIYGsP
 7bi4r48vLC75XiCO8Jnl4jz1PGGWu2/yfZYasY2t6JPXglw84+AUIBWSozfgSIpIPyuzrkhSkg6
 cmWdZ7A3ctXPUSJM5MQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250b16 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=w1aiNCXcH8E5iN5nEnsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: GHqc0ICxZ9U9o6MOwKhPrRljMyjKXheX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1011 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

The GCC clock changes for Seca used the "qcom,seca-tcsr" compatible to
refer to the TCSR *clock controller*. However, on its cousin platform
Nord, we use "qcom,nord-tcsrcc" to that end while "qcom,nord-tcsr" refers
to the register block modelled as syscon and provided to the SCM driver.

Seca too has that syscon so in order to avoid confusion and inconsistent
naming, rename the TCSR clock controller on Seca to "qcom,seca-tcsrcc"
and add the syscon compatible: "qcom,seca-tcsr".

The offending changes were queued for v7.5 but aren't in any release yet
so there's time to fix it. Patches 1 and 2 *must* go into v7.5 while
patch 3 is v7.6 material.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Fold the MFD patch adding the TCSR syscon compatible into the series
  as requested by Krzysztof
- Rework the commit messages and cover letter
- Link to v1: https://patch.msgid.link/20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com

---
Bartosz Golaszewski (3):
      dt-bindings: clock: qcom: rename the Seca TCSR clock controller compatible
      clk: qcom: tcsrcc-seca: rename the compatible to qcom,seca-tcsrcc
      dt-bindings: mfd: qcom,tcsr: document the Seca TCSR

 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml                | 1 +
 drivers/clk/qcom/tcsrcc-seca.c                                      | 2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

