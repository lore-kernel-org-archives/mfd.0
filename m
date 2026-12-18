Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635198;
	b=h0TBc358S/kv5phdKMyqwnJG3CUV5ABGxUgG3uwm9F2EBeDT0RuyT6aQ4CZ5E18llHr1
	 ItMjfDh5C2epPoLds/aiNJSofcFEd/W2BItsEC0SVDXUm8U86gIYwatH98AdiFx97cWc/
	 Qx53CWq8mpKgFGI+SfwI0KPlsnSWvquntzPAycyUZLC+u9IET7dljykjpwH5TJjiRCXlD
	 11tY9YaglGuC+Jq3YZJQlv8p+DQOuPScyzlTmpHgYg6cfzTmdxe5oz71gJSTU1SRrKSnH
	 e4TWsGw6lXl3HsI3xOgCJtakuDrVs+kriqhm+jbNGLYT7zY+6MxgzoQZMvLkC2aN7+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=;
	b=MdBjbYrX5FEIefpwWFbRfYPvGgTG5y2qBtU7D7X3uv7sWaNfLfAETEktDqthvoMWVyaF
	 XOUxc7MW3eO2mtbm3oy69K9G0WNonrA2vAIhwzuyYUsqJwfuHPmnz/zx1Z6R1nLF2IOK3
	 bf6illpgjscJwycB58xzDYfzHoD/yv8x5v8oUh2/BeJbvLr+UTw43+e7vOY6JmSVb53ga
	 c7SToHJRfeBuyJJBsR2bTrrkYylAlm4vQfNaNBWQA/EeifhE7+CITHaBtVoOSgK57PUAA
	 HNnWSab5fQ9xx2kom4AmUfhU8SLwS64XneM8wW80xJzCB5wmlztDpKSyEzHjAiviKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HaCtU6Iy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i1Xc+E5T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A026606A699
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A026606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HaCtU6Iy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i1Xc+E5T
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJa8Ad3541032
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=; b=HaCtU6IyAWtYHCbM
	dVomdRGCdjh+mM+uvfmgU7n2zQIk9RiWB9wvvXQc9gxOFGG22nmpwLVmwTnymsZi
	yNk8kkgRXIxLE5dMRPYRhqxYQtkcDvWhse/wnoUBPho4ZxlQWUD+STfALKHM7ZCz
	qlWxro5dwzcGO5JlVIh5l+mEfHakHzrDUS4dRjZP7HjE6MklBnZJNpqDN4uMmulo
	HxZRWEe7XX3XBAysYtLgsv4Zc3W/Ui7hGSTpyssLDyQ2uZqK69v3SFkq8Wpzq46w
	Jcf4+KXDxYgqNp0VhCC21YKocxOn96g+C1s8rt3dujJ2BpWJSFJO5vgmy7doQ7ir
	4EX6rg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rrk4d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:35 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c92342b0dso350218485a.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635195; x=1798239995; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=;
        b=i1Xc+E5TAQSxLuiKwKJe+DH+ltm+9Doj/OiYJzSMUfXVYxTSwJTRmx+BQZWgVrkpZb
         VoN4yQRpAzAoJDeIpMQMkNUZxh9SG1Y4aD3TykYUZsC0vyIUjCSdxrWeqpe8EBahMROR
         UxA0xyRystUPOA1A4hJBcopwzlQjF8d4K5ZPC9lPzVY1DY6WjaQcaBBW0mLX0f+ZR3+h
         h1yLxl4Eh0mQeDE6wtOQr5HWW1+GEPiISRBrZLvoNbMjVI8uNksRpiodXifcusTy1WPP
         lH5eb2ufLyN5tTwx4JD9V1gQoAPn7PS24XCKhe52viQrYUNsBZKMdFhKNMfwfuhNLPL1
         dtfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635195; x=1798239995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=;
        b=S9iDdD38REmBFlGAF9N7UAvJcyH7tkLqetp7vnqFnGn0AIHR5ls/V/RAK4q6dPGXQ3
         8sSP+fRNFXRX6tLGgXvBPUep4+MwER+Zlnk6gyp+hvkMu4VP9iZFQeFo0KBctnfZUxlA
         9icxJZZdF5n2hxEX3HNWNcmtwZHdNoMBa1Oce54VLCeee5xwix1CJalaLu4C6GfkpU0L
         Kt5epHAfpkvpbv9O+UYKbGRBhBw8914HgbYcA8wEamlskQE8+ebx+VG07KSerQtXexKR
         LoUHayKM+sUFIhZJSkMVCVrp+q1E/RvgCjcNDTx/RWQC/OPxTYwhWshr2LsnM7fl9kae
         BS2w==
