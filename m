Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596831;
	b=4BXJBqqLtR7KkxYytxyziSTJ+TFJFogOEGHzw3fJoFEz4gi3PmLUct2gqo5ZE8G8LS0Z
	 nMMDFwEew2ZFkyfmgAUoxf5H3PCDv3eixUo/ybYfkdhiEdHPlYQTjDqyPuo5KpzIZtDnH
	 sr+Z2NOLY/xZANTEEPOiH+JM9WA6SXDvRo/JlGHSW2Ox7gLdWwqzYcbEu3Dkxfemp9Iga
	 aGuLZlRRAdaOoVtXAH8tnZ1uCrq703zVZGS9N7udIgi14Xq9S1cKuFc1bcL82F1ZtOz8p
	 f+XDJPn20TfPC9YJrDWzQBAEKqqaMI6/PRtWsE4GF1AYHSpu5MwrHtk438//oKeQXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596831;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=b683GlmvF3QcTxSmPjCVEbJQ3cKADAivNVSsUDuAmck=;
	b=W1ANdO6D0TIlGILMXivw4EOT786/xe25983UqyLE3aKCleXbTE+me74pkPu17zOvt3El
	 3+3ell+YfHN0dRB9okyjXlg4zJSttxtdEKVfft0RTKza0VyWL0eT1uHMhFKL948kpMcdr
	 hhov4PSuxrwIV0vJ7m99Yj3wqSbS+atxXwefw2UzfdtFi2WsFbpHmIH1R68cl4EjoXEB6
	 NNW2eRzUuCk/4oISTlfRwOjEZyoH3lVfOPjOtsCkBCBkMc94E+7rrrIndcT/yYiv2vID7
	 rN0g1U4qXqAX0igePQ3DGkzZLbh2SaiSeq9VdQUi49ZVq9aQClrNY5jodkSlq9j23Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpNhPhvb;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391BE606D51D
	for <printk@lists.linux.dev>; Fri, 18 Dec 2026 12:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391BE606D51D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpNhPhvb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797596831; x=1829132831;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=qeOOH9plMlJdj+FdmAXCaLiSxCcrGoyCBo15qw6Bes0=;
  b=jpNhPhvb72Dayx4KqAN7+EvhKer/XH1aDW01HAWq7RDb0nfYtQHz723m
   bbyljylqvT+gqQm689M86TV4pWNVijJoiKXdTc6Dd3J2BXpwPMk0bg9a6
   ORuUl047e21R9t6bn4SgJ7CaWPkUd/zSGBEiE7zqfmhrUisqWKb5jL+Z1
   3dAOdG8kC68tMddZAsUJ+9SM2Sxb4kjb5PMWdbhdDYWGA6FmEjsiV+Wly
   Sdgt1UEqs67m+cPmZbipNk4FZYV4KrNrtm0ZvZ1nUOBod9fG7zTGPmZdH
   QOWntBQYfqCAivXKYuxj201Thrz2eGLP+UnsYJIIZM5xw3pVlnJeJqP+A
   Q==;
X-CSE-ConnectionGUID: MJ/Bgs8NR0K3NdMCWwqnzw==
X-CSE-MsgGUID: i3Ftp28QTiGhqRrCSAH4+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="185257"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="185257"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:27:10 -0800
X-CSE-ConnectionGUID: qZ7tEstRSpagb1nxj4OgQw==
X-CSE-MsgGUID: gbtgsMS3TwC+If90hs2E2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17885653"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:27:08 -0800
Date: Fri, 18 Dec 2026 14:27:06 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/vsprintf: Correctly format negative timespec64
 seconds
Message-ID: <ayUmmvjo96-SwYdE@ashevche-desk.local>
References: <20261218-vsprintf-negative-time64-v1-1-8f84ce18302b@linutronix.de>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-vsprintf-negative-time64-v1-1-8f84ce18302b@linutronix.de>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 12:51:57PM +0100, Thomas Weißschuh wrote:
> struct timespec64 can contain negative seconds. Currently these are
> formatted as their unsigned underflow equivalent.
> 
> According to the documentation:
>     The %ptSp is equivalent to %lld.%09ld for the content of the
>     struct timespec64.
> 
> Fix the formatting to print signed values.

Or maybe just fix a documentation? Do we have real life examples of something
went wrong so far?

> Also add a test.

...

>  	test("2019-01-04T15:32:23.011235813", "%ptS", &ts);
>  	test("1546615943.011235813", "%ptSp", &ts);

Needs a comment here to make sure that the below tests are all for negative
time.

> +	ts.tv_sec *= -1;
> +
> +	test("-1546615943.011235813", "%ptSp", &ts);
>  }

...

> +	static const struct printf_spec default_dec_sign_spec = {
> +		.base = 10,
> +		.precision = -1,
> +		.flags = SIGN,
> +	};

Isn't it the same as default_signed_dec_spec?

-- 
With Best Regards,
Andy Shevchenko


