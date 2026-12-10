Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922097;
	b=uZZHBdpGHmzsVa2ZtauNnc+i5SkbU3MZXto7PyjfzC+Ck2dIFJbJBQJ36CgrBbDbNfLr
	 6/EumdQwzJ9hoU3k3BFe8n5GnnYX94pG9PrIozDVkBJe8f9YofFMHtq4PBZ+CcCj8crwR
	 1tH1XkL/Q3igNUF1e9GB/H9Jfe6dRNw8jdVnzl2S5l7LoP/A30k3v2OGovszqo0gjfGIU
	 Wlt+8+G1bL19ZUIkHjjlMAfk0LPInocAoT5A5FPCNshDu23wO6ZmahG9lmqn0N4jKqSeA
	 Kdl1IkzCMPCfdyPHM0qaUdfJWezhL9+uKvNvRfa414oSue/jgPUzunSxIr7Yg1j2aWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tDimnblZLOh73+lqTq83fpWHw4WHSKx3RSA9EG+NyUI=;
	b=Sf+uqtXOIHwSfYNReBhe1nkdzESkTGTa9pB4KLvtvT0OyqQ6jwgwt7STsm/yUGJTDN+W
	 kWjVg3vHKJePgcLMe3qh6zorkePXpW/am7p/xHnVEb/y5lRgmMm2L2JlCgZ44Ylo0hK52
	 iJ09lJ6+uSB8s3b7yryA/DrA6DqukqN3ITKZhLGOVKQRMR7RmUFNhv1AFnZKsmpCEU5tp
	 A2MLoEah5Y91iHa1UfWBthc3MlJ6MUlBBAjtcX5W0NYz1KmYZmrqeRZ6mBMpRSD+VcX5d
	 nC4pMIDcxq7ozT1oQJ50th72ozfGjD9XInmaNHxdkYJAWt5JSJOy9XXDNtO4pWt+wYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPobVXYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A8C606A68A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 17:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPobVXYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A5261F00936;
	Thu, 10 Dec 2026 17:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922097;
	bh=tDimnblZLOh73+lqTq83fpWHw4WHSKx3RSA9EG+NyUI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KPobVXYV+sBkzUKhDldsJjIKcpWbcdOC/Csy/81Wx5Gb4x6jQKLU7cFDIs6ui+noJ
	 yt/x7UFjIXJClISJsTD0AnVtBhNpwcsMJH9m+Pew6+4XAYzPlUM3mzA+rntMDAJ88X
	 tRaP+RV48R24mEYB8L9XO+JILQxnmcJEP475EA83jhv1OC83+T8N3UwKp45cEYrhEi
	 b53mUKZFWnkwAYCgiEmQm7bLSXyrC9Il+OLUCbJ+0voboqv0oLyk4WnoXysG3LnbLy
	 XxqXezvF4byJ5d1Qbxc01gJnalwwVK1r9VFmFUtDxs9HRAlT0t5FZq8xWwtI8t4IwK
	 6jRI0AaOVQUOQ==
Message-ID: <sashiko-outbox-261699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] ASoC: madera, sm8250: SLIMbus streams for the
 CS47L35
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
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
Date: Thu, 10 Dec 2026 17:01:36 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-3 and 5-7: no issues found.
- Patch 4 ("ASoC: codecs: madera: Add SLIMbus streams for the CS..."): 2
  potential issues (1 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-madera-sli=
mbus-v2-0-dab7c9fbcab1@gmail.com
