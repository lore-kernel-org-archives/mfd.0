Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679154;
	b=boZ9dY0JHfHzgt7h7TIk0G4uOMLDVvSU+wVus9gBwJvvoN+yV5R4HoiL7uByrWQ30xVf
	 08ZQXoMcD0N+lQLwdNSgo4DVaHZ23ofIuFUkzKZCvnbePDDBrr/R3FT5eOnW/VHbb3jzf
	 dQll26PfVsnugWfaD9WgjruBxmjRmGKR/rrhIwwWHYc5OE+2hTQh70GDTO2m0BfR6mspv
	 ZkFQ0XvOjRPNLz1wTcSBimzrVi1vjxqd1xjexAL3RNGfhqnX1/CFMTPl9mVnnSy4+Ax3p
	 OzAQDrKQjm974m34oL58UjSsXKTW2nGhMYIyw5wYntPIDjLjWT1qUsmnO2hY7dlI4Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
	b=fWd/RaQP7RHKtIrB5sfiXke6ogDCyIw8HnOLo+qZk5OM6W6L4eD/JKxc/7Jij+dFe5i1
	 jfJPtD4sWrCogkkF69BNIbUf6kuV2iWYjC34arrK5WaJ/40TQe8gyiOHYzYZnLF5OYI9l
	 xBGsRE0hQX5RroYpG7tL+n+qV0a0HGu5g+G297qFyfL3Clar70hyZJiX/wFH3B4qMRRY0
	 oaABDnHhRtjunKDix7zPVaU+3iUCGTaa3dy4dBC0Bw0oRNzlPwW3T+BxU5V9fhjL5CDOH
	 tfKbNmS5MkzlKPu2B7k+vO0KIUyEe+B8FgQ5KYhAoTvkRPv6qIDVMuia3l4QpUC2XnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BbKXrpsn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0F1606A336
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0F1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BbKXrpsn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uFsm773375
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:19:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8zdYCNymRG8+csWuN/eiLPDS
	YNhymLaA5GxguSDXOMQ=; b=STXh0im+q1Ix2wdWKNcWXr5OMDTk7FEnVytRlABd
	VEyFEURDJL5TdRHnv2XlUBihYIGYyI7jaiXtwEDylhYnlhPgWQ+wY0bHhetf01r4
	gPqcXVbGyIIGGGXyrjiRMqhw4wAhiN9GeXAYkRMMB48WZIJ3jBAbXN8ZzsVbz8YU
	XAAKnLnEnVDazKYGM4HnriaaQyiOqfHieeK9mjZZhZy0B4VmTwTmWfFe+XDyLXCA
	GowS2RMWG5Ig86DrQ+qzNdrQki8YLe+b2dOArkGb4vIXt2EfhHqceCi4ViRMxuF7
	BDQ4Mw2P4zrQ0h0CsPI1OXFPz9fd/5tTFh+msfCCJFK0Rw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes573-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:19:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so589225485a.2
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679152; x=1798283952; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=BbKXrpsn404Vh0N9kT03eaIqO9Q6XHcGdN3Ywi0tGP13gm2nPaVlAmnkUBM/tX8MgQ
         Lir73nKXXBU58r6DlmEnkNUcyc+P4eEgcBXlDIp1ImX7/4kSKCVEiFFA+V6oBp5NsXjF
         AA7bOs3OzPmghxZrJSMAHT9B/HCODDD5eFM5sIiIYmRFuDRiQDleUvLLd5IFIElJ2Xbv
         O2S+U8xnrrKeeM1I4zLSI4plGHKEWGbVd9vJOgtV87UFxCHeErebsgJcz27+EvehjGT7
         61rw8+Bbxdym7o4K41Evr7xkNAtxLyYmxibeZrbVDhCe79Luz8DaTVNWLzCgyFdUlf1+
         pnlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679152; x=1798283952;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=vnX1zUbl3NWBMNRX2w3D2Xmfz3v7LheHNWIv1PYU5IBS3IwPeZSsTkI0IjjUHAdXD0
         OQ1vnY83TCIumPB07fEK/5CEe7d+EDtqh7A5uQ+4pz4Z/Pda5E3ELQdGCz66ezn9VS+X
         v+hTq/FSl7VSR8VnHYVmLz7GWkIEet9cyZ0b/VFM7hE5OF/82CbqmMKiXznY8JJ3RQJH
         WK/XXuwOvKsKEcpajGlKsBrxkGNWedXpP3zxtGGTRVnEe2gTlIOi7SodUdaY5Xc9dR8U
         R8DwCpQE/yB0tzkArAMFZ936hfUbWmzVvvo+Q480ZjPiFcupSN5iKfm92qTEWfRhW8dM
         aEgQ==