X-Forwarded-Encrypted: i=1; AL+hErGTFB01Nj8LIje7YYbPMrKCVRiDrZA17Uorj0zXyL47COLH5fvQY1sRApZINtUkerbjgRQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uF4s/BpA4L82jr2Urp1ID/zI5N6ScZv/Z/0Giy7rzshoqNzI1jo
	gmDqmUZUIn9r2AzvWAW/aDEZ1OlN7oGvKH6U1A7AUgwsHL/k9Up3bg5pmceOquslVXx8UDWwKW9
	okwlSrUOL8pE9iuNm1fiY3/qaHHDF/xUENIKNPmxqX0ynyKWFFEEoDok=
X-Gm-Gg: AZFdTZfV7tknr9UbRqVDXhw70fun8HaEAtjGdgr5QHRf7L4jNZYvaZl+j91CF7vPGSd
	Cbu0i4AdPFMVeDBz9ciVg7kHzDTtZiHcGr3/AhO5d8PraMZjVggn3bgAYo8/+QpL6wrrG0jH84W
	LUnOICkeV7RbypDBtXKQG1w7ApqRvgBgHxtCN/lXzoKmp2O2arKfYgTb9oIhUwuiMxIDFYqJcGD
	TXpwRE+AzSqdaqLqHUyQyMYpEwAihc+5WvozSFxQqdX8e/wsoxizmLak7YgT30v3TLdJn3qo/Jt
	m3Xi2JSvpgU5fktOte1yQds2w9kUHtCoL7ZcBUJ98dSnLZnP4opU7F/Kw17PI58o+Y4k9cFZ5k7
	Wh0vZ4WfBFDRcC383GCf5pjGLR87m1wnE8pNeqbi4UMjLyKnkX3VJkOB+jtjsi7/+6s7qKn/DN5
	tfOKQl4yEd3Ln9MJZ+TBGXqO6a6GpiF7XF7KoSsCp0STuq0MVSAj6CCWmNNMNXOKk/3a1ixMmz
X-Received: by 2002:a05:620a:a992:20b0:94a:ea8e:5379 with SMTP id af79cd13be357-951de3721bcmr6193685a.81.1797635194902;
        Fri, 18 Dec 2026 15:06:34 -0800 (PST)
X-Received: by 2002:a05:620a:a992:20b0:94a:ea8e:5379 with SMTP id af79cd13be357-951de3721bcmr6188085a.81.1797635194268;
        Fri, 18 Dec 2026 15:06:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:57 +0200
