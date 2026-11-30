Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998376;
	b=vZqs6uGfJH4doTqj9g9oY9PAvM731cqcUAgDSQLq+iYPh2jqZqCqDlENcYB5BiG3CsY1
	 l9OEiwo2SzExYuFtQbaklB9WetM4VHvasDPf9M3gPf1dLC3xRfNpiTsygovp5ar2ylqVz
	 8pSiNVMwODSAJ73+HQAnMfn7zSRdqdq0yUJbN8amoauW5la2EPT1L63NYSSaSjllDz90N
	 0kFg+CBaN6UHo05RmA2HrqI/YtbFNdbDucrg77oqKK1Km5Gm+/7JG+TOAB7+jFOEQfxQE
	 Ece1M1IFEUn7TcV9JunrBGWhCt5iiUfsBRaqyYTjUWwgGQhcsyDPDAyGSbtAkR7J1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xfRLrrvbK4qjKWiah5EZRBo7bJp9iVY1Yhe7V6mSCYQ=;
	b=IuWOfFrPo46O6597p2rjxOXFVbBNvj+gv8mMoCSEuBdMjdXiIrAmnZNsnly2+P29Srs9
	 DdX5NVjRMCaIASYvTKbxLsOBgDY38nybUafRaeQ+zaND4OcFYqV1Gr/swgczeOFh6EdJJ
	 7t5YyaabLiY9LjX4pXhHVTUcCfy7QwetaJPJyWNEsg9tZ19YfDXQHdsoPl7fZ6mpIrEXe
	 EYRn4nf4RIf9rXdsgqXUq1d+JEoT7MI/3PGpkTyBWo4qgo9WCztl+qrghaOWaLH5p0hP+
	 cfzCa9YYgrkIg4cLrgYbOZcFZ0Lx6DxY6J7h+kAZEevq4KD3dDa8NocX6vNQNW1Cusw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hd3wocPY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C491606A31C
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 00:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hd3wocPY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04CB31F000C1;
	Mon, 30 Nov 2026 00:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998376;
	bh=xfRLrrvbK4qjKWiah5EZRBo7bJp9iVY1Yhe7V6mSCYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hd3wocPYw7uPv/rKn21VKYjRSTFtMFMDSL22ymyNXxAuDi8+jPbKWi37qap+/+HFS
	 euQ8oHnUIbPf0V1/Bgx45sBtOqFty5ygnx+3s+4CdNWmLP2Oj31HdRY0/L0hb3buiF
	 /4ckOl7qlnh+6iZ0lxc+/hc6kNX3+Ccrbzhz3DCiqB7ncOoVHtCwKtwzgtPuLZHOQY
	 /Zsr1Y3lH30pTuYpFif/2Q/agTHEhr18fGM+5Ag06BFya5Pa1Hd60FQ22UdhW3dakm
	 wW9e7GBH1tNx5u14xcjrq16FAX311fOYNxzekkTxaly0NqVYvsjoNRV5uyvrhbxuzL
	 TvufGK1SnNQCg==
Message-ID: <sashiko-outbox-240155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/9] input: Add support for the Qualcomm PMI8998 and
 PM660 haptics
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 00:26:15 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 9-patch series:

- Patches 2 and 4-9: no issues found.
- Patch 1 ("dt-bindings: input: Add Qualcomm PMI8998 / PM660 hap..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 h..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-qcom-pmi89=
98-haptics-v8-0-a64ecd72d3bb@ixit.cz
