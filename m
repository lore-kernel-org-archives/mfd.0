Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978084;
	b=xx16n0lXCzcj8umw857u3RpbV8z6vcqxLdf5h9+xC3UPNSYysxtqjdNfFAwqvkEvN3zw
	 KGkDlCSDuC0o5ApKkLPINFRpfCp2ZNEEaEQBCQU8+8h0moLJ4laC3Px+gq9gxWeJ9j/Iu
	 rkP+LzlhPVrMhdSHFASrHSF+ZhzMgLNYcKksu4xUR4TgeAVSZqOjkgXoZ1DJAelbx5N7c
	 uBpm6Z7RPT4FEqx5c+AEZYGXEUH7mUhKTbyQ6B67LYVk9PLvkM5l8i6/eUbtu9BsBIsZ4
	 rwN5xoOhjX7mMPSOCjkK0xbzbMaaE5ydO/GwiPRnAsKGxJD7HP5UjokAqZmOwMBNosA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=B5xQO/2nCwlIQUldxKRWZkq0Dc0xqP7kvOK5S2YNg/E=;
	b=VtKfjau00QIN8D0HPzGKHAS7ixQyvl3fbpC9mXIqd/PwmkuCuqu7KySY2To/2zNYEbm7
	 iUO5Dq9xRdq9zF2WfejAW/DbqMQVrkGQpBD2w86NoUML7sKRo+/ZvGEo8z5Ysxm1C/6/k
	 DM27kTP/9/rIRWooNmSYfHVkmtiMfsIErdQwK0z4pVIQhZRUEhRmGZG4R6Andr8SVpqAX
	 1CMyUnTeySYiTaoHjMKzVhouJryeFIzT0nsZntXXUr0njSh9gOt1hOAm/zYAHi84CISXC
	 A8Dz1JSIbUBmf3HhADP4hKYp8xYGSKZ6tOcx9MxBLZYkj4NkISO6FbJ4yO1a3jpZdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wm1971uB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD4C606A31C
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 18:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wm1971uB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08C1D1F00896;
	Sun, 29 Nov 2026 18:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978084;
	bh=B5xQO/2nCwlIQUldxKRWZkq0Dc0xqP7kvOK5S2YNg/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wm1971uBXOGv9j1FhLGvnqOVPg74pCgJBDClRMWvuI/GQwkswTBPVnaXxJ3t9sx7n
	 ViwzQj4pzG/g56+XYrYq9Q4W96R+kehE5aKhJp0bvTbp8gaLVR6PdcdK0/D9q8FYuD
	 t1Nc2CkMJGPOZHFt7kK6JiqONFTwfVuO0zKbDsaexmKa2rP/jCePh2BV5iA5sFlZ1w
	 61JXJ2ALa8TLoZUnTgUTJoceKJzZaDlP7DuTZL4ExPL54l+KggqZcf0sW1F3pKcWIJ
	 HVROnO7rltfdsmlQkz6bF10Q4yN/YvSdSLO/TLIrO2YqfOGsN/ZtGeS+fPDWtZT37h
	 W2gnIcC1G0Hcw==
Message-ID: <sashiko-outbox-239919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/3] mfd: asus-transformer-ec: Adjust TF701T and fix
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261129184454.183355-1-clamor95@gmail.com>
References: <20261129184454.183355-1-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 18:48:03 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129184454.1833=
55-1-clamor95@gmail.com
