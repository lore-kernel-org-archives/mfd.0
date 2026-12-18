Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563136;
	b=CBFxPkccyCQpWBOPyLnxPTex2fPNWztVoFv9afJ3oRmPY0x2w7YBO9rz7UQhEDqCUX2l
	 UqaTxZ8+YuH1eTIUJRg+V9nRT47SpsAiwgH95C7v3j81v0sqSNJAp180IZiZL0nYm64EK
	 EZq09NuyXBaxKxOCDW9Zr4etTen63TIkgb4zFn1sjQXNqVyhMXxd/cNAPsvxPUoykmY7V
	 NZcYXnHrdlYwfI1uN57tiBxbsfsJUc+BdWSifM1LUgTUaRBj1lNZ0adZr+C7vMbATGVyb
	 L5hb3GJmLZvQecjyXcBaI/vqSxSiWAm4xOLTOY3ovptz7WdgFCfuiASj9G7OeMF30dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
	b=WjG50mTzfUW1sPrJd40owmvyafwvkRhTMProk+iQ/EZzcq2kB2EF62NjFC5xaYY6QWnP
	 ubPfX9BB25XBtLtGHVuHhFGPaAQqSVaopcDrE46/+JsDgM2GSx1I7H4fEEjt9ePjeGF0n
	 NsdFKaWz8G6UuN1yMvr/669APV8gjYbs9cCDkYjpWCvMGYjR+9eDQ21SQKiFqmFFjUF+9
	 6lhBhA8KOmBd/jlrf+mNkFvYnxn5iQW7RIR1m5Y39jgQ/UrokPeK186XuZTcghFaE4TJA
	 hjaWMFkrO6hpf6b6HFxINCYROd/Xa85AlIplIi/zqG+jeICotDinqQijdJvO4qmIgKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DU7YBUFL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AOpiUrin;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5950A606A687
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5950A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DU7YBUFL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AOpiUrin
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI0EZ7n849933
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:05:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4ZIVyzu7vZKXVl9Qo6E8GPEJ
	fAazA7ZFzLQDg8iL03w=; b=DU7YBUFLB19c0slZ2UrkEDP3W33KFFU++BisJe3g
	g4jfG8WThmgX7/ZT43sFwi88nzP0wA/NAsvHu3OY3kESDFh/q4jGGZrWrdSZBNhz
	ljylUN6AYjDH0kvtPWKOpHsG8h16kCCupcKFJqqfHUt7/fW5mL7GCanTAtkNM82h
	Lbc/ByUFVuweWPujpLOqeCOZRSOm9hO3p9Ggl0Ibx6g5uAc6t0chZ4DzxlR7JpHa
	rVYvsl6GA4darKFh6O+A0Vc/nDRlsF1NvE2psBFyPDwUPJDTpcxanNlRhPl8gSKi
	y9sOU4eBH6bQVArHGe/d0JuVIT6PkydY12kYtKoPVCEvxQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a0fhv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:05:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so165565785a.3
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 19:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563134; x=1798167934; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
        b=AOpiUrinhCrVHtJqm3ZmIt8MlP55gX0KDZP7CwCcuuGiHJnsOg6IOVPEij5lVP7JYT
         XqqqBdfKbzUmRAikg0orS9erjqXzu7c4CIycd7vL0zyj03TvSpFFWz5E47Yk/tvAxi7/
         IMJHWPKH5u0pq2Atb0upsOk5mf6ss8z9bWOEJ9MIzQ+mp9uLTwwuOcYqkjdNhXlErvwh
         1eYn0l6ECD3kseyJa3AtTGOvoseKRyl4Ea89DP6k0zh4TByjPTxng6k+u+NTH6MtafRA
         fiB7JEoQGIXdZZET18Oi1IyN7BoTArkjSip/YMFULt3mKVJ/yW1nitxST9qbIOceTF+l
         2zrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563134; x=1798167934;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
        b=hFrEu+h6yd4KBFCDZzpNQrvnhL+prkhuIQ2Izq/1VN8UE4zLb4TFN5uxdveWkLtwo1
         ah6BMIZuA54d3xi0fvJ9KXGfDIcr/nNpMqfscTYWwnOeq6bzZfJLbYoXOH5cI7ZEWnw6
         j0CPgswWUW6uiMbm+5FD3fI2UbxsSZGWKIenzPFD4BRol1DY/z7hIryxl7Ifj9FVJ36N
         q8N5kMlPAUGya/eE23BSyBf1jiDLPJrrNuZm7/YmzxIxtfEB2oHO0Omi1Frhiy/RL7bw
         q9Fir8hk/3ayC+SjNxeOoaj8TW6LTkL4v116g0nO8etOs+pnniNYq3HiLHtr5ICUD3gF
         xUTg==
