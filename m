Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350500;
	b=D/aN8E0wEvvgIIug8zZsNgFmaawXpTU541Q1x7ci0ocBEqMT+4kHSxOwr8XWnGkBNEiZ
	 NhAYd1p5ePd/KXQgcn6U815I7cgURP9uaNmfBnB4PfnNIOFNMtVW/TQ6uyUKg8oAjItmQ
	 2OtTJPH+N83T4jRtKKWW1Jlz7X+d6xUGp0LHJZKMcYndi6/kUCL1ISOlJvKQY2UQEWsX7
	 hjBtVCq0GY166OWli2ys/Qm4HJr2Yq3uir70vfVlX1ZygtNi5ilDwJPB+Cn7xQmOxNrBk
	 mf+x9qTuwa1xopbt1EzYDAWCjMHaZbyAzUf4z6xdkTKnpWtVzMZwRiNVjRgBMwa2/Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=99LZzX/IG0O0Knpl4ErR9rUbNEqBLPdXlfJFqaR/+9Q=;
	b=JeqF3jQjzPUstcdCb5e4oi+Qu9Ss/eekMu1lnRRCUIClBOobYmCzCQH8yNhTdwT9hBTA
	 sGABOAw1OThDeMH10CyaJ0uYi0AvKCx+FMF3cfc4k8CbNOtivVEgMpwK0s9FnjpUJD0wH
	 8tV4qDxjfCMjCtYYo0yuIU39tm+vx0EJFBpbdhU0L132LST0uRLwbBWeO+rc0IeOfURs6
	 s78g/aX1LP6vDyrQAMqfevVb1cmjJAppG3ddKWfMlOtvKRMmzQvwI2iikk8VEX6kUoD8C
	 qsDgaCxoGbqLgyX2wnsemRYUBEyRdMHkftDjv4MGcYYBFUjdZn4NJDGa1ewTmgHWydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJ6kD0q8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EFB606A331
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 16:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJ6kD0q8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DA71F01564;
	Tue, 15 Dec 2026 16:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350499;
	bh=99LZzX/IG0O0Knpl4ErR9rUbNEqBLPdXlfJFqaR/+9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bJ6kD0q8xjCffElgnxl4qgksYNXaWoYkaYgkE5xwqgxxOLnDhE7dOTGO5XACyYRGO
	 Qk7gO2hYfN+nkeou1TEU53HUaxowxAugRYJQ/TvomLS0iMG4JeIus25IQtpLSS7Itf
	 p7/Tz5NmiOaJWHLoxGVvwhYHfaZlK7jChVKMh/yXUghEt/Ch5LqYtb6SUBWMMVw/Bb
	 2sk0wTpxEYKDAMFBNyvUIBGLWbMNIFWtCuKXeIsgyC8H+r6IbwYjVRwXPeXVHXjvbD
	 gJC0ekn5juzRnb2j91uZ4ANWeKciYXVs0KlCNgrpd0reJz5qFfUDa8ialj51xxa4vU
	 nPK00o+WhcpcA==
Message-ID: <sashiko-outbox-271034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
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
Date: Tue, 15 Dec 2026 16:01:39 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1-6 and 8-11: no issues found.
- Patch 7 ("iio: adc: add Samsung S2MPG10/S2MPG11 power meter"): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-s2mpg1x-od=
pm-v1-0-4e28d6b77caf@linaro.org
