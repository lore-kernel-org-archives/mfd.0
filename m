Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635284;
	b=c/yZ3HvruKhuvjYQr/zLhz1ghrfcb4fwOjCpInm1vKP21oBNYODa0Qlb8JHcBd53ABbB
	 VK9SW7/HxlBTGUX2CxEAOL/4BMQcPJJNIYdCOnmee6ZSHBkSQBN6IXhdRJ8f05J0I1ON6
	 bNdL3lORKDJHwPdxwQD6NdPy7aigzLD/grNAgLvdJlWFnAc9RWG2IQMaoyRlYgD69a2lM
	 Z3fBP3gwOCQHGENHAWgfk00jFsOK+KH4YlYJMaIW2zMQvXHVUntb/V/33K/l/Dh2MTohN
	 falw/k/HsdViYGPSRMTRU2DHjCpYCHmhiIEuYSZD7wXlvkx9N1gv1enFWLVQElMpV6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b471I/TGUW1G9GRUHdbL25tw3LBmcnuOhA03ISeXOao=;
	b=xZC7TlaC63G0r9mqY6TLg+ABGUnzIlnQyR3lk3+UdQDt7F7DeMtvtxtLhMJZf/D30Kz/
	 E9ktBhRn8Zz108RA0impuEFSZMgeGx6RM+7CeqjDXYCOxoE6RkpuHeRByScIYA0PYaPU/
	 A1LQSt++oGA6QCNeRC8Do48PbvqTTY/U3k7tx0Nt6NpG96aEV/71l/nHNEoB0nWAuDNbh
	 ejZaWfawgh+5kd5Lo6LkxGzK29xTlbW+Wbz43Fmwqu+Q1YPAZY7tx+c/dQDq07TfYocn2
	 /8ZtA9Zb78670sHgw8iGQ8iBiKNycxfsUwxUC0LQPc91AM/G3X1IXGrV1EhRipBr8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GF4qutHF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Xb6JLn/6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0C2606A681
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0C2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GF4qutHF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xb6JLn/6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJXSXF3158830
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:08:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b471I/TGUW1G9GRUHdbL25tw3LBmcnuOhA03ISeXOao=; b=GF4qutHF6g+76z1Q
	XndyI8pngH9IHX6Sr0KC/YSoZDN4gigdvZUNpFqv1PHv9tkrbhWlKPO++NTICybL
	JUBMp0VoWQRJxuip9s1h9rX5U5YCJGvlDgk4lFhKwyRieojwVNGbjmcQ5mYWwgc7
	lqWADegZSxHqG8G+lKg52gfN6YXurTZBWG0CqfAOg4HOZvdOOeQ1XgBoskUUh806
	aKFm1jf0MkWZlzFIOLV0t2zXEQpN4tfWlwVPLcejw7VqpwLe4cSEoMk3rgtKLMDp
	Hn10cQYEtoDh23WXsMYUgf6YpEKXs8l0jKMID3TpZESQKJdkUCpzD4t7mREp6nck
	ekHBrQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8m9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:08:03 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243c88ca48so60838886d6.3
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635282; x=1798240082; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b471I/TGUW1G9GRUHdbL25tw3LBmcnuOhA03ISeXOao=;
        b=Xb6JLn/6pDgt8UjbKPG6dP+gYdN+N4Ptlqgk18h55/YzBciJJr5TDg9yBWER0A335v
         JtXtZ30PK4tksfjy6Y/ANNhTKPJMTjh2H7096TewElDP4uLWo3VzlGMLmMyF7yo00bcE
         JAmReQ5wWs5cgbqJlLMKbIrdHl2cIwNx3evCCuAgF1RudvSPOuWCpedfM/wqh5VTfBGx
         4gbbAb5kbza6Eo6PcqUe1WhBo7Ff2qIkYgEKUkunsnTRr1OwpkmMCE1glgVJYILXAzVy
         VnWeDHk9WmCIV37ELPc6IH+FzwAb80FsG3+mEpmg+ka4PG7sWWlg9mVqDNjOFBu9fful
         16og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635282; x=1798240082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b471I/TGUW1G9GRUHdbL25tw3LBmcnuOhA03ISeXOao=;
        b=e6OtviyhNJicm5THVcZj8zZg1PlOUqTYK7AIqL24/UkXNROnS3VAHeGJE5MLBaBD/X
         V1GkPV3SLTmZLUWVL1KQeaNIhRxSNomiE/Bm5tBOlMFqCezagUbF4Qf8+r6RXHXhN8lH
         dlsYRYCxxlrWf62VmvZvp9vVO/wVdT0D61ThWg9lAwSjgza6sz31NaMi4Ja1nyyHkCnU
         AkxRetYrMM6tVHhGcdboogej04w8JievfnEVVv70xgYm8J08llo5ckHUPeK+7Vk0xEzM
         WdGnJIGWFU2FPKM7+an0LyErasycfwNg9OQhSJa+P6PJ2uqFZjijV8K/xCKCRR+nWh6Y
         q0DQ==
