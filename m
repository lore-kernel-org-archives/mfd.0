Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620774;
	b=b9TfmNNzse7ua76N4N6kgozavDVjCRldl7XrVD7gTF3Ze+k//IL/KjY0gx2HQuFa5uvj
	 UypSUgoMaHOcUWAemjHs9p59SC5/SpHJSRj4F+kwx9PWqDgm2QBYgya5OG4FPsakyduFE
	 LKeYObIeBprsZUbRFE2Me277ZCIlti59vEMo8upIowlSIJfdvwrLWJ4DTHZFzPFpf+eYj
	 bJvPh4fjLW5taTzqF3kffnXShbeEtYgEmAzoFuk+QKkEvAl9ajAQXY3I1DMWpShx+bwWu
	 hTC7EQEkc93qJYqP8/y+rTS7yhBbNwEUbfgTJISMi7bMcSbexYICOnFcDTJedza5XDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bKTvv2mos24lJwtg8HVS744gwyuSYudoKEi9iYtZw1Q=;
	b=qxshsu9Qd0vZGLEGnVYwbMjV1BwsCxQhHqoFjYm/+jQIDCYxsko8ub2aoK0tNlHn4pW2
	 aq/KY379NdmvwxR7XaSfue+9LEZiVmdJvG5NECKSCsbUMXPvUHos2IWH6ZMPnoZ52kIGW
	 P9W+8+L79X/PPBmD4kD6BtWKPC/itK1NJtL1vXddkW+q7pvbZDxbNCY7D4mfqT2o0S5ZG
	 Pqw+l9ksMDR5Q52/QwmA60187U6msC50tot4nV8M0ncYfPvnyoyXd5gec5qx51DJQ/vKN
	 rojWck9d4fLnWPHoAiusliDF4Qsk/w6g5p+p4YwLYx9HN01HEKNn694KD/cn3E6wl2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyO2cNbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2463F606A31F
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyO2cNbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97CAA1F000DA;
	Wed, 30 Dec 2026 08:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620773;
	bh=bKTvv2mos24lJwtg8HVS744gwyuSYudoKEi9iYtZw1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kyO2cNbDvBwY/mwdDGnRmP0z+IAnf+FZ2RGvUqmXAV6vwUDxZ/fTB9zLsku4ma7mZ
	 Eox3x8NC/R/+qYDf8ufM7LX9NOtyB3DKsMSy6UHKX+MTiZE5BKr+Nd6SMQ0zCL4XSe
	 YTvSQplMywdxBJUDPKQXvFRAHoCfu+VuDl1OkX9G5luP1N0nIZMDrlPYaQ5sSPENXm
	 KyIByozuHBiGkEAiiTnYKA0LOm18ImJVLPVaahkDPj8eDA41oqErZLkEp4Wroz0r9g
	 6LNRclHVhLJhE7Q5EY0cV3mXhclrLSdcwThALDg80TauTg0DPRKV1hPX+iwupiQMOE
	 Kzud18VO71GcQ==
Message-ID: <sashiko-outbox-292527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Inkinen" <erik.inkinen@erikinkinen.fi>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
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
Date: Wed, 30 Dec 2026 08:52:53 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798619643.gi=
t.erik.inkinen@erikinkinen.fi
