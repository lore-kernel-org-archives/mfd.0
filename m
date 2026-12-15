Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345487;
	b=xvEdVlTG5K1fTNUEk0VAYC3/JcbBqB4ZZfqM8ZPMW4CP9gmPHAVbNkAYORKA5Ll0EXOK
	 BkveIFsoQp5jT+Nw8kLfZ/nYlRX4dfLUi2AZTmiwtUnaK085zesR6aslBC9XKvTsX64Ue
	 bsUwJUVMcQVuCy4W7UrlrMrbSaBkxXoS0HDnthIO+WOZyEeweP3HCZIlmSW8hx3mtYe0E
	 BLI+EVqTvEpqUM2kWtdE07HPpX+MoL6Q8PRJawymSV0uW4P+7ucKY1GaEg1Q0uwPGkc9w
	 eVKhXoNIRuprnidSLix0YLmVNfX/k6rrSkChGrQiwRjYK8+u3GTgJ2AnvWp5rNIWtIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ij+0iTJCaunzEQkofVBDRqAPYuYwpd5koFX4HbwN0MU=;
	b=ZC6+I2rTybLeKji6G/aNPAI9jlikdREgQ0UzONuEzI4CKiEwkeBZB1BWGa5JEKRruj8s
	 nWmYLNS6R1Wv8pc67V2QgXyyN3zKQR7KYRg0YpS3AD3msHfO5w2ZUpYX7LsHHwGybrjBt
	 bF4n8v2GMA87fZJ2Aur6Ta5liIUePwnKF2lSLDwrlVLbvi6MqeTt5gCNxNgY1XEPhGXSw
	 ziuNwtaaBmyWk6FO9Pd6EyHGo2nP36foL4IAzhB+shW5ujcthsNn8QJk8EToHE+TMm2sv
	 AhwH9wUnwiNY8hzhgY8+O2RbQ5ko9dvGM6bFDIaqyNclziQoDYvInfTJbP2axTl+A5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOvB1U6q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+9YAkJA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46374606A33D
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46374606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOvB1U6q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+9YAkJA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1qFE469250
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ij+0iTJCaunzEQkofVBDRq
	APYuYwpd5koFX4HbwN0MU=; b=eOvB1U6q5cyQIQGEKn93c/jSKykZbWmauWnt9j
	ks+jYqFnDWD7/tMw89tLU+b38CogCvmqH/7gC0j5oDeY/bJyMNUTyUvupwBoODH0
	PnpnE6c8fxsw2YxGMNRZPhXlovD11GEtDh0zuZuhuCS7wAvSYpYbWMDBaT4m18IW
	mK8g+4PB4He+9RdBEtXcctP9y0Jl5JfzJsIyvHSx9C7WF1yn+ltY+mgRKx87KAzK
	oJRFtX3lEvD7EG/1/hrwLhVuvRI07saIgkT6su21M9lZqpOAwFBykGEa5OZDoQzQ
	qQX5itz/HXANBGbMinnnk1/2Ir/Hl0TscQjo2dGErW60eVCw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsuw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso10620265ad.2
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345485; x=1797950285; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ij+0iTJCaunzEQkofVBDRqAPYuYwpd5koFX4HbwN0MU=;
        b=c+9YAkJAkH9okN2bo1ifrcBjHXqH279iKTrabum4Rdrl4HSaR4eXUCjNx0W/MAm1Yw
         Grjd62oIW/V/RuCfkiOUam0S3fzHmKuBZHv4TchORdAzNGr3q9JlupGPAYXoa+CE9KEw
         xMJm7EsjgrQ13IWPiK2eIHBLHrxSv14mHCsp4J2ksZ7NxdGj0HFYc1IeDHFMPQyEH3A3
         2T9zoHI9XTVo5s9nSfnU2YQPuSZ6/A43++7nQUaXoQHHIFEKF95QmgBOL5Nc5Ep3+HlL
         Z6AcBBJYJooYv7uq9Y6Q6awqi+fuFLF50ypkI3MursDYS2iGtrVSut+3hPs6bVoeoRLQ
         KYLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345485; x=1797950285;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ij+0iTJCaunzEQkofVBDRqAPYuYwpd5koFX4HbwN0MU=;
        b=IQZsAlzRhTu3cX98jdURjskIGU6gvsquFfDuXegZn88TfLaxUYkIE5uOI0MHggsUYN
         KmMU12fHxDwogV33JF4NVMFsRkuOFHmmdroslYjqmZLeWp7V+s71OSi+VDQbilQvsaIa
         vmdyXEMFmjatx5VsFTPBt1OhaxZJnOcRDkRyFEYaLACafFOA01gWKcN8DV8yuTOJ1D6v
         QtXSGTDDh84t1TGEsJhMHLRbTuIC/r/EdQppttQAND+sQ0mZjdeaMMPTq6ZywJe1vzWY
         HN+U321+D5B2cIVLXJWz79DHXg3YMek+NqfddgUTArs0Rt5mxh6aQktBuSb5NaOuMl3c
         MEeA==
