Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222583;
	b=geKNrD+vWm8S1Oara8yrcZo/S581Q6fvmSIwOHX7z5CjnVT/oHmiteuXPCasEXnG0fV3
	 TeOJEHyN8R39J529CAnDK8L7dduPeYW8s4PnMw36Mx9onXIWKITF862DEdH65heQl09LC
	 uuYTPPHjWCnHiMQq4Razkc2Oyrx385SjAWlK0nodlhw9xazF4X0QTvSe59VajjneAMox6
	 pL4GHGtxpTxE32MS0LcvukUylHjSaGazJRWJGt2KQgBEszU2b+qOprI2FVCm3uc9CE8fh
	 Duc/ESImc/9kDwGrsGdRCJLXLVq/Cm7AdohiBeCTS8qHQgdiKlpBy4BRjDDj4h0XZVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hzmTHR2wxQzqMaXCw+BUlTcLNvhy/2V/vjQ+eLgoAHk=;
	b=TOD1XaSCOWA7/6raheGkeR3aVuPz8qfJwK1iO3wR/NbNWE3l9FyzFAEZsVYPqV45rNwX
	 voBa+r0RyjLa6ktJGvVss2z7B9fuHeCwvxrjjWZnBOi5Rk9OAkWHEZ+c3QTrdm+KwDiFO
	 gCFml2QmxjCyspVP3jVdXciKoIjNxjNFNPsAuZIa1B6K6mcDU94IdYgWX1kRkoeC7nYW5
	 Tew3rU1IqC+iH0q6GYuiqblOxawAeU3YSjyVOR6zc32S510qzQRoaH5QUlDULhnInXT4k
	 7U8X18T+6qjvVPOQvMUj73qm4XRUwMpAIbQxlJg9WthgdV6ZJuzMEfy49y5935MwsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bbih0KKB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0TcrhJV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3770606A322
	for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 18:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3770606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bbih0KKB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0TcrhJV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG102D3903050
	for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 18:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hzmTHR2wxQzqMaXCw+BUlTcL
	Nvhy/2V/vjQ+eLgoAHk=; b=Bbih0KKB16gsXuZqRqmSSKJ7/7ha3TEb9xzuSI3D
	cSY3kQDbdJLaV2Fj7t6XsrbK/sA4InFESmazIVhdKAsn7BRuG2SvyGqXfA2nmps0
	UhngzP5wjWUhnZRnNbd/bR/xkM1rXc6P+kD8Ls3miMnZd3OEmI1DFCHfrfDfToaS
	e+zTZ3SbeFo/xgScO/UxKUjts482udTcmpqKJ4D5VMA1LVhKKAuzuokmMCtyE2om
	u43aA8fBM9pBuDVK/+tndOVUWfiTJTZnaG3CJwAKg2OhjL8t6AmakvphK45ffeeL
	Px/tRaTLIjaZBC6NCCGiWHhkR2Pwo0isEtAqaziIPu/Kig==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46s9c6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 18:16:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9531089004bso750464085a.0
        for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 10:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222581; x=1798827381; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hzmTHR2wxQzqMaXCw+BUlTcLNvhy/2V/vjQ+eLgoAHk=;
        b=J0TcrhJV10gfsVA918137uygMo8OJK9O1nQ0XX53gHXiiDxVkk3bpFEBZ5CbDAggnT
         J+Il09JzxRxptWcJkIUK2Budc8isYUepy7LulD9k0su7V2I15ANfLx/a3AKi1MbiM5C1
         r0Jx8cp3jqWaQhGDfQLlTYmy4fUPfrLUv1sdyfTV4i5a6TweL1+/vRJeoasYILiuxlUa
         clRhs1jolE0NCiRm1PpcURZke3j4C3bQLRnNCjcgJT4JKa5gFmVI46ZdOHhjhR26UUTr
         bxMnSkFhpb0yfzPiEQg5JWSYTwKFgX320R95Mvxnd5UR6ngBdvgCMc+SlGg2bLIQQQOl
         nkIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222581; x=1798827381;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzmTHR2wxQzqMaXCw+BUlTcLNvhy/2V/vjQ+eLgoAHk=;
        b=VbUVuwD+CcnOb1G7uAWPWSxcbOzG1Fio8nbgaCGpK8WNjMKndR42eMg8Ixwsp+d6W9
         rOwMErBJqKoMa3krYG6L0mh6RxGOiL1qKH0OM+DeTZTQflEUrZ4Ka6mjBNssZSjDkE8/
         vTOLh9Kwgg9n0pWorDnAJr1N9AuzwD1AgpMY0/89aCrltCmsImOQ/+N9NAq1XSbBW2Kw
         TtnmOQGPONAIz3FAWfb1oX/ZAcpIY9Y43uDKkGFNjEOhjd38OK0Q6F5uQGp3IjR54MXw
         eV729ax3XlNYqhYajOceQBQgvQqdNrL4OAl8hLaGObMwGkLYwpt3McDtoYldCZDMsGx6
         2RDQ==
