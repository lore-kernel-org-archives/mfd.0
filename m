Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635160;
	b=Y+yO6vacaGlq9aJ0EcCFFri3f2e7CuLKZayWur2aRnh14zm+bT+tfedst0JyOL0pcqA1
	 GFgw0FzUrhoiXW3V+0URHkVN39RVYrhIwZozgDoHLEVUigtI2/Gxmfby7yUqrgCfauaNN
	 5APw0DOYEh2M+uRKL8NXFkNkd+kmUjoB4SnvlbAtst/U58B4myRhLwPM2Pro7d7DV0YqL
	 kcnzdjLAJotrU2zQN4PJ8CvpxZ4gH2vQ+vTfH0CG1JPxsDVMExVGBK8asMm9IfSDUhLHB
	 JswUp+53IR1PrKtEEF3lxmTOmPJzCuftz8HeJF3MDiaduAlQIAYIW+0sCqlCAlbNDbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
	b=5nl9AkNRgMk8I9XYNjg2JzqxJEVHBMTzIT5dS3g74q2hAbpWRuwBBr/veWikki+qFYqQ
	 kbdBw8nQ8VSZYqol0+hoyChww+3dMAOZXaNDWCalzXlp4JWsYF/U/k7BrBNMeRjcalx9l
	 0s/GPG6yc5yokjnT6Su2HolH/qV3wIIgg9pH7W2jlLEZAQ29ZQYzQ8Ik3fraZnGbQIiHg
	 fjlX5YwvKDZuALe8GfnvG81rqUms0RdobEAMXuTcrlD8T72fEv7XRo7PPfSzbPtjEVnvo
	 IgnDYVdR5qTXLasCLxkpzenAxlpetLxiOeAlHbjFzJQL6s2flhnn1Mx9gL8Qjgqh/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NfuA8pBj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61278606A6A6
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61278606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NfuA8pBj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXUG1239200
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=; b=EweZ7rk48iwvltPT
	/SQrHKc28I8W3GeBjFcZwvcB6F+SS32GOUNJtWX0GTvq1DWHXUAyttFlNtz8SA7j
	J0PYgIlfcXkduI8z4kAk6Sj3woEUlar8YxU2P1P9kYxoRgFZK6eOYs4oK3opqGYe
	kYvdr6EvmXE8YuBqb6QrCbpdPn5jZV3ZkChqFKF7SKZhq4tPfsvqV4CPWmXE6Toe
	hPzdB5b2xuC+u5r3PeZ09N3oLL8uPg/ARdNkLUUjflijiIywyg8NO+B1K3CRG84p
	szmoGjmJMmigUZYOXZwYdEJwMmxLVptXRvJjzcD6P+fD/aB56ICSV3HnW7PhCKod
	bQnM2w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e25ph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:05:59 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a186e39401so345885241.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635158; x=1798239958; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=NfuA8pBjbYyrYc6hsrZGuoxeEjIpLGfy6PlNTbGgzH61i/xq90XwAvCTPDW4b5J9/H
         ZG1bULSl3qZbuNmYV6gTiUDIznhEpIxa6dDAlZTvg3+GKzSEJsUPgN4q+Fd7AetFpgOm
         3XU0TYPzPdA0rRr5uWz2p1kggan3MgC0D2hWYeD+V0trrz/TdiBvllixFpDxdk2OxAii
         DMdLtddiy9SGG8BRUTENrq6A64UgqCByG/XzmF9Dw4lLgMIDZc1hBkJ4g700sJEvOyCd
         GncfkdbmiGqpyfEugtpgw7gDYXYVWn/SSKQv4p9EfxPLY3c5Xhs8u3rV9ryDMfr9ONvk
         WPqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635158; x=1798239958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=R//TeQAT6IvOjo99aAW81Ha1k1T9GM2UgCtBh8DT62qnsYGv6jX1ap4cZuniB5xktW
         ph4to48l47mzVMtX5CiyvAepdo4rGAmgOBpRplEuHphsrAiIgVf3wjUUBqwlz0mGUU6f
         IHAVQm/KMAOiTYHjGnCtPl8UEgSZaCCI3/w3BuV7hFe4H0ketrsG/zkLoLtpAn19O9MZ
         7xENKpxBnAcOl64nZj9ogEGFMJ/blWdlkQfCWcT+txdahlJgwjevP11qRWMq+5hf0+rP
         71jm6be6Z14bzpNTt0DZQ8nA/g80LpRycawE/Lb56B82bFwd+7AH3YUSIylPMPZsvthL
         tmdQ==
X-Forwarded-Encrypted: i=1; AL+hErED/Jg2pbUSr6ZEnd9aZ2esQneBlx8+M/X456I2s7cH6tU4qXrL5e3i3pbBRt6GUtfWuLY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFTEl2pRG32w2rUIhqJyTZzsBKa+Cnk4B0IMvfPV5NH+CNoTSu8
	Fwke1eNJDm0ieoox+av3IHpY1l3tlBYX8PEJBtmPmTHqvMgCdslz7bEMuSv3mW45zwDp6JiLUS+
	szkUqSsadZ24m1lFu9oKzPLf11UI2bEkUHQ5j/Ei5c0zN7UunL1qFofk=
