Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363440;
	b=ltx7RCwt8ck49s0JuevxKBc4N8vzllKl4vbPET4ZcJGfy9QZAXmnVgnjOnH61nhUKKJz
	 DGmV2vURhj2zQR0aLunvCBEJ7IxAmj7Jk1B+pAp7kxUhoH4+Ur9uHqXU9uEAvxoS9Phha
	 RWlLsYEeHi+Z2MQQBUVOpTjSdZyxuets9rR5Q+SrjEwV33mKm/zNenag4f7wn9C14SUCc
	 zcSRu9kFufCK8tJ8Tz6VlxGxuKaKyMnUeVef5U9KrtkC2MgM2GY4tUGJuxUgqYmW/b0Ho
	 ZyOau1CzxaD2U2phgoTrSw4DKvmU6/b6ifacZx39troMwI1/3o/J+KD78fX87UVmwcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0xF8iA10msndCxBzzK1V1oxFmZa0m5FuYVE87+bESfA=;
	b=WF5IQlQybmbbJfODyz0xmD9Ifhzz9HNzoqa16H14+jq2n90n4CVdSvPjUTJaQmq9sSk3
	 vP7axWs+DLjzES7u9T/z4RDOVA3DW0liNhTzysrv7Pd0wpgZya9omo+P/3ayVu2J5Er1W
	 KX/viFodj0Rs+sAXsFl1NPqBKxGdnnF+QyJ/wDN4vUbvfvL7b3YqU4uypWBsXYa26U10B
	 M5oDv8K51RhSLF0FB1lan+GGrW8VuFOY3RdCBRtUqcP+Oh5W9kZjc/aeNIjLoMoihn3GL
	 9yZnnVDgTGWQ75sB/DlktH6+njq3f1M+e1aKUezv2vJGDdEqr6Pjc1cmLMaWyu6geLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=moe8PorQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6HDiwfI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05E2606A32C
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 05:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05E2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=moe8PorQ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6HDiwfI
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GJW81440300
	for <mfd@lists.linux.dev>; Fri, 4 Dec 2026 05:50:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0xF8iA10msndCxBzzK1V1o
	xFmZa0m5FuYVE87+bESfA=; b=moe8PorQAvSGKXgecI1uF+UZB432alEzlFSe0r
	EiIP99a4lOLYr7YcJm49VwhTzfsWxnI4ZeNWeJ96FBxi0gj59eSn4B4HEJEt5+y2
	aVk+cgjZ3dEIjkw/cGWbWmWN0cJCKhDogtRwjKfitRzHGN/QDaVgeyCtqWXJxKa7
	urWTtj4SIex8EZ3Vf+meCrRoTPr5hDFR8Glik4gL5XP/7B+CUpbzMKw2oAKUGz4i
	pt946/jeN1cY5yM0UQo1fKlGpiG/RKebUJf2EZgdJZKjqCGztMwlZvOwp10ayk1E
	TfFvhsVcBlTfdZSb6Bl2UD2ieWc2081Qw3MDBcCaxDL6njsw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rg3eq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:50:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so827481a91.1
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 21:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363438; x=1796968238; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0xF8iA10msndCxBzzK1V1oxFmZa0m5FuYVE87+bESfA=;
        b=T6HDiwfIQ3I8HtUyz2YYTl4fgUUoU3zHtbzrTEcvj9jhrVCYL2qwayWKpl8JK1PsHp
         yRBbqAu8uf1afzOo8zkHlGYyjJcXBRWOkiNtBNl3fZR7QGuC7YaVIaUyegTnLzN9b9/9
         Eer/Ju3OXzkeTHg7IT0dLDOPAAZF6ZQa9lMrT4hquE3gnSR0MADN3tOuuhbsNSk5E4mm
         5F3Mi09ZyPhVXyRJNLBd+3fkFG+V0EcqXba5AcHDVyVWWvv2HcQciVU2LWpd5kPJ3tWL
         PAsUM7ycd/A8xeGR7iFK0pOOoCXS9G5D+dgsuAilmllY+LrCFfVXpzvKbfyxzKfK2BUe
         GcnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363438; x=1796968238;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0xF8iA10msndCxBzzK1V1oxFmZa0m5FuYVE87+bESfA=;
        b=v69fYQCFtxiVmxStQ5rBcrVtObpZxmshtXBd5dY/otCnc9clPAqyoKNXRgjgR5U/MB
         VM6w6GiYudnbli/dYbGJdjhwpBzBMJRxU8cT8DzryAqfg3A9pw78BCpY8Mmy7TvHkt9r
         D/id1m+t2VI1W41kTbrf1jw0RKaFPZtuxaKu727tX4feI94lwHygrsfUoaEQ56GlxAui
         ktwDzvd+txcRO7S93/kYbdE5zWyOCyJBgquFU8wyncGmM9XEh3p+w14G14Yfs1FZWR2M
         IcH9/7m/zEe3u9pnTvElFYKSGGzjUvDSDu9VW21PYgNzBExKD6xf0Nx1ON3xhJ6q2ofk
         VikA==
