Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343180;
	b=FyJLpstIEEwCkL0Wd1S7xCZRQhCuCK2OMmlz3k/7+af5GgUeSM0KCozvNW6D9nuPE/20
	 oYDDBL7S/d5SCH5kINaTxPu5SUP77z/+KgcUKPVqRYz7oua61zKNO89dLhRUHTKqnjQPE
	 oDJdoMYHnZ7rFbbG4GKWNDkx4uA9KWN+AsdcDOsFIE0ajWjmCCKU27wq90ODgr6W3mlsi
	 M9l1XitsR381DZqhphirBxi7WHj1qi1mQkOZIu+CU2ps/Cnkeo5yGcV110PchMpQiPJwt
	 +btzC1o2hGjzMLQquDyinKgHIEtba9TtpsGCNCI8eS6Ivx95EYBNQy4ZOyuJDsIZTZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
	b=JP6cVpcNrwyBNx8x/f9J5DsYOnE16lNOF60TjGMAFnRgiEBjXYg6RN0TyklmGto7IZ1x
	 CNZnrdIGHpTWbHBRz8BPRPYrxDfVQYZ6wS+nb+RYcnJywQqn/yUUImgYdjlCRaACf+DvC
	 j6IClyhg9TFy1Tuev43hOseZTEOqKJbp8rrxmUICaI4NRCWa9BXx+AGhLk3aPjWImxGiS
	 +YH7Zd3mZh54jfJtqQi0wvLCEVtUEYNa3AzM6kfEn1SmfavKG7bo7IlPxf7uusf/lVOHP
	 k86cD9YVLbBEDBB9xNIyZdiAewaDMKKJRbbAxHQhK2cJKdzUva3BVi952amYi7T/mKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeATOMv0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MDMqehK4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C040E606A322
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C040E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeATOMv0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MDMqehK4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15l03191581
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=; b=FeATOMv0Ryz23/Qh
	RtKmchyBRAMUDX68E/deulG2/4mvnhKQZFKjPVOo8/q+6KbnDaTa2xW1RV2hegeT
	CjGRg6Wigozovv8AOBQ34VcMVIoEzX347YVgDpu2z90ZGfajXQQSgsjged4EeIK1
	MVaTpCwlDWvfIQD6NzZMrZsT/BOS9H7J3hB/hSyk7JZqbE/u0SyWbCs3rLYX5ZaB
	xKQAO3XXDsGpbCmYvCecl1ajvd2fX5X2oyfsoQKQNJ9N1FF8sGBmfAUzewGCfOls
	K43mU9LpDg6QO68M22Olpfc24RPFVkX6kaBKOUOwAPvQWjTK3LyVjIWYu8JVicQ2
	vBTh+g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1pw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso746821a91.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 05:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343178; x=1797947978; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
        b=MDMqehK4AEoDDFycKdA0ywDaPSgEEcfOAcKpkqbMpR6JXJDgYL3lWLmkgWkAXN0k8f
         wVrtQtL51zhHJZXpCjdyQ9WFUbHgf5WneqMGv5t6v8viHFrFe4hDwy9XvAJXdiw556Bw
         GdZWlecZiL8tiSX17HcjmwsqJTyRfVbCOC9JnQs6jx8EbVcEDBOh9pTTxInktnMuushR
         jHITlIQOSglvZ54Dx7tFrb7D4YN6rXVXuy5KE+U4VQnso9bHcWbG8hLurQ9+LE70UpNK
         h22ua9aNc3xB6H1pmIeIeqGPpPG74piKSxPwW4n+NxD2C8bUCai5fA3kwolquiVPVCHC
         pZbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343178; x=1797947978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
        b=ICHFg9l7ZFi29wVooFncn+AJfLxUUVY4BnS+MOnVBSMFnB3UWvUWL2MpdEme5P1SWA
         3ISapARXhy36+CylLeHclOLDkcdtI2Y/pzjap3Gb7/4WAHsJOVwU5kM2FcjT15xXfNkR
         oCBaSFFXODu7i52ivrK2xD6ZoqLJDzEwAaep51bALxME9qGMBAWqjP9GRSsi2LZFTRVI
         MBA4hXQNL5dQnskTzKAOTMDqO4Q6YZfcOk/0s0IEi8iBjdnESb2GeWGQRL31r+4Fml4F
         csssccwI89O5+UYxrylPo5bVosapaYcGIYBYyRGVj3LkINE0iaKOglTDzVBs057CU/PC
         P0Mg==
