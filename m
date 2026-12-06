Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600060;
	b=A3moYPe/FtbKmzvd6mKeLXS58YHMXE4O05TPGl7xmbTooAKeO2BMyzWQ8Fhdj4ObxOWq
	 JXZqe67f4Wuv5gB4ELLLjMjMpkGKe0b3Z+OgfDB09Vr0ma6IeappIIZKk59c7KLgeh1Cq
	 l7v5iJL5VY4HNf52i1q6eN1sh0GBoQrxrl0vQfXr7guw3tdOHva0D/cqaKFX/G26qHcWz
	 VzyzwU/hZR+rf9QaH4IQjCyNLnddkjw2+Hzmu78LE3V3h1V19uSdcCMz0JOaPfQP1o2L7
	 Eil4chy3yB1JGPG36w6V1IDPcGcD5IbP6HOqgt9mv7s1toOfAeypNURAPvnrPZ8HSkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SRRQQKjt3X5JjAU82gcA0FzMgkBzcZe2cSDw50+N2gQ=;
	b=2ytSmIbHu9KKuoa6CKwZdANS4PJzAh1q1QQvzVJ5OSxEFqwPEAkcG9qs2e4sKwpJlmcH
	 xCewTkS9lYiSMnK8tC3pjw0lrZPZhorj1wFYti9Csqn9jPJarUDD3ZfrLZPuZiWEDMqHo
	 JmiQAV5SnSHTbkOAzI3lrIpET0Raujsm8b5li+h0X0LbSxvZsFPYNYw5wdc2YvluwPLcD
	 Vbo1b/R7dcpPep2ablYYGhayv+MqvWWR//shKvILHk3BAr0O0S8KYz5RYQSqMwm7Nde3X
	 +vdB7m0UaWyL3AiykgArK2WyDbGds/fLqmuCjrGE/Db+M+Yf4zXS+I+joVsjrj9t92A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mv0X/oHo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB7C606A321
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 23:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv0X/oHo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888E91F0092B;
	Sun,  6 Dec 2026 23:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796600060;
	bh=SRRQQKjt3X5JjAU82gcA0FzMgkBzcZe2cSDw50+N2gQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mv0X/oHoJnSLgG6Fn9rzTaaLwxZVw9FavMC8XD2cACkrOaTwHyHDfm72g4BSwvNQU
	 5bQOiHQvjzfeyzoyokXMiaeHn3dI3dG1IBXPi6YJQOHwgCO4KAU7lh8Q4Rb81KuP05
	 j0AKfKVxkU7c+e72qczTxDwovq9oZ7k6y3prNWlrTsiYHEbahowhqAdRnaOKsIn/uc
	 s8ZFgVwuP8tLIEBLowunZWiALkWyWXuPCoGDBtASs2YGMwKWslzEQoqbiRZNqJC41l
	 jJnCXXIQu7uCGdvSjVlmu4E637JSIZlAnT+kydFFRCcgfS/gDBzBVmYypllMIyZC17
	 +a2MYO5yy93aA==
Message-ID: <sashiko-outbox-253048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 00/10] input: Add support for the Qualcomm PMI8998
 and PM660 haptics
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:34:19 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 10-patch series:

- Patches 2 and 4-10: no issues found.
- Patch 1 ("dt-bindings: input: Add Qualcomm PMI8998 / PM660 hap..."): 2
  potential issues (2 Low)
- Patch 3 ("Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 /..."): 6
  potential issues (4 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-pmi89=
98-haptics-v9-0-96f5d7ab4ee9@ixit.cz