X-Forwarded-Encrypted: i=1; AL+hErHau6f/wx7rJo4NZP0hn1o0wNqVCWzvaaepPi6iJgXpFWMgzgqFpqZaIIfXErGuJXHlX2Q=@lists.linux.dev
X-Gm-Message-State: APuU4Z9awGKnEJxx1d5/9d7TGN/JKzIvkKvrhubcrv9Io5PoQL+ZDDF7
	HlsgygcTc1Rd7Sik8EV18kfY8gypjOeHpuy7jVJsP2KCaihucmJ7LKKb6Q10uD5jxf+JqA5LAAg
	QmgY1QKcFpXy3NAoWWNcw/wAY2V69Ftv4onIU8zREsf3w/eui5qY5Mlo=
X-Gm-Gg: AZFdTZc9u/O9tjwyZDOXBuIXwRg3PkFZGpKu0FujeLzL1UU0CLMsGbEhEy2Oge9Q12F
	2qIj1hhDgEsSSNOuPVgWWYx6z9RIw/f4awer5RAGglDzbt8tdnndGzQlsaNpD71Zssb9lGHcAts
	FBQjMTfqJdnA1JE+Xu5QhRtQenEgWIJjI7WMu4D4utQ1LsTyuGGsVEU6JfhrzQcGFemoK3b5JUD
	vkJkDTs/MGpcnsvyVdte2+sVTwt/yHji1+ekgivt9PK4gdgCKF4SGpniS17Tf2RDpMN10R5pWxV
	HSXQ9GkMkvDtF1n4EEZeMdjW3yByg+DZQcRQqeKgxkdBM+I4y3jAr63vHY8FggWyK19fY5piQzv
	spAx1AbuFa0jMUGk0adJX8mY4uNbS00wuanLZpFufyK9SVPTDebhNbGJfH3mBTAMIO0Kj
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr840442a91.40.1796363437968;
        Thu, 03 Dec 2026 21:50:37 -0800 (PST)
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr840431a91.40.1796363437541;
        Thu, 03 Dec 2026 21:50:37 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:37 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: [PATCH v6 0/8] mfd: qcom-pm8008: Add support for PM8010 over I2C
Date: Fri, 04 Dec 2026 11:20:01 +0530
Message-Id: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIlUEmsC/3XNy07DMBAF0F+pvMaVPX7FrPgPhCq/Qo1IHewkA
 lX5d5wioAtnFiNdaebcKyohx1DQ4+GKclhiielSg3w4IHc2l9eAo68ZAQFJNBV4HDpCySmCO5V
 5HFOeMCMSOFCmwDFUH8cc+vh5Q59ffnKZ7Vtw0yZtF+dYppS/bq0L3e5+C7pWwUIxwT4w5lXXG
 6/9Uyrl+DGbd5eG4VgX2noW+JMoobwpQZUs08KDZb2U3Y7E7iRGmhKrktYieBqcMgp2JP4v1Wl
 KvEpccO2Mpa4LfEcS95JsSqJKQoK0hipHetuQ1nX9BuBaIFz1AQAA
