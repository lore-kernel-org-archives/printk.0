Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412638;
	b=nmlArDIA/E+D7Cg99cqknyha6V7UseBLOL97VCHThIo0uILG5osTZeffHL0R/raihirD
	 TeDyOoZ25Ag24+cXCgTOzubCKzVUWWArcjTcGpMg5O80DQD58k0Z/oNSipBlBu0tjkdzK
	 fxj42BBJYXkcCm52zCQJYKi/fP9v0PDGQISoN7RljaFeLefWY3nno17MAaeYbp9HZ54gP
	 3ty3zpqDxyV2ZMieDu/s02G6SNnXdtvpaVSSyfFpPQ5TEhpB79Do44uAwqparOdPBmy4P
	 YhurMFR9UodIPpx9+4do77HONIjBvkSv7Qn/FzTBVCM2V+UHhaJFGA2icMOI33PhmKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412638;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=RLKt8HBGIwlcjSv0E+OigZrYVMjWovGRgPN5GLy5kaA=;
	b=pfTbuVBTOYMZdJVSLi64mI7J8mt1//9gRzigbcaV9UfSVk4O1K3cDwFPQewhCBW5DoCQ
	 /LMyLFI6I0tS+LA+fDyMd6cTnfvqEPoSp7Pj+kgj0sc1xIh/0HwyrzFhT9QGgeQeyMGdI
	 happI+6ALW7SEYitqg4LZ2ltp0aFmF13jxWl4Qtw+9es5T3awhjzTdmN8H/9g/ngPuU+H
	 7iLLr5q8OEij1zv8CoWLWORv3XJ9wjdm3MuEhO8YYYdGhUMT5N937hn1R+qeba0rRo3wj
	 1Ud7IxusXm9B9DAwX/jSBcbTKhU1uMRyUr7qafQbKqNvZZ+ZEz+so4etftzqAaJlz1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bFzDWGjF;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F99E606A327
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 09:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F99E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bFzDWGjF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797412639; x=1828948639;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RLKt8HBGIwlcjSv0E+OigZrYVMjWovGRgPN5GLy5kaA=;
  b=bFzDWGjFgrNVeoBvvAguKB2w6DObPXQohDuipRgDQjKBZujfvYKsnEpX
   KzYndNKpVso8g57HnQvEtanBdzF9LCPAaV+9oVTs1ZgJTMBqaE3+lmEJx
   0RK1VOcFEr9is6LcAm0QGQyxrYti5QI2qJW8WKvHWL8Gg75Htoc/D8eYw
   x9jgYhDJz3EsE+WMiJT1gtIKVp6p4uXNDRHP5OMQd0RU6KtlI85cpP834
   jCwxqk/HqJ2Mjjp0NIPYxlPBjJEdbCVXXMi81onCJphAAZLHcIdqlHTc2
   /wUxVMQRKMHyNVmJ5Mnl2xv16LyrCLzWw3BTJMPQgAJyGaIR7FAIf3uaU
   Q==;
X-CSE-ConnectionGUID: JypSgSjpQhmelYm4oh1Vkw==
X-CSE-MsgGUID: QJWrQ8Y4SxuvEG7SY0sp+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6495603"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6495603"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:17:18 -0800
X-CSE-ConnectionGUID: mQ80a2aOR86WccqTkmI3wA==
X-CSE-MsgGUID: fMmPrnPcTdy8AJLpOAidAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19278631"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:17:13 -0800
Date: Wed, 16 Dec 2026 11:17:10 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Gustavo Luiz Duarte <gustavold@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	pmladek@suse.com, john.ogness@linutronix.de, printk@lists.linux.dev,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
Message-ID: <ayJXFtReS0gBtPGd@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local>
 <ayJKpBwWfTEwUjnf@chrisdown.name>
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
In-Reply-To: <ayJKpBwWfTEwUjnf@chrisdown.name>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 08:24:04AM +0000, Chris Down wrote:
> Andy Shevchenko writes:
> >> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
> >> -	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
> >> -		 name);
> >
> >Is this a potential ABI breakage?
> 
> Not really, since netcons_<name> only came in with 0d97bae9abbe
> ("netconsole: register one console per target"), which is in net-next and
> hasn't been in a release yet. In every release so far the console has been
> netcon0 (or netcon_ext0 for extended targets), and 0d97bae9abbe already
> changed that. So as long as this lands in the same release as 0d97bae9abbe,
> users go straight from netcon0 to netcons_<index>.

So, everything that depends on it from user space will be broken.

> There's also not much that could depend on the name.

While I agree on this, strictly speaking any change in /proc and/or /sys is
ABI breakage (or extension which has to be prepared in userspace). So from
user's point of view it might break some custom scripts. I have no objection
against the change, but at bare minimum the cover letter should describe
potential issues with it being applied.

> netconsole's consoles
> are enabled without any console= matching logic and they have no tty behind
> them, so this only really shows up in:
> 
> 1. /proc/consoles
> 2. the "console [...] enabled" message
> 3. the name of the printer thread
> 
> The first thing to use it as a key would be /sys/class/console from my
> per-console loglevel series (which (unfortunately!) isn't merged), so now
> is the time rather than later.

-- 
With Best Regards,
Andy Shevchenko


