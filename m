Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527466;
	b=rPkVnuohazguZzp7v7vkq1670iGmJuZ1p3AkPIkkE5gcPi8InrSgeJ95uMzWrvHYapni
	 VgK4B3R3ggoXnYG9HWNuQSEyAcnu/g5BUvw2rCtCGacdkXXlT9Be0erHOjAijzUQvnNUP
	 VdxDSjwuYU1jTamN1kYWLsLZCx0TAMqvzfZdgjxO8q06wWAfvb3DAJkw6mUHw3fDFtMX2
	 gwefVgZaRmnX68myYlFvT5zSbYCiekGIgmTTyjlq6TT61KcIpxkajs4Wal2i5IJrSJXIK
	 bkbOJfCBzMlc5J0g8ZTgUu3yDeotVGVf90amAMuCD9pU2U9uECIB7a63X7iKSfUBgcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zWEjppSF/Gb+TPWu2kwGSJnNkc5fCDQdcWP2bqGqxT8=;
	b=uSUfAhv6UnO5rozK3N32fpTyICYUYtRcX1JwQVoM9EBpdPVeiGPi/glYGHYeHlVKY8iT
	 p7ygoL698QR44dCal0RX+CwF8T++CQ2b0VqxY68WWTqMfxT8i49vcVkH5RnRf7/ek95je
	 sBJBCrMRz3RacwpRJ8HTK8Owo+q/fDc+lAX4wYiJTwms+WxQC6aycZh8skMBCb7MsETV+
	 ru4LYgNHJvWv86pC4cONvrWYKRzanu+JJrFUJkM5EfWgNZdMKNvY4cLTFq7bMJSYUjaRc
	 oUxew+HC4VwBcO+aBe+3PfecMRWfHquOByIgf7oc8MdFb1djXNPifpQN7kq4Z3Uk+iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhK4Pj6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88409606A31F
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 03:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhK4Pj6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E322F1F0092B;
	Sun,  6 Dec 2026 03:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796527466;
	bh=zWEjppSF/Gb+TPWu2kwGSJnNkc5fCDQdcWP2bqGqxT8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fhK4Pj6pZ0rj6uuDs4GhCRP4jPo798YrcnI1WcVhVF3qikllx+QC6d70V5Q4SZw5Z
	 dWZ5oqUXJmquktfmy+QC+bgNrKlKINFS7czuV9sDarqQBWjwOb+vWHmedVAgUYHrGP
	 svSqvRWIbsBJwTg12VUWbAPiAgv3KOGqbgbDgvy0mYsl3/Fk61woZWL7MCMmF6AdGI
	 AoF9Fd0xiIWfbz/pVBdhArP+QQOxW3Iw/3hbQKNl5RNwWVU6hvQzgfPlY6qWaV89wH
	 i7M15agVEThRIhfUXK6OjmtiVnvUQryKZsF1ZGH46YLNGsztcMVZ9Ew8ra7fwpd32q
	 4HEsoehvVe5Qw==
Message-ID: <sashiko-outbox-252123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/9] Add the remaining AXP192 PMIC support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TW9sbsOhciBNw6F0w6k=?= <matemolnar88@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 03:24:25 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 9-patch series:

- Patches 1, 2, and 6: no issues found.
- Patch 3 ("regulator: axp20x: Add support for AXP192"): 2 potential
  issues (1 High, 1 Medium)
- Patch 4 ("power: axp20x_battery: Add constant charge current t..."): 1
  potential issue (1 Medium)
- Patch 5 ("power: axp20x_battery: Support battery status withou..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 7 ("power: axp20x_battery: Estimate AXP192 capacity from..."): 5
  potential issues (1 Medium, 4 Low)
- Patch 8 ("Input: axp20x-pek: Add AXP192 support"): 1 potential issue
  (1 Medium)
- Patch 9 ("mfd: axp20x: Add the AXP192 power key cell"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3-5 and
7-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-axp192-v7-=
0-0200fc77da53@gmail.com
