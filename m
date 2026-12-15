Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343157;
	b=t8EslvxHHjIqVs701ukWbbHCqEmjpdVzBW8W6LE2A83YcNDsM4Ak02dGDh4Oa5/jM3nN
	 iItyyxVHMsU79kpJxk1EhCUvE9wF7pf/QoafTPbeXcFilhRVQ+yZpTQhgxNJ0yeSjl1dD
	 Mskh7ZF+FNPUm5b35Fdo/Z0ljlBMAJXURxdi3NtgSnBzcNlbGpu9aFgiqNiLhtpF8nCmO
	 m60D0wRfvJivUtkl9+rMerVn/qmd+nwzQXsBdMhnARg70x9VTu9Kd0jvAp04EeBHwcV0u
	 g0zpbvurqcM8WIeJPqt/OxEYXqxrX+h9ImYL9HQ4KtxdyFHXGYhMsa1jvNL63Y6UFcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DJ34h0EMOfcRigNCiISXvYldQBunVnpqpWXWbDA14p4=;
	b=kGDpNNEvvo6TkAptNXFQ+UqRG7HOXBqudhSzCXOhQ790ogh1utO6rvaMi6UzVeWnj6Kl
	 CAxE/WUjGp2lN5ztS6u1eFFgu7ytSLrz++icEcXurdxggG+JvlLv94yEvl42W6EwMM2y6
	 y/NeUcWEtUiWwGR9VVaMsGABfei8VzTganW9hMOvqA7A8xmzyrugZLI5aSDKEhz47KNT5
	 L7xORSaDP6NSlByvp2kUADeOKIVXb5/yZ6wdWSB+zjGFGFeg4uBGdMI8KHdFoKBLWuM+C
	 rj1giYfgMBnI7hW2S3o2OFhXI1+GvuJG9UOazyDGb2C+efI/bhLOLhmQkdxp25AgGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpGCC3V2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RbSHmc3l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EE4606A699
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98EE4606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpGCC3V2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RbSHmc3l
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2dJD2052280
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DJ34h0EMOfcRigNCiISXvY
	ldQBunVnpqpWXWbDA14p4=; b=ZpGCC3V2cY2dzRxkIXW2wlHEyvKGdYpE+hbi74
	QUtECYJTVAeWAiWsfaXwSB0ABCci1+4LH5yvmQhBiGVvmPd08J1rUrdfE+/4zVqR
	Szh5b/suVKug864W0nEMvn0BrvcWIBtJaE+cAO4NuWXRiEiMPRCW8pMSJl0/O66K
	hR/+akEmueaeDz8Dj2xQrbA3B2vXXrcW164oB2ZWquFPa6NOnU92A4dUa8aExJR1
	wodmXq6ku72nSO1WlC9aWGVMZxgnlXigsOvO5pJxIfCxmP9rzx+oZUYnfGCP/Bhj
	GGOclyY884YYZWHgEY9KhOXt3EPwGKrTKM8zMnwTlrrVqh7Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhu2ru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:10 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b890462b83so963358a91.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 05:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343150; x=1797947950; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DJ34h0EMOfcRigNCiISXvYldQBunVnpqpWXWbDA14p4=;
        b=RbSHmc3laImLEVds5vUGs/NryixcYuRXJOf4V8Xqm/fJttqmmoETPWXjHJYTm/ziYj
         D3qy2LtT4TI3biJiVOzEAsShXjpijse+/okkNNKLmaI4BAQb6+uR5fD5nECmlhmIbf33
         9dx5Fb06SfDtQlaLZwq9jIfLrOOpCuyjzpBiIbqieQ0nZtjMuEYp+1GSkAY9kEY5zKCE
         BckxsSl3Ey9Or0Eaa80oDsGJ/S8H1Xkb7q9wjUBCoglRnGPGmkY5LZnsfGAhwzAH7/7q
         9rqFwOfE5YF6Umeyk8kMhKfkOppR7Xs/Tv9CUDcb+AhDAKX36CvDRnVaPNx9oaaWh6W8
         jtZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343150; x=1797947950;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DJ34h0EMOfcRigNCiISXvYldQBunVnpqpWXWbDA14p4=;
        b=A30mbhDRG67Qcfk2w38mSP0j/jwyF395qiHZLUemgw2ZLgrH8e5xoQkIeSUcgGq5GT
         NG9FWh0goQa83peBlgDewMbZHbVi4HPC+09VWisCEEBb2EgLRVV6CdKML6U17lgXbHEx
         Xrri5V+tNttYDE1WHadtmOXgYRgM4bOscmaWIzesgmbpRsSv3PFNRV8Okz/jMb+nT0g6
         ZL3cljlYqg1g6Vx8cZoLEKzYXMctt+OMSRQ6XXy4tjBHsetExNY6+j0IEGxjcgLz2vy2
         SapJp85vf6RI93lB6dfL8d/A4g+btPhRPQab5LDu29GowiOHNPuvIvS6yJ9jZF3SiuLm
         FBng==
X-Forwarded-Encrypted: i=1; AL+hErGTNGssufHpX8yjfY8mo0xPxMwModSnbYfNW05KOVo6vPsduv8iX3/8C2Ks/7baxNJJ2+E=@lists.linux.dev
X-Gm-Message-State: AB4q+uE9q52yF8MriPWWYvE8i6fy4FNhvKP9efjAmoCViOMZ5AVGpH+N
	BLsp7LRHjkdAtT5NLq7WZU7xGfcEdfGtNsnXwsgqoBIccFyfULoNvP9BLc0iBVCpAHDbxs/xTPA
	Fpdk6YSFeNMJ+4RboIjKswmGFJpcT1149zuWk0OvvmlpkHTmdW2dNuJc=
