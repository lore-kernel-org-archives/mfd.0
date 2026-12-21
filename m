Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828981;
	b=vDgOE6zCa6tOyN2tuI8lQOJ1LnunnB9A5YTE6kvQ8j6lcO3t9rwTJUYUpBhilt3JkRfc
	 bB7Gw9BnV5EIbJfdqEfbDZ7128W4pPF3//CFxEpOKxp+y0Dx4/Uzg4xM9JLV52hGxjIjN
	 hEaLcpl24BniPn0IHPSKX4WcW5t4Vv5iciMMgCCD0zFMKDHwkkMvH/nW5irDXd4Ojd95R
	 uqH+mqiUV3w38GZnzay33QI1B8Qgcrt8U4J22I6nY56RBEQA0L+nSZ34PFhjfD61fzJHd
	 gR3qLAfUuXa9e7IrsPu1AGj1IgqV769jRmlMmHFqm7tMWWFqqI9KOlKS54z6eejmTlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
	b=fhzmrAggvdPqosN9ppxdOVY52yL+31UQSRE7qUMvEKxZ5HT6vHy8CRYizxIJ5hys6v38
	 CaKjbfkSz8HiHzy45+wPR16sWDPvIDHuLfaCYnkT+4gdpDC+vNu5ifIEbTqHzQYq9hE7z
	 ygRxiLHwOQDXNqPN6lF5Ffir+1o8JID2wLNWfoumOnaJbNNzQoDljL31/4Oev3nlKbe3U
	 XSHh5qITSUOvWWDyxNs1SAl/+mcOmrMy9dwK5H9QCPBtjFlcCgdrFPp7qkx+7HOtcZr17
	 YbnthoRbb2U3cXKg2xFRj/M6dRdD8i2igW/GZamZ218+bdTvsiqA4wip7DVdsWt4BYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ujDb9jcB;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CD5606A31A
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 04:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08CD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ujDb9jcB
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1c00498b961so3975540c88.0
        for <mfd@lists.linux.dev>; Sun, 20 Dec 2026 20:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828979; x=1798433779; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=ujDb9jcBTlQmZdrUS7qQPY+ZvSYxB4g631vb2F/zh1oluS/EDoxP61UFBblT6zI1sh
         +UksQg3EDRSguJoRE4REsDTzyrrpwEcP0Rszzfq/I5bjBqc8sX0OupUb91XnKcxNiszd
         yBzs5OG/F/hG3u5LXEqnozXedoi6KKZGUpSUAX5QVDnMEviXW4O1dGhN8+tCZTWKXPMZ
         5jvsAnA1Ea/XRPorE0/fTb4PUm3D1ZoFi8yIK3pYuE7Xg3sJkTyVl6dBJWlFJQrtqMbJ
         5UOuWyT/Gb+A3KU/jBiAs/Y8lMqTSy8oldhuLo6J5/WqwqQonF+me0c5mRwbD0kyCn9S
         oRIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828979; x=1798433779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=LcaysO7hTWfXQMDsGJ7e3iljxvivsFeuaXlBwmBGmGpO9HQTyyAyXOjhf6E3aGEFRP
         eDdZH6+FvToXKRWN/wgrqjyNIvdgc+34u9BDgQ0m9K9ix1p2d4I/rBjPWzd1bZVT1Mso
         HKGwD6LifHAz/00qiLEa+yoy1o/2RGnlHQG2QO7NiHmmD/pxu6HmLqhT6PqX3LVqT8WC
         t6M5WmlJca0pdwb6LlRRKiIH3RWsEptf3JjQJUG6tRDR4y3ZaJ9qe1fX/zrf6uRz2LMu
         lBsB6xHs9NHMbN15aXvUrPMTxFX3GnEGOK8xAxuhXRJL8f7Gp9Yl1IJLySjJwZPuv/XM
         mBsg==
X-Forwarded-Encrypted: i=1; AL+hErH42hXEU1WoR6rKW3u5AGeXcqg2dCMeqa+jEZngDJTR/UTeRIOgzW7UFr2Vptj4wRS9VhI=@lists.linux.dev
X-Gm-Message-State: AB4q+uH1gPay8BH7hm+VWCGCVL99yolLAMlnEYDzGRS5MDxWM7aB2enc
	8aodVYrUeTZDMk0rpdMEnfbwNGCvs5nz+7RpIiusDDpK24pkCptIdue81yfIx9vQOm4=
X-Gm-Gg: AZFdTZcn/yttg99v97yI9fZcS8TKBfLQLUdmxVAf5Q73EPAF+R6I1DNyP5zs2jcSoVH
	TdOKB7ekQH5HSpaiACNi+IA3Eg6xKHaSRestJ9T3mFf8GG5d/Sp7KDXv0V2EPulZgTnlezVP3bZ
	0ieqd0fZ11G9DBZlaMF13Cv1kZcyv4ro0VCJW9X/SbR/+xV9Lbu7+gb59W/ReVkMPIW9xfy++CV
	Us9pGQAJNXfBgRXnFOGA+c9mRkXLa7Ijmpftm/Iwj0SAvPMJlHGUwlG0B+IOXuNx+sph/86rcAg
	GFOvSSkYYAMI8bQeHyMm3c3eAvTNxZw+kv9tuYbfC+XTuTrI8/5x6SSVOT7D5p/0P3wSJFb72lz
	FOmAeSmVSZ5/Diyg7mlsRV66ulXthlqitHYkT4pzwZ1ckWXv/JLnZbTFfAUzCAD4kFhpqkw74e7
	UcJP6M9DNL2AubcIyl6quwmEAsg4uCQX98Ir5Nce0migemDhGSaAR9PhjFLkH/VaG8/GjG99Ji0
	nA/EEJQA9Ha8tntVP72xRkC3Ym1QhvehtK7fhXm039SEb4RHtmbhSMI2JHaC0xBtuJWS0Hyd0QM
	jMo3Ti08OskK9vNtXgoX+g9D2NvJSeAFqZOvsLBZqXBQSyvng2Q=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7983:6b0a with SMTP id a92af1059eb24-1c1c1a16113mr5175151c88.7.1797828978994;
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20093652c88.12.2026.12.20.20.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Date: Mon, 21 Dec 2026 10:26:15 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jon Hunter <jonathanh@nvidia.com>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Robert Marko <robimarko@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Ilia Lin <ilia.lin@kernel.org>,
	Harry Austen <hpausten@protonmail.com>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	mfd@lists.linux.dev, linux-clk@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Subject: Re: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
Message-ID: <ayixb4IASHg-ya75@vireshk-B250M-D3H>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>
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
In-Reply-To: <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>

On 19-12-26, 01:05, Dmitry Baryshkov wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Some functions may not be very straightforward to understand:
> add kerneldoc to some ones in order to improve readability.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> [db: document the cpu_dev parameter of qcom_cpufreq_update_opp()]
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 55 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 55 insertions(+)

Applied. Thanks.

-- 
viresh
