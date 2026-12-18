Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637459;
	b=G/a8NqPXT6vqmi6FrZeHNdzk9jfzwMVN9Qep7JtwqkTP364YnTAepMcHYdbYpV0HD4e3
	 RrtF3yGW/wtLGeR+iIuOLLfZKOSLJirnao4bzMuuGb07ioDvNuQcagi8it1+jrOvs84ui
	 mkFZjcSdWpYh1Z62RvHzrpvXow2rMc+Kcto6qMzDYFe9wrpYXXTb2cMrPfRE/UTdB4+F+
	 nTP6Kv0wywiGSC7wO0dMno20O4C0y4p5mpVTuxcI/6koigZuM/gr4jb9yHfop3CpJWTpk
	 KpB9+V48l9rjtKgpLdwjncWQQ31F2eCvBtvgZ0Ym21SGyS9uK3++YGRRxDoj1zmrajw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637459;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T04hry0GTSNnOL9xp15SoOaFGGOiHHChwHvCpicwrBc=;
	b=D/wkD0Ak+KZMQRR2lJ8dFG5EDTcGVHaLdIJgyUOTFIQ9ciPdxlQ2OEqLDlZbAlmHe10y
	 HUyY5W0+lIhgEkxXrS0KDKat3tJ0DMV3yuiorwDQ+HinNbF3EUEAZtSgEM3h1j2lXW3MB
	 kmSPMKrrIlcF42RWf4/aKDMgywgWMCXIm6wlOcX/v5hWl3l1nRR7DXsBPgMEyIE9/Lf7x
	 Uv1UuIir0YqahCEQLnooTMzblXKoouSqraPzQrdw6Phl1k3/YfqqYRSPhnjJJF/RKTBeA
	 J4Oc03aoC/+OoCGa0wCqNIxVx4it6JhaC5FxRKBahdpQc30vsPab8VHcV6x8/tLVWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2iY1gy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31C6606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2iY1gy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61ABA1F000D9;
	Fri, 18 Dec 2026 23:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637459;
	bh=T04hry0GTSNnOL9xp15SoOaFGGOiHHChwHvCpicwrBc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c2iY1gy9Y4/6MgqE1gPY7BxI1xD9UtlVKZnSkSWCjW20dtC3JeIqH5oS1zlDjKsdb
	 CbBvcOTEQLgWqC86C/AxLCqAeQGDv6+OKx8wiLTnN39Xka+/13u2VN2FBlGZmxbjHR
	 ASXmdKWASIoC6EuJLA3zDHeq4OqeAgrpD58YvoF8CsutQefRtPLcQND0RTToueVwrW
	 Dv8uptnriKAi5n4GkU9u5q2yDysP3g1NR4He+AjodYFutA2JZlu+S8l09dJT8xapZM
	 vCB1Phh4eiLJjsCaimObtn2FaMx33tgpun97TbI5eALPasVKvy4F7xrz0imlF8GXsz
	 wuC7x2dsjUNpQ==
Message-ID: <sashiko-outbox-278826@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:44:19 +0000

Sashiko has finished reviewing this 70-patch series:

- Patches 7, 8, 10-12, 18, 20, 23-28, 30, 37, 38, 40, 51, 53-57, 61, 65,
  67, and 69: no issues found.
- Patch 1 ("drm/msm/a5xx: power the GPU down again when its resu..."): 1
  potential issue (1 Medium)
- Patch 2 ("dt-bindings: display: msm: gpu: describe the A5xx GX..."): 1
  potential issue (1 Low)
- Patch 3 ("drm/msm/a5xx: support the GX and rail power domains"): 6
  potential issues (1 High, 4 Medium, 1 Low)
