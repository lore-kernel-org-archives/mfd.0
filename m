Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635162;
	b=2qdDG28BsJdJk5m0J/bHQZuYCDkAs227Ou3iOcOaWyHuiKGayVkdrWhdz8BUZQ1/r7hU
	 2/WuHikDOC9E6+CZ8Nh5QDkip3vQbygcGY4lqckuDSkNRqQNebNX5qcgnh61MIlArcSwP
	 cASZ0tKL2tdYvUoCSEQp/ddJO3R9lIrAuLTOL5NQd4WXSTINkBHZ0ty89A04JRU9bThST
	 bnxaFt6EKcktHiLZEbsMLHtoKeOTYir/Dmg8f6D4kitFQhiWtZNl/jqIyRMnpY100avsj
	 UhPvCqUAI8HD/ZE6NmXeR4wbk/tfAMB+W5q48bKZbBT5wKBQsAMGwByHLfaax4AaaGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
	b=J86jnAIVMHn57G+D8Q9dby2vJwYroRd9sxTEPb0YniCeiyCrVY6/nOrg3bbrfEY+cCCJ
	 Sd6H2MfuNRcMFyfH7s+RoeisVnTc+Hwbo+SjEBPOBf7hBZXHjiPquZB0l0DRrBKlpMspw
	 EDO5osIqjz0vXUJrgUDeZpnIc4Mv98IznXoXi0XtjU0OjyTk929oUc9Srd0faKabcmgIe
	 RYXqaAsmdGg0u+gqIUJQ+OdBMrz/MPmntSHZQa2YD31oHo8VcSbGUycgaDue2t5j3S94A
	 vsomOviMqlqBBBaRddH0WcMKyVVDyIk4dlDxDYDGRzX+/xQXg7nvZMaKyvhckQyMWYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sf1dsWhh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxWmfBdg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E37F606A6B8
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E37F606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sf1dsWhh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxWmfBdg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQSJ81238964
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=; b=Sf1dsWhhw2BKIMkU
	zXqyQqazkJiWyqq0YBkv29BvU/rB3rIX+HoarS5ilJQjF8uFZZohVOsOPb9WNi2X
	R8+HgP8ZnVIvzL1qQLAC9Koaq6ygqZ99RhCr/6EhcO03laU2jA/Jqmx0uqugs04V
	agL1xtzkPspLLGoeEg1CH6sJH/NVdbhI1VmnJ/iv5fvMeq/SDssMPwosEJpw1kSa
	o2/s4sMQDwdB5x2L+YbFkF0OX3+AqSWEu44HAdWluA3xDfH5ltyPExLRD1E/kECC
	9j4fLJJjY5R8H7jAPeV/hm4nesLJW/LHDsW62bmJ0wDO4l8/laPUQlxVejoYNiGF
	hyUA8g==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e25ps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:01 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd7f167882so674795137.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635160; x=1798239960; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
        b=UxWmfBdgD/L9NkZhtu8ZfQEr9DJgWed1VJN6FwkQ9ZiHnPtZIMzME/gPN0nKIXMIG8
         2tTk2TBlG/oLPsOU5zZo82tH2KDkwjgHM7g1zQFaZhAlwScH0SqoZg7MfaEj6sXhUj+c
         AMmpi5JEmAn3seGlaRdM5x1XG12iBgczkAkimvsA3//Ypgcdcu8FivISlywH5CfSYj4F
         wm2s6qEMitcF8Fpdu1b/1s/bjxZFGV/NnNCZQLOy0Zpk/Wl2B90mWZLCkIDf212MTufL
         KcJGl94xUVKQxvkP1TdnaO8yZJ/YPOIW46QIesqnMi0W2zhvAhL1QNsiVoDSpiHcv4/q
         DiWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635160; x=1798239960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
        b=bfEGnpXoNjwW7ioYPmDbvtTiZoOS1jqE9HcPyNBw2g9A7V4Tb3HlXFObqf7yvUlcpJ
         D0zgIslkpVBgsAJ+snW3FyTvtdU/B7cDcs7b9Pmv1sXpn9BDg1iqk83xKfCE99bWH2tB
         bdhDznJgcmiCvqZrPFBejWjR+sLQkhpQJDyPqNRbTIAr4ll8kcoHc/sZip69VGveBPr0
         uwm33HUFHOQ+Fgc7U0cCevqXQXI1z9PjtCXbcGF+4o7e8Ik6duQViZ66vk8EVo+dKYvV
         YJYP429cbALt4KRHCGiCsFfGdzwvhn4g8KTkHMViG3jXiaUqsze/LPpCA9kfKQnEDewg
         +6YA==