X-Forwarded-Encrypted: i=1; AL+hErGxKoLB39ZMcIhrfaC5arOdvRFJ8KW1GpoywbRuAcY7qPayI6KUNsQt2wFbMwBcfBYxYXo=@lists.linux.dev
X-Gm-Message-State: AB4q+uET+PNT3hQqCHnl7h3atIuIqq8HCVe7tZOjFwyYp/oTBiGxYVgy
	hDdRfvi6zG2FSj35SQfNYbWEFTLA58XkwXNtgWGpXcluwZ26nCCZBbIYGQ9MbgSsd4rkyTagNSN
	UtlCoj6+Uc2WRYX5GxZspYGxDkqAtqQbsMUsSPL/t+VfmJE3Ov0Q+JJY=
X-Gm-Gg: AZFdTZf2+ul8nW5ROLGu8Nv/gHxYTUlQr+2dPwxrmGrWWkcWHGQkmHU/6DGZtUHHNgb
	OSV3m31iLAXXO5l+x+fRl9Bj5gwVW7pV+juZkfvOzUVPNMgScTU1u/oEnJ+MBdNFdnJJdTMy0O3
	g+ns1SY4ZPeeBGCi5WC4PoZqi/fA+7EVzdLwCoJ9JQ0FFaz177Z2xiBr/C/nwcPYeKDsMSZFT9i
	Hh/3tuHLphdPAKegFmHqaKiZJwqdK9RLbTKqlv/0idjDYsBntFiSOIhK2E4jmXno81W4svPHjKh
	NADv6OiEwlOLpDM/2zbEK0koqBddX2AMz9+K8qRAXCe2dnp9g9Avx++/x35xRuExj732k0C6JHc
	ICy4An0Gqwd+3MLBPnHrD94/BR1j8PVxHmp/6k/5Bx/UlyhvkkQT3bXt906KPyDruPyaYw7TD/y
	jVxDFg4d3kOy7bxoQUc7w6QWqpDMcmvYP04Jvx8Gk3+DrThTF6IaISg7/xW1aeTfr/hcY5kurG
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242062585a.13.1797679152481;
        Sat, 19 Dec 2026 03:19:12 -0800 (PST)
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242056285a.13.1797679151923;
        Sat, 19 Dec 2026 03:19:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm313327e87.6.2026.12.19.03.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:19:10 -0800 (PST)
Date: Sat, 19 Dec 2026 13:19:08 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
Message-ID: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Proofpoint-GUID: gpQCofGg0AA1AoXvo0yRLAGWYi87e58e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/cwjHFNcLFJv
 VxCBTyRJx1GjyJibssLIdBfmnb44wkGZusbyCLCQuFGzXy4/5zNUGhd6NDHB/1Oi4A19NndrYNL
 y/XiTAMm0u4f8HDzVcAuSU0VeRJzpTuJPy2ztN6XNd0d2JuStidBC74eTkz1aCZgiOjhlUfL4GU
 XhIhWUpL1BuJ4Kl1EK2R06YPste9I+5oCFbPNgRg3pysSyV0gAgPTWjVSxsUSz6bgUTNGD55+t4
 G+32r7a3bwsQdFp/z+/a41mBRKkjwOcYcx4nH9itQzt+DmtOBbDsLX95EvQu4XOVDiJMtO+35An
 qdXrfH1RTKzflCACtHvtKe3O161o18tBnXCtfffDM0zxXjxZF7OGtIceMfmnZCcRAL/UWL0lFeq
 OqttqZ85bnigqNyvKj7k655Ns1vctvkOSCDsN6bKltT2/bs6t7988Rc7RwjCxkv/1LLeUSf7KBc
 SUVscIeAUhzxAiI2mfw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266831 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=b6oOg5BEd1VyfTopL0gA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: gpQCofGg0AA1AoXvo0yRLAGWYi87e58e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5yJo01HJxxGR
 iwMFh7KpJ590GB+X2bDXB4V108tJiW1A3vk/rgVMpsHOEiZ1fytDQAVpt7CXdjwE7pOxY0fCdO9
 tSu8lBl0NYLOba8EDUsogu1N5UuJoTg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > Drivers can read the SoC ID from SMEM, but not its version, even though
> > some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
> 
> I believe 3.0 is pre-relase and we can drop this

I didn't really care about v1/v2, but I don't remember if v3.0 was
something used in wild or not.

-- 
With best wishes
Dmitry
