Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621814;
	b=Bu0BlbA1UUJLKXHD9jIxERzHTFUUrU0RTfP/hY52LDyfXYNLD9anaQjCIQZLsliGL3D5
	 v55Qye8oesMpvUN+faGyo0funG1hAttIIOcuRVpt7rXqtvEzxotIXWM54CHPHK+/h/Bix
	 ubw4UeazI4237ieVYoY2vo19I24giDACmb5jYyVmL5JD5l5g37XcNFZhFEJIGUNiwS2YQ
	 9+rIT63oDCD5GcyvmWKouBNbk80ZoXUQGkTg3XXDbYEkwLUbPnyjOgCO8mHdg7FIRos2f
	 E36CsJJo6w4n1r0eqTxtgMFyJ7UyPvOYCKe8T6RYgLX8dpwO8fHOtVm5SObFgVJx4Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
	b=typ1pH3gdyBfyYGhpAw3IppcCa/BvoEEQaMXvN+qbRFID1Fc+LRCk1a4fANAaABiqjR8
	 +5HuTttfW5uh3gkwEo51qmJNSu5r2R4QFc9VKWLrnvCShNX50mr0nLSXHJa7I8eKvXX7+
	 uVtGPMlhyED6K4It39L5aqdBWBpJqRKn14Sl8iCdle1zohfoKSnqmfuW4ryDU7RmfF3AA
	 nE42r1yjd5Tu2NNUWR5elwF2yqiInbyNT2E/B/4TvCm5G3R/nuMKOntFCJoCImOkcnxXM
	 VwCGga61RjjJLo8z5zT1/R0f4kQeBlr7K2g8Ydg6OI4J9nqVSGcgVr0HKIaeShICbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kq6uk+BV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQxWNw+D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35352606A685
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35352606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kq6uk+BV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQxWNw+D
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aQMR2295138
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=; b=Kq6uk+BVQxpkN7SK
	e/uk88mFVIyTgdxaJYw3MaBs6q0tK9EOV4EQmK/7/QDW50sWOtfeWgrP+PSLhor6
	haojtGTjxxP92O4gu9ES5aXk1mcWQdOnTi50ypfjKSz+i1h0Oid5y78Zrp5j4pb1
	mCqJ9ZO7Vjp1cSTDAJkKBT/Ld/MynbIo54834RRgbr/qYj68DtUrJz6f+5Ohg2jn
	8fZCLpspoSdDakL/R0zMHs7xlPXIdgTFO6vR0pJJhdHJ5xSeibv6vDGI4niKxw+A
	sOxwYo8XUHc7wkj2AP2toHquTarBh44s9BMdrkFcEBAcu+Jg4TxTDD+VWlnSoexA
	EB75yg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89jt8b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:12 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so102399165ad.2
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 01:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621811; x=1799226611; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=fQxWNw+DCvzErh5sZb/p/lM/vuTydyFVc9+Jnoh7h++ULg+I7r8SSrgahASpGOtt8L
         nNB5n37Gt+0fM5KlaGqTy0K0h6TbXpP9rZ2hBc1hJr6lxx2s7cWT0Gan8dH07XL1kdER
         tdKnmd9DvQSy0lLpQ1j/eVT4pj5HEvJIYWQFx1J3LG+BD9spUKZ8QylDSueqtdS+shjv
         RHttb2ql9RrW7yzYsIYLt5tu7wp8pUUxOn4uLYQU3dh/7SqVsHp9aMmtpL8Mt8I6veYt
         bbxxvwR6HCGSKCtzrHerF/4QqfUsg1jE8iiMNUFl6rPPE0RGcVabsp5BobT97JByacma
         qnhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621811; x=1799226611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=eLIfoMnqjLQCd5ERlIFUkZ6SvYXgKAoRTfJL8cSIGVV4pjI1SVJcfVPvHxXsd2BvXf
         N7ckNqljT8k7IFOhZ2RKqTQE8wcJA3a6AaWGFq9q1tiA7s5feTH+qDPv9Od+tVu4oTD2
         Ylv9S6pl6LNvxHRNTnlraEaqmmxarBbHoYfQCccwFBY45RWbiLswtmPI4cRHnG0Vc5j6
         yJOS+SOCmjW74Enh/DqmFC+ig3XvBj2HIX1Ma9odzeZiwWjXob91QNKTP7ZMki1sX8Ys
         qZkOPz72TPxWwEluZ2kv5mIF6EIOSs+wolhof5nd1MAytmtt/wcmhD+uof/v9KWgBzpa
         DP3Q==