X-Forwarded-Encrypted: i=1; AL+hErGCjQDuknfIPajbEiuSuvWbmmZR+z+9wgEAgwMlFXr5tY1/WZ9QJdalzm2pVYBd+IEJ/Ns=@lists.linux.dev
X-Gm-Message-State: AB4q+uFMmAAAYAGE25m2QrFpZflXAvvulgZPQbRS8cjWCBg0KsJDziiZ
	ze3mOi42KqtAW7DbgD4KFCDcJ+w8d9L/j6nnaAb6m+An1QsNmAclzcR8PwWgIqri7XLLQ6pJknf
	c9SgHtrbR/m7SYnVvcMqFaxZr5wK3TO0YD5YIp/txxgMODPQEvQrkSn4=
X-Gm-Gg: AZFdTZfHuD7vfZ0tJZncCsA3rFvw5ocLU8jlj3vCbk1HMc0rSXPcRa9GqfGZ3KkdseR
	tglXQOnNQ+cWIp2IzqDAkVVenHnWEsmxyuZvp580q0kYRlLUsJekaMPnDZu7fUFf1nmvwCcBTi6
	8w+q199xNmbJERHaOxcGc/f9BZRWxOgBnMvud/izxsnMiuz3KgArksVdaEqiPMWQal3Bx4ReTso
	RpRWgKSi1n25GXPkCqCmgWWg7pwgA8TZYb8W24d5gPdfIHX0NhXbat47Ll6ci5sRGWnXzkbPi/1
	QnwBmmAzOwCifTMcI62yxhbj+Oxmp8gGrSqDOlhO/2M6uQYBLAlitq2TG1Shmc/vZAgP6cxz3Fr
	k6lg5xgUnVJ0oNYvLHdUCgrNQMhDCPNTPQD+GAFuCpSQw7p8h7zYabYFTU+fjHkTeaKDlGgqiv/
	IhLLKPZlqg23S95kisicnpWojCNqRPncaFy6eqW7G+EVKL1HSo/IK/TQzZLZPUe8fCNr+C3nMt
X-Received: by 2002:a05:620a:f03:b0:949:6d95:f63a with SMTP id af79cd13be357-951e2ade124mr945685a.78.1797635281778;
        Fri, 18 Dec 2026 15:08:01 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:949:6d95:f63a with SMTP id af79cd13be357-951e2ade124mr938885a.78.1797635281248;
        Fri, 18 Dec 2026 15:08:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:31 +0200