X-Forwarded-Encrypted: i=1; AL+hErGDyv1rfed5IB4OamoOvNPTFaup8JkLjLouq8Dyd0H3le4u7+IzsPXyhRof8Ys/jbL1wgU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHWUU8DVUc99kZn8I3mhPHkILmti2RpTtrzgFtN4Y1bdhHPLLzJ
	QaIFXT6bcShTbGwbi6F5+W6uwDWl31OAjmnJRWloJfUVZsTJm5Z7VNYrYWcmHQVe8JhFWkGhyFP
	eDKDfJv8YvwxwX8ZnavgLcHTAw3z8+73SmF18YVEyl485FVuuFTmaILw=
X-Gm-Gg: AZFdTZfPsd5U5Kyg4USFMnWxoRjYlMf4F5vMMwL0Sry2UoKFGeSqILyFyZk0dlLfDiq
	YF3+PY1ToiQ7yHnOuQsH2ojRpKBysvJ5XFu0YoG/jhuwOo7RkQuRkrl54PRBGq9qDa7myQWBtru
	YBA2fLQcRiPhmdeujVXfrE1RMoEN95Ax6DukVX+dkr18wOC2rmqm9keu9wxiVlb3mRRNJCDfbl0
	psdtwweXF2v+avvjV2nUXJaHwsU47eveR+3bV4e/hgFn+iFfPixqJk3L/4J8uyg+O8VCMyL9pWI
	TLYQpxPPnoOiwUwYIGb/0NDvxizWKdGcwjNRqPXhMYUm1m2rzt8lbzQyCEbMOT3/kR40TPtIZWH
	TrDAbZFJ2scMZWW51m/Rah2Q6jjJoK+hS+dMNNIQ7qTaTDjTw6YRZlepoVtW+VFf28Cz86VUMDX
	d8VLjoSUqRTadX3g==
X-Received: by 2002:a17:90b:224c:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b93137bfa3mr2580823a91.25.1797345484878;
        Tue, 15 Dec 2026 06:38:04 -0800 (PST)
X-Received: by 2002:a17:90b:224c:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b93137bfa3mr2580779a91.25.1797345484256;
        Tue, 15 Dec 2026 06:38:04 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:03 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Subject: [PATCH v8 0/7] mfd: qcom-pm8008: Add support for PM8010 over I2C
Date: Tue, 15 Dec 2026 20:07:48 +0530
Message-Id: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALxQIWsC/3XSS2rDMBAG4KsEreugGT2dVe9RStBj3KjUsWslp
 iXk7pVT2mQhayEYGH3/MOjCMk2JMtttLmyiOeU0HEthnzYsHNzxjZoUS82Qo+YtqGbsLQe+Txj
 2+TyOw3RqBNcoEYTBIFh5OE7Upa8b+vL6W+ezf6dwWqSl45DyaZi+b6kzLH1/AbYWMEPDm0hCR
 GM7F9v4POS8/Ty7jzD0/bZcbMmZ8V8CDrIqYZG8aFVELzqt7YokHiTBq5IoUtsqikDBOIMrkrx
 L5VQlWSSpZBuch2BJrkjqUdJVSRVJadTegQm88yuSvkvI63vSi6SCBKkJfFybyTxI9c8xm2VPa
 B256A2QqUjX6/UHw/4NzokCAAA=