X-Forwarded-Encrypted: i=1; AL+hErE8z1z9HGriTBd2wzsQ6VccBCM7osgkHiG28TPG3Trq+Lvjv9JF+XfY9ciAApLRNi8IdrI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGYDscTVjnxYpq98mAIO3LUWnRdfOphO0zchlMVgHrgF7dy1sVB
	hRTihpMULcp4d4Lh7DvCvvUDrYvFkdb83adpA7upFUtaRpe040h80Um07iByicDy48vCZm25C01
	1fdDXQJtwOZvmstlb1ZDic3ZUuDbR3ET2ufSurwpQJit8KwQ3IRAl4ik=
X-Gm-Gg: AZFdTZdcdFxkZHMSx7b4UvOR10ice9b9hPW4HT9R1W+R+nQA1bpZAV5ZDmQtX3GAEFK
	uoX3eilcJEQPUGujYpY4AzbtLF2Rv3MGabAbN7uYKEnYezYWMS1ZVVo15MnErERDNF9hMWsk/rL
	DHjCPpDhBbRUDOknQIfPN1L2PbXyYDurFiukyrT9N3KRjgfLgGeYVIGhpQ4AMsG1FROTtB3VMTw
	uo6vpBpU7cWFGIND5e2ZPv0dBHW000E4CPI43lIQ94ClxVYI8WHvm+p9AtQVVqVfA4qa5vDanrH
	putD++ayvakcy4lLQk3HHabe5dV8EbrAwJJGGptszZhfvpQL327Oj+20CMu7H7h/8+bew94ywgn
	6akANjZm/m4VQd7yKNhdUIPh+CzFtsNfEoEHszSuA6d6eMQCGOxkplIBXtxTGY9kuOSFcg9mlqa
	52LeoT7XVGpfmR2TDdTxKGYwGszZvP61RzIjcEYgaiOJa6OH0lyGdpfqTsSQgPgL6nagCHsOxF
X-Received: by 2002:a05:6102:3f56:b0:7db:bbe5:8eca with SMTP id ada2fe7eead31-7dd908e7529mr58879137.22.1797635160233;
        Fri, 18 Dec 2026 15:06:00 -0800 (PST)
X-Received: by 2002:a05:6102:3f56:b0:7db:bbe5:8eca with SMTP id ada2fe7eead31-7dd908e7529mr58848137.22.1797635159780;
        Fri, 18 Dec 2026 15:05:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:50 +0200