X-Forwarded-Encrypted: i=1; AL+hErFx6OPbku2kpX+cGtKbQ0lDmzG9XsDroal9oa8r49VRBW6fWxKytovpvXU7Yq18hL10i+8=@lists.linux.dev
X-Gm-Message-State: AB4q+uF68XCqSXS4OXQv62Shjx7AJc/rNtKA5gzxy68wedhG7nmmd1cq
	UnY2q19QFwilJr9HYT14b/BgJOTnm4SO0THlf2GVz3kYAIaSaewwffcc1DDD5+L4Jm8y7WoCBuR
	CMoZ//oMr5G3CXr/hh7i995qtojbZMIajnh0aYan1CDaMlNvFIqTvipk=
X-Gm-Gg: AZFdTZcrxQ8ssqiGwCQ9z2XqsO67BUD/4KSoP1u/NXsosp6TOIcTFDznQXSyB06WVR5
	5u4kwvv5fOLbBfN/hvtSZWVn1Ia06+XosCoJnkTr3vzr22+Tyw64RKByLAn42Oy2oF7hQ0CIfj3
	RlypKOVtbh9JXKdlnAy5MNiaYo1OjHrJzcz+J6kUAFWCOimMa2+HeDTWNNgvf6YB2Cswg7mdcVH
	XaAMYs7XH4hYwIAlljaEfJBB1ogmEFvNcsauARXm1gzSNxWIFx0rG15spJ+gxHt3Mvns+424NWW
	4JOdEr/tvLiCaxj1O+colb1tKYgZIEx1ufFKyuXKydYqiGFNSdiXvVB3zdp7ZXawa/325KqWrX5
	3oFXKhvhUODNkMnhuSdoXwSLdE7imlC/YvnuSZJiendDU/m2ThEWp6UPZ+Ea6ncpmK08VQZ4IW4
	yA3ycE16ZxiEwy5w==
X-Received: by 2002:a17:903:94b:b0:2f5:8b50:f9a with SMTP id d9443c01a7336-2f77210e267mr210160875ad.19.1798621811093;
        Wed, 30 Dec 2026 01:10:11 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2f5:8b50:f9a with SMTP id d9443c01a7336-2f77210e267mr210160525ad.19.1798621810574;
        Wed, 30 Dec 2026 01:10:10 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:10 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:44 +0530
Subject: [PATCH v11 2/8] regulator: pm8008: Add PM8010 support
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
Message-Id: <20261230-pm8010_i2c_support-v11-2-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=8101;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=2tMtfvnoldG3MpXcya1mO1NaH/l5IB60r9kY9/b1RJg=;
 b=zn9zmxB7e/JcbkbXlbIeAy7El5jfKxvf+1BKPLgUxwZsY1SvpjD5Yey+hAdwrHa6dt4FCf1Ja
 VCzKlcKwtT3DuBUQBy1WAb2iFPLRQNrR6mPLOWD9rwXIClA8ZE/Lldf
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX1OWGd9mFSP3R
 wvjjTwNx7ldrYr4Ql7O8i3+sskzg8rLneBFsOmPjUA2P6bXJzeJTSepJUBy8xdqbXmbn8lzbRzf
 cidra+/64neAoHFHutTzPgGwWZqP9op3eThILPdbUw7x9qo90GlkcYutw8kcr376/7XaU4u6m78
 e1EG7PWywh3TpWTtes21pLK2iA4BcnNVBSboCcnShU6vcOzrDxDpkclh7BvrmT09/ubJ1jTtec9
 pYl1fNILZSRp0RxkxkYkC99m63fCpPIqvBK3L5bUu6MS0IQ/r+ABPwEpDThrnfOyhT7fuMRzMVr
 wgfVe2p4HGzSjGZB4/89G992rq9P3vg1IcEmDoXm2h+1cOKi21H4aRUMIQ84cvUuol4Jr9wq1mI
 WogLWmtAHz2z/Mon4NVDEkHSPAahMig01teXdEAgCrqphr24mpqRrs6GYBw5LauVex4aU59ajIC
 B0kXMHJcxxpPCCUsG0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX4vJLIWgS/Voe
 Qi+a6BT1sAoD/88GUDRTHW8aoNT/zRMkUNzNhrE38J2TtYCWYzlDh3JUO0+bot6Fs3PsST9qbk+
 afHrcN4ZFzXwIpOw9PqMVpu83dMf6Bs=