X-Forwarded-Encrypted: i=1; AL+hErFC5gL3zehn/vhCJwmO2yVGLkkZ2xWHVmjO0K7ydQ85ZZH2Q4yHd5m+PAiS/fzcJMtvx1Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uE6Gwu8R9mVGvh5F9kJ9QI0s+V+kCHPI7Yq7iDgRO4b5AnpuvKI
	mLQoA2zbmc1TLKZwr6/j1onWiA538Lv+7LssLy+DOterDULsTCIZOeH7SzxvBDwG0nW/QYovVYi
	IRqXzo80PvY3wWwG6To2tfL5n8+mj+kdhvVVBgTqPXe0VpTPFKPjztrM=
X-Gm-Gg: AZFdTZc2jGIjxZCsAdLg8/F3SQ5YBtof7Z9PR1bBnGUB4dYGWHEVuQokf9nppF3PHVr
	MPkziX6piSpMshSaZmu8gMknZE3yep+6PMrwHNgdnQFjivKQEFeGkVTl7SduQPXu/g0hpsYOWcn
	FY54nHTVs1rxNJt6ZzBX0tjnZQcvr81GWlJSsmTGOBe7Qm9Jc0UbrKxSUSqcM7Bw2zmDnAlTT2b
	EpydVjDIDpnk8wGdNy+QTyq5bBkegJBsThsr96Ts9NkBQX2mOoCwzD21p2fTkM7Zue3VL3GcXiV
	tAH9xBe4K+BTiUz726e213CUUVlNU8X3+HJEAU4hqi6mYBymr03/lpVWb9rKXZnQTVZOMslMLS8
	PgPwsnol8liunWLWZoxV5kvs9B7YkHyqCtWzvcEXPjE8a33h/6YbH2T83jjRJ4rWQ1gIn4bC5Ww
	U/ZkC0biHbupSO
X-Received: by 2002:a17:90b:588e:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b93135c469mr2257806a91.13.1797343178350;
        Tue, 15 Dec 2026 05:59:38 -0800 (PST)
X-Received: by 2002:a17:90b:588e:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b93135c469mr2257785a91.13.1797343177859;
        Tue, 15 Dec 2026 05:59:37 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:37 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:47 +0530
Subject: [PATCH v7 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261215-pm8010_i2c_support-v7-6-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=1998;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=G40CYH4iwYEaCUmAXHMmWkArngNvqEg5cK1OR+l6N70=;
 b=nRp7qiqBhgJHxsqcVul/Egvpc0HKrhc5/Q31h7LBjMFugNkLgJSXkyi/GYzGiUs2Zvawqyd5Q
 B+0iY6NKfCrA7OTZjtkPH7A1Nt8npSRFokgyJ6HD0C9H4m3bZHNgXkq
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6c5aGNRlKzdl
 Ud/Iup2iw/aWhA1QGqHRa/sHxWl8mhM2kLnUE4rgz67Yc1jTJ+nd0SB2JyLoeStI1V7xDAI6yRk
 N1zdLSJNiCdQ2PrGHmG6+mQZvDYvzZk=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2147cb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Su-V-MYFMjrvs2extU4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: wSQTfovkx9UHnY2RaRX4SQACa2ydushj
X-Proofpoint-GUID: wSQTfovkx9UHnY2RaRX4SQACa2ydushj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2kM77wgu9Pa+
 82x2nKn8Co1J0Jk2qa4Otd/9COzYfR3GndxRNuX+QFxl1odBQtQ4HURN2oiaccitWJn1Xv08SqV
 kGda4tIQ08yD4kGyM0HXTe1C1HgPi+HbJPbLfWJVbx9SMokK+210oN7a73ripVhXycl6lCJ0MXe
 xNGck2JCi4/C8uvXHt73NpdGxlKw5NMLe6C31tV7N55YzsZfr8BuOHqCWAzRRkysnQy47ZkzmvY
 0PhJwAfCaAKXFPW1Uu40hPGlUQlF85F4tLmGR26S6/MbBPU9EPH+h4AKOoUzLuFPjG76Cf3apyB
 m3Ljyecp1+ZLMfByfcpfS69vnFza35eG87eJhR4kNmZQrb0lgyWIL1Ox/NyD8DnZ0TUM/4B7buz
 sl4IWSbg5RU5ld9+A1MOeKLo2IO0zCNqZbu7ZFCAmk12GX3YA7sBq/NcBE3s8IUT2XJf/uJQFvc
 XYsS9f+YspTb/AxzD2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Use an allOf: if/then/else to keep interrupt-controller and the
interrupt-cells count tied together while allowing interrupts to be
described with either the 'interrupts' or 'interrupts-extended'
property, matching the existing in-tree qcom,pm8008 users.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..8ea3534890e1 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,21 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - "#interrupt-cells"
+      oneOf:
+        - required:
+            - interrupts
+        - required:
+            - interrupts-extended
+    else:
+      properties:
+        interrupts: false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

