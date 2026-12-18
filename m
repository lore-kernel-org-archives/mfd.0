Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635268;
	b=0Mo6/qpCkc+UGGLt4gzeIoY5ZiyOPojpmTNyvyKWG7TbqV5ZfvXu3Mply0RFkwug08QP
	 LG/BA4sl7d9nyE+IOQLPL9tQUKRO6W//aViJ4/038mlnPC27897Q5ITxP4gIB8g8OOGZZ
	 1qKc+TxSMR7sg2VDdHcY7BDM5uj8fquKlWFMPgnPEotTV2mkHQq+LFCEnMGIUzc2V1UU/
	 +eVLKM3Z6ag/PNYNfw+SOrv8zHVGbwW1rQ7pai5CaoaFWeafzKWgorsNHqZ0DHsZhfcUy
	 lngBAm4SFqHT3HKQxNmeLLQcS+TOTj2tt30KjuSJEisax/mSC0KWETDkwroRr1YcMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
	b=GVgfB+14d8ECMA15MKYvTS6lNnrKtVB9QMosdzhiOOfhP94BOqZVShMjwXTB8hzpHhti
	 LpuQVgM2I+vqrN4fYpTrL/ZSSYIHV8l+0rMy9RT+pjbbDMfDb8qIgFnoUSdtKJvXGydkJ
	 pFvO6cczaaKMMYfIA8imIjWQUIN8ax2s2Jgzrib+jLSAcmHRwguzM7h+VbbWlQXg2CnJ6
	 5uZ4aUPL2ETAW2IuiMMaIvgl1i1Bh8GOuMJF5YBJzSJa1CUrxUwNc4qYUEeurH0siTqoD
	 qAN7MXr9Wdfi/GnlitrxN42NV0VYMUhpYyvOpiaarNRourGd8D5D65ZEXNUaI0wi9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TthcdL1Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jTlGEXxU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C318B60A5BC3
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C318B60A5BC3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TthcdL1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jTlGEXxU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJa7di1558196
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=; b=TthcdL1QPMLLaFEd
	K9ixzosaHQT199Y8gvzm+RkfI8tR6ijqxSby6yA+m2irKkP/uUDC0GiFoWd2RbTu
	eqErJhjd3d1Bv3SQaqsP82fQgdN0oIrFfGc1qCupTa+uUJDkHB/8evb2xhuVlxq1
	0H6GAhZ3M2hpe5XynyZ7bOucS8BJ2Q1Fx6+mQyI8QToLAvugJCN0aq9UNVzpkhBM
	mENr47HjZe2WGvmmwYspN7R+1t8C8/X/yq5/cSAaT3UZY9fD0URkOPyKaG9jzdql
	sWfh7SCQKDLHq3Gboc9vXo0MxsZno6jpZNsVx/vHZWjNzf03kV6lkvKrvvaUzUIX
	zKtQpQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:47 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602bc25cd4so33589981cf.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635266; x=1798240066; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
        b=jTlGEXxUTKSnvalXPJwWm1FlxQ8JGtPnlPi0+57Rm+2/Aq7YJukViGGPZNnXKlUm4F
         zlYaaoT4Q1WA7RD2h8L3DWGJCihRE0t/epzggOwnBRmzAGEEF3eCCwW71Ab7ViNlT5mk
         WWLo+ar/e5JtNqrj5mfQvNvmt4WUfdkJoMnq3XCNcqHAmCei2Zq70slD7YhoAALjY7vb
         w+4AAV++9y31sQMBq8x9cLrGMmyjrgDIWehmD7RHYaB6BuuPWIjbtE0QOttL4/A5jdad
         j3K6M3Q46G8qMVQDuUg4Fh38RlYZY4dEFNMKaZKlNYciAivFtSLsDJSNK25dQviyoAjN
         DYdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635266; x=1798240066;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
        b=Qd8zjdkgKsESHknHkP2lpIdXKyvJxDBb5IpjdHPS52HauPz0jWKI22Vba9oK957m/Q
         /NRPHFdacvsvZYdMV3FB4bPE1Sb/78s7UMGBnA2SRnvtWiiLxOFSWwXPBKtYkKVYtZji
         nqyDgPK7kbAWIqo/yhPnrlj2ybL5hGuUzrgUCI+lFq92djao7s+VZ6Hj63khnJ2I1zWC
         EBuyjlYxQM8muTJXt3xfayZK3S5c6fmQfvyQWLpT+uKR3F/buoPOqd14DwtT2Yl/JZKn
         IVZGCJkIT5chsPq2l5IPTt2h4Mh/o/D7CE2/N9SqYQ132V4O7YXXlrYE0xop+cpSitP5
         2NkQ==