X-Forwarded-Encrypted: i=1; AL+hErHKf61ixBx/p2UnxPPh+KNM4rJtDmyHahf9NyRbDjHBWSnWtlU7BeTXuF07TZindl3JTE8=@lists.linux.dev
X-Gm-Message-State: AB4q+uE4Je6FtYtBXqjXYL6kZDEljUYv2k9LWYWEvrf1nb5wD74oz+/6
	ZdnUBXo40H3J4Qd7pdxcQFUSGi2MOJj3qQV8fqlVj1u9JLYy+U7UZcQ6MYH/vLVNPAwBg8ruwP3
	OCOZs6XEXktjT6n6fJHFdyHiaeACvsSZ7HR7NGOpmLdf1GjjUOlTJq9g=
X-Gm-Gg: AZFdTZea8CkFZpYMSBjHwO7d8BUpkoBkXq0ORVWaLdEWNrQMgBR0TxxWq0yBDQj1WVn
	OxSVTnEKmTs+jw8kPariR9j8SP89RGBTRVbe1k9IAFCN2kRES1pXZzfW+zMMLZV9+4jjQ/2jbPo
	kBPl26DJCVWFekGjXHjpf4Zm5O//+d85MgOWF8akS5SAJSIVNzNcEXmK0m6LxvJ8+SMwRQGDG2G
	wrTNreiIT+Wvquh6X4Wqk1zJ+HAI9fVjxpEPEJUb3IlRPCpr0iwcJQvv1uhku1/KKFaf2nQ7LSx
	HVzh/BE9lYEDenlNe+WhBNQN3UQZBP5/C7nKc3LXxcY4yhYKfttwJhglPybrm5sYH9Jd3WNe8bx
	hP3r0sWj6sGqBQgeuNpiGp/u1WjSXBdRyR7oCJbLO14wTXQEUTIx8T1vA9vaUUG0d6j9hZKyz3r
	0V64/zcM7xA9aFh9dWtzNcjqlqE2ZwQpmBD96ukhdmxP2zoH2VmyWhrastoH5mTa9uHOZ1IeMe
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr2438157685a.17.1798222580701;
        Fri, 25 Dec 2026 10:16:20 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr2438151285a.17.1798222580166;
        Fri, 25 Dec 2026 10:16:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dc5e5a8fsm514062e87.44.2026.12.25.10.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:16:17 -0800 (PST)
Date: Fri, 25 Dec 2026 20:16:14 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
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
        mfd@lists.linux.dev, linux-clk@vger.kernel.org
Subject: Re: [PATCH v16 16/70] dt-bindings: soc: qcom: cpr3: add the GFX CPR
 controllers
Message-ID: <rstvjfpwiwgphw2clnbpjonwywaq4ngvr5jmntophrnx7vs26n@j6lqw6726lli>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-16-34de6f321794@oss.qualcomm.com>
 <20261225-hallowed-coua-of-force-cda7f3@quoll>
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
In-Reply-To: <20261225-hallowed-coua-of-force-cda7f3@quoll>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX0v+8gqr2V8Mj
 9s8tG9JrgHyE5E9mbDAFbUSDpSIrKXGNjBzo78csWJ8wvAqP72/vlJjD+UlbD8LfQw+LnSiDDR3
 VGDqAwYXuphTjsmGZfP9J2TF3wVJW/Y=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2eb2f5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=vD8wKVZ4aQ6iBWjwtCkA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Fh5gtJuWTKhfyWoD687HlZ9jAp6zT70i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX7QoI3j8bmF67
 BU9uzcIHVetCsb0HNc45k0pMpIjVgW2RoDNaB+4Ll8XAkhJyCxounvv+Y+fGtB/9DQnRMgXQM2m
 dIMOtU6yHtkgbNC2Ofjrv21Hd6wOFcXJrilmE0t9C7dfV3he/h4uirFOqmpAUw4qr2TFuv0y70U
 77d9LFJ+GUOM7K2oyafJfY6XGLTZG8Nn9L5zG4Cg/0qcZYDi4kn0iFePPNTsizgqpYNCOeXemGT
 w35vkQgs04/U0HQDUeDO46flC4jDElNv9uRMrfj1VLmFJScSv4WSSDPWGa7JXNLfuyZC9tTQcvP
 b/M6dQvfcgUKLkZPeXdSSxFMlPItRm/ulXHr/52FXjLNcPxBhaR47cVtFp/bVDxhNZw+IbKg7Hw
 nMjaSVkmZuL0nw5M8gha9DUArV8LOwNTFborCz9KZVH9aAJ9e3kBa2nFCH2OHvYRDjVox9vAkxB
 shWXtP++Jrmee3xg7lg==
X-Proofpoint-ORIG-GUID: Fh5gtJuWTKhfyWoD687HlZ9jAp6zT70i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250072