X-Forwarded-Encrypted: i=1; AL+hErFuCfs86cIuAFMW7xs6kZ6S+dxEQUrSgMEbGFVpfMjv3PiCF57FMy5oI2Zs1ac3hHW87hM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEApNPY56nt+9JwvdoQMEtrMvp75S+S0vyd7BZFcpz5KE+y4+2q
	FXpFCQrgmXmlp73pQ6Wbu00gfKQPHo63AXpdCn+XXMHoLzpxssGb5aLmP4pfNit9qh6g7tPO4D+
	km0uoSDG7JDyZkfv+SPkhumHd5VZQFPAEruBkbAmM2qlbwf3MM/EqizU=
X-Gm-Gg: AZFdTZc0/hs6s/edephK3yJcGBWGeuWYJrqb/RSdIVfNszg+OIsdM0IBWDkkSnOfuWu
	G8NAwgoP/okZRVpDbtRAcItSMQHSrmsds2MnbxtnH1/SiEXh77yBxtH1urYKIoAcPosLrXYmzJj
	P7WDHEkADxDd+Yo3aiJ9iSAxNfyDlJ90n531CsyChffuRqeqPTtvaqjWcmnmrRQGtDhqDL6GiCs
	jvHoPkOQD99l3Z2ZzR3AqDkUdX6/mqBFsAOyXucSZOuj4BZiirYHmL1KvWkKV+ChGUnLd4N83yq
	XmMO/BaoigX2WE0WEsew95J2+Pk8NIGibGM/5VtB7L1g7BG9CuJzPhwdV3un9sx7h9e43613p66
	eKRII+2VXvJroOkRvLj9EEA8u/8gLxIQrKmGMwa6MZm56R110ZWU+xI0tsA28clBHhxMLaMB3Xk
	C44ddYiLxYUhDgGdCa4XdOfzuPfh+hh1AfxUi839fCw6e02CW+WXo3wvONZejQeTq0ONvRr5fR
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id af79cd13be357-94f12f83ee3mr578813585a.79.1797563134253;
        Thu, 17 Dec 2026 19:05:34 -0800 (PST)
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id af79cd13be357-94f12f83ee3mr578809385a.79.1797563133701;
        Thu, 17 Dec 2026 19:05:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc43bd1281sm4910761fa.31.2026.12.17.19.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:05:31 -0800 (PST)
Date: Fri, 18 Dec 2026 05:05:28 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <aySi-B5VE4TuSU1M@umbar.lan>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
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
In-Reply-To: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24a2ff cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VlkEdRcKNTlNkFRgawkA:9
 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfXzxhY8Ww4krdN
 x1MUnPSQ6BH4DgN8Hgp+o7wJPoYdygU2w0DCxnu2CY6exPZrlEmc9fYWnfxiCJCbZaP868w5n/V
 1ltGBJJy4ulHM+ZygGU2ZmF7gjgeH8rVtJsikqtjm3f5MoTYDz+V2xxawwZDjTBeqR0/laaZwEh
 C0nm9v9YLHW0/Ekeun8Co06bTJl+GcXVWDvgpaueNL45uYLMNRlnRC+dycAdxngzOlT959oys3+
 pCAbgcZS3+XrSez/zbzZB4OtxYtdpest+faGWreEAd3qZQv+dvrsvG6k7b8T8S/8+x2YZK2+BZN
 joCpJOBNOMhJa0PZWsYRmrDK2a1nR7s3EKREkNVQInZYRa7PY6qHT9iqY5TrpKrjHcSf0uRjm0R
 n4Fn9wOrGtAXvCiXsqJFMjNfTXaMhwl+/Ypgzaa+VTPOnDGqw+SWwPnsBbSjdVmFMR3nE0qId9r
 VD4pifMDhz++M5knopA==
X-Proofpoint-ORIG-GUID: Urfj3j2zVxt0_BaWAGE5WjnggknXmluk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX1D8Y0IpsePBL
 s5g7kMdABGXAmNu/0QKyWOCutx4Hs7zun7iiZaK0z/yurmCM7+rSsajp/PyR87a7x0jYamoj512
 1RaJZnbn9K5QAUSbAl7iCfijgZCAFdA=
X-Proofpoint-GUID: Urfj3j2zVxt0_BaWAGE5WjnggknXmluk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > The short-circuit handler is meant to restart the module up to ten
> > > times within a second and keep the outputs off after that. However the
> > > window start is moved to the time of every fault, so the handler only
> > > looks at the gap since the previous fault: occasional faults coming
> > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > and eventually turn the outputs off for good. On top of that the limit
> > > is checked with a '>' before the counter is incremented, allowing
> > > eleven restarts.
> > > 
> > > Start the window at the first fault only and stop at ten restarts.
> > 
> > This looks like a random fix that's mixed in with this series for some
> > reason, is there a dependency I'm missing?
> 
> Sorry for the confusion. The LCDB is used by this panel and it was a
> part of the series. You merged the version from v2, but later I checked
> the Sashiko comment and implemented the fix. I have been testing it with
> this panel, so for me it was easier to post it as a part of the series.
> If you prefer, I can send it separately.

And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
need to send another iteration.

-- 
With best wishes
Dmitry
