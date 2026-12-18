Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613298;
	b=KuoNRTd6TZnYrzyzr1lUX8dltjCKazoVbPbnUmTZjRDh1kf5pPFhRRar8K4W4wU0isho
	 it1AHB+t/Ak1gkJ8YAT3dBwxISiBIOR3Jevkxx94SgAqeFVeub3BFSGuwRZbHVw8lFeBC
	 rfv4miw61hVYbqVm+FHRL2opNoORvx2A/DJhmAL6yt2NqPQ+oghmPJIsUgfRoK1h5SZzw
	 Efw9tNEAhCjez6lSMlJ0hmeQN0rEw7yoA9Wh3ks+UIW8tbvOc1Fw0l2cxuriB7cbX4Lg6
	 lt4uNTvbNhNopgbMPiG2rJVuvLWckKv7tpiW3KsN4hrNHe2dMrv5X1X64YrAiVwfOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fLOyqTRkaYPKLhoFgNnpnNZMbfrGlLC7mcJkjo1Z0RE=;
	b=A31sKo3w9VMYwO31vnexNfB9p+2Dvf9XYGoj89Nis8oGS1vrkeB3Ep+4cbVKpKDqKRki
	 Zuanx4eHeMPXwIQumqVRcoPkT6zfCJDOVVOP70ztQNQl6myq07oQ36dLPmdGPdtcj2a4X
	 F6oJuVQVGau7pnUjYA6DcQoZgYcEDgwH59d8IcxMwY2kVcn0c/iRP03ZdwP3Dl508XaLV
	 v681t/cEQiZuXI67DW4wZjivSRYspekFrfVXdj1Z849uBLiXQ1urMyB8cVNmPJB+1PtLq
	 QMfCyBCtbocuNyQryhM9Eo4z4WyMHfXY6ep4QchmSlHXbitpI34mnwuVlPGfjdxq/pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ld/FSTqq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F108606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 17:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ld/FSTqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB3A1F000DB;
	Fri, 18 Dec 2026 17:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613298;
	bh=fLOyqTRkaYPKLhoFgNnpnNZMbfrGlLC7mcJkjo1Z0RE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ld/FSTqqTFvTMPR7ybJ9oWMtKGlQR11EtKxetDHWSn0bZGRQsyf1ViugHo5EV537v
	 Z1vp4j6mAdGcaaopLERZjD/YZmdG5v8NvXyAGQK1uN4GvjZsQCmpfZn8cNuu/lnnQy
	 aI6iRT2M/b7lt8pm8fSxBD/i7yVPo/B8ik7VHFpkwwa2nlSdtaSmto2/AnZLZ5cCr1
	 8DN9fh5oQoBwEFl9ilO+hlLNYn+7m0pbpWjGXHNhiiV6KXgnl77uicNei3vx7iwYya
	 QSdkgsxlzfGV5FaQAecENObLY/TvIUIYh632SpvOMzevozI7cBduP4qW6skJ3V9Nbv
	 fOaWurJu++GjA==
Message-ID: <sashiko-outbox-278245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] Pixelworks PX8618 bridge support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
Date: Fri, 18 Dec 2026 17:01:37 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("arm64: dts: qcom: pmk8350: Add clkdiv node"): 1 potential
  issue (1 Low)
- Patch 5 ("drm/bridge: Add Pixelworks PX8618 bridge driver"): 6
  potential issues (1 High, 3 Medium, 2 Low)
- Patch 6 ("arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelwor..."): 1
  potential issue (1 High)
- Patch 7 ("arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelwo..."): 2
  potential issues (1 High, 1 Medium)
- Patch 8 ("arm64: defconfig: Enable Pixelworks PX8618 DRM bridge"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and
5-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-px8618-v1-=
0-ec6569ea3b1c@fairphone.com
