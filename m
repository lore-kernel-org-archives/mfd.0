Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943020;
	b=Q4WQKQJT1Rc53atFjJGSfmuHoKYiQsPVl6xjVz6Z93veNVR9VNIntwIIxu0YIos31UP3
	 T55WvUsPYQ6ksvG0r6PerprOV8jIaAHPIr3hf+oV5BCPykr+IBB0avjpkMhx74F+5im8e
	 oDMC4JKczw6mjRQRUKCF0WAnyjbh5n7CxWRuzpyh4Nu++YeUcW13Y05vqeEzKqJItNWh6
	 QgRbnDw/QDlh0cEbrvzy8zcOKvC9SnhVARP5XU/unV7GwneLyUAw2udJ0s8c8953MMAKi
	 sosa8SRU6/sK5HYpxZ/AX1q+4G2PP7FnQ7uQeq0maplG3ekAihYcVLqNIXlQnbAoZMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F3DXkzEadrR9zIJBqdXZv7tWi0ocWoRSLZRJ2HH14v0=;
	b=k2Jeunj5y+9PeRE99TUvFwGsWRI9sL+Sa6XJD7EOfjKlH6GIg4CdZBzZWf9YIKXiT6FT
	 gDbS8CUz5Q/r75i0F1poPPErq7Oihapdhhx83vZ1i4KvyridcDkn1X0rlXkWBcEANwaD4
	 zrpaiDJJLoFEPGHby8Ifg7DZJIC3j56A37SL+xwQHER1nM7aBFf5ygX5hGRHdUpUjD8MF
	 V3RUGaJdkN3kOzGiiudbyJEbJeTmpfI1EVlZlvLhK7y1oENfohjsoUYZ4ZCZXbhsG5YBH
	 /cjvWPxIBkNNAdACg2zO0cOahd7PaJq6y5zX7NbNGAXLyS8ZIrROiGQEGJOVj/xnQ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMWbJNSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EC7606A31A
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 12:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMWbJNSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890AD1F000D9;
	Tue, 22 Dec 2026 12:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943019;
	bh=F3DXkzEadrR9zIJBqdXZv7tWi0ocWoRSLZRJ2HH14v0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YMWbJNStWxnBC3N+emIZZ8USnFD5lim5gLxZG3bmh0wUp2YJG5++3BxMdBa7G4Wlq
	 Ca7VeyZD7Hi7OimVKSDyMyTIqVW1j/13pDoDJ8fT3wmoW4N7j7Uu2sN9SVxqi4BYCC
	 N9BAS7Qaf2X0703BB+8UvRbDvQalBifMZhRK3q41DbI5CBE2WCkAJP5pz7H0mp1T4F
	 R99eXlGyq2OUiNPDwVdn5zzNtqouJd4FKfUxtgnVf9Z8Xs1OibRBaqfwGJGc7v/Mtp
	 o/lkOYBZBPoIGS9kaXEpJr2U1tw+HeIg3lnJf1EhbvK01oj4HvWY/eYGUdLR2mu7mq
	 H3Wp2uSF3R9RA==
Message-ID: <sashiko-outbox-284272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] mfd: Release PMIC IRQ domains on teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
References: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Tue, 22 Dec 2026 12:36:59 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("mfd: 88pm860x: Release the PM8607 IRQ domain on removal"): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122519.1097=
131-1-liguangshuo@mail.sdu.edu.cn
