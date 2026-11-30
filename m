Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049450;
	b=Up24KonJsoQDmjATA3r2yf5tavk0OgqeuBxY+uUaI7OV7+mvMjxoHkS6mh42r67trzu5
	 oImpqX2MSFpOqyNUKqXd008i28vGTVkEYsrQsVihfXJ5LSrwiY16IDdz9uan741xa9CHM
	 gBVGq8rm3QhYFv0Lwy2BDByIEOKoQJDQoJKBLNkDsoTkzQXhibF0C5jyWhR59Z9kucRBV
	 EpJFAGXiWrD0eHUmdrLqc5g7LpTlQCKRM2wirENwU/A5vozWwsv4i1twi1l04YGmZCwV6
	 6KqjByCem8lFFP8Zm4wLzDo5zJmjxLgRti6otQZSHtJzXGnu3/6lSDvfEki+5DeR9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PTt2du21BJMxQ7EV0KRFMGcwgExO6f+x+PJrykYXZMk=;
	b=mp1z0O1+o0wc1FcIPkd3oUGfz+R0hdnPIQUBUOE2W94za4Qiy5lwNcKoVmhklpG6cVXg
	 JaxcxhYrDCaWlQtICCJqWKHHhuzRKsOsPWY5psImIfoQGCxZORTL3N6yL8/VMe/atk0PS
	 5FUOT1fGBt68F7vsKo5/2hmHNMGFgfU5AKs4tx1YTO0v9iQ9SHnW4H6XAMNsYG9HFfUle
	 7ZTVnZazlewLEwZo14RiIqEtwM1QniQnFYFA0IjvmEjg5d+UT10yvoOE/oKmuHmAoA577
	 mb3sWvdsSftUJ1081O4UnmF/hLniXCydwLvUQ/JJN+OcutD3j0LtUg9Byfb1d0zrDJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFXUgqtm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3DE606A684
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 14:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFXUgqtm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7FF1F0089F;
	Mon, 30 Nov 2026 14:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049450;
	bh=PTt2du21BJMxQ7EV0KRFMGcwgExO6f+x+PJrykYXZMk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LFXUgqtmi1nAF/M63urbU5JLm5qRUAbbZKXhCow+hRE8qTdDGpNASrnQtaK2OxiCh
	 zIIrOGn1mzDc0s1WzX2T5QyUczMT+QC88Qq4p79x9rUw6mQAzTqX0G2BYjtFwJuxct
	 0i4s68ZhdnAtT75vTdFclFCWnd4AF+WzbjJCkCxkUy+Fw62GVmsUrpnFxhQ0tQeeG/
	 P+y+ntBuILJUW0AZr7848DaILj3auy/IHI7WewMjPXIhxQJRbU4tp8YXv9Dy8hQskx
	 EjdGaZTbMvpY30vlkJEIspDPnqkt9OscDV8Pc3MLT2YD08XFp6PEHYHptkMIPbChrL
	 Y4HoxiiIWgxNQ==
Message-ID: <sashiko-outbox-241409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/11] Congatec Board Controller: Add storage devices
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFJpY2hhcmQgKGNvbmdhdGVjIEdtYkgp?= <thomas.richard@bootlin.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:37:29 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 11-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-cgbc-i2c-s=
torage-devices-support-v8-0-83734a668a98@bootlin.com