X-Proofpoint-GUID: RGr8efLApPUPuxPpEFAjCF5yLuFDZw4v
X-Proofpoint-ORIG-GUID: RGr8efLApPUPuxPpEFAjCF5yLuFDZw4v
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34ca74 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=CF1g25cjMhU89PGl3DsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is effectively the next generation of PM8008.

Like PM8008, PM8010 also has 7 LDOs under it which are used to power
camera sensors. The PM8010 LDO are of different types from the PM8008
ones and have different voltage dropout values. PM8010 LDOs do not have
a voltage step rate configuration register.

Add the necessary changes to support PM8010 LDOs.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Oleg Keri <okerixx@gmail.com> # Lenovo Yoga Slim 7x Gen 11 (Glymur)
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/regulator/qcom-pm8008-regulator.c | 109 +++++++++++++++++++++++-------
 1 file changed, 85 insertions(+), 24 deletions(-)

diff --git a/drivers/regulator/qcom-pm8008-regulator.c b/drivers/regulator/qcom-pm8008-regulator.c
index c1ebe5a0b500..0ea4ac016dc2 100644
--- a/drivers/regulator/qcom-pm8008-regulator.c
+++ b/drivers/regulator/qcom-pm8008-regulator.c
@@ -39,24 +39,59 @@ struct pm8008_regulator_data {
 	unsigned int			base;
 	int				min_dropout_uV;
 	const struct linear_range	*voltage_range;
+	int				n_linear_ranges;
 };
 
-static const struct linear_range nldo_ranges[] = {
+struct pm8008_match_data {
+	const bool has_stepper_ctl_reg;
+	const struct pm8008_regulator_data *regulator_data;
+	const int num_regulators;
+};
+
+static const struct linear_range pm8008_nldo_ranges[] = {
 	REGULATOR_LINEAR_RANGE(528000, 0, 122, 8000),
 };
 
-static const struct linear_range pldo_ranges[] = {
+static const struct linear_range pm8008_pldo_ranges[] = {
 	REGULATOR_LINEAR_RANGE(1504000, 0, 237, 8000),
 };
 
+static const struct linear_range pm8010_nldo_ranges[] = {
+	REGULATOR_LINEAR_RANGE(528000, 0, 127, 8000),
+};
+
+static const struct linear_range pm8010_pldo_ranges[] = {
+	REGULATOR_LINEAR_RANGE(1504000, 0, 255, 8000),
+};
+
+static const struct linear_range pm8010_pldo_lv_ranges[] = {
+	REGULATOR_LINEAR_RANGE(1800000, 0,  2,  200000),
+	REGULATOR_LINEAR_RANGE(2608000, 3,  28, 16000),
+	REGULATOR_LINEAR_RANGE(3104000, 29, 30, 96000),
+	REGULATOR_LINEAR_RANGE(3312000, 31, 31, 0),
+};
+
+#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)	\
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range) }
+
 static const struct pm8008_regulator_data pm8008_reg_data[] = {
-	{ "ldo1", "vdd-l1-l2", 0x4000, 225000, nldo_ranges, },
-	{ "ldo2", "vdd-l1-l2", 0x4100, 225000, nldo_ranges, },
-	{ "ldo3", "vdd-l3-l4", 0x4200, 300000, pldo_ranges, },
-	{ "ldo4", "vdd-l3-l4", 0x4300, 300000, pldo_ranges, },
-	{ "ldo5", "vdd-l5",    0x4400, 200000, pldo_ranges, },
-	{ "ldo6", "vdd-l6",    0x4500, 200000, pldo_ranges, },
-	{ "ldo7", "vdd-l7",    0x4600, 200000, pldo_ranges, },
+	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 225000, pm8008_nldo_ranges),
+	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 225000, pm8008_nldo_ranges),
+	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 300000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 300000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 200000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo6", "vdd-l6",    0x4500, 200000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 200000, pm8008_pldo_ranges),
+};
+
+static const struct pm8008_regulator_data pm8010_reg_data[] = {
+	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges),
+	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges),
+	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 296000, pm8010_pldo_ranges),
+	PM8008_REGULATOR("ldo6", "vdd-l6",    0x4500, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 296000, pm8010_pldo_ranges),
 };
 
 static int pm8008_regulator_set_voltage_sel(struct regulator_dev *rdev, unsigned int sel)
