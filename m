Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840960;
	b=38egh4RhfpAPKyCb085wZxYQzrXjy4UFuc2VGDIcKBf3eZIObnqqIr9pC7YdpA+zI+4R
	 OXYOzYVR4rNEXVZC7qI6C0MnzivlM7GT6O9OQaYArkwaioAc5D2BXfpA1nAzFgW2CrywL
	 ZHjp11ymvnUvuINJ4a9qCg4N7qqs3H4QX7Y1M5fM0pSZ64NzJgOg2fDlbSPoUCi5Di34+
	 Jt6QFJXeiNrEaYm9Ye+LVDX1CbHXzGoGLxcRhslNoy+cO2xoQy4hop7EEfH0ztyh1FtJA
	 ylymq/wsuGb5spQXItj4GKjNHUBcxOJzaw40BMZw8x1fH1PslL4tH3RYjhGznhwhz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qSSi1TQ5D2YPBGFfd5xh8QZ9xNMqqXD8FohxfeDdprE=;
	b=hoA1NDkBZ/7N1rHWEyYHMjz7r+I9wxhZDMBSsj8Z0L68KrRizSGzTHqGw4wFswPMaqiD
	 jLlg15G8VaJNscHngnPPgFcHyjZIIGHb+/nCPPvHMNS8U3CJHiycM8+BSio+owLNZ0/23
	 vhIYKC2++3+5brrB9lqKQXz5wxQ9kjAHUUYopkvzGxi9pCQ/Tp8CybHPgFFFGRN6/bSf+
	 YdSeabZO6k/uArEKp9kXxfUtxnotoeIn40Q+cN2TWTwis7J4wfb1O5DSiDE56sJSZoUjU
	 fJCAPvz2F4QJ7U+MKmYPR41wq2PP0oAt7WLVkIbVl1tXOZMgQfThUqW0xoBhzbrjD0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XiDA/zdM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEE0606A31D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiDA/zdM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF35E1F00936;
	Wed,  9 Dec 2026 18:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840960;
	bh=qSSi1TQ5D2YPBGFfd5xh8QZ9xNMqqXD8FohxfeDdprE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XiDA/zdMfL+oGT1/3kN5g3P1/RtezjJn5Ilpx/X7YvvyoCnt/lJUkruuuW45Onayx
	 xmC95bXkj5X2b2cqJCK6mVN+DdZO19LEPVMX4Ri0cV/+oeUy626ZenSvWQcLaN38YW
	 KXvJE+Q59LegTYBMkWaCiISeABosl1F8WtYZDRvIH0kY7cJZW2XsQXwUspLj95mITT
	 3ySHTxbWPE+0GPCoGwvTRknpG9d58syDqjlLQr9yGU1Y5DljDi4UyP3gJUio2BiOIQ
	 1YEqj31cb4oyYx7lyMTYRPp4ER4+OoZtZfalEZM2uCnZpzdyp67TIn4teBS9DHZnEa
	 TLPAJjZIJ7CqQ==
Message-ID: <sashiko-outbox-259366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] mfd: max8907: for Lee
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261209180645.22996-1-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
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
Date: Wed, 09 Dec 2026 18:29:19 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 2, and 6: no issues found.
- Patch 3 ("mfd: max8907: Convert to use device managed poweroff..."): 1
  potential issue (1 Medium)
- Patch 4 ("mfd: max8907: Add restart handler"): 2 potential issues (1
  High, 1 Medium)
- Patch 5 ("mfd: max8907: Add ADC client support"): 3 potential issues
  (3 Medium)

Detailed reviews have been sent as separate replies to patches 3-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209180645.2299=
6-1-clamor95@gmail.com