X-Forwarded-Encrypted: i=1; AL+hErFsTqt/48vjnZIIzHvoDp/i3i4byCiqt5jMF+Cx1uSdCGPT9IW2RGf+Lovjylrw4En638w=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZ0eQpLNCNyHfotDgMc3w5H+He949jcrFoUaKoI+VTFnpzZbtt
	xRn1T4wq1YOquHDdXe++wWRDza0GrDhGgqrfHz3Vvgz4MKiaHeT7nL0xr4hFlkQge3wpiICxk+w
	dxTH88l/9uR6zo+mWrDsd9H6xYQNxH4gKveWt7mt8KRBFIUq4PZUuUi8=
X-Gm-Gg: AZFdTZe2SE1YgZpmZESbGYrtX9rr8fotHG7mGEvWbshMUCmfUz0+kra2qF/LHSliS5Y
	eZUT5GLrcR/3U4222WdkbpYX0qyfpkeV6ax2hb/vgHfwYLpySYqmurTLVbamETS253m2TT0uddf
	7YQGH551rE60khFEHbKz0z1G5wxFSnpyrGyDbZKhuVv25ydKj+D7Zq8/ChxZw6DK/Mzo3Gc/OF5
	SCV4njc6WP5/C3c/hjzwSHdGQ7KlQhdJQppZX/wBI262VIP8aFL3fCZo+FyKMH/4pQRVmhZXmV5
	03lPSoG7voXmszDJ1BRiR0yI6Zmr5gL8oHw1v5Ifc1ry9Rw54ECwKBNX2CP5dpRpwRdsSL3G3O8
	1UhFDjZJJTaDsTSHrqMD/Ox6C/hrgDfr+2rMHBvResYyROPNd+X+z3UNZKTUjTOMgHflU8PSYl/
	WAthHwDclehyFqoHB4+n4bjjOpiYf3IvvXsYWMP5SCxL07kjdyzVyPkwMZMst3hoMcXZcays7F
X-Received: by 2002:a05:622a:50e:b0:560:3d47:68bc with SMTP id d75a77b69052e-5606a51c6c0mr1018891cf.42.1797635265908;
        Fri, 18 Dec 2026 15:07:45 -0800 (PST)
X-Received: by 2002:a05:622a:50e:b0:560:3d47:68bc with SMTP id d75a77b69052e-5606a51c6c0mr1018231cf.42.1797635265457;
        Fri, 18 Dec 2026 15:07:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:24 +0200