On Fri, Dec 25, 2026 at 06:47:12PM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 19, 2026 at 01:11:42AM +0200, Dmitry Baryshkov wrote:
> > Besides the CPU CPRh, MSM8996, MSM8996Pro, MSM8998, SDM630 and SDM660
> > have a CPR controller for the GPU, which the binding cannot describe:
> > it has a single register region and its own clocks and fuse layout.
> > 
> 
> There is some Sashiko feedback...
> 
> > - MSM8996 and MSM8996Pro use a CPR3 controller with core, iface and
> >   bus clocks. They fuse the speed bin, the fusing revision, four
> >   initial voltages, the initial aging sensor difference and closed-loop
> >   offsets for the SVS and Turbo fuse corners.
> > - MSM8998 uses a CPR4 controller with a single clock. It has no speed
> >   bin, but fuses a limitation, a force-highest-corner flag and
> >   closed-loop offsets for every fuse corner.
> > - On SDM630 and SDM660 the GPU has no rail of its own and runs from
> >   VDD_CX through a head switch. The controller is described with CX as
> >   its power domain and no vdd supply, plus the TCSR holding the GFX
> >   memory accelerator selector. It fuses six fuse corners, offsets for
> >   the top three, and per-corner LDO enable and LDO closed-loop enable
> >   bits, since the vendor kernel closes the loop only while the GPU runs
> >   from its LDO. The SDM660 controller is the SDM630 one.
> > 
> > The MSM8996, MSM8996Pro and MSM8998 controllers set the GFX rail
> > voltage and run the closed loop, so they require the vdd supply and
> > the interrupt, as well as the memory accelerator selector.
> > 
> > Each GFX controller provides a single power domain, so it takes no
> > power domain specifier.
> > 
> > The TCSR holding the GFX memory accelerator selector is referenced
> > as acc-syscon, as in qcom,cpr.yaml.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 171 ++++++++++++++++++++-
> >  1 file changed, 164 insertions(+), 7 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> > index cc26bddd0b01..0c5462898a12 100644
> > --- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> > +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> > @@ -19,12 +19,21 @@ maintainers:
> >  
> >  properties:
> >    compatible:
> > -    enum:
> > -      - qcom,msm8998-cprh
> > -      - qcom,sdm630-cprh
> > -      - qcom,sdm660-cprh
> > +    oneOf:
> > +      - enum:
> > +          - qcom,msm8996-cpr3-gfx
> > +          - qcom,msm8996pro-cpr3-gfx
> > +          - qcom,msm8998-cpr4-gfx
> > +          - qcom,sdm630-cpr4-gfx
> > +          - qcom,msm8998-cprh
> > +          - qcom,sdm630-cprh
> > +          - qcom,sdm660-cprh
> > +      - items:
> > +          - const: qcom,sdm660-cpr4-gfx
> > +          - const: qcom,sdm630-cpr4-gfx
> >  
> >    reg:
> > +    minItems: 1
> >      items:
> >        - description: Register space of the CPR controller0
> >        - description: Register space of the CPR controller1
> > @@ -33,14 +42,22 @@ properties:
> >      maxItems: 1
> >  
> >    clocks:
> > -    items:
> > -      - description: CPR reference clock
> > +    minItems: 1
> > +    maxItems: 3
> > +
> > +  clock-names:
> > +    minItems: 1
> > +    maxItems: 3
> >  
> >    vdd-supply:
> >      description: Autonomous Phase Control (APC) or other power supply
> >  
> >    '#power-domain-cells':
> > -    const: 1
> 
> Are you changing other in-flight patch? Feels like that and instead this
> should be rather combined/squashed.

There are several different generations of the CPR hardware. To simplify
reviews they are split into separate patches. I think, having separate
CPR4 patches on the ML it would make sense if I'd then also split this
70-patch beast into smaller series, handling each of the generations
separately.

> 
> > +    enum: [0, 1]
> > +
> > +  acc-syscon:
> 
> This must have qcom, vendor prefix.

Ack.

> 
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description: phandle to syscon for writing ACC settings
> >  
> >    nvmem-cells:
> >      description: Cells containing the fuse corners and revision data
> > +        power-domains:
> > +          description: VDD_CX, which supplies the GPU through a head switch
> > +        nvmem-cell-names:
> > +          items:
> > +            - const: cpr_fuse_revision
> > +            - const: cpr_ldo_closed_loop_enable
> > +            - const: cpr_init_voltage1
> > +            - const: cpr_init_voltage2
> > +            - const: cpr_init_voltage3
> > +            - const: cpr_init_voltage4
> > +            - const: cpr_init_voltage5
> > +            - const: cpr_init_voltage6
> > +            - const: cpr_offset_voltage4
> > +            - const: cpr_offset_voltage5
> > +            - const: cpr_offset_voltage6
> > +            - const: cpr_ldo_enable1
> > +            - const: cpr_ldo_enable2
> > +            - const: cpr_ldo_enable3
> > +            - const: cpr_ldo_enable4
> > +            - const: cpr_ldo_enable5
> > +            - const: cpr_ldo_enable6
> 
> nvmem cells?

Yes CPR reads calibration data from the NVMEM.

-- 
With best wishes
Dmitry
