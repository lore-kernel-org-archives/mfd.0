Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635225;
	b=CmLXOavRK9C7sEdspY0zeOOQw6FpE7QbPTy2MM6imtu3ZsEhWi+5DDaPcZtnCCVN7kA0
	 qR/OcuOXI/nePfDDjIa94p7KcNe03O2YSilyTFgzs77LEQk1IuxbXMSrYrgmSM/+XND7Z
	 /ImqKDrX8NpynN+M0MQXRtoygvSGwqy7X0O8d3zxO5d0gicutqYw0KLMRmbZjtqnMv9UT
	 0KpQYR7vlXEssbPwZBf5GfmTe4sruTOy968U0fSC6iwgfLhIJ9JBXeZWaBy9qVgedtFRG
	 Wb3I5n0LLjxK8Fx34aCKy4JexjynPp7dCNe0VYJsPeiX7l3GYCo9W1QMxysFYybdO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
	b=ygZWmpvTADVQoJaDFMCpECi66ln2AoxTmdHKG/MT7rOo2GdAo81cQvKVVjSNL/EzZEkb
	 bMZNgOu46GQUpJnTS19JyVijnU/FLjYpJddsRT4MboyL0P0iYchMpdmcspRy+u5v2wlcB
	 InTFjoUJ/qDFn99SRPBvDiSQYDbH1ScgjO5EkOadB7rzoNHWHiRj/wz5VMY4EkF4Awvvd
	 rrldX26HrNxXSlbNa3NfcOOibANoh0Ro1U6rODbYWjsLm02a5MkFqGaq2mq6e1wIGD9pO
	 Xw8FrMb6vktbmZGvWw9KkmUfozhwXKtyxkHdn/u1ypca6BW+cH6f2tZlBqGNNxkDu+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jLLu3Ord;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zrn1wAC6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1061606A69C
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1061606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jLLu3Ord;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zrn1wAC6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQcFR665621
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=; b=jLLu3OrdzOBfN9Z2
	mcE9c8iHAvdjXH+oiMHaRrFtXt7jw4URxIffzK2to+TOEodk9Vmyvtw8zVliOO9g
	Fz51mg2caIFPKpAF6Y9BIS9q6bSqlAconP9bRJdwsTwe1W7bBBMhUGEgj+CvEYJp
	yk/zTs+deIYQz/1QLWxadTg6bHDu/GIqn96aROlzCtjnX1MsZI+htsvH9e1OT0WI
	sGQlGuwLamh8SLa/9wlAtdWOdKP4PQd4aJH2pqcxO3ipxvfTIgYID7zsoZ71mo3y
	iMZAQXD0pZwBkbpDzouWUNCs8DZ8ACiPEe3FaHbyaHwKNi6DBSFaNMmdnhvq55xi
	FUOTeA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6ts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37d7so584225485a.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:07:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635223; x=1798240023; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
        b=Zrn1wAC6f/5pOBj++nHUZvDj+MU5X9kB6wsl1Q3IeDFQl4kL//fQ13XqFpfr8HVQcR
         ih1d6jEF0kGiyjx28Izv4jaB4r87pqgerVeKEXRYAVbHYRPbd6RUFSTJLmd17juPKah/
         2aVRdWbtNrgovhd+SDYew1XFXtLCgukKx8HPHAOCoPMOHgXrU5yGSoDva5JpGzxqsZZS
         nqq6LX5Q8/fOfbc3bMOKJMoE/OVfp+pEx8XXIgqDudcOkjI4TatTrhZRdii6WOUIER9p
         Eg8X6AwH85i4PTBCYRUTGMp80XqUHVxuOG0NIf9GM97kmL8mp982Uru5zCLiHl2yRd5/
         QvgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635223; x=1798240023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
        b=z/mjxow4KwsXW0qVNeVrq0Q9bVKhKjoOZlJ9BSS+lFqnlLEYnQooqXRlMT/Rtl3Hie
         tUAcnXmaIXda2qay4zjOVjP+HdIbfi0eLoXHegp1NDOEBwwKTrelF0eYdF9M2BXsUqSV
         2t/5B6UM1YY/TBLDT8dCox1sh7fSLsLWSTZ1TIN0yrDQk5dPzTrZHRx/I1F7jI4JPWBv
         S9nEHbRrfke52EuLIkrS0Dod7Fp7voLhhGf68lBcYUAem17aYXtD6Io3mFiW0NGx1KVT
         yABmBzbKjXh/SZ3ZcI8J/TmermuAhjHSzPodn9NtXGSBgQexIpgMKeEzc5PiSr6knY5q
         zW3g==
X-Forwarded-Encrypted: i=1; AL+hErEcNi/EVUbDrMS7WIOFNLw1PQ61hgESN7eE240n7qdmtwRqiVZQ1bGXt+WeCePbqR1AP8o=@lists.linux.dev
X-Gm-Message-State: AB4q+uGBoKK6GCgPe/6KvuR9yrVp4HO90b9JHcToJ3r5uL/QEgz7dh9n
	ZMaw17sumaDr7fNalPkQqzrb+z6Q9+DO8R2qUWf7MDVyEt1IFPEnNt1qTB+njpyxcS7TAOKff1w
	xPUiOqIl2K+bb0a0wMFqlP7vCwEQi8CeRU2ZZNIO51pIrWpVMuGXYSZQ=
