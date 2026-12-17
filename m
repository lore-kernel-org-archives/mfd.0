Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547685;
	b=sD6JY1dSFIMNCdBDaYJHxyIn9CydI6u277mJRzMb0XZ5djtAFyLpRDFir+HoPeH3qj+R
	 FPbIE/xpVu0yLjD5g5lHuDbVLHVI9/u3J+FUbfAYGfkZoz6WyynrulriFh09Yo8W67x3R
	 eVmc1d2sB6qVSaShehL8SWaSmFBBKKhDgfTuy9vD1MWhedeNXQCEPEUErKMuC/Z/cMzEc
	 ku1nB05xm5U+NXYPNyXSPh8n2XA0L5RParF29SegfOiYM+6nSx/lNPMvlikFKuQXRDDj2
	 Tmh2+J9bYAI2QbfhUae9O4u4oIw9zbx9uNEmeFCXdrA4eCvzkjtFZ1p/NAcE7w++XBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RVHUnwyhC7zwlYep4X1413hRy4OIvlnx02SwlFip2nI=;
	b=Q6nOh7g4VCzPsuzfWG93VE21NvQ3iHowCIm+omOR7fuIeXEnYisihwckZUHrR2So9G0M
	 K6HNRVbO9+0z/+ucUFYxUpzpsHvRwOmlsJrdaDQb6jKNgh3dpLIVfHgotT7RohJ9W6P/S
	 Pf8pYQ0Cq45Yn7qQYz+JH01elhbYEwLkBnykgYD1UFbOMe+vOxHTWzZboRjkbyXs8hji1
	 HADdk6+k/ySpwzIZI/7IA0O9Xco0+RlaSTord7cVDtmgvI8ygo8DpgvrQQjjZ+9Ld2D/A
	 AklCSAMo4GOlwq4qnRzEyXUDwGD+tFhS5pCuoy3jZQj3MA6acRAuh+K6DDuIzAibTBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ro9S6If6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4EA606A32D
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ro9S6If6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A081F000DA;
	Thu, 17 Dec 2026 22:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547685;
	bh=RVHUnwyhC7zwlYep4X1413hRy4OIvlnx02SwlFip2nI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ro9S6If6JbJUg1zy2BWbKTwmM3hfBV+FE2+mwnGNUooWWUDhEupPeXpQe+cOEF252
	 PLVacmKimT7UB3tF/1s0H6WJPVIVWxA0Z6pRMFw+amW3w95Ix0bJwaObmowcKk+yIS
	 XoG6EhAm4DL51w4mXKaZ/LjB4a+IXHMJJaWHSpweMrLzbYQj4tu1Qxudpx61AxjobE
	 OS6844uEAvTAbf6otYrQQfI59xa8/BDeLjrftdtak+vqA7+vf4Nru1RJjw10gWES41
	 KfqJ02i1gWOKyA/dP5Pu7Q1lllVhdXQYhndCqF4rim2dK/RpLz78oRpIx0meRqwA98
	 JZVm5PfloswoA==
Message-ID: <sashiko-outbox-276349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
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
Date: Thu, 17 Dec 2026 22:48:04 +0000

Sashiko has finished reviewing this 18-patch series:

- Patches 1-6, 10, 13, and 15-18: no issues found.
- Patch 7 ("iio: adc: s2mpg10-meter: add external shunt channels"): 1
  potential issue (1 Medium)
- Patch 8 ("iio: adc: s2mpg10-meter: apply DSM offset trim worka..."): 1
  potential issue (1 Medium)
- Patch 9 ("iio: adc: s2mpg10-meter: add sampling frequency control"): 1
  potential issue (1 Low)
- Patch 11 ("iio: adc: s2mpg10-meter: add accumulated energy chan..."):
  1 potential issue (1 High)
- Patch 12 ("iio: adc: s2mpg10-meter: add suspend and resume support"):
  2 potential issues (2 High)
- Patch 14 ("iio: adc: s2mpg10-meter: add S2MPG11 support"): 2 potential
  issues (2 High)

Detailed reviews have been sent as separate replies to patches 7-9, 11,
12, and 14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-s2mpg1x-od=
pm-v2-0-662d53412758@linaro.org