X-Gm-Gg: AZFdTZeSO9ClUxwFpvcYg36vSkspiCgeDVwFT8xqZZ3w9CRMFLEXr3k3BifUBspHWyb
	tuLmk94WSkBdh7Cbewib9q6AQepjB8dmQsX3NrKV/+MHJXCdl0LydUpJFAGNuM9spYaIgWCiraB
	nWNjZG0GJrZe331O91ZoLrRZwFjj5zmJ+d7qy3cNKZFn8/9DkEuVu5mv+BZOaBwQt5FG05IGV4t
	/rfOFSGWTOLzqjU5LV9c65JnZO/BhS2MUEltiayGWeaCs5Go3B3wXqxtvdvuvTzWbkfnk+1k2zk
	E6GBuuNjaD7hxxze2uEie5ySEqKjRUztrbWmybikkSNtjqGv7PW6JPd9YQGZgNs7PTHL1aL900g
	8z6RfXuj0n2SllJKjfotg5hd9TGBUasIZinjPLs1piwD4gsEPn8AecYm/uvarERMgCKXEZxedym
	gufhZBhZsuUG23WpnebnLcPDX12T4cwcR4b97aBOWqluKKjWV4QkFL0Cb7JNLzUGOeUVcHadBw
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56428137.13.1797635158463;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56367137.13.1797635158051;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:49 +0200
Subject: [PATCH v16 05/70] regulator: core: drop the supply event
 forwarding when registration fails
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
Message-Id: <20261219-cpr3-gfx-v16-5-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1476;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWyssFfwPyE4ZNyjTAcmA/vwmbpaafpkMM3D2c5JCvI=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHvnGR9z3da6sUzO92HL7wvFTrsE8evvncj5a8XDNf
 GU+Vc2VnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyGUz9v9Z2XEKnBast6cs
 +uAf5vfeZcKKtbc9Hhx/o+36TdZ5weKumL2cn4yj55gJS66cKrSpeIP3uqVxSd2p7OxqxbKCPxL
 /mMdUu/j8CMjOuNgsF60d1Pt0GYvza4dGWa51svkT6kyTi9PrrzCb+glkc9ocLK6+yJCXkef0/n
 toYujs/1ZLz7TNktrG6/vtUu7N2sXT2h7MOlNR5JyfX/HVmWvBpw9H/FfwLC4InJylGmaq3ffHb
 e+rkL/qDNxhL82nBTkcOfTg5IvjnxNLGVjmVzXbCLXOzZv/lU3trP1vrXPieefiS6pT2x/OeqP0
 8CZjbNKio46SCo6zZKVuPeGt3Fcavst2QfyC5QzXW9iTAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25bc57 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=y_Mdrpg5IuBuByT15vYA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: rBDAAErljOL-TFZPSyDa-YMRUrAD4rQJ
X-Proofpoint-ORIG-GUID: rBDAAErljOL-TFZPSyDa-YMRUrAD4rQJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzg8FZB5rqaJF
 Ij+YnJwNmh00YiA+uDXJ3NR0GGRtpVavjXqNSZMcsk7mHu7asffORPp23k+cQqOUpagUpv5APxA
 PbZLXNmcLY4sNAgWfuqTMdpLxoDy2GtLfheI2jrGtdpPt5KdT8JsQ3qG2o0ukSvg+OZgGomblHI
 lZeHETOs9iWvFRkCTRgbONLqRLJ4IMWsimMvEMKZ/n4082NLL/AbBpJPGFVYnX4psjBmBKffiYg
 izArL62DJGxs+DqcmLMaqnZNuJI9b10XPH5QSEwIbSXD8JvSlF9CGJqyBE8JG9VDuJ5VdGE+vWY
 HjjOgIqecrfbjijDQJnu7K8OTIcaaFLtkP3glQkkIgKyUziT+ctDsli4HJZWoj+ZwYQd0Jt3ivS
 ZJ0nQbkeZct4bSsenrvR9El8Bv57pfzF7wmYE/WkUOD/tkZOuWJzZlglXDCq4M8HSvRXlhzeGvs
 Q5ObbYmSZ+wAa8HEEwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8LIPACOgOjLx
 oDDzRZlHncNR6pqwk5WWGBOgr3Zm2r42l4H99BSZN6sc72AlpDXLZM5Ed8AIY/zcyx3xUU+If7d
 j2esJz90DY1ozbU4gh5zTlcuC3IFx1o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

A regulator that needs its supply to set its constraints, such as one
in bypass, resolves the supply early in regulator_register(), which
also registers its event forwarding notifier on the supply. If setting
the constraints then fails, the error path puts the supply but leaves
the notifier on the supply's chain, and frees the regulator with it.

The chain then points into freed memory. The next regulator allocated
at the same address and supplied by the same regulator - typically the
dummy one - finds its notifier "already registered" and fails with
-EEXIST, along with a warning from notifier_chain_register(); any
forwarded event would touch the freed regulator.

Unregister the event forwarding before putting the supply.

Fixes: 433e294c3c5b ("regulator: core: forward undervoltage events downstream by default")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..d65b75c48006 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -6392,6 +6392,7 @@ regulator_register(struct device *dev,
 	regulator_remove_coupling(rdev);
 	mutex_unlock(&regulator_list_mutex);
 wash:
+	unregister_regulator_event_forwarding(rdev);
 	regulator_put(rdev->supply);
 	kfree(rdev->coupling_desc.coupled_rdevs);
 	mutex_lock(&regulator_list_mutex);

-- 
2.47.3