X-Gm-Gg: AZFdTZfBsFKL3Tw+hUcWMvPWDsL+wEXQpKlKlTURQo/jonrNGrJHz0etHmRZmNynPeG
	osppmfwko8NGtHVOcULyT37MX+NB8YSYglwrtR7eKAkysJY3iZEooI7O1i++k2C3WVl5wM/W80f
	HpqMyIcA0nCBApy0MxRtlrM5g1lpaKkZOoINWd/Sp/Mn95tpPu6xvux9yRU0qJzw6FIFvS97fc4
	mGfr//QWd0UzTduPqD6HSu9WK8Wc3J971b91TRrQktpSOY6E8pmzZcsAbxo2vvxTA7aTLTgyFkc
	b39CeZHyFs8IYF7zijasyoSvcwCd0l7v0suPB9h+MltJxvylgWg0Dh7RFYoLdaT90tWG757EPVM
	6M0tFpilPihwlCOd70Au46VVPZjftGyegmxV4o8Ek96/ff8GVKqL5C47eB0HlCpqexME/od73SD
	7L0nN8UZoLx8/Uhc4ZdDvxIadcJl3/pgYhmFxuCvw0mAfLBTVBTqKP2owbL/HU9WgJGiXKiiOw
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr6740085a.69.1797635223259;
        Fri, 18 Dec 2026 15:07:03 -0800 (PST)
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr6730885a.69.1797635222718;
        Fri, 18 Dec 2026 15:07:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:07 +0200
Subject: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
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
Message-Id: <20261219-cpr3-gfx-v16-23-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1439;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5Tjk4bgRhm1fEU1XqZtkHhEiBKhgTbEk4i3DxqdrF6c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwqv/InYi8Zfu3vk12M9moGmPQf7fdMAoeQp
 cdNF1lGZaGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KgAKCRCLPIo+Aiko
 1YkzB/9ZZgDBqDXYRJGMdY48N10cDNJ4msyIF9nqDhWAYH/vjp1Kb0Wde6KFMKGz3hhsWkBqiJN
 H8uDeKzC9jHNcKAngkgUjnwu1NESbxt/ASNCx7UkMIlNXktJRdN5U/CvrSq5lj/Fem8zWkg9/Aj
 SI5thUPzHXMnyk2zmj/jABgmuAylyN919vWe6Py4HAjE+56KaQJQQiaLvWcU3rnVcRNqPyjX5EH
 9zzPll8SGDWpocfPw6VdpQF2Fxcct0XV+IlTMnUDVCb7asqkCwwiOMpXDYgr10K+eo/9Dnit7mF
 vUWG1hNPHBbRRvPYNUAzYZ2D/kpTUFuHnQyGzjfslPi6XN+c
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc98 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=1dpQuRqhQTZw_i8E5dYA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0BI9o/1Cwm2S
 yhMVDRsXnAmPGJJOKoJtM03OyIWDqyCVW4gipRp3HHBxoe6ROg4Wf/FPtO4Wsqx3qL3BAI4V+L+
 vT1Yt0KSV7xdVKjgqTa6upxlu2xm1GwR/IWSAIydNTTw8wXJvxNC5u9SKSv5dUPBfO/zWcy6RkE
 XddIMWm9tSxKQJHGiih9fxf7Q7hywBJxecvXcw66HcbSS7OginGqCBtnKjyO35tCpqmfdgcvZCm
 pnvoUoWsVBdsMxN17T0kJ6x/EyTT9w/sRUQcl6tCbTRYtNfjQPK6O7N0PnAQa2cKUFclE+gHW51
 cLxMWua1DHU68yY9AqYfE3Sho4JqGsgj9Wu6vnsT/lXsEJWJWqb9PIDmuCs76Mvscy8xWGl1aWK
 6bU9eaayzdsc9ncKLYc8jOU6iAK9bp/3IxtKfFT19uFhhec9TPLVKwbGEer0Vo30WyP3DZVxFvv
 Los9ViAOj44HJadGatw==
X-Proofpoint-ORIG-GUID: uF2nuDotIPiFhzBhrvXMSw4Pvh7Q03z4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX51GdelrTXXdn
 Cq3Nqbs5f1O7pkzj2bNBroC2egA2em+9Q+fhrmboN1sjlcDIDeK87rn4j9+CRAwkUftF+XUz+9c
 wmXwt3dmb/k/rv6rcN9zwAGaWjq5d94=
X-Proofpoint-GUID: uF2nuDotIPiFhzBhrvXMSw4Pvh7Q03z4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
fuses its open-loop voltages. Skip reading the quotient when the caller
gives no cell name for it, so such rails can use
cpr_populate_fuse_common() without declaring nonexistent nvmem cells.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 658c4ab38c51..35724815147f 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -147,13 +147,16 @@ int cpr_populate_fuse_common(struct device *dev,
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
-	ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient, &fuse_corner->quot);
-	if (ret)
-		return ret;
+	if (cpr_fuse->quotient) {
+		ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient,
+						      &fuse_corner->quot);
+		if (ret)
+			return ret;
 
-	fuse_corner->quot *= fdata->quot_scale;
-	fuse_corner->quot += fdata->quot_offset;
-	fuse_corner->quot += fdata->quot_adjust;
+		fuse_corner->quot *= fdata->quot_scale;
+		fuse_corner->quot += fdata->quot_offset;
+		fuse_corner->quot += fdata->quot_adjust;
+	}
 
 	return 0;
 }

-- 
2.47.3

