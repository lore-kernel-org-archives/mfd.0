Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895226;
	b=AFK1SXmBPBqWNdAgB4sGNGlCyycdkKDLLe6BFNk0T283ydxHv+uIm/NqgAfKTi8DZqCv
	 EsLLttG2f5V5JCYaO1L/3IKu3Iu8ryILvxVrilgzGyFKdNZWfq6mSko2i40MjNM4twOy7
	 bG4bxZUjrAAfwxTxCV9UN0HQK70A3RUcOjMEmlUzQUaP5ch8h3pLyo5TwT67I0Sm1XVNT
	 7dM6KHRkjDYj9snFCDnfHplG+6mQk+mjOwR2Tn9j+zPiyK3TWm2ndr/Wl8FpRHqBNKKZ/
	 cXKRBslPbnF2/n06oaeRcwPzLc7mXzNjFQ4C/F4oYwM3sSFt7oU8ToP7zSd6LLuexEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=94JSZBLejwTYUdS7PcZyLYqy2bdpvMGeI0NO7HL8Xqc=;
	b=ZrU9opvrPi365QPLGAomHzvvAsHtykYSWfOiy4L6vF6slWXZnlbbDp4vTHO5AYTptfXq
	 7h0A48YBg+4Y84xosagiB2FIKJficgCohUxoyf5ohjZv8gEwonESLcHQeER6CPF0za2hg
	 7sgoWRt2zg8cz9oe/12m+S7hkONTo9eh2GYYVnOOvMMtiP3g333t622A4ACTaNyMuKM+i
	 ltdj3WlAaqm+pqbN8w7SIcpWJzJt5O2UN4cJIOux0Frfm20HOVoRJ4ds/BxEk/KXfgpZv
	 rxwGH9chVVxKsUC1MUjD2XqwKfjYRMwQ5EY0egjpL72Drx4IU++SiNl/wN5dwvRLsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6Z2AtL4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC63606A327
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6Z2AtL4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1064B1F00A1C;
	Thu, 10 Dec 2026 09:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895226;
	bh=94JSZBLejwTYUdS7PcZyLYqy2bdpvMGeI0NO7HL8Xqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k6Z2AtL4CWJ9w445RGMwoCc4I5X4id6i8gXE9QFVfPstPds+jvcUQ/OcRgGF+hfmS
	 ra/s/HVXPvCWMxfjj0fqPhs11m4hTKzS9uFro72oFVPjPOUvHrmdmcQ2OaBZ86MMnD
	 uVN6sfu3/wpFPxBXzueED1IaLj+BkjqjfnlBfStYaLGPu4M306n2AzYVqTqP/YjmEA
	 N34/uhFTI/LN63xGV1eoYJ9EvcboOdo3KmkDkhToiTanIMzXGhdxNQQ0vqsdiUx69E
	 7Uy9z/uEs2MzGVWjWCw3lu0bOhDS3dbMRm3v3ri2db1cU9mJqZJH3zP+d2bvX0rNKS
	 KLYLLq4OgEE3Q==
Message-ID: <sashiko-outbox-260677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 10/13] mfd: nct6694: Extract core device management
 into a separate module
Reply-To: sashiko-reviews@lists.linux.dev
To: a0282524688@gmail.com
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261210091813.2572606-11-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-11-a0282524688@gmail.com>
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
Date: Thu, 10 Dec 2026 09:33:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: nct6694: commit message contradicts diff on IRQ domain
  order and errno
--

commit 8083beb0691d7d143d440ea605558e850ed671ee
Author: Ming Yu <a0282524688@gmail.com>

mfd: nct6694: Extract core device management into a separate module

This commit moves the transport-independent IRQ domain and IDA management
from drivers/mfd/nct6694-usb.c into a new drivers/mfd/nct6694-core.c
module, exporting nct6694_device_init() and nct6694_device_exit().

> The USB driver now creates the IRQ domain before submitting the
> interrupt URB, and kills the URB before the domain is removed.
>
> No functional change.

[Severity: Low]
Are these two claims in the commit message accurate?

Before this patch, nct6694_usb_probe() already created ddata->domain via
irq_domain_create_simple() before calling usb_submit_urb(), and both the
probe error path and nct6694_usb_disconnect() already called
usb_kill_urb() before irq_domain_remove().

Also, nct6694_device_init() now returns -ENOMEM when
irq_domain_create_simple() fails instead of the previous -ENODEV from
nct6694_usb_probe(), so this is not strictly a no-functional-change
refactoring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091813.2572=
606-2-a0282524688@gmail.com?part=3D10
