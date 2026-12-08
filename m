Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748435;
	b=uPvtaG7XuTbE6ddx4dJySgj5xXEoGsbOJzDH49dY0r3EicD63BwfI+MDvL9+cBjujcpv
	 myboEfiAn88H8/CCxgliiVztWvBK3o5ew2+HQHTXmzcNDwrdIyL1sfXetSgOCA3AoBYLu
	 /qtLmm8SYr0GWt6FSDGLVEqZoL17Q6jSv6s9UYkeGKNBrPJRU3Gazbc6m32GvpaE4mPuU
	 1Nv/knqsXXeiSKt5ic1EyYfwS57o2yxq0VX4mSVzunLrl/vSrrgQIchEuLojxHpkp4vAs
	 rT4t7CNk/kPfzDBKqyCxiX2CjZGM8xjg/yIVL/OqzGMGEfRZLz3qpW5M3TV4IJ42Qvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OyxLlzyXcuoCahsIQB1ArcAtoV+pUTfmXxt2AMvXvX4=;
	b=P8HtFknJRM2RgxX7I3DoQFDMFopJZNJUpWKphHY51UH/p7duPLI9S7+JO3y3BPhpiv72
	 Jx/0V+Ge8QOB0hFDrR60RFUFToyNR9t0wmVPMB4mWEBktClkSWLd+7xRPhH1vsHv4rIFe
	 Vp1z+tgXf69WU6ZOuP5hpnXPeU7fmIq8nb+wVo1N/VAawwV63fpToqCOFCH229JDGORC6
	 J2W/OWXW4ywCm9uFH5Wzuvo3Yv/an6lDIor7JXDCYNWWgsNCg3H7U9YLBLckeKlqRlFEH
	 4LMh9+zoYcrcMs+uZ+XuUv92z2ucdqvd7v3P56TkLWvmvj8x/zfOqEYmoZ1C40S89eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFTmEly2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6E6606A32D
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 16:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFTmEly2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7A71F00A06;
	Tue,  8 Dec 2026 16:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748435;
	bh=OyxLlzyXcuoCahsIQB1ArcAtoV+pUTfmXxt2AMvXvX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BFTmEly2l7yqSCEgkjMVE48VIMXNxO35/MOoGHmfiGyNOd2SNrMQn9i2KYAA/i6gD
	 yru2krromlLJ+I9dv6LQkFqaGwySKYDiP6NnNFCTDk7U+NwHhGLdReN3umMCjUi6Jl
	 M+yE6SWAksJlsDkW19CowlOyMozaLXiwJ9tUKuzVxRwqbgmGjv+6BFARMSpKsxC3Lk
	 +AJelc629YyXH719QWi3GMD4aAuNyctLMi4CIQBz1I0Dp342Q3+WdDHXFrH5zT9dQV
	 h3Qn2dLkRKmNpePUoGxrkvjjvBUn/2rSoUXUC1Pje398wk6o8kk2/HXifwowjPI6IJ
	 8TvwAXJojqKvg==
Message-ID: <sashiko-outbox-257094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFT PATCH 00/19] Associate some clocks with a device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:47:14 +0000

Sashiko has finished reviewing this 19-patch series:

- Patches 2, 4-6, 11, 12, 17, and 18: no issues found.
- Patch 1 ("ACPI: LPSS: Pass struct device * in clock registration"): 2
  potential issues (2 Medium)
- Patch 3 ("clk: bm1880: Pass struct device * in clock registration"): 2
  potential issues (1 High, 1 Medium)
- Patch 7 ("clk: mmp: Pass struct device * in clock registration"): 1
  potential issue (1 Medium)
- Patch 8 ("clk: mvebu: Pass struct device * in clock registration"): 2
  potential issues (1 Medium, 1 Low)
- Patch 9 ("clk: visconti: Pass struct device * in clock registr..."): 1
  potential issue (1 Low)
- Patch 10 ("clk: x86: Pass struct device * in clock registration"): 1
  potential issue (1 Low)
- Patch 13 ("mfd: intel-lpss: Pass struct device * in clock regis..."):
  2 potential issues (2 Medium)
- Patch 14 ("net: txgbe: Pass struct device * in clock registration"): 1
  potential issue (1 Medium)
- Patch 15 ("pinctrl: tegra: Pass struct device * in clock regist..."):
  1 potential issue (1 Low)
- Patch 16 ("clk: renesas: Pass struct device * in clock registra..."):
  1 potential issue (1 Low)
- Patch 19 ("soc: ti: Pass struct device * in clock registration"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3,
7-10, 13-16, and 19.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com