X-Gm-Gg: AZFdTZeT8Y+iFLwJzunlJ4ul6FcDgRxAdgqCAfUMdbIJyD8IXUt9dqWQG39jBRybx14
	m1SPGAh+2VtL4WjVJFwqCucCiJ6zVkQVNpi4o851xuJMrvPIswyrifDIqzMZPjECV2qr7hu6hvu
	qJO1mbuhmpHOQI3BRck5p6Kc6R0Qm74JnhPDs3nNGNiiOXu6wJLMJRAryD8vWoxz/bS8YcjQWBY
	ARaoR7BRzYfmR4GVmKmlpdwHoduvRzKQ1J9YIcw89BYsrhaKwCnJB+7Hg1xsc9JRYn2QIR+C/py
	H5T7fAgSNEQGYN9rMgGVvjJ5YHpkXhd14aDe+WSYJVnNk02eO75CN1pX/zlCbwpW0+IVZPTNydo
	ME40kABomz2B4dYBMD+qjS/nBhFKQAUhhITRSvkUVlesiynav7wR87lby11hWJDogmM3FNGHGeq
	uk4+o1uLDrlMHf
X-Received: by 2002:a17:90a:a8f:b0:3b9:3bff:434e with SMTP id 98e67ed59e1d1-3b93bff4481mr762831a91.38.1797343149552;
        Tue, 15 Dec 2026 05:59:09 -0800 (PST)
X-Received: by 2002:a17:90a:a8f:b0:3b9:3bff:434e with SMTP id 98e67ed59e1d1-3b93bff4481mr762800a91.38.1797343148892;
        Tue, 15 Dec 2026 05:59:08 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:08 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Subject: [PATCH v7 0/7] mfd: qcom-pm8008: Add support for PM8010 over I2C
Date: Tue, 15 Dec 2026 19:28:41 +0530
Message-Id: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJFHIWsC/3XQy2rDMBAF0F8JWtdBM3pZWfU/Qgh6uVGpY9eyT
 Uvwv1dOaZOFrIXgwujcQTeSwhBDIofdjQxhjil21xzUy464i7m+hSr6nAlSlFSDqPq2pkDPEd0
 5TX3fDWPFqESOwBQ6RvLDfghN/Lqjx9NvTpN9D25cpXXiEtPYDd/31hnWub+CulQwQ0UrHxjzq
 m6M1/61S2n/OZkP17XtPl9k7ZnxXwIKvChhlizTwqNljZT1hsSeJEaLEsuS1iJ4CE4ZhRsSf0j
 5FCWeJS64dsaCqwPfkMSzJIuSyJKQKK0B5WhjNyT5kJCW/0muknAcuAxgfWmnZVl+AL3tWDY/A
 gAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=7095;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=eEsGHOscF5E+3xCwrwUagv0T8wECgJ7wO3D36eqBJI0=;
 b=PBbyoTNqQ6Ia9aUHTfwp1lqh8ZBayXgFUc8qSKrah2vLIUYGtPug3wGQNLyDNvOhV9iOb2AnG
 SysvxP3t+OMBCmPzdSrvBDGIU8SK8SNYD0g9Tdcsz/+WBtZD41eP6Sz
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXzogOsSRxRInX
 S/J2ygJuMbXTZvbyy7agw7nXVdr8cMSN3ejjzrV8E/5Fotx4vyXiIAnqPl2QZ9PHnGErocmFmgR
 xo7izZhD3CqLsDmEhy96Rgpv4sUXyqcC+3z8Ul6Camj1J9dIJVfJlGdPCtML0zwp/FmvckiZaUb
 Au3KzFFom3eRMtrAlLLuuinTadwQhyvXmqQyD8b30/7971M0a/arV1EH4VW9HNBkFFP8qnYo8No
 XJwoQKdfp2MqZTiDXWPRkOAFGg2SVh+he2NNSTtaahoVLH5tUdHJ3EIZBX5ZqcQZ62s+6kUEPvG
 O+BX5qLo/jaK+zgz+Om9zaZAMNqD4zgwtk4ejojSroFqmcljw29e3f2M6+HcKXGxkYJF8nvVtKh
 LhBU7jzW7xvPTafxSgUiF+zqgE+iRqG5U+Xigh4WUNhGiUitoElfue3nNe/VaH+qwBQKJfoNTwp
 he9EWcnyIyGVlX6aIHA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2147af cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=1HrQg3gHtyjgojcQ9n8A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: ZwAJ3i_amnm35he3_eNgSmZJSqT__5AI
X-Proofpoint-GUID: ZwAJ3i_amnm35he3_eNgSmZJSqT__5AI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3FqpBgn7YF8t
 5fYfV2Kev0Yur9CFV+SUFiIP8s4PmrY+2KGRuRTlrDc3X7uJtlH0EvuV+r51vx3WENW5uYdT/gT
 tCYfJExp3nTvfWk4GKWF+/F3UKCwtrU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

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

 .../devicetree/bindings/mfd/qcom,pm8008.yaml       |  62 ++++++-
 drivers/mfd/qcom-pm8008.c                          | 156 +++++++++++++---
 drivers/regulator/qcom-pm8008-regulator.c          | 206 ++++++++++++++++++---
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  |  22 +++
 4 files changed, 392 insertions(+), 54 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260915-pm8010_i2c_support-3062421372c3

Best regards,
--  
Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>

