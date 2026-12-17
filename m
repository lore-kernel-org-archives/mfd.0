Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502157;
	b=LsjL5Ul4DueYRnnFr93Xh7/i+mRGDzowNGStt+BAzcw8tmCNo4rKe4yCwoghp+xTxVlG
	 qtZI+XbadUhW+IgacnfmA7zPDdkR801vEsAqan3Ln2dWt/zfIkAiaYEADY4gdBAoET6me
	 oRwYpKTUQQkeDAE7J1ql/GpOSRhZpHNpjzqAB+9QzneqQT6L6lzsFcapHG3wy5eIOq7fv
	 0oJWNa1KKOH8pu207KuezyXHzvIfmN6kKXDKwAMvWFzi9EEQfFBbzYj9E+nBzQc6/zjY5
	 FR10rcwZfCuq1Z/dzkkdGLcSAfQEbQdyXDFT0Xhw0cvaznCHWkI+GHbh1e+dNaO7Cgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
	b=2+iDuuCOnU/SLxHTJTm5XXT6ARjNa17oEw/bZyZ5D4c0dk78nRdTLOi+HP//pV9wqhz3
	 s55b3x6fCTcAQAVipu9QUkw+jOuNJlXakVS7S+wDDpfkI1hmS7d8Jf/MCJS7kQPzukSG0
	 XZkcKPuP3hpWrnFomCZqQHrmbO1OjvZA415KmqX0NFIEGbeuARWmQPPRdxj3ripysigG0
	 DpNnD7imrumgcMr79ewZirquYwbLZw+g5uh+pXkUD/S5g+cHOoAYYiUHLu3O/+kvZNTxP
	 +41SZoh1Hj+3bNfDghawpHfGq/8aZoOWeoSfSIoTZEDgHnTXqKCmDzD8ZcbDAkk4AHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MAlfvuBr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2125B606A697
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2125B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MAlfvuBr
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c23U4071281
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=; b=TaTZJPKHYViFAcWA
	fx8V0bfvriwcr2bNk2KD3HzyfCQLPy1en0bswD+2nMBQoKeoocFGjC0p6DcIkA7l
	+f0//qxQqNl6v2ZP+xGD0U0IULL+YYA0T1TIEl2gXy+VUvz7myYwmlmF3rm7dNhg
	Wf4Sqny48l2iLI4h3PDSer//YI1By9U5MQeNvqLBN3QQR8aO65ZOmXYeH6CuOEFA
	0RGWIwfJ2LxEQc4d6N479OrPo4OFjh4S9PCtDEZ3TQlJLLoDay4/V9OZV336IDwH
	caWZoab/prUsVrHoSF1EWC7VZv1CrmBEWOAHT14T4ck4Gs8KNvASDV3VBfe6D8Bb
	1DhtUA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4frt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso103069285a.1
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502155; x=1798106955; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=MAlfvuBrxiRJkWxnbbzET4rB2cXcQ9CJXIiSvo5Y+zlt/EupPw49H0gO9SMDQn4I/9
         ANaTYdoSTWVZrXOtbJC1OZx+j63OFHCX/HI/SdE16FV1RsCXQ42tPiQglbHdRShNrc6Q
         zFHpIWBEi5v8oiRVC+W39W56wyU2GC1PP+VgnWv6OW9bfFQNOAcy6+vkhiNqgcdFTMjB
         /Vm0udOh96nO9f3DrAWWcyiMTZZlNIHtt23PParbzB3FvugqBLkzYM8jxzJL26YTzUVJ
         CHJH6cPcBmJ3o2XuG1/z1UssXGZSicp5of2GCCLX5XaPn/n/jr8bhgvB9J+aPRBNURMy
         rAcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502155; x=1798106955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=0ZUTj9icas05KkjZAkjtuAuYFMy028pf+MVuSfMFYyDFC4o/+CPeyLM/TFBc47ggRa
         AeS/y+w/adoT0DjNapwC3F6AxhmPgz69mq/M+Y6iwWOBc7Y0Q9+v5aGe0PY40S21qP9U
         7mAIZDzfsI0ltlqHinxa51HWTbppkPnRN3TPou6ebHIpzreDHjBDJCFw1fNA/Txo8wkr
         mTNFP4w2aNJGvUOBaPP8s3kqy16XGt3gLw+r0/axPc1ej0oyqLA09PWb6F+CZ1sfz9Uq
         o4mPx5GiHhInFXuO6ALQZ7n/LZ99js0Coxa7cRzPhv5fS8/jdDgXqZ75843DQO2a5oGX
         IJag==
X-Forwarded-Encrypted: i=1; AL+hErHJn2UmwvO6HKJCbe86LfkOvRIug0bE+uuDd2EChanSGYphi9ubHpDcHO8jGg2U1kkYojQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFdi5lC8PdZPTwEmtBeXF3mQsr77PcjsJOrGpNrACLcAVmZXNaf
	/fChvDYWQLT0HqGnzeXYNJeBK5G9GcQyD80WM4tx12Jq2DhdEiNyZDOO92anCmvVFPq53yQ1GIx
	YgiIyCRAmA43szFsZAPts5eRSv9BBlfegYWZEh3KSSLtsDVXObJXxbas=
