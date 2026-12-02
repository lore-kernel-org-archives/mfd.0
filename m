Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221045;
	b=ns9/qPhpjxm7DrWhlqR6/X4wGNvhiOPFe+e5OBoR3VDcvYMTlBwhkR+N5/6Zpo9wSr9D
	 U8nC91+Fl9ej5cuDH8QBWooAsZnddb4FEGhMKA1RBVpDILBA/wABSxirwxf9iqGCQK6u6
	 mQyuvqL124EFLkg8kDCmUSH821R76cBPduwQrg6SV0dQdEvzoJuTp6E3mu1DDITJy/U42
	 sGE62vMQw1pSr5XmVYRYk+z4z0IcyqWkoC/rFtaOLN+ZeXWXT9dJW7Edo9lbxROan+Jww
	 NeSMK4kRrdoVDWFsE+syAqWZljB4NWR+4d7s6wYixKaPqtdvT2kQT1wkNlJs/VA4y4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221045;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MQ+XINZvsvH4NbEIn3cjD1YR6PcIgLU5vqiEV8PfY8Y=;
	b=PQA8sMzduLnf9x42J8JqCKxAhlKBuKWcsqUNbcTgTeWIhexOiFHM03RN8t8lq2jwtKNQ
	 nC4ukQiiEcBnQjETfhWMFs844sMjpSSTfTicismu05ttdDvJ/ixnqit7MpgJDHX/Vurda
	 4IwDIe7Z2mCAXCgbqr2Kh1N0MRXVzpaF/PYeqKGiEX+WysPvbOGZOf54PWfYqOvANMYv9
	 DghIjhPLtEnJFnu8ftD+OZ0lN4kOMSrlaauD+5K/jPuc6Qjer6wP5iQX7VV+qhULUxULY
	 S2huhF6DBZuIVB3IIph3KLcMEAkij8RJE5AjtLtfsycd8O84aWlYeaQtPMf6Fq/07Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFOAbqtX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F79606A33E
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 14:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFOAbqtX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531C91F00932;
	Wed,  2 Dec 2026 14:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221045;
	bh=MQ+XINZvsvH4NbEIn3cjD1YR6PcIgLU5vqiEV8PfY8Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oFOAbqtXCoep5wiOoQQRfi67g9WNtuC0eGecev1X8meHupq5qAQdFo+l7ZPAWLF4s
	 j/ug4M6dF4dVEKcOoD1yVT9H5wh8jW3XTUtVQpcKo5tEV+Gv/kT+5zvi+QfV6jL05S
	 28bIS5Swv2gYQ6lbR8WsIQqAnMSzMHYFOg7iDNWaR/bHJunWRwFaNtz+slcY6xnd9J
	 dalTeYYRBEAGv+wkOisgmrlNFNJkwYFztJIYoZ8jZDlqaGv2ab5GbhgYRMycIJWCB1
	 T+UxD+GGgFNFISHUuqqPYpY6ZCrLbSuBlLiOEaoCCqtKuXqyU2obGmhVUHjYMDNuuR
	 V8nK0nn9t90RA==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Grant Likely <grant.likely@secretlab.ca>, 
 Liam Girdwood <lrg@slimlogic.co.uk>, 
 Jorge Eduardo Candelaria <jedu@slimlogic.co.uk>, 
 Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: mfd@lists.linux.dev
In-Reply-To: <20261125131845.4025694-1-alexander.stein@ew.tq-group.com>
References: <20261125131845.4025694-1-alexander.stein@ew.tq-group.com>
Subject: Re: (subset) [PATCH 1/1] mfd: tps65910: Fix GPIO amount for
 TPS65910
Message-Id: <179622104251.65910.15625742476900155766.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:17:22 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Wed, 25 Nov 2026 14:18:44 +0100, Alexander Stein wrote:
> TPS65910 only has a single GPIO, see datasheet
> https://www.ti.com/lit/ds/symlink/tps65910.pdf?ts=1795584464029
> The wrong number was introduced with the support for additional GPIOs on
> TPS65911.

Applied, thanks!

[1/1] mfd: tps65910: Fix GPIO amount for TPS65910
      https://git.kernel.org/lee/mfd/c/d30be7c3b013

--
Lee Jones [李琼斯]