X-Change-ID: 20260915-pm8010_i2c_support-3062421372c3
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=7536;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=yUvV1Upw2l2Q4qzgX2h7zXiR3HgIyjq4NySwfNE+USY=;
 b=Q0RktomyMjzQcdktUPNWX5uR6jJiPIEt0KU8k+Rj8asSrc8Rr0BOAlzxlp2lqjbYogpeZ7FAc
 QFZK3BrLeS0C+sHDwfwt3qyfdnYt3K23mfCN8RQgVs4hJEVG92cts4f
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: BnlWlSYI_0tRlaYVT24JedCR4Rp9YzAa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX7vH+x9ej8xYT
 ptKwdiLsOqSVIjPuTREruv+lFG1Kx1hanFSxe0h8t6mbJiVZMeZ1hsxS+9IQIlp7eM1K+VlCoUy
 6Nq25pjEEnLL705z6vv2sjAYIr6ZDJU=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2150ce cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=z8h5OD_BADl_26_57_4A:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX27ybteaXbOXO
 YfGSf96rqMCvGuxigRWwZGFOnc0T96lzroZ9dg8LaZS9ur+vo6A/Ff2uq3qO4KoClrdp2a0bMlv
 sF/NUZnTIsK1q45JxfRIy5/h1nlD7eU4EU+yOHLcguQYJP2q/zSTpwr2NGMJir95B87LFP3d5KZ
 ULfHJaSQfGq2wRwr2sGgT8uQ9n79PWOqLYBjDG/DSrAahcGyECXO4Q/B6Y+bUcO7iOgl5zDAxSO
 WJpzPVF/W+XsrmW5YH4QXD+JWs/ui2YNJwT3RHXv6Er29KKjseNZ8kr5j/L8ziUqb1MqZ90zNAU
 T6ba+/WxtXakjE8mLigQAAcs46riZpe+gADQOkhQHevQbLOck9NBZ4pZIWKtjcZ9+HTce7xSMbF
 j4IJlud/lWW6+bFzqPN659NObs7/OKg1gkc1jCdeaOxUdAKKPMd9t+xcq0o/cz14rI098Wn8SNU
 2wJK2ctI8AgBRsF8/0Q==
X-Proofpoint-ORIG-GUID: BnlWlSYI_0tRlaYVT24JedCR4Rp9YzAa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

Jishnu Prakash, the original author of this series, is no longer able to
continue it upstream. I'm taking over as the submitter for v7 to carry it
forward; thanks to Jishnu for all the work on the previous versions.

PM8010 is the next generation PMIC following PM8008 and has similar
functionality, providing 7 LDOs that power camera sensors and associated
hardware, with some differences from PM8008 LDOs. The series also adds
support for skipping interrupt configurations which is needed to support
SoCs where the PMIC's interrupt pin is grounded, such as Glymur.

Patch 1 adds the new compatible string for PM8010 over I2C

Patch 2 adds PM8010 LDO support

Patch 3 adds dt-binding macros for PM8010 regulator modes and updates
documentation for supported modes

Patch 4 adds mode voting support for PM8010, which is not supported on PM8008

Patch 5 adds PM8010 support in the MFD driver

Patch 6 updates documentation to make interrupt configuration optional

Patch 7 updates the MFD driver to tolerate a missing interrupt

Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
Changes in v8:
- dt-bindings: Make interrupts optional (patch 6): also disallow
  "#interrupt-cells" in the else branch of the new allOf: if/then/else,
  alongside interrupts, as pointed out by Sashiko. Without this, a node
  that omits interrupt-controller could still declare #interrupt-cells
  and incorrectly pass dtbs_check.
- Link to v7: https://patch.msgid.link/20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com

Changes in v7:
- Jishnu is no longer continuing this series; I've taken over as the
  submitter.