Subject: [PATCH v16 06/70] regulator: core: don't fail the last step of a
 stepped voltage change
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
Message-Id: <20261219-cpr3-gfx-v16-6-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jXAeor2QIzhk0/cmusOznvjipP/25X4SuVgP1wltsew=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwggVpgSpDNEbUU7erDhqFUGMMt0yK0ZQMkD
 5KxeBysjWeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IAAKCRCLPIo+Aiko
 1VfqB/9EC8Ai24WWnBzymBEZ1DKr//gAHF200cifd+OqotXZWPly6wCxALV9LBul25TXuXY1CsI
 dnc43+95S+OsK14miaXMa0Ucz8YqezLHGTRhMVFCeAYBFv1I8GO29jhrQziVqDt4yA3Mtnw24Up
 Nv1U8MoPCnCahBwLSGmhlbzp4o9mAnFe/rO1dWHc/ntJWZHcFjUJc8cjhjEffT2TuF9KGOJ9qZ5
 zEF1/wU0BFM89ft7NDcr+S9Jj8kxu/QQAljQ129PY3trzIL9/BNbL7cYCyqIU64PKFA/mI+/9CC
 4gQ7/gG7c21ARk5PsWFSKkF3TbtXImoTA3XIO7LLYDxSU67A
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25bc59 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=9sDjWJQSyPGzc3SM-MkA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: fwRpwYQ3Ik-l97hcbPi9FkQ44BYH3aVF
X-Proofpoint-ORIG-GUID: fwRpwYQ3Ik-l97hcbPi9FkQ44BYH3aVF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3GkwPzPNEHzV
 jq0rtnJXyfiEuOLAQCn2zJWvc0tGUltFZUNXEFaE7Hjp3Glk5LS0cun6xYs4Ga6DItliwF5kV6v
 v5ZjnqHvf8vxe7GkuhDOGcUMBXcFJ2M2mie2G62S22xgvxt6flUDyg0ICKaN/NX6aKpL3jrpPsj
 7y5JOaU07s9a5sFuHppi+T3yzeIlykgxzRzEYtqnGGmi5vvgTE6pur4JWmonDFcVlYYvKZykdrZ
 Wclkxux04BDkwltlQBPJUAPBkcqe1Ize0XXDLiZTpBsbppYiRCcg+hMxYJzqJi31BQ89YgGS2q+
 S/j4KfJb306SizbfVW53a22X/6myIQqWaCjrDGicit537pS+jiHyV4Kg6ffYwI1JHbMKdRlToi7
 sVK6MwFcOGDI5QfY8vsdFb0HxwiCIVXhPzeccFoU617S9Ji97uuc39Juw4E69XoJ/jtKNBtgBVQ
 KHtwCkiMLI/eOVHys+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyzFt+iwDQVgE
 G8aldVAJ6pgNHCludcBYmfke8mSDtPgaoM2/fQg3vhGBl1iXz8NGcZED+UeSSPU3ZEXmw41gU25
 H1RCdGdpAqqQfApeEXkERlZNiXOIYUw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

A voltage change on a regulator with a max_uV_step constraint is done in
steps, and every step after the first has to bring the voltage closer to
min_uV by at least max_uV_step. The last step usually covers what
remains, which is less than max_uV_step, so the check fails right after
the regulator has reached the requested voltage and
regulator_set_voltage() returns -EWOULDBLOCK. On MSM8996 VDD_APCC is
limited to 150 mV steps, and every CPU frequency change that moves the
rail by more than that fails after the voltage has changed, leaving the
consumer with a wrong idea of the rail.

The same happens when the regulator settles above min_uV, because its
selectors cannot hit min_uV or because another consumer holds it
higher: the step towards min_uV falls short and the change fails,
although the voltage is within the requested range.

Keep stepping as long as a step brings the voltage closer to min_uV,
also by less than max_uV_step. Once a step brings no progress, the
regulator has settled: succeed if the voltage is within [min_uV,
max_uV] and return -EWOULDBLOCK otherwise. A decrease to a wide range,
such as (min_uV, INT_MAX), still walks all the way down to min_uV.

Fixes: 10dfd36f0784 ("regulator: core: correct convergence check in regulator_set_voltage()")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index d65b75c48006..4b030aa127d5 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -4222,9 +4222,16 @@ static int regulator_set_voltage_unlocked(struct regulator *regulator,
 
 			new_delta = ret;
 
-			/* check that voltage is converging quickly enough */
-			if (delta - new_delta < rdev->constraints->max_uV_step) {
-				ret = -EWOULDBLOCK;
+			/*
+			 * A step that brings no progress means the regulator
+			 * has settled, possibly above min_uV, held there by its
+			 * selectors or by another consumer.
+			 */
+			if (new_delta >= delta) {
+				ret = regulator_get_voltage_rdev(rdev);
+				if (ret >= 0)
+					ret = ret >= min_uV && ret <= max_uV ?
+					      0 : -EWOULDBLOCK;
 				goto out;
 			}
 

-- 
2.47.3

