Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004372;
	b=ZC+AN7L0up38sax2P1RMoAhyo3KFgCRR626ty3092d32gc/vqDMD9O63M4L+pQBMsBv6
	 6WcOn4McTiX0adndoEuT3laSwDn5pe9lUxVxn9Bxqig1TzHCCBQyuEdBwQfSqyjqOtyBY
	 HKtGl1rKs/kzQz9YiK9JDyOKicGXX3iid8bN1fauotbXPmloyLhal6EHs7xOG0bf1x1s8
	 I7izRY6ivUVM7Gn5K36ZuLSA0pIDn0oj/03acj01ojE8hkM24W7OQ3o5D9CWvWPWT3O7o
	 gOsO5NMbqpxQhmACUtIQjtf6CX9O5mrw9UbehsSkOV6+rs2gyA92EOPAQHRewm7ZHmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004372;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 User-Agent:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=9z++vuyRm2rq7bdtzW9t+uaup1EX9v9KIPImb+UK6k0=;
	b=C9Sjs9a5dAiCd8vqyfohL3OqXLaaabYmH8fa1qXToLndzze3giy8E16NkRhwyjU5MeU7
	 QU+bm5IMdnnxpkkTDGBV6rqUfvavaJ1FTuNUu6uPaJ+8qWr0D87h/FtBysHvMGtW2hUur
	 STmyMFu5L1zSfcxjCi1Wb+y1PDP2XiNFIF4SBTw2ERZ2tgHmRa/ulrjPjrXWb9cfZaNgX
	 CSf+ogXSe/N3DQ5BkqbY/fqQ6oJFsQITlUYkYCwxK30YcNIutMDwVpe2dNQAdMfMoTwwl
	 elz7zF4qAQfKsy96i2Mr9JQewGrfwiA5LdA3bU40+eOEJQsJ1kMRZJVCABs2UQnD7wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="G52EIJ/w";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE1F606A31A
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 15:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G52EIJ/w
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9BD771A1A51;
	Fri, 11 Dec 2026 15:52:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6F39960223;
	Fri, 11 Dec 2026 15:52:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 546CE11ED0BEB;
	Fri, 11 Dec 2026 16:52:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797004368; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=9z++vuyRm2rq7bdtzW9t+uaup1EX9v9KIPImb+UK6k0=;
	b=G52EIJ/weLoF+QK71kKvC7IiwZNP+zMg9R6sJl90CrGHs0aA5XSQsKUg2W41dgyxjK9VpZ
	kpjJ2Lh/VRSRjartqEnxo3jT/HU9+H1mUzx62xtlCqNqZLYSwXmNjZkaFgrNPRW9Zpfgak
	YV0FIVVSA7NrCs7v27bBzAnRPoCWWUEIuGOeQA9wuj7JK0OVZVkhM3rEtAx7Dn1PMItzzG
	BJDAllKaAHuQ0zD+KdHAqhLyslzdq2mnx7Ueocn976zhLYE4Hl4os1uMueSjtkuxr+zq8X
	kGvsL8AyOB25+elGpF+6Zv1AweK3SUYkIAgzzBTWeaK2MgJqaMboerVPF1xIRA==
From: Romain Gantois <romain.gantois@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Romain Gantois <romain.gantois@bootlin.com>,
	Pascal PAILLET-LME <p.paillet@st.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	mfd@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] mfd: stpmic1: Do not ignore main IRQ mapping failure
Date: Fri, 11 Dec 2026 16:52:29 +0100
Message-ID: <20261211155229.40840-1-romain.gantois@bootlin.com>
In-Reply-To: <179622729872.84330.5432911497731383038@kernel.org>
References: <20261130-stpmic1-main-irq-v1-1-a3b05b289abc@bootlin.com> <179622729872.84330.5432911497731383038@kernel.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: koshi/0.3.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hello Lee,

On Wed, 9 Dec 2026 17:08:37 +0000, Lee Jones <lee@kernel.org> wrote:
> > -	if (ddata->irq < 0) {
> > -		dev_err(dev, "Failed to get main IRQ: %d\n", ddata->irq);
> > -		return ddata->irq;
> > +	if (ddata->irq <= 0) {
> > +		ret = ddata->irq ? ddata->irq : -EINVAL;
> > +		dev_err(dev, "Failed to get main IRQ: %d\n", ret);
> > +		return ret;
> 
> Since of_irq_get() can return -EPROBE_DEFER, we should use
> dev_err_probe() here.

ACK, I'll do that for v2.

Thanks,

-- 
Romain Gantois, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