Subject: [PATCH v16 47/70] dt-bindings: cpufreq: Add MSM8998 and
 SDM630/SDM660 CPUFREQ HW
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
Message-Id: <20261219-cpr3-gfx-v16-47-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5898;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9XCHt3ZMT6Ykocl8VMXWnQh2NQqj1hBuC9UDdf5uoB8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw4hXccODzpsHlC+x09QAcZauxY9SmMvQVtB
 jcC34rL0jCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8OAAKCRCLPIo+Aiko
 1agpB/43ULdW99yRspLTCwE6PaaA8fUX3zicONOp/fXzYcwUCOvYkF9dtB/hRzWfDslvi0VBeUh
 b0fBiHO7IFMmYQ9KszmVL0uI86vB9Gzfdy6eRgEsstp6OOOxv762R4uOKRw3buGfxBr75tfIQb+
 aYIcOHBpkaaFDFyXKWfc9oRB6HmTDqdIn04CfwXIJxaFCcHarfIOl8iybAIlhCwxfjkSyst8f6y
 zuF1rylttqSuNp1bWPdHfhQDEvIRdHw0CArpVV2q8M+QZfpS6LkoiR/B1UzqJgiSsy90agmh2sU
 LUdjSN8xV6oJ//eBkfveBGXmrBf5hVzw2xwTEQ3n+mV1HAPt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 4OYYvoN9l5dxloH3o6BJZz9rVnDINyFf
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bcd3 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=gEfo2CItAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=eNqZWK1CRdBwyS-syBMA:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 4OYYvoN9l5dxloH3o6BJZz9rVnDINyFf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5Bh6HMYpMqvP
 nwtSsjcZ1Bp5PxDsLiCNFn/e5LAPKF0sDTuWFzj7aW7K76g1TgHahfYcbywkxewfaQHFUIbtzIO
 1I11mipS+amMVVkHhzyGjeIgIrTGqqE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxcWviokAw+xQ
 9TtrdcuDyMUUg4LaskRKtWe7JNoN19g5MeRPdPrDKXVxg8HmaPNBuz1esgLy/IFjkiFjx2p4f2t
 yGONqLzXpZ3rrWAaAqSv1j472dO4JHSSWdGvFOIi9WD2Zpp7yiM1kMKpBmeNVcrYPLwkesdqUCx
 dB17eZFpV/F38jxYOHhlqOHAP6Kj/8Bx7j9bixyRhfYWos47lTlTbrm0/7/et/FHbIN4ZeOGQ7I
 vBR6jfozNSmUCXgbv7FgT3yCywluH5vspstJsKkyXdr43NnuKfXPRumJ4Xd1EfMIAu/RlQFATki
 LTYHwC2V4kLZj4gu6N5zz9x9JLtgOOl/Bi5fvvMMk7n0goMja3ASngHQe7OpFcHD+bW2aEgaBeV
 w1sJVhRX+yzudHmmnBLeQ6vxANogLrzwOZ5XW7qksR5kWFPocA9X7eeRmPJHhSpvwY0+MB3pp03
 dnIlqivKjubCyCiBTeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

From: Konrad Dybcio <konrad.dybcio@linaro.org>

MSM8998, SDM630 and SDM660 carry the first iteration of the CPUFREQ HW
engine. Unlike the later ones, its Operating State Manager is not
programmed by the firmware, so the operating system has to program it
before requesting any performance state. That needs the OSM register
regions in addition to the frequency domains, a clock source for the
lowest lookup table entry, and the speed bin of the part.

The OSM also has to run from a 200 MHz clock for its timers to be
right, and the RCG feeding it is a register pair in the APCS that
nothing else describes, so it is listed as a register region as well.
Only MSM8998 has the ACD, so its regions come last and are required
there alone.

None of that fits the frequency-domain-only register layout the existing
schema describes, and merging the two would mean relaxing the register
constraints for every SoC only to tighten them again for all but these.
Describe them in a schema of their own instead.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: split into a separate schema, add the required speed bin nvmem
 cell, the OSM clock RCG and the SDM630/SDM660 compatibles, maintainers]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml  | 149 +++++++++++++++++++++
 1 file changed, 149 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml b/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml
