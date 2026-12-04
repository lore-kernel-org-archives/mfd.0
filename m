Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408371;
	b=w7kie4P2ETk/cFKaglAE4i46QZPANUJJZkHH5UNA2Zo3Gy2nFCVM4qv7ZtoQO6481z9Q
	 XTl2F5vHFA/ryndOP/d3e0kABpKHfxXQ1ASX8ml8I7EjI6MIwz+JosvqJKxG0ZgvB26xX
	 zBGme4ISi4tj+j0avo6IMkKzaoeNDr7HVFAPeA7x/8bMtbI9IvAHWxPK/wioPO0aCl+xU
	 cJYFO6lYifC88M/0h5hBXZdnWBPRNjy7qFF0Bi0iUPRAgaUtebbUZBKe+zHPWVMGgCeCa
	 CFVbvI9FwFk2C5EPaja0wVTv/2HK8yDy6NWb/DfXwTrPPZJmjgi46gXwU0nwrIOQ6cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408371;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9xDoTXhknvIvB55v3T5wLSXnpI8n7/TmCJpaladJPtY=;
	b=NBpUC53Ni9uzabIVizG9IUqFH9ocWrLgH8zxGfO75JDIhRMRDOqn4WljPeUFYEwzhQCT
	 nYY+6AJFdRy0uWmneuLfthtHGEad70eGIymsXrqbkGY5UccvsbpYDhh2OSEf3O8Kf3+hG
	 UNfe06od7QQmkL5l60PGjnPakmPjiwXJDnJuAc/7iq5RXli4RoXk864F6zK0WTJh7zkCK
	 +jWqZpaKQQcaeCdrNEFWwffJJkJIOkSNFCe//OZihSp9hnWQ2L449jOM6zU4nB3OtPK0B
	 5qL80XZmOBkx5Mzfz+nDmyqO6Zn0h7Lq1KTAoPB7sE3cv0RHNe+XK6Kaszddt+aK2cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="khS/FodO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9728A606A335
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 18:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khS/FodO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FA881F00A06;
	Fri,  4 Dec 2026 18:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408371;
	bh=9xDoTXhknvIvB55v3T5wLSXnpI8n7/TmCJpaladJPtY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=khS/FodOi5H1IPkSTBbXvHyzxBhnJFdtPzQpNxi3G9A7CeJesy75FYmbafWP0fcq3
	 to9UPtjrXOuj6M+Nu3Cbn+LhkBDJc5Euk5dBj/o1LHGMs6D2QMl9+xgXrFlVZgutJi
	 el/vIHNhmaQX2ewCQhYEzU01gUDvPUQMmQTrgxIf6lJSah72gJ+/hFy3Z4pkM0D8nT
	 ISrhphLnoWTB09xew/ced9pX5KblWwFbJoU4IENBA8FVTpoJxVtczmduw+suf78gw2
	 vCMJkTuiI74LCsN2u3TpeM0Kg8WiNRjPRVPNztvTwOvjMWXOV0mZ+IUqg2FFsblKhH
	 9JzW/5cJ/vUmQ==
Message-ID: <sashiko-outbox-250404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/13] arm64: add Synaptics SL2610 SoCs and RDK
 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261204140732.31223-1-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:19:30 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 13-patch series:

- Patches 1, 2, and 11: no issues found.
- Patch 3 ("pinctrl: berlin: enable module build support"): 3 potential
  issues (1 Medium, 2 Low)
- Patch 4 ("pinctrl: berlin: add optional pinconf support"): 6 potential
  issues (3 Medium, 3 Low)
- Patch 5 ("dt-bindings: soc: synaptics: add SL2610 system contr..."): 5
  potential issues (3 Medium, 2 Low)
- Patch 6 ("mfd: synaptics: add SL2610 system controller support"): 5
  potential issues (1 Medium, 4 Low)
- Patch 7 ("reset: add Synaptics SL2610 reset controller support"): 2
  potential issues (2 Medium)
- Patch 8 ("pinctrl: berlin: add Synaptics SL2610 pin controller..."): 5
  potential issues (1 High, 2 Medium, 2 Low)
- Patch 9 ("clk: berlin: add Synaptics clock controller helpers"): 8
  potential issues (1 High, 6 Medium, 1 Low)
- Patch 10 ("clk: berlin: add Synaptics SL2610 clocks and PLLs"): 8
  potential issues (4 Medium, 4 Low)
- Patch 12 ("arm64: dts: synaptics: add SL2610 family SoCs"): 7
  potential issues (2 Medium, 5 Low)
- Patch 13 ("arm64: dts: synaptics: add SL2610 family RDK boards"): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 3-10, 12,
and 13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204140732.3122=
3-1-jszhang@kernel.org