@@ -100,7 +135,7 @@ static int pm8008_regulator_get_voltage_sel(struct regulator_dev *rdev)
 }
 
 static const struct regulator_ops pm8008_regulator_ops = {
-	.list_voltage		= regulator_list_voltage_linear,
+	.list_voltage		= regulator_list_voltage_linear_range,
 	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
 	.get_voltage_sel	= pm8008_regulator_get_voltage_sel,
 	.enable			= regulator_enable_regmap,
@@ -110,8 +145,10 @@ static const struct regulator_ops pm8008_regulator_ops = {
 
 static int pm8008_regulator_probe(struct platform_device *pdev)
 {
+	const struct pm8008_match_data *match_data;
 	const struct pm8008_regulator_data *data;
 	struct regulator_config config = {};
+	const struct platform_device_id *id;
 	struct device *dev = &pdev->dev;
 	struct pm8008_regulator *preg;
 	struct regulator_desc *desc;
@@ -120,12 +157,20 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 	unsigned int val;
 	int ret, i;
 
+	id = platform_get_device_id(pdev);
+	if (!id)
+		return dev_err_probe(dev, -ENODEV, "Missing platform device id\n");
+
+	match_data = (const struct pm8008_match_data *)id->driver_data;
+	if (!match_data)
+		return dev_err_probe(dev, -ENODATA, "Missing driver match data\n");
+
 	regmap = dev_get_regmap(dev->parent, "secondary");
 	if (!regmap)
 		return -EINVAL;
 
-	for (i = 0; i < ARRAY_SIZE(pm8008_reg_data); i++) {
-		data = &pm8008_reg_data[i];
+	for (i = 0; i < match_data->num_regulators; i++) {
+		data = &match_data->regulator_data[i];
 
 		preg = devm_kzalloc_obj(dev, *preg);
 		if (!preg)
@@ -145,18 +190,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 		desc->owner = THIS_MODULE;
 
 		desc->linear_ranges = data->voltage_range;
-		desc->n_linear_ranges = 1;
-		desc->uV_step = desc->linear_ranges[0].step;
-		desc->min_uV = desc->linear_ranges[0].min;
-		desc->n_voltages = linear_range_values_in_range(&desc->linear_ranges[0]);
-
-		ret = regmap_read(regmap, preg->base + LDO_STEPPER_CTL_REG, &val);
-		if (ret < 0) {
-			dev_err(dev, "failed to read step rate: %d\n", ret);
-			return ret;
+		desc->n_linear_ranges = data->n_linear_ranges;
+		desc->n_voltages = linear_range_values_in_range_array(desc->linear_ranges,
+								      desc->n_linear_ranges);
+
+		if (match_data->has_stepper_ctl_reg) {
+			ret = regmap_read(regmap, preg->base + LDO_STEPPER_CTL_REG, &val);
+			if (ret < 0) {
+				dev_err(dev, "failed to read step rate: %d\n", ret);
+				return ret;
+			}
+			val &= STEP_RATE_MASK;
+			desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE >> val;
+		} else {
+			desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE;
 		}
-		val &= STEP_RATE_MASK;
-		desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE >> val;
 
 		desc->min_dropout_uV = data->min_dropout_uV;
 
@@ -179,8 +227,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct pm8008_match_data pm8008_data = {
+	.has_stepper_ctl_reg = true,
+	.regulator_data = pm8008_reg_data,
+	.num_regulators = ARRAY_SIZE(pm8008_reg_data),
+};
+
+static const struct pm8008_match_data pm8010_data = {
+	.has_stepper_ctl_reg = false,
+	.regulator_data = pm8010_reg_data,
+	.num_regulators = ARRAY_SIZE(pm8010_reg_data),
+};
+
 static const struct platform_device_id pm8008_regulator_id_table[] = {
-	{ .name = "pm8008-regulator" },
+	{ .name = "pm8008-regulator", .driver_data = (kernel_ulong_t)&pm8008_data },
+	{ .name = "pm8010-regulator", .driver_data = (kernel_ulong_t)&pm8010_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, pm8008_regulator_id_table);

-- 
2.43.0