new file mode 100644
index 000000000000..118d00e1b183
--- /dev/null
+++ b/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml
@@ -0,0 +1,149 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/cpufreq/qcom,msm8998-cpufreq-hw.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Technologies, Inc. MSM8998 and SDM630/SDM660 CPUFREQ HW
+
+maintainers:
+  - Konrad Dybcio <konradybcio@kernel.org>
+  - Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
+
+description: |
+  CPUFREQ HW is a hardware engine used by some Qualcomm Technologies, Inc.
+  (QTI) SoCs to manage frequency in hardware.
+
+  MSM8998, SDM630 and SDM660 carry the first iteration of the engine. Unlike
+  the later ones, its Operating State Manager (OSM) is not programmed by the
+  firmware, so the operating system has to program it before any performance
+  state can be requested. That needs the OSM register regions and the OSM
+  clock RCG (plus the ACD regions on MSM8998) in addition to the frequency
+  domains, a clock source for the lowest lookup table entry, and the speed bin
+  of the part, which selects the operating points it supports.
+
+properties:
+  compatible:
+    enum:
+      - qcom,msm8998-cpufreq-hw
+      - qcom,sdm630-cpufreq-hw
+      - qcom,sdm660-cpufreq-hw
+
+  reg:
+    minItems: 5
+    items:
+      - description: Frequency domain 0 register region
+      - description: Frequency domain 1 register region
+      - description: OSM domain 0 register region
+      - description: OSM domain 1 register region
+      - description: OSM core clock RCG
+      - description: OSM ACD 0 register region
+      - description: OSM ACD 1 register region
+
+  reg-names:
+    minItems: 5
+    items:
+      - const: freq-domain0
+      - const: freq-domain1
+      - const: osm-domain0
+      - const: osm-domain1
+      - const: osm-rcg
+      - const: osm-acd0
+      - const: osm-acd1
+
+  clocks:
+    items:
+      - description: XO Clock
+      - description: GPLL0 Clock
+
+  clock-names:
+    items:
+      - const: xo
+      - const: alternate
+
+  assigned-clocks:
+    items:
+      - description: 300MHz LUT[0] entry clock source (CPU SMUX clock)
+
+  assigned-clock-rates:
+    items:
+      - const: 300000000
+
+  nvmem-cells:
+    items:
+      - description: CPU speed bin fuse, selects the supported operating points
+
+  nvmem-cell-names:
+    items:
+      - const: speed_bin
+
+  '#freq-domain-cells':
+    const: 1
+
+  '#clock-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - assigned-clocks
+  - assigned-clock-rates
+  - nvmem-cells
+  - nvmem-cell-names
+  - '#freq-domain-cells'
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8998-cpufreq-hw
+    then:
+      properties:
+        reg:
+          minItems: 7
+        reg-names:
+          minItems: 7
+    else:
+      properties:
+        reg:
+          maxItems: 5
+        reg-names:
+          maxItems: 5
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
+    #include <dt-bindings/clock/qcom,rpmcc.h>
+
+    soc {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        cpufreq@179c1000 {
+            compatible = "qcom,msm8998-cpufreq-hw";
+            reg = <0x179c1000 0x1000>, <0x179c3000 0x1000>,
+                  <0x179c0000 0x1000>, <0x179c2000 0x1000>,
+                  <0x179d112c 0x8>,
+                  <0x17914800 0x100>, <0x17814800 0x100>;
+            reg-names = "freq-domain0", "freq-domain1",
+                        "osm-domain0", "osm-domain1",
+                        "osm-rcg", "osm-acd0", "osm-acd1";
+
+            clocks = <&rpmcc RPM_SMD_XO_A_CLK_SRC>, <&gcc HMSS_GPLL0_CLK_SRC>;
+            clock-names = "xo", "alternate";
+
+            assigned-clocks = <&gcc HMSS_GPLL0_CLK_SRC>;
+            assigned-clock-rates = <300000000>;
+
+            nvmem-cells = <&cpr_efuse_speedbin>;
+            nvmem-cell-names = "speed_bin";
+
+            #freq-domain-cells = <1>;
+        };
+    };

-- 
2.47.3

