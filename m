Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346055;
	b=wyl6blgSNBivoWkrAubhmC8BqFte/JyPMg44rBWbdexUm1AmQ+3DBiEn3jic0ZWOSnFW
	 p+nfBkNq0+KQe8+IlmfzTOU2el/7b7xHD37H/C8sk/uE6G65br2C6jANNluN6fK57CV3u
	 BAz6ycsPwSGNzJSRugVOXrU4iV4J4GRfMVR0oqx1JXDwoKiySElAuwq+aZM5/G1wtkVa7
	 rZST0Sq/vqhBcwRhBSTNFum/Sd6Cfr2x0ZTuU9I3OktislKwvyIRiHE6+HM4+AIhY5XcY
	 xzEqx8VcQq8GA3Blr+gm3QJtjILfkiT/J3PTnWYBlRjw38+ayCY7fRUFSX3sIPb10qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w45YRO0DvoIrOuwmR0pf46cA07loOXwPxcCcqCvB87M=;
	b=TFbiM4wDsJoS6kEuPI+MB20FmX2bSpDi1muRyO39Ch4tF2LqaO4zm1Hu6oJwN3gJ3DCn
	 WV+xb5vQqydh2TuLgunLa0atmqU4w00ZPkfiYAEEcrh9JVUzi2Sn7VfTgh4CfHKC2wEwV
	 g/MsGpJ6ZOxsv1gTd+KQ/Dmpfwx0T0qpfEz5AxQWwMI3rmHp2cJq4j06WCF11UIz18h64
	 n+gUH4V7wjWlZVq8MLR7H57FkTA0PyM7GH9IpdnQv1U7YmZX4sHq4VId69xwEq2rYlxbj
	 SAyD6gVQBv/JE6U2YwsV/F/4i0YK7P8HB/Vaf0u3Ew7tqgs++pITXZ2gkykT4Oqv69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwAkM96v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3167C606A31D
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwAkM96v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C661F00936;
	Tue, 15 Dec 2026 14:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346054;
	bh=w45YRO0DvoIrOuwmR0pf46cA07loOXwPxcCcqCvB87M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwAkM96v2fqqVcKIoB6NZRdvzkHkAlvfmHPs8iNfPWFlmZInucEukFGjKUJ2mhcyM
	 PdxYowc2COIR/BtUi7dGzbXoff8Yzuhbr/nCXNvNbrRWka/SoZAJI1Bxar1wK9tGCC
	 EMDnCbKrGFoVSIM1LBEqwPvNsZv9P0Vb16w6xAD6odDTkTt4+m3lq64xjfMc9evWPA
	 rYvB83UBVFs44P4THWbg1e7qEY8T4p211vPDIi98uhuKYCPDCliaXE63cyAEdzTdI2
	 ozHke4IDOEYIgrj+cdrDIm28aE06oFnR2RUKjiHS5uD0n/xTNQiXfq7qCVEz/RoTk7
	 +uaKeJNsGLzuQ==
Message-ID: <sashiko-outbox-270874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/7] mfd: qcom-pm8008: Add support for PM8010 over
 I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kamal Wadhwa" <kamal.wadhwa@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 14:47:34 +0000

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-pm8010_i2c=
_support-v8-0-bcc15d4e5c75@oss.qualcomm.com
