Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753084;
	b=hvEOFZWtGrX8rn1P7wOysoomDqbsWf+by2VB0sG3ugdL+k+PkmcUAj22JYkaJo41wQQx
	 qHbQAn7gPMx3Pxm2rEi8fQ6/99fHEi4Xhynh3iQwdtmPdZ1yzRFWP/K8yp2esCgwEMu9Z
	 zDdT/KlrjycYS7vbna0p9iKW2Mf5uRq1HCVtkuHwWgjgjKBLr4/w4nNoMMxS6nskNVwZW
	 ph00jtp78Y3/0kg6niBuXZuuMPsMcz8uVXJux1tHA9joXitPz3X4VLH/bCRw/5nsWHb4Y
	 SrEQ47t5c9ShFeVtnPhHyW/RyBDePws9R1RLOxV5qzHFoAMP1dU+x0Dt70oq/tTjKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753084;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=R2j/LSDZb0vTEamHlQwlT1dbirntzbiqoNGFvbKaL/4=;
	b=DgiHG1IHgge3XZ1AlQ7OzblzSTQkGaE5kgXuJKHPrHES8Dmddei5dqzEIu/vSy6RvlgB
	 o63elDNYB8ugirSNsD0H1qpN5VzkUhZ8aT6wjPefbClRDhc4Esfc8S6bH7y8wM8dxKum1
	 ntrlQ5+NUGRXTbFOn8aJDPOPDGZHbhx+oMtpYiPrQrlkmz2U+laHWWxfsN0dS2NvlVthz
	 /L3BzeQDfr6geAALP2jl6StlyHtucriN+xJIIORewCn0VFB8fyVsj+PG780r5biPilfqT
	 AEWJLFSvYSVoNNXldD2gFfX2Vkpf/OyBR05NPuflARY0G979phiqWbCuFrWeIPkIG/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nIM4+rqq;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A8B606A31D
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 18:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nIM4+rqq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796753084; x=1828289084;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=R2j/LSDZb0vTEamHlQwlT1dbirntzbiqoNGFvbKaL/4=;
  b=nIM4+rqqyENwwgBtZKW6bfhbY7OBvDiyHkDHRLgw8SoGmnh09DNcRyco
   xUkNHD5aA7B6u+dV3lfYqxMiXaSTJaexNDFFj4SNHIr6N/5Zu9QxLvDwF
   6qh1bllQdi1caxR7mHp6BVqi6YC0kWNAT4qTTR2qNY8lqEbGEezqKuelH
   pXhsKzFVjDGzR5+4FTY3dxCtlDdIwz3d16srGFKKSIfS6gmDrfezeqNY0
   PBi87Nk0HfMrjm7rB3ELl/a8KDySUJhNaK8nJPKeVomc5AFzkqSKTjgXx
   WyscFN0AdUiAudl11gddCG47FDZk4Xp8dpv/ILpc72m4gXIJrugnpocPL
   A==;
X-CSE-ConnectionGUID: ZGaK1GjMQK+MGhM3uZINKg==
X-CSE-MsgGUID: lKAk0kupQpu5dNynd/i37Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5562302"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5562302"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:04:43 -0800
X-CSE-ConnectionGUID: JkLQJUcXRKiZP8CU1dC3pQ==
X-CSE-MsgGUID: +s7/VPaTSkuKdWCG9s3mQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="17024269"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:04:39 -0800
Date: Tue, 8 Dec 2026 20:04:37 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, lee@kernel.org,
	mika.westerberg@linux.intel.com, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: intel-lpss: Fix potential clock provider leaks
Message-ID: <axhGtbg89qDLDYCC@ashevche-desk.local>
References: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
 <179668937303.102703.17716783764338773590.b4-review@b4>
 <axe6Jo5MI-cCixrU@ashevche-desk.local>
 <axg4hnUdVvF_EgEd@x1g10>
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
In-Reply-To: <axg4hnUdVvF_EgEd@x1g10>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 12:04:06PM -0500, Brian Masney wrote:
> On Tue, Dec 08, 2026 at 10:04:54AM +0200, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 07:22:53PM -0500, Brian Masney wrote:

...

> > > > +EXPORT_SYMBOL_GPL(clk_hw_unregister_fractional_divider);
> > > 
> > > This would need to be a separate patch. Take a look at commit
> > > 39b44cff4ad4 ("clk: fractional-divider: Add hw based registration
> > > APIs"). clk_hw_unregister_fractional_divider() was added to
> > > include/linux/clk-provider.h, however it wasn't actually exported, and
> > > is not used anywhere. This looks to me that the original intention was
> > > this should be exported.
> > 
> > Maybe because it was never needed in the current design?
> > 
> > I think the patch is bogus. It states that providers are allocated separately,
> > which for instance is not true. It's a subtree with the following link
> > 
> > Root clock (per device) <-- Enable gate <-- Fractional divider <-- Update gate
> > 
> > If it fails at any stage of the creation, it removes them in reversed order
> > (from a deepest *successfully registered* child to a parent).
> 
> The clock consumers are freed, but not the providers. Look at the call
> to clk_register_fractional_divider() in drivers/mfd/intel-lpss.c. First
> this should use the clk_hw variant so that the consumer is not in the
> provider. But that's a separate issue, so back to the leak.
> 
> There are calls to clk_unregister(), however that only frees the clk
> consumer. It doesn't free the clk provider, so the struct clk_hw still
> exists. The provider for the fractional divider needs to be freed with
> a call to clk_hw_unregister_fractional_divider().

So, now what I get the whole leak is in missed kfree(hw), that's being
called by clk_hw_unregister_fractional_divider(). Is that correct?

> Using the devm_ variants here is the most straight forward fix for the
> provider leaks.

There is no devm for fractional divider.

-- 
With Best Regards,
Andy Shevchenko


