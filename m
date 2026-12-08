Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717099;
	b=jVMnfJKxI5qZuevGkNCmlUcVXqonfcKyWkqlwq2sErRTg/Y7BYfNiSWsUaYEXoku1uWI
	 iEtwu/o4nq4bBNdLubvtyAIgFO0nk/xecKLlCTI5AVJ0yin4j65fWFN4vvJhrkaZg1kuP
	 TKnUuocyhb91J0Gy8SWG+gG2IZDpsnGO1YvVNciUTsJLy+/g+34E6FQDSYKWNpZTL4zA+
	 RJDjaOeRbH4wMTXKAyVUZM0sQjf5QsbCTiW8L184YKL5f+f8aPMsByb2cAmMmpWMSYXCq
	 xxPONsnXniqLP+6CTFt81ChsseFsRLpMcQRcP2EfpL5KK1g2UId29j72vttef367jZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717099;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LO0l5uyjM0zOk2B8s+64ldGtK/jJ6OYZn+ssv4OJmPY=;
	b=IL2GVB2ZFyGC1kDZ+M6gaGK2uN461d834FOoi9foejpmVKqoui2ywoYaxrxGIig4VoeJ
	 LeOtUksHX5eKmYGgjgHiIwbq+WuAfXWkUOubDRaHsfJDIbgTtDdE25Pls0Dwz6pUpFVPA
	 71PwKp7p+Aretw5gw1PV/IsRAAVF3YP8xGoeJE1OvCJQRrElh70pzVkt3ndn6CBUCnTkN
	 K3xNOQc6dIcPffZkREJAfql9zsMuD9/XAIaoFZtRyNBmYZTGx5VZO/5yImIO+AR+m2j8X
	 9D/wzIHuWVHNDD56e4+Rr3WKxjVxSSeONIDamOZEX1pg/lTMweETuIvArF25oAQ1gSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgAsWGR1;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66416606A31D
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 08:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66416606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgAsWGR1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796717099; x=1828253099;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LO0l5uyjM0zOk2B8s+64ldGtK/jJ6OYZn+ssv4OJmPY=;
  b=WgAsWGR1wjSKu9vPaNz1D7MmRoayJ/mpGl7gHflw2Z7gsBSYmroN4REI
   GoN1nGB1DzInwxyDR6BjAQU0iG2LyIlRdEoPCiH4LcX6K1J9CXM7CAmH4
   kDtE+rSTOeq4i6Q21tXyt3tPjgR2XsVazogqwFMndaqybFVcTr0s7GDlr
   W626B4cexOGU5c/oultSjLw1ZDJsBdPRllPp1ofXiUiLdxdQn8PeG0jcn
   CHJBxbU3+qn6PGSl6RWsA/z9yQMP95YgKnKx3hAEVZB3KzJl/RBWYFTjg
   oRvxuFlf+Z3RYEiRA3B/NPgMjCSpw19sAqdGMRlB+H2uyUj1oqD6gM4g0
   A==;
X-CSE-ConnectionGUID: gyR6FHJ9T/KBjywPdKujeQ==
X-CSE-MsgGUID: jEJ7m4fzQO+w55dNiUktiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5653483"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5653483"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:04:59 -0800
X-CSE-ConnectionGUID: xVC5ZY1uQ9y5m8H7mop1DA==
X-CSE-MsgGUID: rZfMgUncRC2mEUSX3UUhEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14700915"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:04:57 -0800
Date: Tue, 8 Dec 2026 10:04:54 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, lee@kernel.org,
	mika.westerberg@linux.intel.com, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: intel-lpss: Fix potential clock provider leaks
Message-ID: <axe6Jo5MI-cCixrU@ashevche-desk.local>
References: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
 <179668937303.102703.17716783764338773590.b4-review@b4>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179668937303.102703.17716783764338773590.b4-review@b4>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 07:22:53PM -0500, Brian Masney wrote:
> 
> > Clock cleanup walks the parent chain with clk_unregister(), which
> > does not free the separately allocated providers. It also misses the
> > enable gate when divider registration fails before updating the chain
> > head.
> > 
> > Track each successful registration and use its matching destructor in
> > reverse order. Export the fractional-divider destructor for modular
> > LPSS users.
> > 
> > This issue was found by our static analysis tool under development.

...

> > +EXPORT_SYMBOL_GPL(clk_hw_unregister_fractional_divider);
> 
> This would need to be a separate patch. Take a look at commit
> 39b44cff4ad4 ("clk: fractional-divider: Add hw based registration
> APIs"). clk_hw_unregister_fractional_divider() was added to
> include/linux/clk-provider.h, however it wasn't actually exported, and
> is not used anywhere. This looks to me that the original intention was
> this should be exported.

Maybe because it was never needed in the current design?

I think the patch is bogus. It states that providers are allocated separately,
which for instance is not true. It's a subtree with the following link

Root clock (per device) <-- Enable gate <-- Fractional divider <-- Update gate

If it fails at any stage of the creation, it removes them in reversed order
(from a deepest *successfully registered* child to a parent).

-- 
With Best Regards,
Andy Shevchenko