X-Change-ID: 20260915-pm8010_i2c_support-3062421372c3
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=4809;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=8BG69mli0YPqEcjDq81tlUV7ypJ7hvYggtXwOY9q8tE=;
 b=xANAGG++MsTWGzEuWII5oN8ePNe9j49qzDtwdbir1kprSMwx7mhSNovkTpVDtu5lBgdrMcE6q
 oqZegP81QrLBmN4+RzXjOAYnR+gFPRLqXzweYk/PHfupMsTlpVY36tb
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: X7dzrqrvZFmuaR4SJ-aZKrGRfcdRjVUp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX3uXDlLWEkAdD
 QK07IrzAURqjmO9Wbip+YG4dl/+IhLStyfEZmaqyzlVYPND308Wg8Dh4Gu58irt1RhC+OyWeutL
 2OaqQd6Zl60FwCtXk0IEHGH35PYWvrc=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b1254ae cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ym9mYhtHRTPdRvi3qakA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: X7dzrqrvZFmuaR4SJ-aZKrGRfcdRjVUp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfXzIplO2s0xHMZ
 NYtebpk4exPB4rv+4Bv0fo6hnnMdVKf7Q3C800wcVT95ZJ5N5BERYfTPs6GEA7EC5waOLo8u8Zt
 0MXOVXPjZCB9wb5PMLg8jGCurFnNB2y8yPneNE//UksxOn2DrbDDieDNVvsP0iV1ODkoQii99U+
 2HnGT98RdMG9bI3W/4iGUyyvMD8shfmSYNpjr9Te/tWJgbTP7b7SXitf43BNLHYMZOaIafj7ZPb
 ZnKz+qDW/9ASDcSlLLOXcq0jQCj3DiXGUuwtKGzyIR3sZrXDuZy7glwmClaf/wq4lToUj8mnfuA
 2RAOeVpa5oRErHE1htNLQ/kv2PTFA3DyH7Qq8Yk7d7aLooiQgnvMnpLg66r6gw3Esf2UAccvGUb
 ID4P6uhSu8I+/5HiHAW6fZap/E0/a99+sPlbPVbLrrFqblO7boIn5VXlsxVSFhawmhYJ3KiVjoH
 zSvRnoNvs5Yo5QjBkvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040022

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

Patch 5 drops GPIO support from the MFD driver, as the GPIOs have fixed
functions and don't need SW configurations

Patch 6 adds PM8010 support in the MFD driver

Patch 7 updates documentation to make interrupt configuration optional

Patch 8 updates the MFD driver to tolerate a missing interrupt

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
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

---
Dhruvin Rajpura (1):
      regulator: pm8008: Add mode voting support for PM8010

Jishnu Prakash (2):
      dt-bindings: mfd: pm8008: Add mode constants for PM8010 regulators
      mfd: qcom-pm8008: Drop GPIO support

Konrad Dybcio (5):
      dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c compatible
      regulator: pm8008: Add PM8010 support
      mfd: qcom-pm8008: Add PM8010 support
      dt-bindings: mfd: pm8008: Make interrupts optional
      mfd: qcom-pm8008: Tolerate missing interrupt

 .../devicetree/bindings/mfd/qcom,pm8008.yaml       |  43 ++++-
 drivers/mfd/qcom-pm8008.c                          | 172 +++++++++++++----
 drivers/regulator/qcom-pm8008-regulator.c          | 206 ++++++++++++++++++---
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  |  19 ++
 4 files changed, 370 insertions(+), 70 deletions(-)
---
base-commit: 93360adf279353f5518e4afdc79a67c256dd352a
change-id: 20260915-pm8010_i2c_support-3062421372c3

Best regards,
--  
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

