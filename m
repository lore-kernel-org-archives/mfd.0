Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412787;
	b=p9F9Jv+T1ClBBODgo9iLqSC3xXl1aeCBFXgFEn/V9+68Zp9zx1mbwffJzy367nGTlsWF
	 o+ITWWbTsBYms5MzAyYglHPmzWuozQh156QXGgYd9XLxr6N+5wpAgvKWE8a46saLWMEnh
	 5PvBoyVdBBCjPKmbulD6Ape90JyDNfBJqUjDqbfN5CLO/qL3OpDIC+kGBuKZjnXb040Wg
	 wuxaZ1Ssfu1970dlVV+9Hla6HyUOZP9pu9qFwLrU6TmMPJcMeJxdZKhbLGfBgXtIi+ShS
	 l4tKhAXw3VbnUMHFaOk24b/M9Jo13MbjxFAKHuj09/19WMxjdBpKvtbWH62o+5Dn0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412787;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=KOfFGUO4fbbxYsxssssoxuhee4gCG4m1KT7KIctwyws=;
	b=CWXLbcG+tMFMB1c9oOllSFF2bTQ9bT9DpOiG3LgjkW1lFOfV5op8UnUzHTL0yL7mau4q
	 +7dU+aHqvSsU+30a6Erw+azIhOD4aOBl8hHJLIQoIYbgvwx0uLtK/QIw98t5gb44sQqeI
	 odHFKn4/AwW/ZtPszUDHTsjRme/qhMmwPchaFyv4ef4ce44iXQnNdl7BbEsXgWmRI6Jmi
	 du6Hc+Z3ScoieLrf76Am07JuQvwhGl9AaHxeppaK9ZkQoj8fdSxbRljPnZ9BwaN8LqFlt
	 +FoBPcpPeQcV5kxOginmLujD9UmcuEbC8Qm8QDvxgZiApLqa35w5z4mejgDua8LNkjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvqInpFT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8C1606A322;
	Wed, 16 Dec 2026 09:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvqInpFT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D481F01562;
	Wed, 16 Dec 2026 09:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412787;
	bh=KOfFGUO4fbbxYsxssssoxuhee4gCG4m1KT7KIctwyws=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fvqInpFTl8XRWhERzFA182g3kg1RZP8vYfqZ4SOho5NiBHW5zdf3PsYbYCRdcH866
	 kR9eZP8e7LZr4lH5BmrXgtg13ZauozX/LDQf75b46CHipMb3pdA/JPgJJtae8ou3yN
	 pTmWEqoEVBstb1dq+r8X1YKDa6KonG6obbOB38BC/ICMYQoPbMvC+7alAMR3yVgzrT
	 DXm9Y7eb9DrynW7tqIsJ+fmtI6+3SUldb5ZSelAz/kDkUMAD6PGidEFA7xrkpR9Oq5
	 nuHK4kpIjAkuOZVxOtSfPsoRFD7kX43WJnlWRNQ58RQp4Jz0n1uKuC2nXMm1Ix+1Js
	 QLG5r9/4DX1DA==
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
Subject: Re: [PATCH] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261215-seca-tcsr-v1-1-80a26802d220@oss.qualcomm.com>
References: <20261215-seca-tcsr-v1-1-80a26802d220@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:19:43 +0100
Message-Id: <179741278357.18224.1634271520004680559.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 16:19 +0100, Bartosz Golaszewski wrote:
> Document the TCSR register block on the Qualcomm Seca SoC.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> This depends on the series fixing the compatible for the Seca TCSR Clock
> Controller[1].

Then please stack them together rather, so dependency will be explicit
and Lee could ack it so everything will go via one tree.

Also this would answer my earlier question about the missing TCSR
compatible (which 1 hour later I found here).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