- Patch 4 ("drm/msm/a5xx: map the A508, A509 and A512 speed bin..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("regulator: core: drop the supply event forwarding wh..."): 2
  potential issues (1 High, 1 Medium)
- Patch 6 ("regulator: core: don't fail the last step of a stepp..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 9 ("regulator: add a driver for the MSM8996 Kryo CPU clu..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 13 ("clk: qcom: clk-cbf-8996: vote the CPU rail level of..."): 8
  potential issues (6 Medium, 2 Low)
- Patch 14 ("pmdomain: core: don't translate a dropped vote to th..."):
  3 potential issues (1 High, 2 Medium)
- Patch 15 ("dt-bindings: soc: qcom: cpr3: add the CPRh controllers"): 5
  potential issues (5 Low)
- Patch 16 ("dt-bindings: soc: qcom: cpr3: add the GFX CPR contro..."):
  6 potential issues (6 Low)
- Patch 17 ("dt-bindings: soc: qcom: cpr3: add the MSM8996 CPU CP..."):
  5 potential issues (5 Low)
- Patch 19 ("pmdomain: qcom: cpr: Move common functions to new file"): 3
  potential issues (3 Low)
- Patch 21 ("pmdomain: qcom: cpr: Use u64 for frequency"): 1 potential
  issue (1 Low)
- Patch 22 ("pmdomain: qcom: cpr-common: Add threads support"): 2
  potential issues (2 Low)
- Patch 29 ("pmdomain: qcom: cpr-common: add the CPR3 software cl..."):
  3 potential issues (1 Medium, 2 Low)
- Patch 31 ("pmdomain: qcom: cpr-common: add the CPR3 aging measu..."):
  3 potential issues (3 Medium)
- Patch 32 ("pmdomain: qcom: Add a driver for CPR-Hardened"): 8
  potential issues (7 Medium, 1 Low)
- Patch 33 ("pmdomain: qcom: cprh: add SDM660 support"): 2 potential
  issues (2 Medium)
- Patch 34 ("pmdomain: qcom: cpr3-gfx: Add MSM8996 GFX CPR3 driver"): 8
  potential issues (6 Medium, 2 Low)
- Patch 35 ("pmdomain: qcom: cpr3-gfx: Implement closed-loop volt..."):
  3 potential issues (1 High, 1 Medium, 1 Low)
- Patch 36 ("pmdomain: qcom: cpr3-gfx: compensate for silicon aging"): 4
  potential issues (2 Medium, 2 Low)
- Patch 39 ("pmdomain: qcom: cpr3-gfx: add MSM8998 support"): 3
  potential issues (2 High, 1 Medium)
- Patch 41 ("pmdomain: qcom: add the SDM630 GFX CPR4 driver"): 1
  potential issue (1 Medium)
- Patch 42 ("pmdomain: qcom: add the MSM8996 CPU CPR3 driver"): 10
  potential issues (8 Medium, 2 Low)
- Patch 43 ("pmdomain: qcom: cpr3-cpu: run the CPU clusters from..."):
  12 potential issues (3 High, 9 Medium)
- Patch 44 ("pmdomain: qcom: cpr3-cpu: add MSM8996Pro support"): 1
  potential issue (1 Medium)
- Patch 45 ("pmdomain: qcom: cpr3-cpu: compensate for silicon aging"): 3
  potential issues (2 Medium, 1 Low)
- Patch 47 ("dt-bindings: cpufreq: Add MSM8998 and SDM630/SDM660..."): 2
  potential issues (2 Low)
- Patch 48 ("cpufreq: qcom-hw: Add kerneldoc to some functions"): 2
  potential issues (2 Low)
- Patch 49 ("cpufreq: qcom: Add CPRh aware OSM driver for MSM8998"): 14
  potential issues (1 High, 7 Medium, 6 Low)
- Patch 50 ("cpufreq: qcom-osm: add SDM630 and SDM660 support"): 2
  potential issues (2 Medium)
- Patch 52 ("cpufreq: qcom-nvmem: attach the MSM8996 CPUs to thei..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 58 ("arm64: dts: qcom: apq8096sg-db820c: raise the GPU ra..."):
  1 potential issue (1 Low)
- Patch 59 ("arm64: dts: qcom: msm8996: Add and wire the GFX CPR3..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 60 ("arm64: dts: qcom: msm8996: scale the CPU rail throug..."):
  5 potential issues (4 Medium, 1 Low)
- Patch 62 ("arm64: dts: qcom: msm8996pro: scale the CPU rail thr..."):
  1 potential issue (1 Low)
- Patch 63 ("arm64: dts: qcom: msm8998: Configure CPRh"): 5 potential
  issues (1 High, 1 Medium, 3 Low)
- Patch 64 ("arm64: dts: qcom: msm8998: Configure SAWs and cpufre..."):
  1 potential issue (1 Medium)
- Patch 66 ("arm64: dts: qcom: msm8998: wire up the GFX CPR"): 4
  potential issues (1 High, 3 Medium)
- Patch 68 ("arm64: dts: qcom: sdm630/660: enable CPU frequency s..."):
  1 potential issue (1 Low)
- Patch 70 ("arm64: dts: qcom: sdm630: scale the GPU rail through..."):
  1 potential issue (1 Low)
- Patch 46: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 1-6, 9,
13-17, 19, 21, 22, 29, 31-36, 39, 41-45, 47-50, 52, 58-60, 62-64, 66,
68, and 70.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com
