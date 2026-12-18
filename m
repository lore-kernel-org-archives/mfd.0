Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578253;
	b=S4AQ9jlTubnXHT44zhZHvhZ/kkIsr9zFUFtNK1dlZPBoq0HQWY41shbSnovKnNUDhiOX
	 lRkhccE4crthE+jqqLeme5brh6SfiGBHiwd8wDEMz9Zm9yJ2CVRwP3oR14z6M8vbqEdi8
	 VPgyQ88ZyZ4sMHyF0tasFbV//QVsqHX1JhLJNH6fVDiPbOqbzq7kuYWxQFHZrjpoCwo0B
	 cXZeybvoGHh1UuUCe9etitNjRI+nfVMfPU58YZbiWiEm7GL9/6V5k1O0AQO8Nh2vPMqso
	 3BHCM9dihywbZRoxVbhfnqd2yFp6zKNkQboymEhmbVLYangWqbOffEuxgG/u8nnlR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u/7reqzF4jmt8h9TsVQYXkukCtdBH2pbVjWVUYLZDBY=;
	b=EZEjFy8f7MCeW9mbMfeCCtC/2YvhN39PO9qqAFdMPtfARII8EYg1J+HrsXlOuuj5pVvX
	 GX3Lqgv6p1fQobnbwwkkC8rzpSx9NM1CcuGprEyqBH8Q4xtTyEH9xHRHMTCrUIZBTJWof
	 GolgdmS3LLay37xpC4E+O+tp18N/GtWvca2iXo/am8xELADpCmkY+Enb27X8ZklDpSbha
	 iKdWJMcEdILuTmkoagEBnZGahckVxoz5t5jB9CGUyENA68aqx//YW2TYbb4tLrYDyfqFi
	 w/krhSIuZwqxTiUR1O+cbmoc9PP6oM285bnN+bTwUtUMSmAEHNU/I5JntX9HaRhVYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTigINui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EAC606A32F
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTigINui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84D6F1F000DA;
	Fri, 18 Dec 2026 07:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578253;
	bh=u/7reqzF4jmt8h9TsVQYXkukCtdBH2pbVjWVUYLZDBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kTigINuigm5CWXlf9hxdXl3Z6HAE4vNev+TFlRWDc9mdm4gkClRfFcbalgYZl9RZc
	 fLDBFCYkbw/LHrgzLqt/lyJduLI9fhJEdNCe4ja+i7PKS71nKKDSaK/lX+SWWY6v59
	 6+zd+tEb0/FOl0yrdgvJwmfm4POQ0JGJhtT+8cUybCT47pE70hEfhPzTIU0W2ncOW5
	 QbD4hWKMYWSA7X9EBZLIkWGvXdEfvUlzK5Q0YUDDEwrXtEvWmIyq9C7e+DWEj64izc
	 Hx34aDXhk0XHB9CScgyc4NKsDbxBWPWuikJUezhePOH1A5PR0bhUm2eKtB85EhDeOD
	 /dMW/HGi6bBzA==
Message-ID: <sashiko-outbox-276895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 00/11] Add support for NXP P3H2x4x I3C hub driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, mfd@lists.linux.dev
Cc: lee@kernel.org
In-Reply-To: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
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
Date: Fri, 18 Dec 2026 07:17:33 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1, 4, and 5: no issues found.
- Patch 2 ("i3c: master: Fix firmware node reference ownership"): 1
  potential issue (1 Low)
- Patch 3 ("i3c: master: Track device address slot ownership"): 1
  potential issue (1 Low)
- Patch 6 ("i3c: hub: Fix downstream address reservations on par..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 7 ("i3c: hub: Describe downstream ENTDAA devices to the..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 8 ("mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c hub and..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 9 ("regulator: p3h2x4x: Add driver for on-die regulators..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 10 ("i3c: hub: p3h2x4x: Add support for NXP P3H2x4x I3C h..."):
  10 potential issues (5 Medium, 5 Low)
- Patch 11 ("i3c: hub: p3h2x4x: Add SMBus slave mode support"): 12
  potential issues (1 High, 5 Medium, 6 Low)

Detailed reviews have been sent as separate replies to patches 2, 3, and
6-11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065004.3915=
317-1-lakshay.piplani@nxp.com