Subject: [PATCH v16 40/70] pmdomain: qcom: cpr3-gfx: interpolate the
 MSM8996 open-loop voltages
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
Message-Id: <20261219-cpr3-gfx-v16-40-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2308;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHpuTdWUEWSvOTssEkaLAtYdDobOrYVB/S56gkGcxQk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw0L7ZhR1odl7oBXzgL9/qt+fvS1eEyzycz4
 jdfX34pOQeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NAAKCRCLPIo+Aiko
 1aXSB/0a69KMG+Ct9vOzh5dnlv+ZED/4zQhfCdHlv1CGUq6iReZki2iWjuSSbdWakOqHzyRdiZ6
 Qoee2ji7QqyjT78fD/v9IQDIz3CkJ+1Fg1Hyt4rzesYmewu2gduq/aLqiJlwFiWwLmVIU1uezWc
 k2YpM1Dh6F2frELp9Tz/3XvxbRB0j2nvXhtzPSlfOhRG9PrNEh8sq+3HcV6zuu98OKEEC+HxuSi
 BMSWfGTMlQ60h/qUE87ukBJPGrCd/VbjhNPAX7ZFvK7+oQKs9VjxJO1XmpcauKx1RAmqS+8v/qX
 l4PFIQmz4TQ71M9tZ5noba64ivDR33fEMX7QdGRLmfsrnnMv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7Jv9HQwvhEWv
 5+4ZJxeCSkKyP4W+UPifJLZXXsQyu56Y7m5ZrPQqdfpuglM3FerWOZd0Pf9hSSRzPCbrma+Moax
 R4Mc03FYWaVd44k22skuXFnxyBxiw4Y=
X-Proofpoint-GUID: XU4UV1tRhJ7GuwR5rFk9qn4mznmkEkqJ
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bcc3 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=OPWHjpX3Lb4__j16PEoA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+cB90TT3z9T8
 udZGXPf9dJ18fnHNJ2YbvodF9iwkMX3kOMG6bIZUPpDbFidhJ47HBCXqLEebq5+thojkr7KAKgq
 WZz9INIf5l/rUTObKkuwf1Z+walgwCJo4hM33ywP23gR77wNY81uVN+20lrE3K0eFxoEJSNO+FF
 lHHFT/gSCAZcpmzdI5OBDsHIeO49FmSwfObmHbiDOCd50sraY/MZbrNDIgGXp3xJFkOY5+9Mk8G
 x4GjNLLjCB2wdGDHf6eNYSJT9zLS9BEyfPBIAdwI9pUTrrT0+FgJM5n/hZ0yIhfoBub5Po9QpKK
 KaYzKMYmCqQj0tTlZKFw29Gpag2h9BS420CdIp1KzXIDMD+PU8r22xL8CdJ0A0lgszF2EtdyY1B
 PIWdtScJg0E4JMwYhD7STXkWxQxZoMRgjryNqGgNgRy2xFuTa7fsIg5OMtXSRFQqPZ6SFzLa7dk
 KXhl2BqI/a4f1iZuOcQ==
X-Proofpoint-ORIG-GUID: XU4UV1tRhJ7GuwR5rFk9qn4mznmkEkqJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

MSM8996 and MSM8996Pro run every corner at the open-loop voltage of the
highest corner of its fuse corner, with the fuse corner limit as the
ceiling. The corners below the top of a fuse corner run too high: at
214 MHz the voltage may reach 745 mV, where the vendor kernel never
goes above 670 mV.

The vendor kernel interpolates the open-loop voltages between the fuse
corners on both, and caps each corner with its own ceiling, the same as
on MSM8998. Do the same, with the vendor ceilings.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index d0322ac87121..e45c3fed4984 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -928,6 +928,17 @@ static const int msm8996_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -70000,      0,      0,      0 },
 };
 
+/* One row per fusing revision group */
+static const int msm8996_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+};
+
+static const int msm8996pro_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000, 1065000,
+};
+
 static const int msm8996pro_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -85000, -15000, -15000, -40000 },
 };
@@ -1098,6 +1109,9 @@ static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996_gfx_oloop_adjust,
 	.rev_group = { 0, 1, 1, 2, 2, 2, 2, 2 },
+	.num_corners = ARRAY_SIZE(msm8996_gfx_level_fuse_corner),
+	.ceiling = msm8996_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996_gfx_cl_desc,
 	.aging = {
 		.sensor = {
@@ -1202,6 +1216,9 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.num_corners = ARRAY_SIZE(msm8996pro_gfx_level_fuse_corner),
+	.ceiling = msm8996pro_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996pro_gfx_cl_desc,
 	.aging = {
 		.sensor = {

-- 
2.47.3

