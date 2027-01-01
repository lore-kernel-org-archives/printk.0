Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764706;
	b=wowovYeGMrmTE4QakJUSAtf23LnW/sT7TogPm5SKV9OtddjJLTj2sGg+bAdwrDi7/QEe
	 cURfyw6GetXQbYVJNSJUHSBqi45V3qAFyTPGW9G+5CKJvLTCGL+s4teR8wpth7z26h7w2
	 xvFj4Dt9Ir+36Sm9sa8iWcLWrYNvsEQFBhyzc2jaVqmE2qrweDF0YqOSUaQCURgYGkgn9
	 BslGvop3QuzJ12jPAHdAup6pz0k/qogCq36FMuYgj4v7T3WPLdMeF1F46d84L2NIZpNRp
	 hmlOBH9gunAZdtPGu4+cigP4zMrCXh11vWWtKagVVZYAuunxRsHoYNsCKqDMNVfWzfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764706;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=hQawx3WD5BzewJJbEhk7MU0SEto7ZlQZSbJriinZKUw=;
	b=rdk922ni5Ql5f613IPJHgFZ/JTUgczaS0YLiuC5mecBLQNYV3rc9B9yQvNE+6zUGWllv
	 NUIj5Ia2Uu3+8bNYRymXfuHGBTDh59Eyi4UvZm2DPBXkEHx0lzTfTer4AY5Pf+IvjPOw/
	 dyMtSq+5/wtLQcJsHNNiUiUhXczsIN+fip1+azCIGyla5Y9+g86XNFg5gOJxatmG4Z9eB
	 CeYpnJMAAEUVYeTYi0MH0+IbcRVuPj3ineLe2glM++lw+iVzAGPVtcSVwr2SOQ1Q1PstL
	 NF39w9lJq+oEs0pRpYG5kNAm+AyiOZQ5erzpab5cjjQQt3CHv6CSA/tP6siyWRrn4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bOQm2jib;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF709606A31F
	for <printk@lists.linux.dev>; Fri,  1 Jan 2027 00:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF709606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bOQm2jib
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798764706; x=1830300706;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hQawx3WD5BzewJJbEhk7MU0SEto7ZlQZSbJriinZKUw=;
  b=bOQm2jibCWO194JhtvFNWhROQtnSBFrbp3joPr3v/LpukKuIm15Isv44
   5XcnW6llrLvsyTduI5h9azkrKyrTf1PF9KItXJ2FlWsHAOTyjYZo2I3h4
   4zm3IJ4rTdDaU5Io+gAynR2bvOtEc8oOLi3TM5BrM5PZqCtUzdZHPyXO1
   5pyVmo2TCVJyg+glKZz75K8ZbtmiECB2r5pBBLyFMH9btSoMUjAL3n78+
   DkamQk8lgel3QkbqFLb6iQUME+qMKV+YP5ETIZPYSyO7qkOf67w+tE0ay
   r811oGJdbiqVik9SwgHWa4styRmZYZnkeCvDNdiJGLL5VVgPbmidqltwB
   A==;
X-CSE-ConnectionGUID: dMQepM+/QO6b91eLi2Oy8w==
X-CSE-MsgGUID: uei1xKM7TK2LaX7XkanR0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7656921"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7656921"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 16:51:41 -0800
X-CSE-ConnectionGUID: vov27VqXRcyoygjRsvJcXQ==
X-CSE-MsgGUID: 00npEcjjSAmX+g0U6ALTUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21157042"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.150])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 16:51:39 -0800
Date: Fri, 1 Jan 2027 02:51:37 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: John Ogness <john.ogness@linutronix.de>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev
Subject: Re: An automatic new line with dev_*() printing macros
Message-ID: <azb4mbw6UfKlenFz@ashevche-desk.local>
References: <azYM80-BH2_naTWn@ashevche-desk.local>
 <87ecaxmuvk.fsf@jogness.linutronix.de>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87ecaxmuvk.fsf@jogness.linutronix.de>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 02:45:59PM +0106, John Ogness wrote:
> On 2026-12-31, Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > Not many developers of Linux kernel know that using dev_*() printing macros,
> > such as dev_err(), add a new line automatically.
> >
> > This is done in the
> > https://elixir.bootlin.com/linux/v7.4/source/kernel/printk/printk.c#L2320.
> >
> > The problem I am stumbled over that this behaviour is inconsistent when
> > dev == NULL, id est dev_err(NULL, ...). In such a case the __dev_printk()
> > chooses the simply printk() which obviously can't do the same.
> >
> > The question here is, do we still want auto new line or not? And do we
> > want to align the behaviour for NULL-device? If the answers are
> > - yes, we want auto new line
> > - yes, would be nice to have the behaviour aligned
> 
> I do not understand why people are using dev_x(NULL, ...). But it
> exists.

It happened to me IRL when device appeared to be NULL due to some issues in the
GPIOLIB (or it was not yet available, I don't remember the details), so this
case might appear from time to time. I didn't mean that it's explicit call like
I put above (it was just an example to clarify the case).

> > I have an idea how to address that (not that I like it, that's why this
> > email and not a patch). So, the __dev_printk() calls dev_printk_emit()
> > in both cases (no plain printk() call anymore), but set_dev_info() does
> > almost nothing, except assigning a new member (say struct device
> > *dev).
> 
> You mean updating set_dev_info() like this?
> 
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 5daa88fa724ab..e121ac0c37a8d 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -4953,6 +4953,9 @@ set_dev_info(const struct device *dev, struct dev_printk_info *dev_info)
>  
>  	memset(dev_info, 0, sizeof(*dev_info));
>  
> +	if (!dev)
> +		return;
> +
>  	if (dev->class)
>  		subsys = dev->class->name;
>  	else if (dev->bus)
> 
> 
> So we let printk have a dev_info, but it is zero'd out. I do not think
> we need to optimize out the unnecessary memcpy in vprintk_store().
> 
> Also note that msg_add_dict_text() avoids adding dictionary text if it
> has a length of 0.
> 
> https://elixir.bootlin.com/linux/v7.4/source/kernel/printk/printk.c#L689

Yes, the above change and __dev_printk() to replace printk() with the dev_printk_emit()
call in the similar way as for dev != NULL.

-- 
With Best Regards,
Andy Shevchenko