Subject: [PATCH v16 13/70] clk: qcom: clk-cbf-8996: vote the CPU rail level
 of the fabric rate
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
Message-Id: <20261219-cpr3-gfx-v16-13-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4804;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ajRsRfmnqDX9mPgUV8veKpSZ4q9gtQQt1qsyfaiTCWA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwkRwlBtxJ6Xt3Xd0wB37xjDCwDN/nkmbv2Z
 NgE2y7I4NSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JAAKCRCLPIo+Aiko
 1SuCB/4xxgyYXV92ybUWUDGi+EfhWN17vnMqhLjLD2A5yt6h9U5TLpngelpGIaDa8MivI2TXRRQ
 sircYVSFOxce4kgjfP4gQlTR07fDrurnkCoFyjC4DAQ4n5BHMOKQeHAHKxiPF6FmZvsH5cmTQyS
 OKApX9CUK2vK7ExojjzzqHQlSjOPWMqyHboSOAzy4lLE8DpWtpDxwYmcUB0vKLdvKNCeAILgbLA
 we7VBee4TUEipK14PnUicfHkseh6gnfzJEhIs9X+G/dA/XS+7bxaqc3Ypw8MohgG3dkFuDl+iSF
 4YANNXwddFjdy3VuWGNRlb3IxOwz/z4Bpol/Zp3jUePOMriy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: zNe0fyxswg4zWb_SaE2RY8_50mSOQDQc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/7B71joX71K3
 L3bMMLyrYDPdAIvX3lP3qV7k6t55FmYnZqTIhynptr3XYRlFedP3tz1Wl+zpDtmWSe0HwLa3qtY
 kWAgdDWQOgM/47iPhZtcX8dEgECOwoTksx6USdIUVFBtCSyqiIjlyJoc6ThAb9W8eOXcFu+Ns6l
 Fgialb+bVNLPwp9pFOfYDIwEAa2ZPjKx+bMEsdxgp7qf7zEeCZOvtgQHuAkkb4+/RAIlMEDZa86
 zLawDHfDhzldsAXi4/5P/sgXcLpn5dKP1tF1cxCVs4Ek7lDkdjxuzdxYFohfHvszcns4aCta9XX
 1bKtdAeaBWkVnmsgq4WKn7gz6dqGbspHfMD+QK4v6MHr1Nl7qhtS8YyJtPajHw6ORSMB9SU0rvT
 OXOdWIgj7bSLEhlXNg/lryo9dADLkEws8SKwMH9dpsiiWPs3kjL3TEDD+cLKyr1PwoBIAmZX6fq
 xAxgAbzIIiALxfKchTA==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25bc7b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=YXTNFESgstmks8s8:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=upCFvEzc0AvS-2L3x8kA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: zNe0fyxswg4zWb_SaE2RY8_50mSOQDQc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3NZMdulW9HPX
 TGOl3Rcluh/do+vj40izLOWKsTbFpisYlbXXWXg2s1NffHKtAUklxUVzy326Q9dnAerFgVkBHQg
 h7E3g3o+mCBhDO/+divStDUYaE9WkZQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPU bus fabric runs from the CPU rail, but nothing tells the CPU CPR
which level the fabric rate needs, so the rail can drop below what the
fabric runs at.

When the CBF has a power domain, vote the level of the OPP of its rate at
probe and around every rate change: before going faster and after going
slower.

Not every part runs the fabric at the same rates: speed bins 1 and 2 of
MSM8996 stop at 1305.6 MHz, below the rate the PLL is started at. Filter
the OPP table with the speed bin fuse and cap the clock at its highest
rate. All MSM8996Pro speed bins share one table, which is not filtered.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-cbf-8996.c | 127 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 127 insertions(+)

diff --git a/drivers/clk/qcom/clk-cbf-8996.c b/drivers/clk/qcom/clk-cbf-8996.c
index 1bedd14aa3b0..3a4de1d8efdc 100644
--- a/drivers/clk/qcom/clk-cbf-8996.c
+++ b/drivers/clk/qcom/clk-cbf-8996.c
@@ -9,7 +9,10 @@
 #include <linux/interconnect-provider.h>
 #include <linux/of.h>
 #include <linux/module.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/interconnect/qcom,msm8996-cbf.h>
@@ -207,6 +210,126 @@ static struct clk_regmap *cbf_msm8996_clks[] = {
 	&cbf_mux.clkr,
 };
 