- Dropped the "mfd: qcom-pm8008: Drop GPIO support" patch (v6 patch 5):
  it was already merged independently as commit 4a1d9b4fa4d9 ("mfd:
  qcom-pm8008: Drop GPIO support"), so the series shrinks from 8 patches
  to 7.
- dt-bindings: Add mode constants for PM8010 regulators (now patch 3):
  documented the meaning of the regulator-allowed-modes/regulator-initial-
  mode enum values (0/1) and moved the new allOf: block to after
  required:, as suggested by Krzysztof. Reworded the new header's comment
  to clarify the constants apply only to the I2C-connected PM8010
  (qcom,pm8010-i2c), as suggested by Sashiko.
- regulator: Add mode voting support for PM8010 (now patch 4): corrected
  the commit message, which incorrectly referred to a "status register" -
  the driver only uses the mode control register (LDO_MODE_CTL1_REG), as
  pointed out by Sashiko.
- dt-bindings: Make interrupts optional (now patch 6): replaced the
  dependencies: construct with an allOf: if/then/else, since dtschema's
  implicit interrupts/interrupts-extended equivalence doesn't apply inside
  dependencies:. Without this fix, dtbs_check would regress on every
  in-tree qcom,pm8008 user, all of which use interrupts-extended, as
  flagged by Sashiko. Dropped Rob's Acked-by from v6 since this changes
  the schema's technical approach; would appreciate a re-review of this
  patch.
- mfd: Tolerate missing interrupt (now patch 7): updated the commit
  message to mention that pm8008_no_irq_cells/pm8010_no_irq_cells also
  skip the qpnp-temp-alarm cell when there is no parent IRQ, as pointed
  out by Sashiko.
- Link to v6: https://patch.msgid.link/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com

Changes in v6:
- Rebased series to for-mfd-next tip, fixing merge conflicts from style changes
  in of_device_id array in drivers/mfd/qcom-pm8008.c.
- Made a binding patch to add mode macros for PM8010 regulators and documented
  them, as suggested by Mark.
- Updated mode voting support driver patch to use new PM8010 mode macros in
  pm8010_regulator_of_map_mode().
- Link to v5: https://patch.msgid.link/20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com

Changes in v5:
- Corrected value of HPM threshold load currents for L1/L2 of PM8010.
- Link to v4: https://patch.msgid.link/20261111-pm8010_i2c_support-v4-0-4549cab1c8e4@oss.qualcomm.com

Changes in v4:
- Made following changes to address Konrad's comment to implement mode voting
  through load currents set by consumers:
  - Specified threshold current values for HPM for LDOs supporting mode setting.
  - Implemented .get_optimum_mode callback in PM8010 regulator ops.
  - Assigned PM8010 regulator ops only for LDOs supporting mode setting
    (L1 and L2 of PM8010 right now).
- Removed ops member from struct pm8008_match_data and in probe, checked
  hpm_min_load_uA in place of removed ops to identify LDOs supporting mode
  voting.
- Link to v3: https://patch.msgid.link/20261030-pm8010_i2c_support-v3-0-995ed1ec7a72@oss.qualcomm.com

Changes in v3:
- Updated commit message of mode support patch and added regulator ops in match
  data as suggested by Guru.
- Updated pm8010_regulator_get_mode() to read LDO_MODE_CTL1_REG instead of
  LDO_STATUS1_REG as suggested by Sashiko.
- Added NULL check for of_device_get_match_data() as suggested by Sashiko and
  updated TYPE_PM8008 from 0 to 1 to avoid confusion with this function
  returning 0.
- Link to v2: https://patch.msgid.link/20261014-pm8010_i2c_support-v2-0-b395d2b3f668@oss.qualcomm.com

Changes in v2:
- Simplified of_device_is_compatible() call in mode support patch as
  suggested by sashiko.
- Added a change to drop GPIO support in MFD driver as suggested by Konrad.
- Replaced match_data parsing in probe in PM8010 MFD support patch with enum
  identifier and switch() statement as suggested by Lee.
- Moved interrupt configuration from probe into separate function in missing
  interrupt support patch as suggested by Lee.
- Added MFD cells for no-IRQ variants of PM8008/PM8010 and updated probe to
  use them in missing interrupt support patch as suggested by sashiko.
- Collected Rob's Acked-by tags on binding changes and Oleg's Tested-by tags
  on regulator driver changes (not on MFD changes since some significant
  changes are made in them now).
- Link to v1: https://patch.msgid.link/20260918-pm8010_i2c_support-v1-0-de33d78fad9d@oss.qualcomm.com

To: Lee Jones <lee@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Guru Das Srinagesh <linux@gurudas.dev>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: mfd@lists.linux.dev
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Dhruvin Rajpura (1):
      regulator: pm8008: Add mode voting support for PM8010

Jishnu Prakash (1):
      dt-bindings: mfd: pm8008: Add mode constants for PM8010 regulators

Konrad Dybcio (5):
      dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c compatible
      regulator: pm8008: Add PM8010 support
      mfd: qcom-pm8008: Add PM8010 support
      dt-bindings: mfd: pm8008: Make interrupts optional
      mfd: qcom-pm8008: Tolerate missing interrupt

 .../devicetree/bindings/mfd/qcom,pm8008.yaml       |  63 ++++++-
 drivers/mfd/qcom-pm8008.c                          | 156 +++++++++++++---
 drivers/regulator/qcom-pm8008-regulator.c          | 206 ++++++++++++++++++---
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  |  22 +++
 4 files changed, 393 insertions(+), 54 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260915-pm8010_i2c_support-3062421372c3

Best regards,
--  
Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>