X-Gm-Gg: AZFdTZfxvuk1+eq6ZhlCP9u5tbo2LMf6YO8DWQvLM5dSYr+iZsz/4R+w16pBhXtOBbA
	HJsaBuyQxyj4bHPQnhfPAv40fViaD8hTtr6XPTvoPTzTw6yV6HlpF4ZNWIbTNpFy6I/oILXuFkd
	f5ZHZOSgIhePTwG/qQDdyYXh1+a6aM/WG5tJ17asdCe9Ks4msCclc81/4GEilO6NkJUNp72ELT3
	YkRst1ntgsA3aQ+78AdbgolhJ1xNsxhlEE/dvE4SlDHMoCGQEl1gZFDcnkXH/ym/h8RCOiAdg8m
	6831WbeflaKPWMZgrWufU1keiWaiAbOw5LP+RUU0bTv/6hnnwKlP0huGrLgJ7YxsIH8RQMDU/IT
	kRr24uSPzmtDwcm0DiuqrFiG8NIlyA09mfPRy6zgwtwbHfIGN1Wtkfb5UKT9anIZ/6/+XPJ3KbU
	xR1YB6/d8CyEPf2sqJt/3Gnf1zb47Em8Ip5YsbdxvEJtUphLurBlG2pl1r7WWQBRL6bEAwwmv3
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137937685a.51.1797502155297;
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137933985a.51.1797502154785;
        Thu, 17 Dec 2026 02:09:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:58 +0200
Subject: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit restarts
 to ten per second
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
Message-Id: <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QR0FVzKQMV0dTQMrfHh7slnqUNg1yE9mZKY3y2Y24fI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TB0iXo8dU4RzHq0z4yryOPTEJoZANAFM9lr
 ai910wEbl6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1WDHB/9lEJ8qlYKbQzUtORc1aWSyDaFa9+aJpSXHdiK3sEsFdYZospfn8Bbz8+m4J8SmNPzNBYz
 3XkJLekm0njEdoak9rpNXbSco94DN9vXNTvQTBOtJY5LDeFx8ZRqTiOPyi2yCYFA+nzYKqhGGFn
 6ga9TxDYlEn2TRsMyg/TYIQcr9tAWyo8ljvphUa0OzJ3Dxizn/2mmoVIwKTxUbytaSBRQ5YQLbL
 bJR+4a1JdVtCX0XKi2Cn5UcDxUkT4r17EaslpwAnx5a3fGJJGs2t3KxchR0/ASU/e8OzjGrEBNn
 ukG6dsZhk7Q6D9BROln/MmDS6enJJs/R3G5lFWIL0PyEbH51
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXy8dNaofR14uN
 X7PRrWvhgqPEwq/f2pnJm7kn9UKoHgACGGbhX6POLW0QLSi4IilRIFYGC93JlL3KpxJJCK55o+I
 W72e0NGqWCsJCcBdDTqp3hF9y3eyrEERPg4B66Dm+NtiQ8esovkDEkVeQzx+HOrOE4bJ/BfOmxX
 sw+60wCKqd7EEEVcMxqpJgwaQ6o36qwHSnAth5a99Ah4Qe7kx9nta9lZjDkGOpSwCHDL5LOj6J7
 fIFg1xgZwlLmDH8jwAUn5G5WTRUPgkgH2safskf4ObAfF4ulxK5z3W/MXqPfwbsOF9rdLwQZgSl
 GSEZjaR9aCp8xRfkTxzQPfopKSba231YiGwtpHlxNJcAlgGsWUmHCWsCvIpNzhOUtxVOwLcfZt8
 813oLithFDuIUpaqUrpCWJSwP5Vir1FU6VSXUVLiHEMww2gZ+lkjM3hYRL30skGRtEP+Dj9KXcw
 uUKWXzUIW0yPKIS3Sfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX6nEhEkzBDRWv
 LqeqycfLZu3n+/m5UFTsb2siXK/MSgFS5jjCbbdt54PEV2O5ko/AGRoXlv5WYjvMtHQWLRhi38o
 SeseNPqaqqp91BccOBEr5f3WRJU/H4Q=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23b4cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=SDY1R_MP-aHvWO7LYdAA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: acR5L2QFaw8gPTbTrMu0UDLEdCi8NTYc
X-Proofpoint-GUID: acR5L2QFaw8gPTbTrMu0UDLEdCi8NTYc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The short-circuit handler is meant to restart the module up to ten
times within a second and keep the outputs off after that. However the
window start is moved to the time of every fault, so the handler only
looks at the gap since the previous fault: occasional faults coming
less than a second apart, e.g. one every 0.8s, never reset the counter
and eventually turn the outputs off for good. On top of that the limit
is checked with a '>' before the counter is incremented, allowing
eleven restarts.

Start the window at the first fault only and stop at ten restarts.

Fixes: be8c26474857 ("regulator: add Qualcomm LCDB driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom-lcdb-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/qcom-lcdb-regulator.c
index bb2d4ee23ad5..f7731f4e7ba5 100644
--- a/drivers/regulator/qcom-lcdb-regulator.c
+++ b/drivers/regulator/qcom-lcdb-regulator.c
@@ -356,14 +356,14 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *lcdb)
 
 	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
 		lcdb->sc_count = 0;
-	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
+		lcdb->sc_time = ktime_get();
+	} else if (lcdb->sc_count >= LCDB_SC_CNT_MAX) {
 		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\n");
 		lcdb->sc_disabled = true;
 		return true;
 	}
 
 	lcdb->sc_count++;
-	lcdb->sc_time = ktime_get();
 
 	if (qcom_lcdb_module_enable(lcdb)) {
 		dev_err(lcdb->dev, "failed to recover from a short circuit\n");

-- 
2.47.3