+struct cbf_msm8996_vote {
+	struct device *dev;
+	struct notifier_block nb;
+};
+
+/* A rate above the table keeps the highest level */
+static int cbf_msm8996_vote_rate(struct device *dev, unsigned long rate)
+{
+	struct dev_pm_opp *opp;
+	unsigned int pstate;
+
+	opp = dev_pm_opp_find_freq_ceil(dev, &rate);
+	if (IS_ERR(opp)) {
+		rate = ULONG_MAX;
+		opp = dev_pm_opp_find_freq_floor(dev, &rate);
+	}
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	pstate = dev_pm_opp_get_required_pstate(opp, 0);
+	dev_pm_opp_put(opp);
+
+	return dev_pm_genpd_set_performance_state(dev, pstate);
+}
+
+/* Raise the rail before going faster, lower it once slower */
+static int cbf_vote_notifier_cb(struct notifier_block *nb, unsigned long event,
+				void *data)
+{
+	struct cbf_msm8996_vote *vote = container_of(nb, struct cbf_msm8996_vote, nb);
+	struct clk_notifier_data *cnd = data;
+	unsigned long rate;
+
+	switch (event) {
+	case PRE_RATE_CHANGE:
+		if (cnd->new_rate <= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->new_rate;
+		break;
+	case POST_RATE_CHANGE:
+		if (cnd->new_rate >= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->new_rate;
+		break;
+	case ABORT_RATE_CHANGE:
+		if (cnd->new_rate <= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->old_rate;
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
+
+	return notifier_from_errno(cbf_msm8996_vote_rate(vote->dev, rate));
+}
+
+static int cbf_msm8996_set_speed_bin(struct device *dev)
+{
+	u32 supported_hw, speedbin;
+	int ret;
+
+	/* All MSM8996Pro speed bins run the fabric at the same rates */
+	if (of_device_is_compatible(dev->of_node, "qcom,msm8996pro-cbf"))
+		return 0;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, NULL, &speedbin);
+	if (ret == -ENOENT)
+		return 0;
+	if (ret)
+		return ret;
+
+	if (speedbin >= BITS_PER_TYPE(supported_hw))
+		return -EINVAL;
+
+	supported_hw = BIT(speedbin);
+
+	return devm_pm_opp_set_supported_hw(dev, &supported_hw, 1);
+}
+
+static int cbf_msm8996_vote_init(struct device *dev, struct clk *clk)
+{
+	struct cbf_msm8996_vote *vote;
+	struct dev_pm_opp *opp;
+	unsigned long max_rate = ULONG_MAX;
+	int ret;
+
+	if (!dev->pm_domain)
+		return 0;
+
+	ret = cbf_msm8996_set_speed_bin(dev);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return ret;
+
+	opp = dev_pm_opp_find_freq_floor(dev, &max_rate);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+	dev_pm_opp_put(opp);
+
+	ret = clk_set_max_rate(clk, max_rate);
+	if (ret)
+		return ret;
+
+	ret = cbf_msm8996_vote_rate(dev, clk_get_rate(clk));
+	if (ret)
+		return ret;
+
+	vote = devm_kzalloc(dev, sizeof(*vote), GFP_KERNEL);
+	if (!vote)
+		return -ENOMEM;
+
+	vote->dev = dev;
+	vote->nb.notifier_call = cbf_vote_notifier_cb;
+
+	return devm_clk_notifier_register(dev, clk, &vote->nb);
+}
+
 static const struct regmap_config cbf_msm8996_regmap_config = {
 	.reg_bits		= 32,
 	.reg_stride		= 4,
@@ -324,6 +447,10 @@ static int qcom_msm8996_cbf_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = cbf_msm8996_vote_init(dev, cbf_mux.clkr.hw.clk);
+	if (ret)
+		return ret;
+
 	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &cbf_mux.clkr.hw);
 	if (ret)
 		return ret;

-- 
2.47.3

