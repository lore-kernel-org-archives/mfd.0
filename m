Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705722;
	b=JBXbj3mjP/GqFNTgTixfZ1jsshLxDQmSbKReNYjYgWDzPFJMmmviIZwHeNhU3OOoEDzI
	 LWr5B0CswZ2Whqv5jzSG/NBfIwnXDXsVzPWv6V9gUxQCQ7P05Qi/acmP5mfixLB1Xjgpm
	 B4c5VDjVyr8CsgMlwpT0mY0d8U3uOVHxPxgIQxnXzeDC7wUw6u5gNfMCuNONR4jX9rYiG
	 Ypy+aX7n1HqV32GbR0XycK4S+74iRn2vQ2+4TtdCVSB2Z6Py0O60+OttFsg1k3UMapMbW
	 10hpWTKxwWpsix8w9/R5VlEmrU2LGibzv049kcoc4akoRnEs9LTNEWtLgoDJTi+4PVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6G04YRyQGi1fCVxtmjIPZeGu37fqt2917pIUAcnM5+A=;
	b=O+3gdZWN+WXZHKLDLJdlQcOZkxtAGJUpK+KU2eeWD/8ZkAuTrWLW4hn0lF6zKVNMpJuu
	 LrBkHFdfqwVGWJ4xvypivIEDOFm/qJeRPLO/0TgTspwZ967XzjUVk6zs7YQ49P5bNkDTl
	 RgiFOweRCm2YebNtfzrA6Boe7MdO5b1M66tEE5X77H6lHT0PahxV9qdjkBBmT/sGwORs3
	 mkOWDZ/BPiltkZYTuDlyP8dPWFSR8/2unJWvN1sd0Fnsw6u6C20bjwXGkOl5kvDVpE9i4
	 UssHGWh79O+7JsDwHmwJR2THTD2LpsvUTz1DrLxWJD2K3Zx8SZrWe+p1qZImR428CFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/WMxzJW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13452606A688
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 08:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/WMxzJW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C543B1F000DB;
	Thu, 31 Dec 2026 08:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705721;
	bh=6G04YRyQGi1fCVxtmjIPZeGu37fqt2917pIUAcnM5+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y/WMxzJWxRLcWwEHEZ/xyyIbRTnzO7lkU9e0Hf++2bFb6ovbKLKJcWhSg+qVcaenl
	 ypu9x1HxkOp/CvI46VxnklaQw1eXsw8QZ7HZC2vW6HaU9DqWiXZPfu1avQVPwJeUxS
	 V+ZRjt7366Sa5Zp9x/Z/vB8p24cSPdjTxPuA661iA9F5aCY8uYvIfWbM8fqCZA/cdE
	 HRnJMND8vMyVqwrnu5qOBukmkkHS3X6gFwqaWMDZ0GD1l9IGqxrclmPFS5HkZptCc4
	 lCVe8aoAOGGX7oV84GuOtdtOsx/iE1Bo5SGGx/cPJweJqAGt4mRjISNDQaAHmLpLLH
	 5fMv2RVhcOSeQ==
Message-ID: <sashiko-outbox-293723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/8] Pixelworks PX8618 bridge support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
Date: Thu, 31 Dec 2026 08:28:41 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1-4, 7, and 8: no issues found.
- Patch 5 ("drm/bridge: Add Pixelworks PX8618 bridge driver"): 2
  potential issues (2 Medium)
- Patch 6 ("arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelwor..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 5 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-px8618-v3-=
0-6d62359c07c0@fairphone.com
