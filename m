Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588069;
	b=rg28OQc1ADo+gjnXtGK2A+SN+q4YgsSwWN9ODmpJud6JpI7ASiFQDaC0JIVb4nTQW90j
	 G+KbyyhzJtCtjDR0DAKfId+logwTfIwG57aPYGx7y8+KcILZaD33dJVgxlZDOjaQr7/6O
	 LURudSvgPJqkVtg/IBoxkz7t4MwbzVJKWD6XEgAksrZvilEBhseK8Wu4YVtlI+JCtIGHk
	 AmHTvXJo+HpaTgrZc8O7gVPU/9JpI+tcCeEwv4n6K724cqxrndoIxlDgpeTHI8ZqRPLtn
	 RwlFH0Yh8t6zgKBx+84c6ZeeqRapQ80QVJlPJlVr6pieWQJddHPB5K3GU6zEdFuM7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G7VkQ7SM/krJ54zQ6KKgqjP0RDvZqEp9k1QpIxXJsjI=;
	b=FfK8F2uZxCNvqe/9GoNSuCBh7RMnnxTwmDi320yEXwEFzbrufXGjGCFp9vDhfm+bWrI0
	 oCkHxbsmDGzFFnvcdQAMttx3yc2hyIro4BfDpjP1YfqezRsvNCvZm0yu19XjI8oKc57gk
	 mQp7orChOrP1+8CGlK7yl6dFIIs7nrReDq1aev7jtwjqMDwE2O0xZrxwy3wuMztEA6Bbg
	 nfHVlMsxKy3XPAJvVUsAP6rcWt7upX5tX0NcGhGaH/G3PrS6Sl8u3tMRGvvDguobxlgfa
	 UcJBIlq0tF72GkAUFrcYdY9InjG7/7gmj255ypGNkt2jqZzyuMEFYZhxeuo/dxoZQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQNmZ6CL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5866F606A334
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQNmZ6CL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0F5A1F000E4;
	Fri, 18 Dec 2026 10:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588069;
	bh=G7VkQ7SM/krJ54zQ6KKgqjP0RDvZqEp9k1QpIxXJsjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AQNmZ6CL3Go7U1bQmyDdZLQggfAiT/wQqQio0pyWZNZFYXjJocT+eJEvpemMXBMy/
	 jyHQoxUjNwicy3tUWS7kzaJnCFdEv8NqdMZnJl4VxOVDHdXI5JJC+6U+fr6xyFA+iV
	 2mc4M5awEPYlbeSpwbVnhheFxqWUT7eOvRlAfAxxIm4C9854EiFQz1TjG5nPlOQsIg
	 JIAGciEIk0C0luW/wLWtDzgdpyxf0zvL0YEFYXYZPpnp1stfbDaQ388mZ0meJSTCUI
	 qWH8KSF2mI3wn+QqK4GWLV5chTwQ1m2lddMDIoESK6D2bs9ZlWOGxpj4retdL5fhn3
	 z6NWpnXBXw6/g==
Message-ID: <sashiko-outbox-277253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] clk: metanoia: add MT2824 clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
References: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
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
Date: Fri, 18 Dec 2026 10:01:07 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 4: no issues found.
- Patch 1 ("dt-bindings: clock: add Metanoia MT2824 PLL"): 1 potential
  issue (1 Medium)
- Patch 2 ("dt-bindings: mfd: add Metanoia MT2824 CFG system con..."): 1
  potential issue (1 Medium)
- Patch 3 ("clk: metanoia: add MT2824 PLL driver"): 1 potential issue (1
  Medium)

Detailed reviews have been sent as separate replies to patches 1-3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mt2824-clk=
-v4-0-e0b6d7f79c2f@bootlin.com
